class_name ShowcaseLink

extends RefCounted














var stream: PacketStream = PacketStream.new()


var state: State = State.CLOSED




var watching: bool = true


var subscribed: bool = false


var _oa9575c60: int = 0


var answered: bool = false


var resends: int = 0


var _o50729abb: int = 0



var received: bool = false


var deadline: int = 0


var host: String = ""
var port: int = 0






const _obee45844: float = 1.0
const _obac3745f: float = 30.0



const _oa0b05b05: float = 0.25


const _odd55df6d: int = 5000



const _o7931575f: int = 5000


enum State{CLOSED, CONNECTING, CONNECTED, WAITING, HALTED}






signal packet_received(opcode: int, packet: IncomingPacket)


signal lost








func open(_0: int) -> void :
	host = Modules.Network.SHOWCASE_HOST
	port = Modules.Network.SHOWCASE_PORT
	_oa9575c60 = 0


	if stream.packer == null:
		state = State.HALTED
		return

	_o72776d88(_0)


func close() -> void :
	stream.peer.disconnect_from_host()
	stream.clear()

	state = State.CLOSED
	subscribed = false



func _oec827ae9() -> void :
	close()

	state = State.HALTED




func _od27aa3ee(_1: bool, _2: int) -> void :
	watching = _1

	_od157fd23(_2)


func _o72776d88(_3: int) -> void :
	var _4: int = stream.connect_to_host(host, port)

	subscribed = false
	received = false


	if _4 != OK:
		fail(_3)
		return

	state = State.CONNECTING
	deadline = _3 + _odd55df6d




func _od157fd23(_5: int) -> void :

	if state != State.CONNECTED or subscribed == watching:
		return

	subscribed = watching


	if watching:
		resends = 0
		_o190bef9a(_5)
	else:
		send(Opcodes.Showcase.Unsubscribe)




func _o190bef9a(_6: int) -> void :
	answered = false
	_o50729abb = _6 + _o17bb176e(resends, randf_range(-1.0, 1.0))


	send(Opcodes.Showcase.Subscribe, {"version_short": ShowcaseParser.FORMAT_VERSION})




func _o490f8a5e(_7: int) -> void :

	if not subscribed or answered or _7 < _o50729abb:
		return

	resends += 1
	Log.debug("No answer to SUBSCRIBE; sending it again (%d)." % resends, "Showcase")
	_o190bef9a(_7)






static func _o17bb176e(_8: int, _9: float) -> int:

	if _8 <= 0:
		return _o7931575f

	return _o7931575f + int(_od7874775(_8, _9) * 1000.0)


func send(_10: int, _11: Dictionary = {}) -> void :
	var _12: OutgoingPacket = OutgoingPacket.new(Packets.Showcase, _10)

	_12.write_data(_11)

	stream.send_bytes(stream.packer.pack(_12.buffer))


func fail(_13: int) -> void :
	stream.peer.disconnect_from_host()
	stream.clear()

	subscribed = false
	_oa9575c60 += 1
	state = State.WAITING
	deadline = _13 + int(_od7874775(_oa9575c60, randf_range(-1.0, 1.0)) * 1000.0)


	if received:
		lost.emit()





static func _od7874775(_14: int, _15: float) -> float:
	var _16: float = minf(_obee45844 * pow(2.0, _14 - 1), _obac3745f)

	return _16 * (1.0 + _oa0b05b05 * _15)



func drain() -> void :
	stream.receive()

	while stream._o5c80b7e0():
		var _17: PackedByteArray = stream.packer.unpack(stream._o872fd4a7())


		if _17.size() < 2:
			Log.warning("Dropped a showcase frame that could not be opened.", "Showcase")
			continue

		var _18: IncomingPacket = IncomingPacket.new(_17)


		received = true
		_oa9575c60 = 0


		if _18.id != Packets.Showcase:
			Log.warning("Dropped packet %d on the showcase link." % _18.id, "Showcase")
			continue

		var _19: int = _18.read_byte()


		if _19 == Opcodes.Showcase.Snapshot or _19 == Opcodes.Showcase.Source:
			answered = true
			resends = 0

		packet_received.emit(_19, _18)


		if state != State.CONNECTED:
			return

	stream.compact()




func update(_20: int) -> void :
	match state:
		State.CONNECTING:
			var _21: int = stream.poll()


			if _21 == StreamPeerTCP.STATUS_CONNECTED:
				state = State.CONNECTED

			elif _21 != StreamPeerTCP.STATUS_CONNECTING or _20 >= deadline:
				fail(_20)
		State.CONNECTED:

			if stream.poll() != StreamPeerTCP.STATUS_CONNECTED:
				fail(_20)
				return

			_od157fd23(_20)
			drain()
			_o490f8a5e(_20)
		State.WAITING:


			if _20 < deadline or not watching:
				return

			_o72776d88(_20)
