extends Node2D











var packet_stream: PacketStream = PacketStream.new()


var packer: RefCounted:
	get:
		return packet_stream.packer
	set(value):
		packet_stream.packer = value


var connecting: bool = false


var should_reconnect: bool = false


var unhandled_queue: Array = []


var unhandled_reason: String = ""


var _o35cd7a03: int = 0


var rtt: int = 0


var jitter: int = 0


var _o4dc6462a: int = -1


var _oe5397216: bool = false


var server_time_rtt_calibrated: bool = false


var timeout: float = 0


var _oda54fe56: int = 4


var _of2cb3f42: int = 0



var reconnect_countdown: int = 0



var reconnect_timer: Timer = Timer.new()


var last_send_time: int = 0


var username: String = ""

var password: String = ""


var _o825404d9: String = ""

var _oa47733f8: int = 9001




var last_failure: String = ""


var game_access_token: String = ""


var _o10649a12: String = ""



var _o7958ea36: float = 0.0


var _oe9066426: String = ""


var _of9bb5d39: int = 0


var send_queue: Array[PackedByteArray] = []


var _ofee8063c: float = 0


var _o2b560162: float = 0


var _od4ca182d: int = 0


var _o10ced7ef: int = 0


var final_incoming_packets_per_second: int = 0


var final_outgoing_packets_per_second: int = 0






const _o6e5d23e2: float = 30.0



const _o2f5fb466: float = 0.2











const _o362df779: int = 5000


const _o7d2b0051: int = 64


const _o7640cc23: float = 0.05


const _o54f3f270: int = 7776000



const _oa032b7e1: int = 60






@warning_ignore("unused_signal")
signal _on_connection_established


@warning_ignore("unused_signal")
signal _on_connection_failed(is_clean: bool)


@warning_ignore("unused_signal")
signal _on_data(packet: IncomingPacket)




signal reconnect_status_changed(attempt: int, max_attempts: int, seconds_remaining: int)






func _ready() -> void :

	if packet_stream.packer == null:
		Log.error("AtlasPacker engine module missing; packets cannot be sealed.", "Network")

	reconnect_timer.wait_time = 1.0
	reconnect_timer.timeout.connect(_o0136de5a)
	add_child(reconnect_timer)


func _o8948c8c2(raw_username: String, raw_password: String) -> void :
	self.username = raw_username
	self.password = raw_password.to_utf8_buffer().hex_encode()


func socket_connect(host: String = Modules.Network.HOST, port: int = Modules.Network.PORT) -> void :
	CrashReporter._oee990043({"network_phase": "connecting"})
	CrashReporter._od6174743("network", "connect_started", {"port": port})



	cancel_reconnect()


	close(false, true)


	if _o202f864b():
		return


	_o825404d9 = host
	_oa47733f8 = port


	send_queue.clear()
	_of9bb5d39 = 0
	_o063d38e8()


	timeout = 0
	connecting = true
	should_reconnect = true


	last_failure = ""



	last_send_time = Time.get_ticks_msec()


	set_process(true)





	var error: int = packet_stream.connect_to_host(host, port)

	if error != OK:
		last_failure = "dial to %s:%d rejected (%s)" % [host, port, error_string(error)]

		Log.error("Could not connect to " + host + ":" + str(port) + " (error " + str(error) + ")", "Network")
		CrashReporter._od6174743("network", "connect_failed", {"error": error})

		connecting = false

		set_process(false)


		_on_connection_failed.emit.call_deferred(false)

		return

	Log.debug("Connecting to " + host + " port: " + str(port))







func _o9b638ad9() -> bool:
	if _of2cb3f42 >= Modules._o0dc80715:
		return false

	_of2cb3f42 += 1


	var base_delay: float = minf(pow(2, _of2cb3f42 - 1), _o6e5d23e2)


	var jitter_offset: float = base_delay * _o2f5fb466 * (randf() * 2.0 - 1.0)


	reconnect_countdown = maxi(roundi(base_delay + jitter_offset), 1)

	reconnect_timer.start()

	reconnect_status_changed.emit(_of2cb3f42, Modules._o0dc80715, reconnect_countdown)

	return true


func _o0136de5a() -> void :
	reconnect_countdown -= 1

	if reconnect_countdown > 0:
		reconnect_status_changed.emit(_of2cb3f42, Modules._o0dc80715, reconnect_countdown)
		return

	cancel_reconnect()



	reconnect_status_changed.emit(_of2cb3f42, Modules._o0dc80715, 0)

	socket_connect(_o825404d9, _oa47733f8)



func cancel_reconnect() -> void :
	reconnect_timer.stop()
	reconnect_countdown = 0


func _o39fd4773() -> void :
	cancel_reconnect()

	_of2cb3f42 = 0

	reconnect_status_changed.emit(0, Modules._o0dc80715, 0)


func _o26ab98a5(sample_rtt: int) -> void :
	var measured_rtt: int = maxi(sample_rtt, 0)
	_oe5397216 = true

	if _o4dc6462a >= 0:
		var jitter_sample: int = absi(measured_rtt - _o4dc6462a)

		if jitter == 0:
			jitter = jitter_sample
		else:
			jitter = int(jitter * 0.9 + jitter_sample * 0.1)

	_o4dc6462a = measured_rtt

	if rtt == 0:
		rtt = measured_rtt
	else:
		rtt = int(rtt * 0.8 + measured_rtt * 0.2)


func _oa50f2291(server_time: int, receive_time: int = -1) -> void :
	var local_receive_time: int = Time.get_ticks_msec() if receive_time < 0 else receive_time
	var one_way_latency: int = roundi(rtt * 0.5) if _oe5397216 else 0
	var offset_sample: int = local_receive_time - server_time - one_way_latency

	if Modules._oa0f5cfbb == -1 or (_oe5397216 and not server_time_rtt_calibrated):
		Modules._oa0f5cfbb = offset_sample
	else:
		Modules._oa0f5cfbb = int(
			Modules._oa0f5cfbb * (1.0 - _o7640cc23) + offset_sample * _o7640cc23
		)

	if _oe5397216:
		server_time_rtt_calibrated = true


func _o8b3f8ebb(server_time: int) -> float:
	if Modules._oa0f5cfbb == -1:
		return Time.get_ticks_msec() / 1000.0

	return (server_time + Modules._oa0f5cfbb) / 1000.0


func _o063d38e8() -> void :
	rtt = 0
	jitter = 0
	_o4dc6462a = -1
	_oe5397216 = false
	server_time_rtt_calibrated = false
	Modules._oa0f5cfbb = -1


func send(packet_id: int, opcode: int = -1, data: Dictionary = {}) -> void :
	last_send_time = Time.get_ticks_msec()


	var packet: OutgoingPacket = OutgoingPacket.new(packet_id, opcode)


	packet.write_data(data)

	var encrypted_data: PackedByteArray = packet_stream.packer.pack(packet.buffer)


	_o10ced7ef += encrypted_data.size()


	if packet_stream.peer.get_status() != StreamPeerTCP.STATUS_CONNECTED:
		if send_queue.size() < _o7d2b0051:
			send_queue.append(encrypted_data)
		return

	packet_stream.send_bytes(encrypted_data)










func _o93eeba0e(force: bool = false) -> void :
	if not force and Time.get_ticks_msec() - last_send_time < _o362df779:
		return

	send(Packets.Network, Opcodes.Network.Pong)


func close(with_signal: bool = true, reconnect: bool = false) -> void :

	should_reconnect = reconnect
	connecting = false

	if not _o202f864b():
		set_process(false)

		if with_signal:
			last_failure = "closed by the client with nothing connected"

			_on_connection_failed.emit(true)

		return



	packet_stream.clear()
	send_queue.clear()
	packet_stream.peer.disconnect_from_host()


func _oce3cda77(packet: IncomingPacket) -> void :

	if packet.id == Packets.Error:
		unhandled_reason = packet.read_string()
		return close()



	if _o6b61ae00(packet.id):
		unhandled_queue.insert(0, packet)
	else:
		unhandled_queue.append(packet)





func handle_data(raw_data: PackedByteArray, receive_time: int = -1) -> void :
	var data: PackedByteArray = packet_stream.packer.unpack(raw_data)


	if data.size() == 0:
		Log.error("Could not decrypt packet data.", "Network")
		return


	var packet: IncomingPacket = IncomingPacket.new(data)
	packet._o9046cb65 = receive_time if receive_time >= 0 else Time.get_ticks_msec()


	_on_data.emit(packet)


	_od4ca182d += raw_data.size() + PacketStream._oc615ce15


func _o202f864b() -> bool:
	var status: int = packet_stream.peer.get_status()

	return status == StreamPeerTCP.STATUS_CONNECTED or status == StreamPeerTCP.STATUS_CONNECTING





func _o3d42e547() -> bool:





	return packet_stream.poll() == StreamPeerTCP.STATUS_CONNECTED


func _o6b61ae00(packet_id: int) -> bool:
	return int(packet_id) == Packets.Ready or int(packet_id) == Packets.Welcome or \
	int(packet_id) == Packets.Connected or int(packet_id) == Packets.Handshake




func _o16088887(opcode: int, data: Dictionary = {}) -> void :
	send(Packets.Login, opcode, data)


func _o44bd2d95(access_token: String, refresh_token: String, user_id: String, expires_in: int = 0) -> void :
	game_access_token = access_token
	_o10649a12 = refresh_token
	_oe9066426 = user_id
	_o7958ea36 = Time.get_unix_time_from_system() + expires_in if expires_in > 0 else 0.0


	_o92680bb5(refresh_token)
	Modules.GameSettings.token_created_at = Time.get_unix_time_from_system()
	Storage.save(Modules.GameSettings, true)


func clear_game_tokens() -> void :
	game_access_token = ""
	_o10649a12 = ""
	_oe9066426 = ""
	_o7958ea36 = 0.0
	_o92680bb5("")
	Modules.GameSettings.token_created_at = 0
	Storage.save(Modules.GameSettings, true)


func _o2cf252db(host: String, port: int, character_username: String) -> void :
	socket_connect(host, port)



	username = character_username


func _o92680bb5(token: String) -> void :
	Modules.GameSettings.refresh_token = token
	Storage.save(Modules.GameSettings, true)


func _oa2152cd0() -> String:
	if "refresh_token" in Modules.GameSettings:
		return Modules.GameSettings.refresh_token

	return ""




func _od2c4a290() -> bool:
	if game_access_token.is_empty():
		return true

	if _o7958ea36 <= 0.0:
		return false

	return Time.get_unix_time_from_system() + _oa032b7e1 >= _o7958ea36



func _o5c16e70a() -> bool:
	if _oa2152cd0().is_empty():
		return false


	if "token_created_at" in Modules.GameSettings:
		var age: float = Time.get_unix_time_from_system() - Modules.GameSettings.token_created_at

		if age >= _o54f3f270:
			clear_game_tokens()
			return false

	return true




func _process(delta: float) -> void :
	var status: int = packet_stream.poll()

	if status != _of9bb5d39:
		var phase: String = "disconnected"

		if status == StreamPeerTCP.STATUS_CONNECTING:
			phase = "connecting"
		elif status == StreamPeerTCP.STATUS_CONNECTED:
			phase = "connected"
		elif status == StreamPeerTCP.STATUS_ERROR:
			phase = "error"

		CrashReporter._oee990043({"network_phase": phase})
		CrashReporter._od6174743("network", "state_changed", {"state": phase})

	timeout += delta


	_ofee8063c += delta
	_o2b560162 += delta


	if _ofee8063c >= 1:
		final_incoming_packets_per_second = _od4ca182d

		_ofee8063c = 0
		_od4ca182d = 0

	if _o2b560162 >= 1:
		final_outgoing_packets_per_second = _o10ced7ef

		_o2b560162 = 0
		_o10ced7ef = 0


	if status == StreamPeerTCP.STATUS_CONNECTING:

		if timeout >= _oda54fe56:
			last_failure = "no answer from %s:%d after %ds" % [_o825404d9, _oa47733f8, _oda54fe56]

			timeout = 0
			connecting = false
			packet_stream.peer.disconnect_from_host()
			set_process(false)
			_on_connection_failed.emit(false)


	elif status == StreamPeerTCP.STATUS_CONNECTED:


		while send_queue.size() > 0:
			packet_stream.peer.put_data(send_queue.pop_front())

		_o93eeba0e()

		packet_stream.receive()




		var receive_time: int = Time.get_ticks_msec()



		while packet_stream._o5c80b7e0():
			handle_data(packet_stream._o872fd4a7(), receive_time)

		packet_stream.compact()


	elif status == StreamPeerTCP.STATUS_NONE and _of9bb5d39 != StreamPeerTCP.STATUS_NONE or status == StreamPeerTCP.STATUS_ERROR:

		var cause: String = "socket error" if status == StreamPeerTCP.STATUS_ERROR else "closed by peer"

		last_failure = "%s on %s:%d" % [cause, _o825404d9, _oa47733f8]

		packet_stream.peer.disconnect_from_host()

		set_process(false)


		_on_connection_failed.emit( not should_reconnect)

		connecting = false

		Log.info("TCP Stream has been closed.", "Network")


	_of9bb5d39 = status
