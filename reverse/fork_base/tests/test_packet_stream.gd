extends GutTest










var stream: PacketStream






const _o3b1e2468: int = 70








func _o7594f807() -> void :
	stream = PacketStream.new()






func frame(payload: PackedByteArray) -> PackedByteArray:
	var bytes: PackedByteArray = PackedByteArray([
		(payload.size() >> 24) & 255, (payload.size() >> 16) & 255, (payload.size() >> 8) & 255, payload.size() & 255
	])

	bytes.append_array(payload)

	return bytes





func _o0fd7552c(size: int, seed_byte: int = 0) -> PackedByteArray:
	var bytes: PackedByteArray = PackedByteArray()

	for index in size:
		bytes.append((seed_byte + index) & 255)

	return bytes




func _o3eece25c() -> void :
	var other: PacketStream = PacketStream.new()


	if stream.packer == null:
		pending("AtlasPacker is not compiled into this engine build")
		return

	var payload: PackedByteArray = _o0fd7552c(_o3b1e2468)
	var sealed: PackedByteArray = stream.packer.pack(payload)

	assert_ne(stream.packer, other.packer, "each link owns its packer")
	assert_eq(other.packer.pack(payload), sealed, "both packers seal the same bytes")

	other.buffer.append_array(sealed)

	assert_true(other._o5c80b7e0(), "the sealed packet carries its own length prefix")
	assert_eq(other.packer.unpack(other._o872fd4a7()), payload, "the other link opens it")
	assert_false(other._o5c80b7e0(), "nothing is left over")




func _off57198e() -> void :
	var payload: PackedByteArray = _o0fd7552c(_o3b1e2468)
	var bytes: PackedByteArray = frame(payload)

	stream.buffer.append_array(bytes.slice(0, 30))

	assert_false(stream._o5c80b7e0(), "half a frame is not a frame")

	stream.buffer.append_array(bytes.slice(30))

	assert_true(stream._o5c80b7e0(), "the tail completes it")
	assert_eq(stream._o872fd4a7(), payload, "the payload comes out without its prefix")

	stream.compact()

	assert_eq(stream.buffer.size(), 0, "a fully consumed buffer empties")
	assert_eq(stream.cursor, 0, "and the cursor goes back to the start")


func _oc0857c1c() -> void :
	var first: PackedByteArray = _o0fd7552c(5, 1)
	var second: PackedByteArray = _o0fd7552c(9, 100)
	var bytes: PackedByteArray = frame(first)

	bytes.append_array(frame(second))
	stream.buffer.append_array(bytes)

	assert_true(stream._o5c80b7e0())
	assert_eq(stream._o872fd4a7(), first, "the first frame first")
	assert_true(stream._o5c80b7e0())
	assert_eq(stream._o872fd4a7(), second, "then the second")
	assert_false(stream._o5c80b7e0(), "and nothing after them")


func _o0a30c827() -> void :
	var payload: PackedByteArray = _o0fd7552c(_o3b1e2468)
	var bytes: PackedByteArray = frame(payload)

	stream.buffer.append_array(bytes.slice(0, 2))

	assert_false(stream._o5c80b7e0(), "two bytes of a four-byte prefix")

	stream.buffer.append_array(bytes.slice(2, PacketStream._oc615ce15))

	assert_false(stream._o5c80b7e0(), "a whole prefix with no payload yet")

	stream.buffer.append_array(bytes.slice(PacketStream._oc615ce15))

	assert_true(stream._o5c80b7e0(), "the payload completes it")
	assert_eq(stream._o872fd4a7(), payload)


func _o6c7c3f3e() -> void :
	var tail: PackedByteArray = frame(_o0fd7552c(_o3b1e2468)).slice(0, 10)

	stream.buffer.append_array(frame(_o0fd7552c(8)))
	stream.buffer.append_array(tail)
	stream._o872fd4a7()
	stream.compact()

	assert_eq(stream.cursor, 12, "a short consumed run stays in place")

	stream.clear()
	stream.buffer.append_array(frame(_o0fd7552c(PacketStream._occbbfd6f)))
	stream.buffer.append_array(tail)
	stream._o872fd4a7()
	stream.compact()

	assert_eq(stream.cursor, 0, "a long one is dropped")
	assert_eq(stream.buffer, tail, "leaving the partial frame at the front")


func _oc58380f6() -> void :
	stream.buffer.append_array(frame(_o0fd7552c(4)))
	stream.buffer.append_array(frame(_o0fd7552c(4)))
	stream._o872fd4a7()
	stream.clear()

	assert_false(stream._o5c80b7e0(), "the second frame went with the buffer")
	assert_eq(stream.cursor, 0)
