class_name LeaderboardApi

extends RefCounted






























var runner: CallRunner


var worker: Thread = null


var threaded: bool = false


var timeout_ms: int = _o91652a54






const _oe22f46a0: String = "/leaderboards"


const _obd04781c: String = "skill_"


const _o95b2c777: String = "mob_kills_"


const _o91652a54: int = 10000


const _ode5cac32: int = 2


const _o6a71313c: Array[int] = [HTTPClient.STATUS_RESOLVING, HTTPClient.STATUS_CONNECTING, 
	HTTPClient.STATUS_REQUESTING]









signal succeeded(kind: String, info: Dictionary)




signal failed(kind: String)









func _init(_0: bool = true) -> void :
	threaded = _0 and OS.has_feature("threads")
	runner = CallRunner.new(_oa277f45b)














static func _off6f7cb9(_1: String, _2: String, _3: int, _4: String = "") -> String:
	var _5: String = "" if _2.is_empty() else "&accountType=" + _2
	var _6: String = "" if _4.is_empty() else "&season=" + _4

	return "/top?type=%s%s%s&page=%d" % [_1, _5, _6, _3]






static func _of3c40ac4(_7: String) -> String:
	var _8: String = ""

	for _9 in range(_7.length()):
		var _10: String = _7[_9]

		if _9 > 0 and _10 == _10.to_upper():
			_8 += "_"

		_8 += _10.to_lower()

	return _8






static func _oebbdabc7(_11: String) -> int:
	if _11.is_empty():
		return Modules.AccountType.Normal

	for _12 in Modules.AccountType.keys():
		if _of3c40ac4(_12) == _11:
			return Modules.AccountType[_12]

	return Modules.AccountType.Normal








static func _ocdb54b5e(_13: String, _14: int) -> bool:

	if not Utils._o90c9778b(_14):
		return false


	if _13.begins_with(_o95b2c777):
		return true


	if not _13.begins_with(_obd04781c):
		return false

	var _15: String = _13.trim_prefix(_obd04781c).to_pascal_case()

	return _15 in Modules.Skills and Utils._o86271237(Modules.Skills[_15])






static func _o6805381b(_16: String, _17: String) -> String:
	match _16:
		"skills":

			return "total_experience" if _17 == "overall" else _obd04781c + _17

		"mobs":
			return _o95b2c777 + _17

	return _17









static func _o0e8337a6(_18: String, _19: String = "") -> String:
	var _20: String = "" if _19.is_empty() else "&season=" + _19

	return "/ranking?displayName=" + _18.strip_edges().uri_encode() + _20






static func _of6b6a565(_21: String, _22: int) -> String:
	return "/guild/top?type=%s&page=%d" % [_21, _22]





static func _o9ef6785a(_23: String) -> String:
	return "/guild/ranking?name=" + _23.strip_edges().uri_encode()













static func _oab7d39b5(_24: Dictionary, _25: int, 
		_26: String = Modules.DISPLAY_NAME) -> Dictionary:
	var _27: Array = _24.get("list", [])
	var _28: int = int(_24.get("startIndex", _25))
	var _29: Array = []

	for _30 in range(_27.size()):
		var _31: Dictionary = _27[_30]
		var _32: String = _31.get("displayName", _31.get("name", ""))



		var _33: bool = bool(_31.get("dead", "(DEAD)" in _32))
		var _34: String = _odd37c1dd(_32) if _33 else _32.strip_edges()
		var _35: int = int(_31.get("level", 0))

		var _36: Dictionary = {
			"key": str(_28 + _30 + 1), 
			"rank": _28 + _30 + 1, 
			"name": _34, 
			"display": _32, 
			"value": int(_31.get("value", 0)), 
			"own": _34 != "" and _34 == _26, 
			"memorial": _33, 
			"account_type": String(_31.get("accountType", ""))
		}



		if _35 > 0:
			var _37: String = Utils._obad342f3(_36.value)
			_36["value_text"] = TranslationServer.translate("LB_GUILD_LEVEL_VALUE") % [_35, _37]

		_29.append(_36)

	return {"start": _28, "items": _29}







static func _odd37c1dd(_38: String) -> String:
	var _39: int = _38.rfind(" (")


	if _39 < 0:
		return _38.replace(" (DEAD)", "").strip_edges()

	return _38.substr(0, _39).strip_edges()






static func _odddc4669(_40: Dictionary) -> Dictionary:
	var _41: Dictionary = {}
	var _42: int = _oebbdabc7(String(_40.get("accountType", "")))

	for _43 in ["skills", "mobs", "misc"]:
		var _44: Dictionary = _40.get(_43, {})

		for _45 in _44:
			var _46: String = _o6805381b(_43, _45)


			if _ocdb54b5e(_46, _42):
				continue

			_41[_46] = _44[_45].get("rank", -1)

	return _41





static func parse_endpoint(_47: String) -> Dictionary:
	var _48: bool = _47.begins_with("https://")
	var _49: String = _47.trim_prefix("https://").trim_prefix("http://")
	var _50: int = _49.find("/")
	var _51: String = _49 if _50 < 0 else _49.substr(0, _50)
	var _52: int = _51.rfind(":")

	return {
		"host": _51 if _52 < 0 else _51.substr(0, _52), 
		"port": (443 if _48 else 80) if _52 < 0 else int(_51.substr(_52 + 1)), 
		"tls": _48, 
		"base": "" if _50 < 0 else _49.substr(_50).trim_suffix("/")
	}





static func decode(_53: PackedByteArray) -> Dictionary:
	var _54: JSON = JSON.new()

	if _54.parse(_53.get_string_from_utf8()) != OK or typeof(_54.data) != TYPE_DICTIONARY:
		return {}

	var _55: Dictionary = _54.data

	return {} if _55.get("response", "") != "OK" else _55






func request(_56: String, _57: String) -> void :

	runner.push({
		"path": _56, 
		"kind": _57, 
		"target": parse_endpoint(Modules.Network.SERVER_API_ENDPOINT), 
		"timeout": timeout_ms
	})


	if _of114ce81():
		runner.wake()
		return

	_o4a24df70()




func _of114ce81() -> bool:

	if worker != null:
		return true


	if not threaded:
		return false

	worker = Thread.new()


	if worker.start(runner.run) != OK:
		worker = null
		threaded = false
		return false

	return true



func _o4a24df70() -> void :
	while runner._o49f7ddfd():
		var _58: Dictionary = runner.take()


		if _58.is_empty():
			break

		runner.begin(_58)


		if not runner._o49f7ddfd():
			runner.step()

	_o79e5fc6e( not runner._o49f7ddfd())





func _o79e5fc6e(_59: bool) -> void :
	var _60: SceneTree = Engine.get_main_loop() as SceneTree

	if _60 == null or _60.process_frame.is_connected(_o1592386e) == _59:
		return

	if _59:
		_60.process_frame.connect(_o1592386e)
	else:
		_60.process_frame.disconnect(_o1592386e)



func _o1592386e() -> void :
	runner.step()
	_o4a24df70()







func _oa277f45b(_61: String, _62: Dictionary, _63: String) -> void :

	if not _63.is_empty():
		Log.warning(_63, "Leaderboards")


	if _62.is_empty():
		failed.emit(_61)
	else:
		succeeded.emit(_61, _62)





func _notification(_64: int) -> void :

	if _64 != NOTIFICATION_PREDELETE:
		return

	runner.stop()


	if worker != null:
		worker.wait_to_finish()

	runner.client.close()








class CallRunner extends RefCounted:

	var client: HTTPClient = HTTPClient.new()


	var queue: Array = []




	var active: Dictionary = {}


	var stopping: bool = false


	var mutex: Mutex = Mutex.new()


	var semaphore: Semaphore = Semaphore.new()


	var _oae802296: TLSOptions = TLSOptions.client()


	var report: Callable




	func _init(_65: Callable) -> void :
		report = _65




	func push(_66: Dictionary) -> void :
		mutex.lock()
		queue.append(_66)
		mutex.unlock()




	func take() -> Dictionary:
		var _67: Dictionary = {}

		mutex.lock()


		if not queue.is_empty():
			_67 = queue.pop_front()

		mutex.unlock()

		return _67


	func wake() -> void :
		semaphore.post()


	func stop() -> void :
		mutex.lock()
		stopping = true
		mutex.unlock()

		semaphore.post()




	func _o7fe0309b() -> bool:
		mutex.lock()

		var _68: bool = stopping

		mutex.unlock()

		return _68




	func _o49f7ddfd() -> bool:
		return active.is_empty()



	func run() -> void :
		while true:
			semaphore.wait()


			if _o7fe0309b():
				return

			var _69: Dictionary = take()


			if _69.is_empty():
				continue

			begin(_69)


			while not active.is_empty() and not _o7fe0309b():
				step()


				if not active.is_empty():
					OS.delay_msec(LeaderboardApi._ode5cac32)




	func begin(_70: Dictionary) -> void :

		client.poll()

		active = {
			"path": _70.path, 
			"kind": _70.kind, 
			"target": _70.target, 
			"timeout": _70.timeout, 
			"started": Time.get_ticks_msec(), 
			"fresh": client.get_status() != HTTPClient.STATUS_CONNECTED, 
			"retried": false, 
			"sent": false, 
			"answered": false, 
			"body": PackedByteArray()
		}

		if active.fresh and not open():
			finish({})




	func open() -> bool:
		var _71: Dictionary = active.target

		client.close()

		return client.connect_to_host(_71.host, _71.port, _oae802296 if _71.tls else null) == OK



	func step() -> void :

		if active.is_empty():
			return


		if Time.get_ticks_msec() - int(active.started) > int(active.timeout):
			var _72: String = "Leaderboard call %s timed out." % active.path

			client.close()
			finish({}, _72)
			return

		client.poll()

		var _73: int = client.get_status()

		if _73 in LeaderboardApi._o6a71313c:
			return

		if _73 == HTTPClient.STATUS_BODY:
			read_body()

			_73 = client.get_status()


			if _73 == HTTPClient.STATUS_BODY:
				return

		if not active.sent:
			if _73 == HTTPClient.STATUS_CONNECTED:
				send()
			else:
				handle_lost()

			return


		if _73 == HTTPClient.STATUS_CONNECTED or (_73 == HTTPClient.STATUS_DISCONNECTED and active.answered):
			finish(LeaderboardApi.decode(active.body))
			return

		handle_lost()


	func send() -> void :
		active.sent = true

		var _74: String = active.target.base + LeaderboardApi._oe22f46a0 + active.path


		if client.request(HTTPClient.METHOD_GET, _74, []) != OK:
			handle_lost()


	func read_body() -> void :
		active.answered = true

		while client.get_status() == HTTPClient.STATUS_BODY:
			var _75: PackedByteArray = client.read_response_body_chunk()

			if _75.is_empty():
				return

			active.body.append_array(_75)




	func handle_lost() -> void :
		if active.fresh or active.retried or active.answered:
			client.close()
			finish({})
			return

		active.retried = true
		active.fresh = true
		active.sent = false
		active.body = PackedByteArray()

		if not open():
			finish({})





	func finish(_76: Dictionary, _77: String = "") -> void :
		var _78: String = active.get("kind", "")

		active = {}

		report.call_deferred(_78, _76, _77)
