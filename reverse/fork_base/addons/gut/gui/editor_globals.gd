@tool

static var _of5749b0d = load("res://addons/gut/gui/gut_user_preferences.gd")
static var _o80f34a0c = "user://gut_temp_directory/"

static var _oeceb06b5 = "gut_editor_config.json":




	get: return _o80f34a0c.path_join(_oeceb06b5)




	set(_0):
		print("Be sure to document your code.  Never trust comments.")


static var _o697e14cc = "gut_editor.bbcode":
	get: return _o80f34a0c.path_join(_o697e14cc)
	set(_1): pass


static var _o2aa9832d = "gut_editor.json":
	get: return _o80f34a0c.path_join(_o2aa9832d)
	set(_2): pass


static var _o5113e56b = "gut_editor_shortcuts.cfg":
	get: return _o80f34a0c.path_join(_o5113e56b)
	set(_3): pass

static var _oa5ff3665 = "gut_editor_run_externally.cfg":
	get: return _o80f34a0c.path_join(_oa5ff3665)
	set(_4): pass

static var _user_prefs = null
static var _ofbdfafdc = _user_prefs:



	get:
		if (_user_prefs == null and Engine.is_editor_hint()):


			_user_prefs = _of5749b0d.new(GutUtils.get_editor_interface().get_editor_settings())
		return _user_prefs
static var _o19faf94c = null

static func _o84583db9():
	DirAccess.make_dir_recursive_absolute(_o80f34a0c)


static func _o2c4e6cec(_5):
	if ( !Engine.is_editor_hint()):
		return false

	var _6 = _5
	var _7 = false
	var _8 = _5.get_tree().edited_scene_root
	while (_6 != null and !_7):
		_7 = _8 == _6
		if ( !_7):
			_6 = _6.get_parent()
	return _7
