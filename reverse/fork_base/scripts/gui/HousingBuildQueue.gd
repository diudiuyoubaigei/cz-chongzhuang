class_name HousingBuildQueue

extends RefCounted
















var pending: Array[Dictionary] = []


var pending_since: int = -1



var _o87083930: Array[Dictionary] = []



var gesture: int = 0


var purpose: String = _od10a8f1f



var tokens: float = _o2010f99d


var tokens_at: int = 0



var _o879570a2: Dictionary = {}


var _o782fb1a8: Dictionary = {}






const _o5c64e0c8: int = 256



const _o2010f99d: float = 512.0
const _od34221aa: float = 256.0


const _ob8934380: int = 80



const _o54c7ccc7: int = 10000


const _od10a8f1f: String = "build"


const _o1668981b: String = "undo"


const _o03f386bd: String = "redo"


const PURPOSE_PASTE: String = "paste"











static func _o07d07e29(_0: String, _1: Vector2i, _2: int, _3: bool) -> Dictionary:
	return {"op": Enums.HousingBatchOp.Add, "key": _0, "x": _1.x, "y": _1.y, "layer": _2, "flipped": _3}




static func _oe52c5498(_4: Dictionary) -> Dictionary:
	return {"op": Enums.HousingBatchOp.Remove, "id": int(_4.id), "piece": _4}






static func _o100f51e8(_5: Dictionary, _6: String, _7: bool) -> Dictionary:
	return {"op": Enums.HousingBatchOp.Replace, "id": int(_5.id), "key": _6, "flipped": _7, "piece": _5}








static func _o2cf3b553(_8: Dictionary, _9: Vector2i, _10: int, _11: bool) -> Dictionary:
	return {"op": Enums.HousingBatchOp.Move, "id": int(_8.id), "key": str(_8.key), "x": _9.x, "y": _9.y, "layer": _10, "flipped": _11, "piece": _8}





static func encode(_12: Array) -> PackedByteArray:

	var _13: OutgoingPacket = OutgoingPacket.new(0)

	_13.write_short(_12.size())

	for _14 in _12:
		_13.write_byte(int(_14.op))

		match int(_14.op):
			Enums.HousingBatchOp.Add:
				_13.write_string(str(_14.key))
				_13.write_short(int(_14.x))
				_13.write_short(int(_14.y))
				_13.write_byte(int(_14.layer))
				_13.write_boolean(bool(_14.flipped))

			Enums.HousingBatchOp.Remove:
				_13.write_int(int(_14.id))

			Enums.HousingBatchOp.Replace:
				_13.write_int(int(_14.id))
				_13.write_string(str(_14.key))
				_13.write_boolean(bool(_14.flipped))

			Enums.HousingBatchOp.Move:
				_13.write_int(int(_14.id))
				_13.write_short(int(_14.x))
				_13.write_short(int(_14.y))
				_13.write_byte(int(_14.layer))
				_13.write_boolean(bool(_14.flipped))

	return _13.buffer.slice(1)




func begin_gesture(_15: String = _od10a8f1f) -> void :
	gesture += 1
	purpose = _15





func queue(_16: Dictionary, _17: int) -> void :
	if pending.is_empty():
		pending_since = _17

	pending.append(_16)
	count_waiting(_16, 1)





func count_waiting(_18: Dictionary, _19: int) -> void :
	var _20: Dictionary = _o879570a2 if int(_18.op) == Enums.HousingBatchOp.Add else _o782fb1a8
	var _21: Variant = Vector3i(int(_18.x), int(_18.y), int(_18.layer)) if int(_18.op) == Enums.HousingBatchOp.Add else int(_18.id)
	var _22: int = int(_20.get(_21, 0)) + _19

	if _22 > 0:
		_20[_21] = _22
	else:
		_20.erase(_21)




func _o0f9dfcce(_23: int) -> bool:
	return not pending.is_empty() and _23 - pending_since >= _ob8934380







func flush(_24: int) -> Array[Dictionary]:
	var _25: Array[Dictionary] = []

	_o6a925125(_24)

	while not pending.is_empty() and tokens >= mini(pending.size(), _o5c64e0c8):
		var _26: Dictionary = {
			"ops": pending.slice(0, _o5c64e0c8), 
			"purpose": purpose, 
			"gesture": gesture, 
			"sent_at": _24
		}

		pending = pending.slice(_o5c64e0c8)
		tokens -= _26.ops.size()

		_25.append(_26)
		_o87083930.append(_26)

	if pending.is_empty():
		pending_since = -1

	return _25




func _o6a925125(_27: int) -> void :
	tokens = minf(_o2010f99d, tokens + (_27 - tokens_at) / 1000.0 * _od34221aa)
	tokens_at = _27






func _o82d334e6(_28: int) -> void :
	if tokens < _o2010f99d:
		tokens_at = maxi(tokens_at, _28)





func _o5ed7b7e9(_29: int) -> void :
	begin_gesture(PURPOSE_PASTE)

	_o87083930.append({"ops": [], "purpose": PURPOSE_PASTE, "gesture": gesture, "sent_at": _29})



func _o913482e3() -> bool:
	for _30 in _o87083930:
		if _30.purpose == PURPOSE_PASTE:
			return true

	return false






func _o7b5950d6(_31: Vector2i, _32: int) -> bool:
	return _o879570a2.has(Vector3i(_31.x, _31.y, _32))




func _o6709a281(_33: int) -> bool:
	return _o782fb1a8.has(_33)


func _o8095d2e1() -> Array[Dictionary]:
	var _34: Array[Dictionary] = []

	for _35 in _o87083930:
		_34.append_array(_35.ops)

	_34.append_array(pending)

	return _34






func settle(_36: Dictionary) -> Dictionary:
	if _o87083930.is_empty():
		return {}

	var _37: Dictionary = _o87083930.pop_front()
	var _38: Dictionary = {}

	for _39 in _37.ops:
		count_waiting(_39, -1)

	_o82d334e6(Time.get_ticks_msec())
	var _40: Dictionary = {}
	var _41: Dictionary = {}

	for _42 in _36.get("placed", []):
		_38[int(_42.index)] = int(_42.id)

	for _43 in _36.get("refused", []):
		_40[int(_43.index)] = str(_43.reason)

	for _44 in _36.get("added", []):
		_41[int(_44.id)] = _44

	var _45: String = str(_36.get("refusal", ""))
	var _46: Array[Dictionary] = []
	var _47: Array[Dictionary] = []

	if _37.purpose == PURPOSE_PASTE:
		return _o4f903175(_37, _38, _41, _40, _45)

	for _48 in _37.ops.size():
		var _49: Dictionary = _37.ops[_48]

		if not _45.is_empty() or _40.has(_48):
			_47.append({"op": _49, "reason": _45 if not _45.is_empty() else _40[_48]})
			continue

		_46.append(_occeb40a8(_49, _38.get(_48, -1), _41))

	return {"batch": _37, "changes": _46, "refused": _47}










func _o4f903175(_50: Dictionary, _51: Dictionary, _52: Dictionary, _53: Dictionary, _54: String) -> Dictionary:
	var _55: Array[Dictionary] = []
	var _56: Array[Dictionary] = []

	for _57 in _51:
		if _52.has(_51[_57]):
			_55.append({"before": null, "after": _52[_51[_57]]})

	if not _54.is_empty():
		_56.append({"op": {}, "reason": _54, "whole": true})

	for _58 in _53:
		_56.append({"op": {}, "reason": _53[_58]})

	return {"batch": _50, "changes": _55, "refused": _56}






func _occeb40a8(_59: Dictionary, _60: int, _61: Dictionary) -> Dictionary:
	var _62: Variant = _59.get("piece", null)
	var _63: Variant = null

	match int(_59.op):
		Enums.HousingBatchOp.Add:
			_63 = _61.get(_60, {"id": _60, "key": _59.key, "x": _59.x, "y": _59.y, "layer": _59.layer, "flipped": _59.flipped, "placed_by": Modules.USERNAME})

		Enums.HousingBatchOp.Replace:
			_63 = _61.get(_60, {"id": _60, "key": _59.key, "x": _62.x, "y": _62.y, "layer": _62.layer, "flipped": _59.flipped, "placed_by": Modules.USERNAME})

		Enums.HousingBatchOp.Move:
			_63 = _61.get(_60, {"id": int(_62.id), "key": _62.key, "x": _59.x, "y": _59.y, "layer": _59.layer, "flipped": _59.flipped, "placed_by": _62.get("placed_by", "")})

	return {"before": _62, "after": _63}








func _o34d3d399(_64: int) -> Array[Dictionary]:
	if _o87083930.is_empty():
		return []

	if _64 - int(_o87083930[0].sent_at) < _o54c7ccc7:
		return []

	var _65: Array[Dictionary] = _o87083930.duplicate()

	_o87083930.clear()

	for _66 in _65:
		for _67 in _66.ops:
			count_waiting(_67, -1)

	return _65


func clear() -> void :
	pending.clear()
	_o87083930.clear()
	_o879570a2.clear()
	_o782fb1a8.clear()
	pending_since = -1
	purpose = _od10a8f1f
