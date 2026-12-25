class_name ChatHandler

extends RefCounted


















static func read(_0: IncomingPacket) -> Dictionary:

	var _1: Dictionary = {
		"chat_type": _0.read_byte(), 
		"source": _0.read_string(), 
		"username": _0.read_string()
	}


	if _1.chat_type == Modules.ChatType.PrivateMessage:
		_1["display_name"] = _0.read_string()

	_1["message"] = _0.read_string()
	_1["colour"] = _0.read_string()
	_1["name_icons"] = _0._o663fed79()

	return _1
