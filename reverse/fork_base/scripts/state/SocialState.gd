class_name SocialState

extends GameState















var friends: Dictionary = {}


var incoming_requests: Dictionary = {}


var outgoing_requests: Dictionary = {}


var blocked: Dictionary = {}



var blocked_names: Dictionary = {}


var loaded: bool = false


var sweetheart: String = ""
















func apply(_0: Dictionary) -> void :
	match _0.opcode:
		Opcodes.Social.List:
			set_lists(_0.friends, _0.blocked)
		Opcodes.Social.Add:
			add_entry(_0)
		Opcodes.Social.Remove:
			remove_entry(_0)
		Opcodes.Social.Rename:
			rename_entry(_0)
		Opcodes.Social.Status:
			update_status(_0)
		Opcodes.Social.Requests:
			set_requests(_0.incoming, _0.outgoing)
		Opcodes.Social.Request:
			add_request(_0)
		Opcodes.Social.Resolve:
			remove_request(_0)
		Opcodes.Social.Sweetheart:
			sweetheart = _0.display_name
		_:
			return

	emit_changed()



func clear() -> void :
	friends.clear()
	incoming_requests.clear()
	outgoing_requests.clear()
	blocked.clear()
	blocked_names.clear()

	loaded = false
	sweetheart = ""

	emit_changed()


func set_lists(_1: Array, _2: Array) -> void :
	friends.clear()
	blocked.clear()

	loaded = true

	for _3 in _1:
		friends[key_of(_3)] = _3

	for _4 in _2:
		blocked[key_of(_4)] = _4

	_o4a2b29a1()


func set_requests(_5: Array, _6: Array) -> void :
	incoming_requests.clear()
	outgoing_requests.clear()

	for _7 in _5:
		incoming_requests[key_of(_7)] = _7

	for _8 in _6:
		outgoing_requests[key_of(_8)] = _8


func add_request(_9: Dictionary) -> void :
	requests_for(_9.get("direction", Modules.RequestDirection.Incoming))[key_of(_9)] = _9


func remove_request(_10: Dictionary) -> void :
	requests_for(_10.get("direction", Modules.RequestDirection.Incoming)).erase(key_of(_10))




func _o70318c93(_11: String) -> bool:
	return not sweetheart.is_empty() and sweetheart.to_lower() == _11.to_lower()


func requests_for(_12: int) -> Dictionary:
	return outgoing_requests if _12 == Modules.RequestDirection.Outgoing else incoming_requests



func pending_count() -> int:
	return incoming_requests.size()







func add_entry(_13: Dictionary) -> void :
	if _13.get("type", -1) == Modules.SocialType.Blocked:
		blocked[key_of(_13)] = _13
		_o4a2b29a1()
	else:
		friends[key_of(_13)] = _13

	incoming_requests.erase(key_of(_13))
	outgoing_requests.erase(key_of(_13))


func remove_entry(_14: Dictionary) -> void :
	if _14.get("type", -1) == Modules.SocialType.Blocked:
		blocked.erase(key_of(_14))
		_o4a2b29a1()
	else:
		friends.erase(key_of(_14))



func rename_entry(_15: Dictionary) -> void :
	if not "username" in _15 or not "display_name" in _15:
		return

	var _16: String = _15.username.to_lower()

	for _17 in [friends, blocked, incoming_requests, outgoing_requests]:
		if not _17.has(_16):
			continue

		var _18: Dictionary = _17[_16]

		if _18.get("display_name", "") != "":
			var _19: Array = _18.get("past_names", [])
			_19.insert(0, _18.display_name)
			_18.past_names = _19

		_18.display_name = _15.display_name

	_o4a2b29a1()


func update_status(_20: Dictionary) -> void :
	if not "username" in _20 or not "server_id" in _20:
		return

	var _21: String = _20.username.to_lower()

	if friends.has(_21):
		friends[_21].server_id = _20.server_id



func _o8c85bb01(_22: String) -> bool:
	return blocked.has(_22.to_lower())



func _o74c9f20e(_23: String) -> bool:
	return blocked_names.has(_23.to_lower())


func _o4a2b29a1() -> void :
	blocked_names.clear()

	for _24 in blocked.values():
		var _25: String = _24.get("display_name", "")

		if _25 != "":
			blocked_names[_25.to_lower()] = true


func key_of(_26: Dictionary) -> String:
	return _26.get("username", "").to_lower()
