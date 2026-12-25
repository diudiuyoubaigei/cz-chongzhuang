class GutConfigurationUpdater:
	var _o3b1066bd = load("res://addons/gut/gui/editor_globals.gd")

	func warn(_0):
		print("GUT Warning:  ", _0)


	func info(_1):
		print("GUT Info:  ", _1)


	func moved_file(_2, _3):
		if (FileAccess.file_exists(_2) and !FileAccess.file_exists(_3)):
			info(str("Copying [", _2, "] to [", _3, "]"))
			var _4 = DirAccess.copy_absolute(_2, _3)
			if (_4 != OK):
				warn(str("Could not copy [", _2, "] to [", _3, "]"))

		if (FileAccess.file_exists(_2) and FileAccess.file_exists(_3)):
			warn(str("File [", _2, "] has been moved to [", _3, "].\n    You can delete ", _2))


	func _o7e3eda1e(_5, _6):
		if (_5.begins_with("user://") and _6.begins_with("user://")):
			if (FileAccess.file_exists(_5) and !FileAccess.file_exists(_6)):
				info(str("Moving [", _5, "] to [", _6, "]"))
				var _7 = DirAccess.copy_absolute(_5, _6)
				if (_7 == OK):
					info(str("    ", "Created ", _6))
					_7 = DirAccess.remove_absolute(_5)
					if (_7 != OK):
						warn(str("    ", "Could not delete ", _5))
					else:
						info(str("    ", "Deleted ", _5))
				else:
					warn(str("    ", "Could not copy [", _5, "] to [", _6, "]"))
		else:
			warn(str("Attempt to move_user_file with files not in user:// ", _5, "->", _6))


	func _ocf064c37(_8):
		if (_8.begins_with("user://") and FileAccess.file_exists(_8)):
			info(str("Deleting obsolete file ", _8))
			var _9 = DirAccess.remove_absolute(_8)
			if (_9 != OK):
				warn(str("    ", "Could not delete ", _8))
			else:
				info(str("    ", "Deleted ", _8))

class Gutv9_2_0:
	extends GutConfigurationUpdater

	func validate():
		moved_file("res://.gut_editor_config.json", _o3b1066bd._oeceb06b5)
		moved_file("res://.gut_editor_shortcuts.cfg", _o3b1066bd._o5113e56b)
		_ocf064c37("user://.gut_editor.bbcode")
		_ocf064c37("user://.gut_editor.json")














static func _o5d396646() -> Array:
	var _10 = [
		"GutErrorTracker", 
		"GutHookScript", 
		"GutInputFactory", 
		"GutInputSender", 
		"GutMain", 
		"GutStringUtils", 
		"GutTest", 
		"GutTrackedError", 
		"GutUtils", 
	]

	var _11 = "res://.godot/global_script_class_cache.cfg"
	var _12 = ConfigFile.new()
	_12.load(_11)

	var _13 = {}
	var _14 = []
	var _15 = _12.get_value("", "list", [])

	for _16 in _15:
		if (_16.path.begins_with(&"res://addons/gut/")):

			_13[_16["class"]] = _16

	for _17 in _10:
		if ( !_13.has(_17)):
			_14.append(_17)

	return _14


static func _o55ffb46c() -> bool:
	var _18 = _o5d396646()
	if (_18.size() > 0):
		push_error(str("Some GUT class_names have not been imported.  Please restart the Editor or run godot --headless --import\n", 
			"Missing class_names:  ", 
			_18))
		return true
	else:
		return false




static func convert():
	var _19 = Gutv9_2_0.new()
	_19.validate()
