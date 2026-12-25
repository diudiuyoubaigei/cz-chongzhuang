







var _of131ff91 = GutUtils._of131ff91

var _lgr = null


var tests = []


var _of1bde9ee = []
var inner_class_name: StringName
var path: String





var is_loaded = false




var _o5031455c = false
var _o1c2370c2 = ""
var _o204c4665 = false


var name = "":
	get: return path
	set(val): pass


func _init(logger = null):
	_lgr = logger


func _o47c0f447():
	var inst = _o2d1144cc().new()
	inst.collected_script = self
	return inst


func _o2d1144cc():
	var to_return = load(path)

	if (inner_class_name != null and inner_class_name != ""):





		to_return = to_return.get(inner_class_name)

	return to_return


func get_filename_and_inner():
	var to_return = get_filename()
	if (inner_class_name != ""):
		to_return += "." + String(inner_class_name)
	return to_return



func _o5f4b5124():
	var to_return = path
	if (inner_class_name != ""):
		to_return += "." + String(inner_class_name)
	return to_return


func get_filename():
	return path.get_file()


func _o920e312e():
	return inner_class_name != ""





func _o1f556af8(config_file, section):
	config_file.set_value(section, "path", path)
	config_file.set_value(section, "inner_class", inner_class_name)
	var names = []
	for i in range(tests.size()):
		names.append(tests[i].name)
	config_file.set_value(section, "tests", names)


func _o42fa520a(source_path):
	var to_return = source_path
	if ( !FileAccess.file_exists(source_path)):
		_lgr.debug("Checking for remap for:  " + source_path)
		var remap_path = source_path.get_basename() + ".gd.remap"
		if (FileAccess.file_exists(remap_path)):
			var cf = ConfigFile.new()
			cf.load(remap_path)
			to_return = cf.get_value("remap", "path")
		else:
			_lgr.warn("Could not find remap file " + remap_path)
	return to_return


func _o05f3b0c4(config_file, section):
	path = config_file.get_value(section, "path")
	path = _o42fa520a(path)



	var inner_name = config_file.get_value(section, "inner_class", "Placeholder")
	if (inner_name != "Placeholder"):
		inner_class_name = inner_name
	else:
		inner_class_name = StringName("")


func _o7a523c61(test_name):
	return GutUtils._o5ae6d6d0(tests, "name", test_name)


func _oacc141b1():
	var count = 0
	for t in tests:
		if (t._o204c4665):
			count += 1
	return count


func _oc600ceb9():
	var count = 0
	for t in tests:
		count += t.pass_texts.size()
		count += t.fail_texts.size()
	for t in _of1bde9ee:
		count += t.pass_texts.size()
		count += t.fail_texts.size()
	return count


func _o5e4ab596():
	var count = 0
	for t in tests:
		count += t.pass_texts.size()
	for t in _of1bde9ee:
		count += t.pass_texts.size()
	return count


func _oc6a3809b():
	var count = 0
	for t in tests:
		count += t.fail_texts.size()
	for t in _of1bde9ee:
		count += t.fail_texts.size()
	return count


func _o533d98aa():
	var count = 0
	for t in tests:
		count += t.pending_texts.size()
	return count


func _odbfb202f():
	var count = 0
	for t in tests:
		if (t._o8cc71d4e()):
			count += 1
	return count


func _o5e04331a():
	var count = 0
	for t in tests:
		if (t.is_failing()):
			count += 1
	return count


func _oa7b33beb():
	var count = 0
	if (_o5031455c):
		count = 1
	else:
		for t in tests:
			if (t._o8a5bc62b()):
				count += 1
	return count


func _o3216b40d():
	var to_return = path
	if (inner_class_name != null):
		to_return += str(".", inner_class_name)
	to_return += "\n"
	for i in range(tests.size()):
		to_return += str("  ", tests[i]._o3216b40d())
	return to_return
