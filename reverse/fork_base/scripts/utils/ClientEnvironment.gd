class_name ClientEnvironment

extends RefCounted





























const PRODUCTION: String = "production"


const _od5c5036f: String = "development"


const LOCAL: String = "local"


const _o3ca227a2: PackedStringArray = [LOCAL, _od5c5036f, PRODUCTION]


const _o8540c308: String = "--env="


const _o795d1c54: String = "res://build.json"




const _ofd52ea30: String = "kaetram/network/environment"


const _oe8a60513: String = "kaetram/network/hub_host"


const _oca6fc746: String = "kaetram/network/hub_port"


const _o93753da0: String = "kaetram/network/showcase_port"


const _o5a84fe93: String = "kaetram/network/api_url"


const _o72d4635a: String = "kaetram/network/website_url"


const _o7ac8cfcb: String = "kaetram/network/direct_connection"


const _oa1735c7f: String = "kaetram/network/bypass_updater"


const _of6b00b60: String = "kaetram/network/game_version"


const _o407178d1: String = "kaetram/auth/google_web_client_id"


const _oc2476c52: String = "kaetram/auth/google_ios_client_id"


const _oeaf8ec69: String = "kaetram/debug/debugging"


const _o8b8cafbd: String = "kaetram/debug/dump_region_data"


const _o886498ad: String = "kaetram/logging/enabled"


const _o684dce16: String = "kaetram/logging/level"


const _oca84165f: String = "kaetram/logging/timestamps"


const _oaeb9c042: String = "kaetram/logging/colors"


const _o34996f99: String = "kaetram/logging/engine_reporting"


const _o43c085cc: String = "kaetram/crash_reporting/upload_enabled"


const _oe6d1473e: String = "kaetram/crash_reporting/upload_in_editor"






static var _oe2bbf563: String = ""


static var error: String = ""



static var named: String = ""


static var build: Dictionary = {}


static var has_loaded: bool = false






static func ensure_loaded() -> void :

	if has_loaded:
		return

	reload()


static func reload() -> void :
	var _0: PackedStringArray = []

	for _1: String in [_od5c5036f, PRODUCTION]:

		if OS.has_feature(_1):
			_0.append(_1)

	var _2: PackedStringArray = OS.get_cmdline_user_args() if OS.is_debug_build() else PackedStringArray()

	apply(choose(_2, _0, str(_o2557b0d9(_ofd52ea30, ""))))
	build = _ob10f5a99(_o795d1c54)


	if not error.is_empty():
		push_error("ClientEnvironment: %s" % error)


static func apply(_3: Dictionary) -> void :
	has_loaded = true
	_oe2bbf563 = _3["name"]
	named = _3["named"]
	error = _3["error"]





static func choose(_4: PackedStringArray, _5: PackedStringArray, _6: String) -> Dictionary:
	var _7: String = ""
	var _8: String = PRODUCTION if _5.has(PRODUCTION) else (_od5c5036f if _5.has(_od5c5036f) else "")

	for _9: String in _4:

		if _9.begins_with(_o8540c308):
			_7 = _9.trim_prefix(_o8540c308).strip_edges()


	if not _8.is_empty():

		if not _7.is_empty() and _7 != _8:
			push_warning("ClientEnvironment: a %s build ignores --env=%s" % [_8, _7])


		if _6 != _8:
			return {"name": "", "named": "", "error": "this %s build's settings say \"%s\"" % [_8, _6]}

		return {"name": _8, "named": "", "error": ""}


	if not _7.is_empty() and not _o3ca227a2.has(_7):
		return {"name": "", "named": "", "error": "no environment \"%s\" (there are %s)" % [_7, ", ".join(_o3ca227a2)]}


	if not _7.is_empty() and _7 != LOCAL:
		return {"name": _7, "named": _7, "error": ""}


	if _6 != LOCAL:
		return {"name": "", "named": "", "error": "the base settings say \"%s\", not \"%s\"" % [_6, LOCAL]}

	return {"name": LOCAL, "named": "", "error": ""}



static func _ob10f5a99(_10: String) -> Dictionary:
	var _11: Dictionary = {"game_version": "", "minor_version": "", "build_number": 0}


	if not FileAccess.file_exists(_10):
		return _11

	var _12: Variant = JSON.parse_string(FileAccess.get_file_as_string(_10))


	if not _12 is Dictionary:
		push_warning("ClientEnvironment: %s is not a JSON object" % _10)
		return _11

	_11.merge(_12, true)
	_11["game_version"] = str(_11["game_version"])
	_11["minor_version"] = str(_11["minor_version"])
	_11["build_number"] = int(_11["build_number"])

	return _11


static func _ob007bd6e() -> String:
	ensure_loaded()
	return _oe2bbf563


static func _oa9e1f100() -> bool:
	return _ob007bd6e() == PRODUCTION


static func get_error() -> String:
	ensure_loaded()
	return error


static func _ofdb7b04d() -> Dictionary:
	ensure_loaded()
	return build



static func get_value(_13: String, _14: Variant = null) -> Variant:
	ensure_loaded()

	var _15: String = "%s.%s" % [_13, named]


	if not named.is_empty() and ProjectSettings.has_setting(_15):
		return ProjectSettings.get_setting(_15)

	return _o2557b0d9(_13, _14)




static func _o2557b0d9(_16: String, _17: Variant = null) -> Variant:

	if not ProjectSettings.has_setting(_16):
		return _17

	return ProjectSettings.get_setting_with_override(_16)
