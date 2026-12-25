class_name QuestStageData

extends GameState










var stages: Dictionary = {}


var finished: Dictionary = {}



var finished_from: Dictionary = {}



var received: bool = false



var definitions: Dictionary = {}






const _oe48c62e8: int = -1









signal stage_changed(quest_key: String, stage_id: String)






signal definition_changed(quest_key: String, previous: Dictionary)







func apply(_0: Dictionary) -> void :
	match _0.opcode:
		Opcodes.Quest.Batch:
			received = true

			for _1 in _0.quests:
				fold(_1)

		Opcodes.Quest.Progress:
			fold(_0.quest)

		Opcodes.Quest.Definition:
			replace_definition(_0.key, _0.definition)








func replace_definition(_2: String, _3: Dictionary) -> void :

	if not _3.get("stages") is Array:
		Log.error("Refused a reloaded definition of quest %s without stages." % _2, "State")
		return

	var _4: Dictionary = _ob9d2774b()
	var _5: Array = _4.get(_2, {}).get("stages", [])
	var _6: int = _o709c30f0(_2)
	var _7: Dictionary = get_stage(_2)

	_4[_2] = _3


	if _6 == _oe48c62e8:
		definition_changed.emit(_2, _7)
		emit_changed()

		return

	stages[_2] = _od58acfc7(_5, _3.stages, _6)

	var _8: String = _o375283b9(_2)
	var _9: String = str(_7.get("id", ""))


	if not _9.is_empty() and _8 != _9:
		stage_changed.emit(_2, _8)
	else:
		definition_changed.emit(_2, _7)

	emit_changed()







static func _od58acfc7(_10: Array, _11: Array, _12: int) -> int:

	if _12 >= _10.size() or str(_10[_12].get("id", "")).is_empty():
		return _12

	for _13 in range(_12, -1, -1):
		var _14: int = _oe9c93ff4(_11, str(_10[_13].get("id", "")))


		if _14 != _oe48c62e8:
			return _14

	return 0





static func _oe9c93ff4(_15: Array, _16: String) -> int:

	if _16.is_empty():
		return _oe48c62e8

	for _17 in _15.size():

		if str(_15[_17].get("id", "")) == _16:
			return _17

	return _oe48c62e8




func fold(_18: Dictionary) -> void :
	var _19: String = _18.key

	if _18.finished:

		if finished.has(_19):
			return


		if stages.has(_19):
			finished_from[_19] = stages[_19]

		finished[_19] = true
		stages.erase(_19)

		stage_changed.emit(_19, "")
		emit_changed()

		return

	var _20: int = int(_18.stage)


	if stages.get(_19, _oe48c62e8) == _20:
		return

	stages[_19] = _20
	finished.erase(_19)

	stage_changed.emit(_19, _o375283b9(_19))
	emit_changed()


func clear() -> void :
	stages.clear()
	finished.clear()
	finished_from.clear()

	received = false


func _ob9d2774b() -> Dictionary:
	return definitions if not definitions.is_empty() else Utils.quest_definitions




func _o709c30f0(_21: String) -> int:
	return stages.get(_21, _oe48c62e8)




func _o375283b9(_22: String) -> String:
	return str(get_stage(_22).get("id", ""))




func get_stage(_23: String) -> Dictionary:
	return _o573f2e61(_23, _o709c30f0(_23))





func _o573f2e61(_24: String, _25: int) -> Dictionary:
	var _26: Array = _ob9d2774b().get(_24, {}).get("stages", [])

	if _25 < 0 or _25 >= _26.size():
		return {}

	return _26[_25]






func _o6b9b2f68(_27: String, _28: String, _29: Variant = null) -> Variant:
	return get_stage(_27).get(_28, _29)




func _o38f2ae19(_30: String) -> Variant:
	return _o445a0d87(_o6b9b2f68(_30, "lead"))




func _odf0cab51(_31: String) -> Array[Vector2i]:
	var _32: Variant = _o6b9b2f68(_31, "lead")
	var _33: Array[Vector2i] = []


	if not _32 is Dictionary:
		return _33

	for _34 in (_32 as Dictionary).get("path", []):

		if _34 is Array and (_34 as Array).size() == 2:
			_33.append(Vector2i(int(_34[0]), int(_34[1])))

	return _33






func _o5e411c2c(_35: String, _36: String) -> Variant:
	for _37 in _ob9d2774b().get(_35, {}).get("stages", []):
		var _38: Variant = _37.get("camera")


		if _38 is Dictionary and str(_38.get("finish", "")) == _36 and _37.has("seeOff"):
			return _o445a0d87(_37.seeOff)

	return null





func _o699bed54(_39: String) -> Dictionary:
	return _o573f2e61(_39, finished_from.get(_39, _oe48c62e8))





func _o91722125(_40: String) -> Variant:
	return _o445a0d87(_o699bed54(_40).get("board"))




static func _o445a0d87(_41: Variant) -> Variant:

	if not _41 is Dictionary or not _41.has("x") or not _41.has("y"):
		return null

	return Vector2i(int(_41.x), int(_41.y))





func _o49fd3a90(_42: String, _43: String) -> int:
	var _44: Array = _ob9d2774b().get(_42, {}).get("stages", [])

	for _45 in _44.size():
		if str(_44[_45].get("id", "")) == _43:
			return _45

	return _oe48c62e8




func is_finished(_46: String) -> bool:
	return finished.has(_46)


func _oef6fbbfe() -> Array[String]:
	var _47: Array[String] = []

	_47.assign(stages.keys())

	return _47
