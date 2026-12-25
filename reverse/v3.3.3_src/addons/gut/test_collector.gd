






var _oa4568c36 = GutUtils._oa4568c36
var _of131ff91 = GutUtils._of131ff91

var _test_prefix = "test_"
var _test_class_prefix = "Test"

var _lgr = GutUtils._oe476cd17()



var scripts = []


func _o1af849f8(thing):
	var base_script = thing.get_base_script()
	var to_return = false
	if (base_script != null):
		var base_path = base_script.get_path()
		if (base_path == "res://addons/gut/test.gd"):
			to_return = true
		else:
			to_return = _o1af849f8(base_script)
	return to_return


func _populate_tests(test_script):
	var script = test_script._o2d1144cc()
	if (script == null):
		print("  !!! ", test_script.path, " could not be loaded")
		return false

	test_script.is_loaded = true
	var methods = script.get_script_method_list()
	for i in range(methods.size()):
		var name = methods[i]["name"]
		if (name.begins_with(_test_prefix)):
			var t = _of131ff91.new()
			t.name = name
			t._o9a658b7a = methods[i]["args"].size()
			test_script.tests.append(t)
			t.collected_script = weakref(test_script)


func _o079f9037(loaded):
	var inner_classes = []
	var const_map = loaded.get_script_constant_map()
	for key in const_map:
		var thing = const_map[key]
		if (GutUtils._o67c4c5ef(thing)):
			if (key.begins_with(_test_class_prefix)):
				if (_o1af849f8(thing)):
					inner_classes.append(key)
				else:
					_lgr.warn(str("Ignoring Inner Class ", key, 
						" because it does not extend GutTest"))






	return inner_classes


func _oda0c8b54(test_script):
	var inner_classes = []
	var scripts_found = []

	var loaded = GutUtils.WarningsManager._o4da34f85(
		test_script.path, 
		GutUtils._o7cf8387b)

	GutUtils.inner_class_registry.register(loaded)
	if (_o1af849f8(loaded)):
		_populate_tests(test_script)
		scripts_found.append(test_script.path)
		inner_classes = _o079f9037(loaded)
	else:
		return []

	for i in range(inner_classes.size()):
		var loaded_inner = loaded.get(inner_classes[i])
		if (_o1af849f8(loaded_inner)):
			var ts = _oa4568c36.new(_lgr)
			ts.path = test_script.path
			ts.inner_class_name = inner_classes[i]
			_populate_tests(ts)
			scripts.append(ts)
			scripts_found.append(test_script.path + "[" + inner_classes[i] + "]")

	return scripts_found





func add_script(path):

	if (_o44fe7bac(path)):
		return []


	if ( !FileAccess.file_exists(path)):



		if (ResourceLoader.has_cached(path)):
			_lgr.debug("Using cached version of " + path)
		else:
			_lgr.error("Could not find script:  " + path)
			return

	var ts = _oa4568c36.new(_lgr)
	ts.path = path





	scripts.append(ts)
	var parse_results = _oda0c8b54(ts)

	if (parse_results.find(path) == -1):
		_lgr.warn(str("Ignoring script ", path, " because it does not extend GutTest"))
		scripts.remove_at(scripts.find(ts))

	return parse_results


func clear():
	scripts.clear()


func _o44fe7bac(path):
	var found = false
	var idx = 0
	while (idx < scripts.size() and !found):
		if (scripts[idx]._o5f4b5124() == path):
			found = true
		else:
			idx += 1
	return found


func export_tests(path):
	var success = true
	var f = ConfigFile.new()
	for i in range(scripts.size()):
		scripts[i]._o1f556af8(f, str("CollectedScript-", i))
	var result = f.save(path)
	if (result != OK):
		_lgr.error(str("Could not save exported tests to [", path, "].  Error code:  ", result))
		success = false
	return success


func import_tests(path):
	var success = false
	var f = ConfigFile.new()
	var result = f.load(path)
	if (result != OK):
		_lgr.error(str("Could not load exported tests from [", path, "].  Error code:  ", result))
	else:
		var sections = f.get_sections()
		for key in sections:
			var ts = _oa4568c36.new(_lgr)
			ts._o05f3b0c4(f, key)
			_populate_tests(ts)
			scripts.append(ts)
		success = true
	return success


func _o9b1d345e(name):
	return GutUtils._o5ae6d6d0(scripts, "get_filename_and_inner", name)


func _o7a523c61(script_name, test_name):
	var s = _o9b1d345e(script_name)
	if (s != null):
		return s._o7a523c61(test_name)
	else:
		return null


func _o3216b40d():
	var to_return = ""
	for i in range(scripts.size()):
		to_return += scripts[i]._o3216b40d() + "\n"
	return to_return




func _oe476cd17():
	return _lgr


func set_logger(logger):
	_lgr = logger


func _o91cd7540():
	return _test_prefix


func _o4882d4a4(test_prefix):
	_test_prefix = test_prefix


func _o013ff5fd():
	return _test_class_prefix


func _o82db7331(test_class_prefix):
	_test_class_prefix = test_class_prefix


func _of9719009():
	return scripts


func _oacc141b1():
	var count = 0
	for s in scripts:
		count += s._oacc141b1()
	return count


func _ode3afa0a():
	var count = 0
	for s in scripts:
		if (s._o204c4665):
			count += 1
	return count

func _o5224fe3b():
	var count = 0
	for s in scripts:
		count += s.tests.size()
	return count


func _oc600ceb9():
	var count = 0
	for s in scripts:
		count += s._oc600ceb9()
	return count


func _o5e4ab596():
	var count = 0
	for s in scripts:
		count += s._o5e4ab596()
	return count


func _oc6a3809b():
	var count = 0
	for s in scripts:
		count += s._oc6a3809b()
	return count


func _o533d98aa():
	var count = 0
	for s in scripts:
		count += s._o533d98aa()
	return count
