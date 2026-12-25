class_name SkillTrackerState

extends GameState
































var pins: Array[int] = []












var _o597bf68b: Dictionary = {}



var session_active_seconds: float = 0.0


var _o4469b5f8: int = 0







const _od628ae65: int = 3



const _oaafbec49: int = 60000



const _o5c8ea681: int = 0


const _obcf555f0: float = -1.0







signal pins_changed











func apply(_0: Dictionary) -> void :
	var _1: int = Time.get_ticks_msec()
	var _2: bool = false

	match _0.opcode:
		Opcodes.Skill.Batch:
			for _3 in _0.skills:
				_2 = _o22321500(_3, _1) or _2
		Opcodes.Skill.Update:
			_2 = _o22321500(_0, _1)
		_:
			return


	if _2:
		emit_changed()






func _o22321500(_4: Dictionary, _5: int) -> bool:
	var _6: int = int(_4.get("type", -1))

	if not _o597bf68b.has(_6):
		return false

	var _7: Dictionary = _o597bf68b[_6]
	var _8: int = int(_4.get("experience", 0))



	var _9: bool = _7.observed and _8 > _7.experience

	if _9:
		bill_gain(_7, _8, _5)
		_o89c7d9b2(_5)



	if _8 < _7.baseline_experience:
		_7.baseline_experience = _8
		_7.baseline_level = int(_4.get("level", _o5c8ea681))

	_7.experience = _8
	_7.level = int(_4.get("level", _o5c8ea681))
	_7.next_experience = int(_4.get("next_experience", 0))
	_7.percentage = float(_4.get("percentage", 0.0))
	_7.observed = true



	if _7.baseline_level == _o5c8ea681:
		_7.baseline_level = _7.level

	return true









func bill_gain(_10: Dictionary, _11: int, _12: int) -> void :
	var _13: int = _12 - _10.last_gain_ms



	if _10.last_gain_ms > 0 and _13 <= _oaafbec49:
		_10.active_seconds += _13 / 1000.0
		_10.measured_experience += _11 - _10.experience

	_10.last_gain_ms = _12




func _o89c7d9b2(_14: int) -> void :
	var _15: int = _14 - _o4469b5f8

	if _o4469b5f8 > 0 and _15 <= _oaafbec49:
		session_active_seconds += _15 / 1000.0

	_o4469b5f8 = _14


func _of8f2dc99(_16: int) -> bool:
	return pins.has(_16)


func is_full() -> bool:
	return pins.size() >= _od628ae65






func pin(_17: int, _18: Dictionary) -> bool:
	if _of8f2dc99(_17) or is_full():
		return false

	pins.append(_17)
	_o597bf68b[_17] = _o423d5eb1(_17, _18, int(_18.get("experience", 0)))

	pins_changed.emit()

	return true








func _o46838860(_19: int, _20: int, _21: Dictionary) -> bool:
	if _of8f2dc99(_19) or is_full():
		return false

	pins.append(_19)
	_o597bf68b[_19] = _o423d5eb1(_19, _21, _20)

	return true






func _o57c8b62b(_22: Array, _23: Dictionary) -> void :
	pins.clear()
	_o597bf68b.clear()

	for _24 in _22:
		var _25: int = int(_24.get("type", -1))

		_o46838860(_25, int(_24.get("experience", 0)), _23.get(_25, {}))

	pins_changed.emit()





func _o83f05314(_26: int) -> bool:
	if not _of8f2dc99(_26):
		return false

	pins.erase(_26)
	_o597bf68b.erase(_26)

	pins_changed.emit()

	return true






func reset(_27: int) -> bool:
	if not _o75de1306(_27):
		return false

	emit_changed()

	return true




func _od2ff3339() -> bool:
	var _28: bool = false

	for _29 in pins:
		_28 = _o75de1306(_29) or _28

	session_active_seconds = 0.0
	_o4469b5f8 = 0

	emit_changed()

	return _28






func _o75de1306(_30: int) -> bool:
	if not _o597bf68b.has(_30):
		return false

	var _31: Dictionary = _o597bf68b[_30]



	if not _31.observed:
		return false

	_31.baseline_experience = _31.experience
	_31.baseline_level = _31.level
	_31.active_seconds = 0.0
	_31.measured_experience = 0
	_31.last_gain_ms = 0

	return true







func _o423d5eb1(_32: int, _33: Dictionary, _34: int) -> Dictionary:
	var _35: bool = not _33.is_empty()

	return {
		"type": _32, 
		"baseline_experience": _34, 
		"baseline_level": int(_33.get("level", _o5c8ea681)), 
		"experience": int(_33.get("experience", _34)), 
		"level": int(_33.get("level", _o5c8ea681)), 
		"next_experience": int(_33.get("next_experience", 0)), 
		"percentage": float(_33.get("percentage", 0.0)), 
		"observed": _35, 
		"active_seconds": 0.0, 
		"measured_experience": 0, 
		"last_gain_ms": 0
	}


func get_session(_36: int) -> Dictionary:
	return _o597bf68b.get(_36, {})




func _o42df0591() -> Array:
	var _37: Array = []

	for _38 in pins:
		_37.append({
			"type": _38, 
			"experience": int(_o597bf68b[_38].baseline_experience)
		})

	return _37





func _o437c3c9a(_39: int) -> int:
	var _40: Dictionary = get_session(_39)

	if _40.is_empty():
		return 0

	return maxi(_40.experience - _40.baseline_experience, 0)





func _o38b710d1(_41: int) -> int:
	var _42: Dictionary = get_session(_41)

	if _42.is_empty() or _42.baseline_level == _o5c8ea681:
		return 0

	return maxi(_42.level - _42.baseline_level, 0)


func _o753075ba(_43: int) -> int:
	var _44: Dictionary = get_session(_43)

	if _44.is_empty():
		return 0

	return maxi(_44.next_experience - _44.experience, 0)




func _o0c4c12e2(_45: int, _46: int = -1) -> float:
	var _47: Dictionary = get_session(_45)

	if _47.is_empty():
		return 0.0

	var _48: float = _47.active_seconds + _of71745f0(_47, _46)

	if _48 <= 0.0:
		return 0.0

	return _47.measured_experience / _48 * 3600.0










func _of71745f0(_49: Dictionary, _50: int = -1) -> float:

	if _49.last_gain_ms == 0 or _49.active_seconds <= 0.0:
		return 0.0

	var _51: int = _50 if _50 >= 0 else Time.get_ticks_msec()
	var _52: int = _51 - _49.last_gain_ms

	if _52 > _oaafbec49:
		return 0.0

	return maxf(_52, 0) / 1000.0




func _oc57233e5(_53: int, _54: int = -1) -> float:
	var _55: float = _o0c4c12e2(_53, _54)
	var _56: int = _o753075ba(_53)

	if _55 <= 0.0 or _56 <= 0:
		return _obcf555f0

	return _56 / _55 * 3600.0








func _o49f7ddfd(_57: int, _58: int) -> bool:
	var _59: Dictionary = get_session(_57)

	if _59.is_empty() or _59.last_gain_ms == 0:
		return false

	return _58 - _59.last_gain_ms > _oaafbec49








func _obda4809f(_60: int) -> float:
	if _o4469b5f8 == 0:
		return session_active_seconds

	var _61: int = _60 - _o4469b5f8

	if _61 > _oaafbec49:
		return session_active_seconds

	return session_active_seconds + _61 / 1000.0


func clear() -> void :
	pins.clear()
	_o597bf68b.clear()

	session_active_seconds = 0.0
	_o4469b5f8 = 0

	pins_changed.emit()








static func _oae91a6b2(_62: float) -> String:
	var _63: int = maxi(int(_62), 0)

	@warning_ignore("integer_division")
	var _64: int = _63 / 3600
	@warning_ignore("integer_division")
	var _65: int = (_63 % 3600) / 60

	if _64 > 0:
		return "%dh %dm" % [_64, _65]

	if _65 > 0:
		return "%dm %ds" % [_65, _63 % 60]

	return "%ds" % _63
