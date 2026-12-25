class_name BugReportIntake

extends RefCounted














static var version_regex: RegEx = null






enum State{OPEN, PAUSED, UPDATE_REQUIRED}


const _obb088e2f: String = "^v?(\\d+)\\.(\\d+)\\.(\\d+)([a-z]?)(?:-(\\d+))?$"







static func _o65c32ffe(_0: String) -> Array[int]:
	if version_regex == null:
		version_regex = RegEx.create_from_string(_obb088e2f)

	var _1: Array[int] = []
	var _2: RegExMatch = version_regex.search(_0)


	if _2 == null or _2.get_string().length() != _0.length():
		return _1

	var _3: String = _2.get_string(4)
	var _4: String = _2.get_string(5)

	_1.append(_2.get_string(1).to_int())
	_1.append(_2.get_string(2).to_int())
	_1.append(_2.get_string(3).to_int())
	_1.append(1 if _3.is_empty() else _3.unicode_at(0) - "a".unicode_at(0) + 2)
	_1.append(0 if _4.is_empty() else _4.to_int())

	return _1



static func _oc8c939db(_5: String, _6: String) -> int:
	var _7: Array[int] = _o65c32ffe(_5)
	var _8: Array[int] = _o65c32ffe(_6)

	if _7.is_empty() or _8.is_empty():
		return int( not _7.is_empty()) - int( not _8.is_empty())

	for _9 in range(_7.size()):
		if _7[_9] != _8[_9]:
			return -1 if _7[_9] < _8[_9] else 1

	return 0



static func _o02b8bf17(_10: String, _11: String) -> bool:
	if _o65c32ffe(_11).is_empty():
		return false

	return _oc8c939db(_10, _11) < 0



static func _ob15cb815(_12: Dictionary, _13: String, _14: String) -> State:
	if _12.get("paused", false):
		return State.PAUSED

	var _15: Dictionary = _12.get("platforms", {}).get(_14, {})

	if _15.get("paused", false):
		return State.PAUSED

	for _16: Dictionary in _12.get("blocks", []):
		var _17: String = _16.get("platform", "")

		if _16.get("version", "") == _13 and (_17.is_empty() or _17 == _14):
			return State.PAUSED

	var _18: String = _15.get("min_version", "")

	if not _18.is_empty() and _o02b8bf17(_13, _18):
		return State.UPDATE_REQUIRED

	return State.OPEN


static func _o888ad6fd(_19: Dictionary) -> State:
	return _ob15cb815(_19, _o6b00c587(), OS.get_name())


static func _o6b00c587() -> String:
	return Modules.Network.GAME_VERSION + Modules.Network.MINOR_VERSION
