class_name EquipmentState

extends GameState
















var slots: Array[Dictionary] = []


var active_sets: Array = []


var total_weight: float = 0.0












func apply(_0: Dictionary) -> void :
	if "equipments" in _0:
		set_slots(_0.equipments)
	elif "slots" in _0:
		set_slots(_0.slots)

	if "active_sets" in _0:
		active_sets = _0.active_sets

	if "total_weight" in _0:
		total_weight = _0.total_weight

	emit_changed()


func set_slots(_1: Array) -> void :
	slots.clear()

	for _2 in _1:
		slots.append(_2)


func _o43968dbb(_3: int) -> Dictionary:
	for _4 in slots:
		if _4.get("type", -1) == _3:
			return _4

	return {}


func _o839c0caa() -> Dictionary:
	return _o5c94eb56("attack_stats", Utils._o59605080())


func _od1fd04aa() -> Dictionary:
	return _o5c94eb56("defense_stats", Utils._o59605080())


func _ob10c4225() -> Dictionary:
	return _o5c94eb56("bonuses", Utils._o1851f924())




func _o5c94eb56(_5: String, _6: Dictionary) -> Dictionary:
	var _7: Dictionary = _6.duplicate()

	for _8 in slots:

		if not _5 in _8 or Utils._oa37df30c(int(_8.get("type", -1))):
			continue

		for _9 in _7:
			if _9 in _8[_5]:
				_7[_9] += _8[_5][_9]

	return _7



func clear() -> void :
	slots.clear()
	active_sets = []
	total_weight = 0.0

	emit_changed()
