class_name Str
extends RefCounted

## Compatibility re-implementation of the native `Str` class that Kaetram
## v3.3.3 ships inside its patched Godot engine (`Kaetram.x86_64`, function
## `Str::d` @ 0x1943270).
##
## The stock client obfuscates every literal string with a 24-byte keyed
## stream cipher and stores it base64-encoded, e.g. `Str.d("NiGDYjIb")`.
## The cipher was recovered by reversing the engine binary; the plaintext of
## every obfuscated string in the shipped scripts has already been written back
## as a plain literal, so this class is only needed for tooling that wants to
## re-obfuscate strings or to decode strings coming from the live server.
##
## Cipher, for `data = base64_decode(input)`:
## [codeblock]
## seed = u32_le(data[0..3])
## body = data[4..]
## for i in body.size():
##     s = (seed + i * 0x9e3779b1) & 0xffffffff
##     x = (KEY[i % KEY.size()] * 0x85ebca6b + s) & 0xffffffff
##     x ^= x >> 16 ; x = (x * 0x7feb352d) & 0xffffffff
##     x ^= x >> 15 ; x = (x * 0x846ca68b) & 0xffffffff
##     x ^= x >> 16
##     body[i] ^= x & 0xff
## [/codeblock]

const KEY: PackedByteArray = PackedByteArray([
	0x5b, 0x9e, 0x2c, 0xa7, 0x14, 0xf3, 0x68, 0xd1,
	0x3a, 0x8c, 0x51, 0xbe, 0x27, 0x9a, 0x4d, 0xe6,
	0x71, 0x0f, 0xc3, 0x82, 0x5e, 0xab, 0x36, 0xd9,
])

const GOLDEN: int = 0x9e3779b1
const MUL_A: int = 0x85ebca6b
const MUL_B: int = 0x7feb352d
const MUL_C: int = 0x846ca68b


## Multiplies two 32-bit values, returning the low 32 bits of the product.
static func _mul32(a: int, b: int) -> int:
	var a0: int = a & 0xffff
	var a1: int = (a >> 16) & 0xffff
	var b0: int = b & 0xffff
	var b1: int = (b >> 16) & 0xffff
	var lo: int = (a0 * b0) & 0xffff
	var mid: int = ((a0 * b1 + a1 * b0) >> 16) & 0xffff
	var hi: int = (a1 * b1 + mid) & 0xffff
	return ((hi << 16) | lo) & 0xffffffff


## Finalizer mixing step shared by both directions.
static func _mix(x: int) -> int:
	x = (x ^ (x >> 16)) & 0xffffffff
	x = _mul32(x, MUL_B)
	x = (x ^ (x >> 15)) & 0xffffffff
	x = _mul32(x, MUL_C)
	x = (x ^ (x >> 16)) & 0xffffffff
	return x


## Produces the keystream byte at position `index` for the given seed.
static func _keystream_byte(index: int, seed: int) -> int:
	var s: int = (seed + index * GOLDEN) & 0xffffffff
	var x: int = (KEY[index % KEY.size()] * MUL_A + s) & 0xffffffff
	return _mix(x) & 0xff


## Decodes an obfuscated string produced by the shipped client.
static func d(input: String) -> String:
	var data: PackedByteArray = Marshalls.base64_to_binary(input)
	if data.size() <= 3:
		return ""
	var seed: int = data.decode_u32(0)
	var body: PackedByteArray = data.slice(4)
	for i in body.size():
		body[i] = body[i] ^ _keystream_byte(i, seed)
	return body.get_string_from_utf8()


## Obfuscates a plain string the same way the shipped client does.
static func e(input: String) -> String:
	var body: PackedByteArray = input.to_utf8_buffer()
	var seed: int = int(Time.get_unix_time_from_system() * 1000000.0) & 0xffffffff
	seed = seed ^ (seed << 13)
	seed = seed ^ (seed >> 17)
	seed = seed ^ (seed << 5)
	seed &= 0xffffffff
	for i in body.size():
		body[i] = body[i] ^ _keystream_byte(i, seed)
	var out: PackedByteArray = PackedByteArray()
	out.append((seed) & 0xff)
	out.append((seed >> 8) & 0xff)
	out.append((seed >> 16) & 0xff)
	out.append((seed >> 24) & 0xff)
	out.append_array(body)
	return Marshalls.binary_to_base64(out)
