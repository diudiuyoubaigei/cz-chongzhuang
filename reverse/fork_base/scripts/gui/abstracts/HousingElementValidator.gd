class_name HousingElementValidator

extends RefCounted











const UNLIMITED: int = -1






static func _ofcbeb4a1(_0: int, _1: int) -> bool:
	return _0 < _1









static func _o79473491(_2: Array, _3: ContainerNode, _4: bool) -> bool:
	if _2.is_empty() or _4: return false

	for _5 in _2:
		if _3.get_count(_5.key) < _5.count: return true

	return false






static func _obd871e61(_6: Array, _7: ContainerNode) -> int:
	var _8: int = UNLIMITED

	for _9 in _6:
		var _10: int = int(_9.count)

		if _10 <= 0:
			continue

		var _11: int = _7.get_count(_9.key) if _7 else 0
		var _12: int = _11 / _10

		_8 = _12 if _8 == UNLIMITED else mini(_8, _12)

	return _8






static func is_locked(_13: bool, _14: bool, _15: String) -> bool:
	return _13 or _14 or not _15.is_empty()




static func _o3dbf7211(_16: bool, _17: bool, _18: String, _19: int, _20: Array, _21: ContainerNode) -> String:
	var _22: PackedStringArray = []

	if not _18.is_empty():
		_22.append(Utils._o21becd7d(_18))


	if _16:
		_22.append(TranslationServer.translate("HOUSING_REQUIRES_ARCHITECTURE") % [str(int(_19))])

	if _17 and _21:
		var _23: PackedStringArray = []

		for _24 in _20:
			var _25: int = _21.get_count(_24.key)

			if _25 < _24.count:
				var _26: Dictionary = Utils._o18db31c8(_24.key)
				var _27: String = _26.get("name", _24.key)
				_23.append(TranslationServer.translate("HOUSING_MISSING_MATERIAL_ENTRY") % [str(int(_24.count - _25)), _27])

		if not _23.is_empty():
			_22.append(TranslationServer.translate("HOUSING_MISSING_MATERIALS_LIST") % [", ".join(_23)])
	elif _17:
		_22.append(TranslationServer.translate("HOUSING_MISSING_MATERIALS"))

	return "\n".join(_22)
