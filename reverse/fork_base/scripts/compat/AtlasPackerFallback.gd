extends RefCounted

## GDScript re-implementation of the native `AtlasPacker` engine class.
##
## The shipped Kaetram engine (`Kaetram.x86_64`) registers a native class
## `AtlasPacker` with two methods:
##
## [codeblock]
##   PackedByteArray pack(const PackedByteArray &p_data)
##   PackedByteArray unpack(const PackedByteArray &p_data)
## [/codeblock]
##
## Stock Godot 4.6.1 does not ship that class, so `PacketStream` falls back
## to this script when `ClassDB.class_exists("AtlasPacker")` is false.
##
## The algorithm was recovered from the official binary
## (`AtlasPacker::pack` @ 0xc96f30, `AtlasPacker::unpack` @ 0xc96dd0) and
## confirmed byte-for-byte against a live capture of the official client
## talking to the production hub (`hub.kaetram.com:20526`):
##
## [codeblock]
##   pack(data):
##       padded = data + PKCS#7 padding to a multiple of 16 bytes
##       body   = AES-256-CBC(padded, key, iv)
##       return uint32_be(body.size()) + body
##
##   unpack(body):
##       plain = AES-256-CBC-decrypt(body, key, iv)
##       return plain with the PKCS#7 padding removed
## [/codeblock]
##
## The key and the initialization vector are the ones baked into the official
## client (they are also what the server expects), so they are constants here.

## AES-256 key (32 ASCII bytes) as used by the official client.
const KEY := "uPOEUg0Y8pOtjXOFOtp8Wj0KH8izGKAP"

## AES-CBC initialization vector (16 ASCII bytes) as used by the official client.
const IV := "a1de4bb12a507ee8"

## AES block size in bytes.
const BLOCK_SIZE := 16


## Encrypts `data` and returns a length-prefixed frame.
##
## The frame layout is `uint32_be(ciphertext.size()) + ciphertext`, which is
## exactly what `PacketStream` expects on the wire (it strips the four byte
## length before handing the body to [method unpack]).
func pack(data: PackedByteArray) -> PackedByteArray:
	var body := _cipher(data, true)
	if body.is_empty() and not data.is_empty():
		return PackedByteArray()

	var frame := PackedByteArray()
	frame.resize(4)
	frame[0] = (body.size() >> 24) & 0xff
	frame[1] = (body.size() >> 16) & 0xff
	frame[2] = (body.size() >> 8) & 0xff
	frame[3] = body.size() & 0xff
	frame.append_array(body)
	return frame


## Decrypts a ciphertext body (without the four byte length prefix) and
## removes the PKCS#7 padding.
func unpack(body: PackedByteArray) -> PackedByteArray:
	if body.is_empty() or body.size() % BLOCK_SIZE != 0:
		return PackedByteArray()

	var plain := _cipher(body, false)
	if plain.is_empty():
		return PackedByteArray()

	var pad := plain[plain.size() - 1]
	if pad < 1 or pad > BLOCK_SIZE or pad > plain.size():
		return PackedByteArray()

	for i in range(plain.size() - pad, plain.size()):
		if plain[i] != pad:
			return PackedByteArray()

	return plain.slice(0, plain.size() - pad)


## Runs the AES-256-CBC cipher over `data` (which must already be padded
## when encrypting).
func _cipher(data: PackedByteArray, encrypt: bool) -> PackedByteArray:
	var ctx := AESContext.new()
	var mode := AESContext.MODE_CBC_ENCRYPT if encrypt else AESContext.MODE_CBC_DECRYPT

	if ctx.start(mode, KEY.to_utf8_buffer(), IV.to_utf8_buffer()) != OK:
		return PackedByteArray()

	var input := data
	if encrypt:
		input = _pad(data)

	var out: PackedByteArray = ctx.update(input)
	ctx.finish()
	return out


## Appends PKCS#7 padding so that the result is a multiple of the block size.
func _pad(data: PackedByteArray) -> PackedByteArray:
	var padding := BLOCK_SIZE - (data.size() % BLOCK_SIZE)
	if padding == 0:
		padding = BLOCK_SIZE

	var out := data.duplicate()
	out.resize(data.size() + padding)
	for i in range(data.size(), out.size()):
		out[i] = padding
	return out
