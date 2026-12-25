class_name LessonBook

extends RefCounted










static var lessons: Dictionary = {}


static var loaded: bool = false


static var _o233b8d54: RegEx = RegEx.create_from_string("^[a-z_]+:[A-Z0-9_]+$")






const _od02d39b6: String = "res://data/lessons"








static func _o4baf6903(_0: String) -> Dictionary:
	ensure_loaded()

	return lessons.get(_0, {})




static func _odd71fa17(_1: String) -> bool:
	return not _o4baf6903(_1).is_empty()






static func is_enabled(_2: String) -> bool:
	var _3: Dictionary = _o4baf6903(_2)

	return _3.get("enabled", true) and _off50b81a(_3)




static func _off50b81a(_4: Dictionary) -> bool:
	var _5: Array = [_4.get("title", "")]

	for _6 in _4.get("steps", []):
		if _6 is Dictionary:
			_5.append((_6 as Dictionary).get("caption", ""))

	for _7 in _5:
		var _8: String = str(_7)


		if _o233b8d54.search(_8) != null and TranslationServer.translate(_8) == _8:
			return false

	return true


static func get_ids() -> Array[String]:
	ensure_loaded()

	var _9: Array[String] = []

	_9.assign(lessons.keys())
	_9.sort()

	return _9


static func ensure_loaded() -> void :
	if loaded:
		return

	loaded = true


	if not DirAccess.dir_exists_absolute(_od02d39b6):
		return

	for _10 in DirAccess.get_files_at(_od02d39b6):

		if not _10.ends_with(".json"):
			continue

		var _11: Dictionary = Utils.parse_file(_od02d39b6.path_join(_10))

		if _11.is_empty() or not _11.has("steps"):
			Log.error("Lesson file %s has no steps." % _10, "Lessons")

			continue

		lessons[_10.get_basename()] = _11





static func replace(_12: Dictionary) -> void :
	ensure_loaded()

	var _13: Dictionary = {}

	for _14 in _12:
		var _15: Variant = _12[_14]


		if _15 is Dictionary and (_15 as Dictionary).get("steps") is Array:
			_13[str(_14)] = _15
			continue

		Log.error("Reloaded lesson %s has no steps, keeping the one held." % _14, "Lessons")


		if lessons.has(str(_14)):
			_13[str(_14)] = lessons[str(_14)]

	lessons = _13




static func use(_16: Dictionary) -> void :
	lessons = _16
	loaded = true
