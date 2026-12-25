class_name PacketStream

extends RefCounted












var peer: StreamPeerTCP = StreamPeerTCP.new()





var packer: RefCounted = null


var buffer: PackedByteArray = PackedByteArray()





var cursor: int = 0






const _oc615ce15: int = 4





const _occbbfd6f: int = 65536






func _init() -> void :
	peer.big_endian = true


	if ClassDB.class_exists("AtlasPacker"):
		packer = ClassDB.instantiate("AtlasPacker")
	else:
		# Stock Godot does not ship the native `AtlasPacker` class; fall back
		# to the GDScript implementation in scripts/compat.
		packer = load("res://scripts/compat/AtlasPackerFallback.gd").new()




func connect_to_host(_0: String, _1: int) -> int:
	peer = StreamPeerTCP.new()
	peer.big_endian = true

	clear()

	return peer.connect_to_host(_0, _1)


func poll() -> int:
	peer.poll()

	return peer.get_status()


func send_bytes(_2: PackedByteArray) -> void :
	peer.set_no_delay(true)
	peer.put_data(_2)


func receive() -> void :
	var _3: int = peer.get_available_bytes()


	if _3 <= 0:
		return

	var _4: Array = peer.get_data(_3)


	if _4[0] == OK:
		buffer.append_array(_4[1])


func _o5c80b7e0() -> bool:

	if buffer.size() - cursor < _oc615ce15:
		return false

	return buffer.size() - cursor >= _oc615ce15 + _ob3eecab5()


func _ob3eecab5() -> int:
	return (buffer[cursor] << 24) | (buffer[cursor + 1] << 16) | (buffer[cursor + 2] << 8) | buffer[cursor + 3]







func _o872fd4a7() -> PackedByteArray:
	var _5: int = cursor + _oc615ce15
	var _6: int = _5 + _ob3eecab5()

	cursor = _6

	return buffer.slice(_5, _6)






func compact() -> void :

	if cursor == 0:
		return


	if cursor >= buffer.size():
		buffer.resize(0)
		cursor = 0

		return


	if cursor < _occbbfd6f:
		return

	buffer = buffer.slice(cursor)
	cursor = 0


func clear() -> void :
	buffer = PackedByteArray()
	cursor = 0
