extends GutTest











var updater: Node


var scripts: Array[GDScript] = []






const _o505ca04d: String = "user://test_updater_patch_refresh"


const _o52df9165: String = "extends RefCounted\n\nfunc value() -> int:\n\treturn 1\n"


const _obce96965: String = "extends RefCounted\n\nfunc value() -> int:\n\treturn Vector2i.MISSING_MEMBER\n"






func _o7594f807() -> void :
	updater = (load("res://scripts/Updater.gd") as GDScript).new()

	DirAccess.make_dir_recursive_absolute(_o505ca04d.path_join("nested"))


func _o8d502f94() -> void :
	updater.free()
	scripts.clear()

	for _0 in [_o505ca04d.path_join("nested"), _o505ca04d]:
		for _1 in DirAccess.get_files_at(_0):
			DirAccess.remove_absolute(_0.path_join(_1))

		DirAccess.remove_absolute(_0)


func write(_2: String) -> void :
	var _3: FileAccess = FileAccess.open(_o505ca04d.path_join(_2), FileAccess.WRITE)

	_3.store_string("")
	_3.close()


func cache(_4: String, _5: String) -> void :
	var _6: GDScript = GDScript.new()

	_6.source_code = _5
	_6.reload()
	_6.take_over_path(_o505ca04d.path_join(_4))

	scripts.append(_6)


func _o69251fed(_7: int) -> void :
	var _8: int = 0

	for _9 in get_errors():
		if _9._oa44b13f3("MISSING_MEMBER"):
			_9._o99cff3ec = true
			_8 += 1

	assert_gte(_8, _7, "each broken script logs its compile error")



func _o9fdec054() -> void :
	for _10 in ["Good.gd", "Broken.gd", "Compiled.gdc", "Remapped.gd.remap", "Remapped.gdc", "Unloaded.gd", "Good.gd.uid", "nested/Deep.gdc"]:
		write(_10)

	cache("Good.gd", _o52df9165)
	cache("Broken.gd", _obce96965)
	cache("Compiled.gd", _obce96965)
	cache("Remapped.gd", _obce96965)
	cache("nested/Deep.gd", _obce96965)

	_o69251fed(4)

	var _11: PackedStringArray = updater._o70fc25dc(_o505ca04d)

	_11.sort()

	assert_eq(
		_11, 
		PackedStringArray(
			[
				_o505ca04d.path_join("Broken.gd"), 
				_o505ca04d.path_join("Compiled.gd"), 
				_o505ca04d.path_join("Remapped.gd"), 
				_o505ca04d.path_join("nested/Deep.gd"), 
			]
		)
	)


func _ob548ba28() -> void :
	assert_eq(updater._o70fc25dc(), PackedStringArray())


func _ofd6d5147() -> void :
	assert_eq(updater._o70fc25dc(_o505ca04d.path_join("missing")), PackedStringArray())
