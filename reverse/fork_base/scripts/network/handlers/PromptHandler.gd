class_name PromptHandler

extends RefCounted












static func read(_0: IncomingPacket) -> Dictionary:
	var _1: Dictionary = {
		"type": _0.read_byte(), 
		"key": _0.read_string(), 
		"text": _0.read_string(), 
		"accept_text": _0.read_string(), 
		"decline_text": _0.read_string(), 
		"hide_accept": _0.read_boolean(), 
		"hide_decline": _0.read_boolean()
	}


	var _2: int = _0.read_byte()
	var _3: Array = []

	for _4 in range(_2):
		_3.append({"label": _0.read_string()})

	_1["options"] = _3

	return _1
