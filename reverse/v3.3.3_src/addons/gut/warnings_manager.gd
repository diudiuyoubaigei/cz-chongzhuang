const IGNORE = 0
const WARN = 1
const ERROR = 2


const _o8488ba49 = {
	IGNORE: "IGNORE", 
	WARN: "WARN", 
	ERROR: "ERROR"
}

const _o690e9380 = 0
const _o40e3db36 = 1

const _o6d3f1179 = "debug/gdscript/warnings/"
const _o8c679fb9 = "debug/gdscript/warnings/directory_rules"

const GUT_PATH = "res://addons/gut"
const DYNAMIC_FILES_PATH = "res://addons/gut/not_a_real_file"





static var _ob7a0ff88 = false


static var _project_warnings: Dictionary = {}

static var _disabled = false


static var disabled = _disabled:
	get: return _disabled
	set(_0): pass

static var _o34e1bcf5: = {}:
	get:





		if (_ob7a0ff88):
			return _project_warnings.duplicate()
		else:
			return {}
	set(_1): pass


static func _static_init():
	_project_warnings = _o46677b0a()
	_ob7a0ff88 = true
	if (disabled):
		print("""
		!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
		!! Warnings Manager has been disabled
		!!
		!! Do not push this up buddy
		!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
		""".dedent())


static func _ob0f8f6f2():
	return ProjectSettings.get(str(_o6d3f1179, "enable"))



static func _obb1f7383(_2 = true):
	if (disabled):
		return
	ProjectSettings.set(str(_o6d3f1179, "enable"), _2)


static func _oce28830f(_3 = true):
	var _4 = _o40e3db36
	if (_3):
		_4 = _o690e9380
	var _5 = ProjectSettings.get(_o8c679fb9)
	_5[GUT_PATH] = _4
	ProjectSettings.set(_o8c679fb9, _5)

static func _oa8ca3ce2():
	var _6 = ProjectSettings.get(_o8c679fb9)
	_6[DYNAMIC_FILES_PATH] = _o690e9380
	ProjectSettings.set(_o8c679fb9, _6)



static func _o27b31827():
	apply_warnings_dictionary(_project_warnings)



static func set_project_setting_warning(_7: String, _8: Variant):
	if (disabled):
		return

	var _9 = str(_o6d3f1179, _7)

	if (_9 in ProjectSettings):
		ProjectSettings.set(_9, _8)


static func apply_warnings_dictionary(_10: Dictionary):
	if (disabled):
		return

	for _11 in _10:
		set_project_setting_warning(_11, _10[_11])


static func _o849fc3a2():
	return _od9357171(_o34e1bcf5, -1, IGNORE)


static func _oee6ff756():
	return _od9357171(_o34e1bcf5, -1, WARN)


static func _o8e06c756(_12):
	return _od9357171(_12, WARN, IGNORE)


static func _o2597eebb(_13):
	return _od9357171(_13, ERROR, WARN)


static func _od9357171(_14, _15, _16):
	var _17 = _14.duplicate()
	for _18 in _17:
		if (typeof(_17[_18]) == TYPE_INT and (_15 == -1 or _17[_18] == _15)):
			_17[_18] = _16
	return _17


static func _o46677b0a() -> Dictionary:
	var _19 = ProjectSettings.get_property_list()
	var _20 = {}
	for _21 in _19.size():
		if (_19[_21].name.begins_with(_o6d3f1179)):
			var _22 = _19[_21].name.replace(_o6d3f1179, "")
			_20[_22] = ProjectSettings.get(_19[_21].name)
	return _20


static func _o98fadeb4(_23: Dictionary):
	var _24 = true
	for _25 in _23:
		var _26 = str(_23[_25])
		if (_project_warnings.has(_25)):
			if (typeof(_23[_25]) == TYPE_INT):
				if (_o8488ba49.has(_23[_25])):
					_26 = _o8488ba49[_23[_25]]
				else:
					push_warning(str(_23[_25], " is not a valid value for ", _25))
					_24 = false
		else:
			push_warning(str(_25, " is not a valid warning setting"))
			_24 = false
		var _27 = str(_25, " = ", _26)
		print(_27)
	return _24


static func _oaf8a3058(_28: String) -> Variant:
	return _o4da34f85(_28, _o849fc3a2())


static func _o4da34f85(_29: String, _30: Dictionary) -> Variant:
	var _31 = _o46677b0a()
	apply_warnings_dictionary(_30)
	var _32 = load(_29)
	apply_warnings_dictionary(_31)

	return _32
