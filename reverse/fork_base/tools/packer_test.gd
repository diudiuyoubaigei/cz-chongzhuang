extends SceneTree

## Verifies the GDScript `AtlasPacker` fallback against bytes captured from
## the official client talking to the production hub.

const PLAINTEXT := "17000676" + "332e332e33" + "000876" + "332e332e332d31" + "0000"
const CLIENT_FRAME := "bfd690ed023914b3965e74835cf257aca9b52d4fccbcc6b9db5df71860d48ed6"
const SERVER_BODY := "c43f622728e994810c4e69a98d6d4aed"
const SERVER_FRAME := "2b" + "a4016bf60a" + "000000000000000000000000"


func _init() -> void:
	var packer = load("res://scripts/compat/AtlasPackerFallback.gd").new()

	var plain := PackedByteArray()
	plain.append_array(_hex(PLAINTEXT))

	var packed: PackedByteArray = packer.pack(plain)
	print("pack()   = ", _to_hex(packed))
	print("expected = ", CLIENT_FRAME)
	print("PACK MATCH: ", _to_hex(packed) == "00000020" + CLIENT_FRAME)

	var server := _hex(SERVER_BODY)
	print("unpack(server body) = ", _to_hex(packer.unpack(server)), "  (expected 2d)")

	var roundtrip: PackedByteArray = packer.unpack(packed.slice(4))
	print("roundtrip == plain: ", roundtrip == plain)

	quit()


func _hex(s: String) -> PackedByteArray:
	var out := PackedByteArray()
	var i := 0
	while i < s.length():
		out.append(s.substr(i, 2).hex_to_int())
		i += 2
	return out


func _to_hex(b: PackedByteArray) -> String:
	var s := ""
	for byte in b:
		s += "%02x" % byte
	return s
