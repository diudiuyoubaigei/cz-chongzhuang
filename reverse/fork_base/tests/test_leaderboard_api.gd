extends GutTest
















var saved_endpoint: String = ""


var server: TCPServer


var server_thread: Thread = null






const _o1611b829: float = 5.0


const _o9540bc92: int = 5000



const _o8365945e: int = 200


const _o55ea7380: int = 2


const _oc7ceb2d1: int = 1500


const _o73f4fd01: int = 1000


const _o2c4064e7: int = 300


const _o0b4b7145: int = 250








func _o7594f807() -> void :
	saved_endpoint = Modules.Network.SERVER_API_ENDPOINT
	server = TCPServer.new()

	assert_eq(server.listen(0, "127.0.0.1"), OK, "the stand-in listens")

	Modules.Network.SERVER_API_ENDPOINT = "http://127.0.0.1:%d" % server.get_local_port()


func _o8d502f94() -> void :
	if server_thread != null and server_thread.is_started():
		server_thread.wait_to_finish()

	server_thread = null
	server.stop()
	Modules.Network.SERVER_API_ENDPOINT = saved_endpoint








func _o27a21883(_0: bool, _1: Array) -> LeaderboardApi:
	var _2: LeaderboardApi = LeaderboardApi.new(_0)

	_2.succeeded.connect( func(_4: String, _5: Dictionary) -> void :
		_1.append({"kind": _4, "ok": true, "info": _5, "main_thread": is_main_thread()}))

	_2.failed.connect( func(_7: String) -> void :
		_1.append({"kind": _7, "ok": false, "info": {}, "main_thread": is_main_thread()}))

	return _2




func is_main_thread() -> bool:
	return OS.get_thread_caller_id() == OS.get_main_thread_id()




func _oafa137bd(_8: int) -> void :
	server_thread = Thread.new()
	server_thread.start(_o0d74f069.bind(server, _8))







func _o0d74f069(_9: TCPServer, _10: int) -> Dictionary:
	var _11: Array[StreamPeerTCP] = []
	var _12: Dictionary = {}
	var _13: int = 0
	var _14: int = Time.get_ticks_msec() + _o9540bc92
	var _15: int = -1

	while Time.get_ticks_msec() < _14:

		if _15 > 0 and Time.get_ticks_msec() > _15:
			break

		if _9.is_connection_available():
			_11.append(_9.take_connection())

		for _16 in _11:
			_16.poll()


			if _16.get_status() != StreamPeerTCP.STATUS_CONNECTED:
				continue

			var _17: int = _16.get_available_bytes()


			if _17 <= 0:
				continue

			var _18: Array = _16.get_data(_17)
			var _19: String = String(_12.get(_16, "")) + (_18[1] as PackedByteArray).get_string_from_utf8()


			while "\r\n\r\n" in _19:
				var _20: String = _19.substr(0, _19.find("\r\n\r\n"))
				var _21: PackedByteArray = JSON.stringify({"response": "OK", "path": _20.get_slice(" ", 1)}).to_utf8_buffer()
				var _22: String = "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: %d\r\n\r\n"

				_19 = _19.substr(_19.find("\r\n\r\n") + 4)
				_16.put_data((_22 % _21.size()).to_utf8_buffer() + _21)
				_13 += 1

			_12[_16] = _19


		if _13 >= _10 and _15 < 0:
			_15 = Time.get_ticks_msec() + _o8365945e

		OS.delay_msec(_o55ea7380)

	return {"connections": _11.size(), "served": _13}





func _oe99b9a6a(_23: Array, _24: int) -> void :
	await wait_until( func() -> bool: return _23.size() >= _24, _o1611b829)





func get_kinds(_27: Array) -> Array:
	return _27.map( func(_28: Dictionary) -> String: return _28.kind)




func _o49dddeeb() -> void :
	var _29: Array = []
	var _30: LeaderboardApi = _o27a21883(true, _29)

	_oafa137bd(3)

	_30.request("/top?type=a&page=0", "a")
	_30.request("/top?type=b&page=0", "b")
	_30.request("/top?type=c&page=0", "c")

	await _oe99b9a6a(_29, 3)

	var _31: Dictionary = server_thread.wait_to_finish()

	assert_eq(get_kinds(_29), ["a", "b", "c"], "in the order they were made")
	assert_eq(_29.filter( func(_32: Dictionary) -> bool: return _32.ok).size(), 3, "every one usable")
	assert_eq(_29.filter( func(_33: Dictionary) -> bool: return _33.main_thread).size(), 3, 
		"every signal on the main thread")
	assert_eq(String(_29[1].info.get("path", "")), "/leaderboards/top?type=b&page=0", "each reply its own")
	assert_not_null(_30.worker, "driven on a worker thread")
	assert_eq(int(_31.connections), 1, "one connection, kept alive between calls")



func _o9e16a753() -> void :
	var _34: Array = []
	var _35: LeaderboardApi = _o27a21883(true, _34)

	_35.timeout_ms = _o73f4fd01

	_oafa137bd(1)
	_35.request("/top?type=a&page=0", "a")


	OS.delay_msec(_oc7ceb2d1)

	await wait_process_frames(2)

	assert_eq(_34.size(), 1, "settled during the stall")
	assert_true(_34.size() == 1 and _34[0].ok, "with a usable reply, not a timeout")




func _ocfc76c17() -> void :
	var _36: Array = []
	var _37: LeaderboardApi = _o27a21883(true, _36)
	var _38: int = Time.get_ticks_msec()

	_37.timeout_ms = _o2c4064e7


	_37.request("/top?type=a&page=0", "hung")
	_37.request("/top?type=b&page=0", "next")

	await _oe99b9a6a(_36, 2)

	assert_eq(get_kinds(_36), ["hung", "next"], "both settle, in order")
	assert_eq(_36.filter( func(_39: Dictionary) -> bool: return not _39.ok).size(), 2, "both failed")
	assert_gte(Time.get_ticks_msec() - _38, _o2c4064e7 * 2, "each after its own timeout")





func _o937bc15f() -> void :
	var _40: Array = []
	var _41: LeaderboardApi = _o27a21883(true, _40)

	_41.timeout_ms = _o2c4064e7 * 10


	_41.request("/top?type=a&page=0", "hung")

	await wait_process_frames(3)

	var _42: Thread = _41.worker
	var _43: WeakRef = weakref(_41)
	var _44: int = Time.get_ticks_msec()

	assert_true(_42 != null and _42.is_alive(), "the worker is running")

	_41 = null

	var _45: int = Time.get_ticks_msec() - _44

	assert_null(_43.get_ref(), "the worker held no reference to the client")
	assert_false(_42.is_started(), "the worker was joined")
	assert_lt(_45, _o0b4b7145, "without blocking the main thread")

	await wait_process_frames(3)

	assert_eq(_40.size(), 0, "nothing reported after the client went")


func _occ62e33e() -> void :
	var _46: LeaderboardApi = LeaderboardApi.new()
	var _47: WeakRef = weakref(_46)

	assert_null(_46.worker, "no thread before the first call")

	_46 = null

	assert_null(_47.get_ref(), "freed")




func _o9323e142() -> void :
	var _48: Array = []
	var _49: LeaderboardApi = _o27a21883(false, _48)

	_oafa137bd(2)

	_49.request("/top?type=a&page=0", "a")
	_49.request("/top?type=b&page=0", "b")

	await _oe99b9a6a(_48, 2)

	assert_eq(get_kinds(_48), ["a", "b"], "in the order they were made")
	assert_eq(_48.filter( func(_50: Dictionary) -> bool: return _50.ok).size(), 2, "every one usable")
	assert_null(_49.worker, "no thread was started")
