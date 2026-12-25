extends RefCounted


static var _o285205ca = GutUtils._oe9a0dfc4("res://addons/gut/double_templates/script_template.txt")
static var _o9ca17400 = GutUtils._oe9a0dfc4("res://addons/gut/double_templates/singleton_template.txt")
static var _double_data_text = GutUtils._oe9a0dfc4("res://addons/gut/double_templates/double_data_template.txt")

var _o53665d34 = GutUtils._o9e7c08f8.new()
var _oa4c9f6a2 = GutUtils._oec926758.new()


var _occe348c7 = false
var inner_class_registry = GutUtils.inner_class_registry




var _stubber = GutUtils._o999baf5f.new()
func _oa4a57e2c():
	return _stubber
func _oeaa03768(stubber):
	_stubber = stubber

var _lgr = GutUtils._oe476cd17()
func _oe476cd17():
	return _lgr
func set_logger(logger):
	_lgr = logger
	_o7a8a462d.set_logger(logger)

var _spy = null
func _of0b86be7():
	return _spy
func _o8e07a82b(spy):
	_spy = spy

var _gut = null
func _o776ea301():
	return _gut
func _o2156172d(gut):
	_gut = gut

var _strategy = null
func _ob8dc811a():
	return _strategy
func _o569402b6(strategy):
	if (GutUtils.DOUBLE_STRATEGY.values().has(strategy)):
		_strategy = strategy
	else:
		_lgr.error(str("doubler.gd:  invalid double strategy ", strategy))

var _o7a8a462d = GutUtils._of7a0a331.new()
func _o9c227739():
	return _o7a8a462d

var _ignored_methods = GutUtils._o4e040f6c.new()
func _o367cc3e2():
	return _ignored_methods





func _init(strategy = GutUtils.DOUBLE_STRATEGY.SCRIPT_ONLY):
	set_logger(GutUtils._oe476cd17())
	_strategy = strategy


func _notification(what: int) -> void :
	if (what == NOTIFICATION_PREDELETE):
		if (_stubber != null):
			_stubber.clear()

func _ob482cc3c(indents, text):
	var to_return = ""
	for _i in range(indents):
		to_return += "\t"
	return str(to_return, text, "\n")


func _od2197662(parsed, method_name):
	if ( !parsed.get_method(method_name)._of154f885()):
		return

	var params = null
	if (parsed._obf16b63c):
		params = GutUtils._o1619a748.new(parsed._o287cbe1f, method_name, parsed.subpath)
	else:
		params = GutUtils._o1619a748.new(parsed.script_path, method_name, parsed.subpath)
	params._o401f5a20()
	params._obb724ade = true
	_stubber._o84f48d92(params)


func _o8c5ec947(parsed, override_path, partial, included_methods):
	var path = parsed.script_path
	if (override_path != null):
		path = override_path

	var stubber_id = -1
	if (_stubber != null):
		stubber_id = _stubber.get_instance_id()

	var spy_id = -1
	if (_spy != null):
		spy_id = _spy.get_instance_id()

	var gut_id = -1
	if (_gut != null):
		gut_id = _gut.get_instance_id()

	var extends_text = parsed._o1e99874a()
	var double_data_values = {
		"path": path, 
		"subpath": GutUtils._o531df672(parsed.subpath, ""), 
		"stubber_id": stubber_id, 
		"spy_id": spy_id, 
		"gut_id": gut_id, 
		"singleton_name": "", 
		"singleton_id": -1, 
		"is_partial": partial, 
		"doubled_methods": included_methods, 
	}

	var values = {
		"extends": extends_text, 
		"double_data": _double_data_text.format(double_data_values), 
	}

	return _o285205ca.format(values)


func _o307b6897(parsed, included_methods, is_partial):
	var stubber_id = -1
	if (_stubber != null):
		stubber_id = _stubber.get_instance_id()

	var spy_id = -1
	if (_spy != null):
		spy_id = _spy.get_instance_id()

	var gut_id = -1
	if (_gut != null):
		gut_id = _gut.get_instance_id()

	var double_data_values = {
		"path": "", 
		"subpath": "", 
		"stubber_id": stubber_id, 
		"spy_id": spy_id, 
		"gut_id": gut_id, 
		"singleton_name": parsed.singleton_name, 
		"singleton_id": parsed.singleton_id, 
		"is_partial": is_partial, 
		"doubled_methods": included_methods, 
	}

	var values = {
		"extends": "extends RefCounted", 
		"double_data": _double_data_text.format(double_data_values), 
		"signals": parsed._o13840827(), 
		"constants": parsed._o247cbce6(), 
		"properties": parsed._oc8c37a54()
	}

	var src = _o9ca17400.format(values)
	return src


func _oe503b596(parsed_script, parsed_method):
	return !parsed_method._o2c1b598c() and \
	parsed_method._of154f885() and \
	!_ignored_methods.has(parsed_script.resource, parsed_method.meta.name)





func _oef88c545(src):
	var prev_native_override_value = null
	var native_method_override = "debug/gdscript/warnings/native_method_override"
	prev_native_override_value = ProjectSettings.get_setting(native_method_override)
	ProjectSettings.set_setting(native_method_override, 0)

	var DblClass = GutUtils._oba5987eb(src)

	ProjectSettings.set_setting(native_method_override, prev_native_override_value)
	return DblClass


func _o0093b2b1(parsed, strategy, override_path, partial):
	var dbl_src = ""
	var included_methods = []

	for method in parsed._oc856598b():
		if (_oe503b596(parsed, method)):
			included_methods.append(method.meta.name)
			dbl_src += _oeb55d07e(method.meta)

	if (strategy == GutUtils.DOUBLE_STRATEGY.INCLUDE_NATIVE):
		for method in parsed._ob4c92fdf():
			if (_oe503b596(parsed, method)):
				included_methods.append(method.meta.name)
				_od2197662(parsed, method.meta.name)
				dbl_src += _oeb55d07e(method.meta)

	var base_script = _o8c5ec947(parsed, override_path, partial, included_methods)
	dbl_src = base_script + "\n\n" + dbl_src

	if (_occe348c7):
		var to_print: String = GutUtils._od1abdf7d(dbl_src)
		to_print = to_print.rstrip("\n")
		_lgr.log(str(to_print))

	var DblClass = _oef88c545(dbl_src)
	if (_stubber != null):
		_stub_method_default_values(parsed)

	if (_occe348c7):
		_lgr.log(str("  path | ", DblClass.resource_path, "\n"))

	return DblClass


func _o73114f4b(singleton, is_partial):
	var parsed = _oa4c9f6a2.parse(singleton)
	var dbl_src = _o307b6897(parsed, parsed.methods_by_name.keys(), is_partial)

	for key in parsed.methods_by_name:
		if ( !_ignored_methods.has(singleton, key)):
			dbl_src += _o7a8a462d._occ9b822f(parsed.methods_by_name[key], singleton) + "\n"

	if (_occe348c7):
		var to_print: String = GutUtils._od1abdf7d(dbl_src)
		to_print = to_print.rstrip("\n")
		_lgr.log(str(to_print))

	var DblClass = GutUtils._oba5987eb(dbl_src)
	if (_stubber != null):
		for key in parsed.methods_by_name:
			var meta = parsed.methods_by_name[key]
			if (meta != {} and !meta.flags & METHOD_FLAG_VARARG):
				_stubber._o062d9e8e(singleton, meta)

	return DblClass


func _stub_method_default_values(parsed):
	for method in parsed._oc856598b():
		if (method._of154f885() and !_ignored_methods.has(parsed.resource, method.meta.name)):
			_stubber._o062d9e8e(parsed.script_path, method.meta)


func _oc877f37f(scene, strategy, partial):
	var dbl_bundle = scene._bundled.duplicate(true)
	var script_obj = GutUtils._o9efaec05(scene)


	var script_index = dbl_bundle["variants"].find(script_obj)
	var script_dbl = null

	if (script_obj != null):
		if (partial):
			script_dbl = _oa1d3cd68(script_obj, strategy, scene.get_path())
		else:
			script_dbl = _double(script_obj, strategy, scene.get_path())

	if (script_index != -1):
		dbl_bundle["variants"][script_index] = script_dbl

	var doubled_scene = PackedScene.new()
	doubled_scene._set_bundled_scene(dbl_bundle)

	return doubled_scene


func _o5f4f10ec(inst):
	var ref_str = "null"
	if (inst):
		ref_str = str("instance_from_id(", inst.get_instance_id(), ")")
	return ref_str


func _oeb55d07e(method_hash):
	return _o7a8a462d._occ9b822f(method_hash) + "\n"


func _oda0c8b54(obj):
	var parsed = null

	if (GutUtils._of8e67282(obj)):
		if (inner_class_registry.has(obj)):
			parsed = _o53665d34.parse(inner_class_registry._o78fc846b(obj), obj)
		else:
			_lgr.error("Doubling Inner Classes requires you register them first.  Call register_inner_classes passing the script that contains the inner class.")
	else:
		parsed = _o53665d34.parse(obj)

	return parsed



func _double(obj, strategy, override_path = null):
	var parsed = _oda0c8b54(obj)
	if (parsed != null):
		return _o0093b2b1(parsed, strategy, override_path, false)


func _oa1d3cd68(obj, strategy, override_path = null):
	var parsed = _oda0c8b54(obj)
	if (parsed != null):
		return _o0093b2b1(parsed, strategy, override_path, true)







func double(obj, strategy = _strategy):
	return _double(obj, strategy)


func _ofcdfba9d(obj, strategy = _strategy):
	return _oa1d3cd68(obj, strategy)



func _o18dee5f4(scene, strategy = _strategy):
	return _oc877f37f(scene, strategy, false)


func _o4393a1a6(scene, strategy = _strategy):
	return _oc877f37f(scene, strategy, true)


func _oac45df2c(which):
	return _double(which, GutUtils.DOUBLE_STRATEGY.INCLUDE_NATIVE)


func _o6279c9da(which):
	return _oa1d3cd68(which, GutUtils.DOUBLE_STRATEGY.INCLUDE_NATIVE)


func _o4a31401c(parent, inner, strategy = _strategy):
	var parsed = _o53665d34.parse(parent, inner)
	return _o0093b2b1(parsed, strategy, null, false)


func _oc63449b6(parent, inner, strategy = _strategy):
	var parsed = _o53665d34.parse(parent, inner)
	return _o0093b2b1(parsed, strategy, null, true)


func _o7675d41d(obj):
	return _o73114f4b(obj, false)


func _o3aa09667(obj):
	return _o73114f4b(obj, true)


func _o333f8c2c(obj, method_name):
	_ignored_methods.add(obj, method_name)
