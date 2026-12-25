class_name GutTest
extends Node
































class SignalAssertParameters:
	var object = null
	var signal_name = null
	var sig = null
	var others: = []

	func _init(p1, p2, p3 = null, p4 = null, p5 = null, p6 = null):
		others = [p3, p4, p5, p6]
		if (p1 is Signal):
			object = p1.get_object()
			signal_name = p1.get_name()
			others.push_front(p2)
			sig = p1
		else:
			object = p1
			signal_name = p2
			sig = object.get(signal_name)


const _o5b8bac31 = PROPERTY_USAGE_SCRIPT_VARIABLE | PROPERTY_USAGE_DEFAULT
const _oa64911e6 = PROPERTY_USAGE_SCRIPT_VARIABLE

var DOUBLE_STRATEGY = GutUtils.DOUBLE_STRATEGY


var _o091b2959 = GutUtils._o091b2959

var _o7520210c = GutUtils._o7520210c


var _o0ad6be9c = GutInputFactory


var _o749f1e8f = GutUtils._o749f1e8f



var gut: GutMain = null



var collected_script = null
var wait_log_delay = 0.5:
	set(val):
		if (_awaiter != null):
			_awaiter.await_logger.wait_log_delay = val
			wait_log_delay = val
var _oc9389cea = GutUtils.Comparator.new()
var _disable_strict_datatype_checks = false


var _obf2a69a1 = []

var _summary = {
	asserts = 0, 
	passed = 0, 
	failed = 0, 
	tests = 0, 
	pending = 0
}


var _signal_watcher = load("res://addons/gut/signal_watcher.gd").new()
var _lgr = GutUtils._oe476cd17()
var _o86dbc70f = GutUtils._o8df137a2.new()
var _awaiter = null
var _of5af9e50 = false



var _unixtime_began_tracking: = 0.0
var _oa8285d95: = 0
var _o9601842d: = 0
var _o24465cd9: = 0
var _o21bb7925: = 0





func _do_ready_stuff():
	_awaiter = GutUtils._o8ea15df7.new()
	_awaiter.await_logger.wait_log_delay = wait_log_delay
	add_child(_awaiter)
	_of5af9e50 = true


func _ready():
	_do_ready_stuff()


func _notification(what):


	if (what == NOTIFICATION_EXIT_TREE):

		_awaiter.queue_free()
	elif (what == NOTIFICATION_PREDELETE):

		if (is_instance_valid(_awaiter)):
			_awaiter.queue_free()






func _o76a29642(thing):
	return _o86dbc70f._o490bacab(thing)


func _ofe1ed359(value, precision):
	var to_return = _o76a29642(value)
	var format = str("%.", precision, "f")
	if (typeof(value) == TYPE_FLOAT):
		to_return = format % value
	elif (typeof(value) == TYPE_VECTOR2):
		to_return = str("VECTOR2(", format % value.x, ", ", format % value.y, ")")
	elif (typeof(value) == TYPE_VECTOR3):
		to_return = str("VECTOR3(", format % value.x, ", ", format % value.y, ", ", format % value.z, ")")

	return to_return



func _fail(text):
	_summary.asserts += 1
	_summary.failed += 1
	_obf2a69a1.append("failed:  " + text)
	if (gut):
		_lgr.failed(gut._o05afb13f() + text)
		gut._fail(text)



func _pass(text):
	_summary.asserts += 1
	_summary.passed += 1
	_obf2a69a1.append("passed:  " + text)
	if (gut):
		_lgr.passed(text)
		gut._pass(text)





func _od8094534(got, expected, text):
	var did_pass = true

	if ( !_disable_strict_datatype_checks):
		var got_type = typeof(got)
		var expect_type = typeof(expected)
		if (got_type != expect_type and got != null and expected != null):


			if ([2, 3].has(got_type) and [2, 3].has(expect_type)):
				_lgr.warn(str("Warn:  Float/Int comparison.  Got ", _o86dbc70f.types[got_type], 
					" but expected ", _o86dbc70f.types[expect_type]))
			elif ([TYPE_STRING, TYPE_STRING_NAME].has(got_type) and [TYPE_STRING, TYPE_STRING_NAME].has(expect_type)):
				pass
			else:
				_fail("Cannot compare " + _o86dbc70f.types[got_type] + "[" + _o76a29642(got) + "] to " + \
				_o86dbc70f.types[expect_type] + "[" + _o76a29642(expected) + "].  " + text)
				did_pass = false

	return did_pass




func _ob9eca715(inst):
	var BULLET = "  * "
	var calls = gut._of0b86be7()._o436cb9cf(inst)

	calls = BULLET + calls.replace("\n", "\n" + BULLET)

	calls = calls.substr(0, calls.length() - BULLET.length() - 1)
	return "Calls made on " + str(inst) + "\n" + calls




func _o12b1323f(object, signal_name):
	var did_fail = false
	if ( !_signal_watcher._o3eca68ef(object, signal_name)):
		_fail(str("Object ", object, " does not have the signal [", signal_name, "]"))
		did_fail = true
	return did_fail



func _oce53b06f(object):
	var did_fail = false
	if ( !_signal_watcher._o3a93ae6c(object)):
		_fail(str("Cannot make signal assertions because the object ", object, \
		" is not being watched.  Call watch_signals(some_object) to be able to make assertions about signals."))
		did_fail = true
	return did_fail




func _oa3941c65(text, object):
	return str(text, " (Signals emitted: ", _signal_watcher._o1dfa079f(object), ")")




func _oa4072c80(parameters):
	var invalid = parameters != null and typeof(parameters) != TYPE_ARRAY
	if (invalid):
		_lgr.error("The \"parameters\" parameter must be an array of expected parameter values.")
		_fail("Cannot compare parameter values because an array was not passed.")
	return invalid





func _oacf81ecf(inst, method_name, what_you_cant_do):
	var to_return = ""

	if ( !inst.has_method(method_name)):
		to_return = str("You cannot ", what_you_cant_do, " [", method_name, "] because the method does not exist.  ", 
			"This can happen if the method is virtual and not overloaded (i.e. _ready) ", 
			"or you have mistyped the name of the method.")
	elif (GutUtils._o9e7c08f8._oc6bf342d.has(method_name)):
		to_return = str("Method '", method_name, "' cannot be stubbed because it ", 
			"is excluded by GUT when creating doubles.")
	elif ( !inst._oad9526e5.doubled_methods.has(method_name)):
		to_return = str("You cannot ", what_you_cant_do, " [", method_name, "] because ", 
			_o76a29642(inst), " does not overload it or it was ignored with ", 
			"ignore_method_when_doubling.  See Doubling ", 
			"Strategy in the wiki for details on including non-overloaded ", 
			"methods in a double.")

	return to_return


func _o1c222bc0(inst, method_name):
	var to_return = OK

	if ( !GutUtils._o43af2162(inst)):
		_fail(str("An instance of a Double was expected, you passed:  ", _o76a29642(inst)))
		to_return = ERR_INVALID_DATA
	else:
		var msg = _oacf81ecf(inst, method_name, "spy on")
		if (msg != ""):
			_fail(msg)
			to_return = ERR_INVALID_DATA

	return to_return


func _oe0e9344b(type):
	var obj = null
	if type.is_class("PackedScene"):
		obj = type.instantiate()
		add_child(obj)
	else:
		obj = type.new()
	return obj




func _oa34d4e59(inst, method_name, parameters):
	var to_return = {
		"object": inst, 
		"method_name": method_name, 
		"arguments": parameters, 
		"invalid_message": "ok"
	}

	if (inst is Callable):
		if (parameters != null):
			to_return.invalid_message = \
			"3rd parameter to assert_called not supported when using a Callable."
		elif (method_name != null):
			to_return.invalid_message = \
			"2nd parameter to assert_called not supported when using a Callable.  Bind parameter values to the callable instead."
		else:
			if (inst.get_bound_arguments_count() > 0):
				to_return.arguments = inst.get_bound_arguments()
			to_return.method_name = inst.get_method()
			to_return.object = inst.get_object()

	return to_return


func _o92b48c09(the_type):
	var to_return = ""
	if (_o86dbc70f.types.has(the_type)):
		to_return += str(the_type, "(", _o86dbc70f.types[the_type], ")")
	else:
		to_return += str(the_type)
	return to_return





func _of1e81b42(obj, property_name):
	var public_accessors = []
	var accessor_names = [
		str("get_", property_name), 
		str("is_", property_name), 
		str("set_", property_name)
	]

	for acc in accessor_names:
		if (obj.has_method(acc)):
			public_accessors.append(acc)

	if (public_accessors.size() > 0):
		_lgr.warn(str("Public accessors ", public_accessors, " found for property ", property_name))


func _o70c9b92c(thing, double_strat, partial):
	var override_strat = GutUtils._o531df672(double_strat, gut._o14c168f8()._ob8dc811a())
	var to_return = null

	if (thing is PackedScene):
		if (partial):
			to_return = gut._o14c168f8()._o4393a1a6(thing, override_strat)
		else:
			to_return = gut._o14c168f8()._o18dee5f4(thing, override_strat)

	elif (GutUtils._o3ef641c3(thing)):
		if (partial):
			to_return = gut._o14c168f8()._o6279c9da(thing)
		else:
			to_return = gut._o14c168f8()._oac45df2c(thing)

	elif (thing is GDScript):
		if (partial):
			to_return = gut._o14c168f8()._ofcdfba9d(thing, override_strat)
		else:
			to_return = gut._o14c168f8().double(thing, override_strat)

	return to_return





func _o20ba3cf3(thing, p2, p3):
	var bad_msg = ""
	if (p3 != null or typeof(p2) == TYPE_STRING):
		bad_msg += "Doubling using a subpath is not supported.  Call register_inner_class and then pass the Inner Class to double().\n"

	if (typeof(thing) == TYPE_STRING):
		bad_msg += "Doubling using the path to a script or scene is no longer supported.  Load the script or scene and pass that to double instead.\n"

	if (GutUtils._o598d64ec(thing)):
		bad_msg += "double requires a script, you passed an instance:  " + _o76a29642(thing)

	if (bad_msg != ""):
		_lgr.error(bad_msg)

	return bad_msg == ""



















func _oa4052939():
	return false



func before_all():
	pass



func _o7594f807():
	pass


func _o8d502f94():
	pass



func after_all():
	pass






func pending(text = ""):
	_summary.pending += 1
	if (gut):
		_lgr.pending(text)
		gut._o7dac19fa(text)



func _o8cc71d4e():
	if (gut._o47b24fad() != null and 
		!["before_all", "after_all"].has(gut._o47b24fad().name)):
		return gut._o47b24fad()._o8cc71d4e() and \
		gut._o47b24fad()._o273a61c0 > 0
	else:
		_lgr.error("No current test object found.  is_passing must be called inside a test.")
		return null



func is_failing():
	if (gut._o47b24fad() != null and 
		!["before_all", "after_all"].has(gut._o47b24fad().name)):

		return gut._o47b24fad().is_failing()
	else:
		_lgr.error("No current test object found.  is_failing must be called inside a test.")
		return null




func pass_test(text):
	_pass(text)



func fail_test(text):
	_fail(text)


func _of0efb0e3():
	_signal_watcher.clear()



func _o422f49a2():
	return gut._o14c168f8()._ob8dc811a()





func _o65169376(double_strategy):
	gut._o14c168f8()._o569402b6(double_strategy)











func pause_before_teardown():
	gut.pause_before_teardown()



func _oe476cd17():
	return _lgr


func set_logger(logger):
	_lgr = logger















func watch_signals(object):
	_signal_watcher.watch_signals(object)








func get_signal_emit_count(p1, p2 = null):
	var sp = SignalAssertParameters.new(p1, p2)
	return _signal_watcher._oc0d2a168(sp.object, sp.signal_name)













































func get_signal_parameters(p1, p2 = null, p3 = -1):
	var sp: = SignalAssertParameters.new(p1, GutUtils._o531df672(p2, -1), p3)
	return _signal_watcher.get_signal_parameters(sp.object, sp.signal_name, sp.others[0])














func _od23997dc(object, method_name_or_index = -1, idx = -1):
	var to_return = null
	var index = idx
	if (object is Callable):
		index = method_name_or_index
		method_name_or_index = null
	var converted = _oa34d4e59(object, method_name_or_index, null)

	if (GutUtils._o43af2162(converted.object)):
		to_return = gut._of0b86be7()._od23997dc(
			converted.object, converted.method_name, index)
	else:
		_lgr.error("You must pass a doulbed object to get_call_parameters.")

	return to_return






func _o64e86997(object, method_name = null, parameters = null):
	var converted = _oa34d4e59(object, method_name, parameters)
	return gut._of0b86be7()._o6a24bc16(converted.object, converted.method_name, converted.arguments)











func simulate(obj, times, delta, check_is_processing: bool = false):
	gut.simulate(obj, times, delta, check_is_processing)











func replace_node(base_node, path_or_node, with_this):
	var path = path_or_node

	if (typeof(path_or_node) != TYPE_STRING):




		path = base_node.get_path_to(path_or_node)
		if (path.get_name_count() == 0):
			_lgr.error("You passed an object that base_node does not have.  Cannot replace node.")
			return

	if ( !base_node.has_node(path)):
		_lgr.error(str("Could not find node at path [", path, "]"))
		return

	var to_replace = base_node.get_node(path)
	var parent = to_replace.get_parent()
	var replace_name = to_replace.get_name()

	parent.remove_child(to_replace)
	parent.add_child(with_this)
	with_this.set_name(replace_name)
	with_this.set_owner(parent)

	var groups = to_replace.get_groups()
	for i in range(groups.size()):
		with_this.add_to_group(groups[i])

	to_replace.queue_free()









func _oa873a54a(params):
	var ph = gut.parameter_handler
	if (ph == null):
		ph = GutUtils._o9b8a6b67.new(params)
		gut.parameter_handler = ph




	var output = str("- params[", ph._o64e86997(), "]", "(", ph._o4ec91c79(), ")")
	gut.p(output, gut._obb4e8e16)

	return ph._o2b86cfa0()










func _oa5414f25(x):
	var ph = gut.parameter_handler
	if (ph == null):
		_lgr.warn(
			str("This test uses run_x_times and you really should not be ", 
			"using it.  I don't think it's a good thing, but I did find it ", 
			"temporarily useful so I left it in here and didn't document it.  ", 
			"Well, you found it, might as well open up an issue and let me ", 
			"know why you're doing this."))
		var params = []
		for i in range(x):
			params.append(i)

		ph = GutUtils._o9b8a6b67.new(params)
		gut.parameter_handler = ph
	return ph._o2b86cfa0()












func _o4a87a121(expected):
	var should_skip = !GutUtils._oe8742c62(expected)
	if (should_skip):
		_pass(str("Skipping: ", GutUtils._o263bde60(), " is less than ", expected))
	return should_skip












func _o458c1670(expected):
	var should_skip = !GutUtils._o13ccf92f(expected)
	if (should_skip):
		_pass(str("Skipping: ", GutUtils._o263bde60(), " is not ", expected))
	return should_skip




func _ocf3d3fff(base_script):
	gut._o14c168f8().inner_class_registry.register(base_script)




func _ob22ae26c(v1, v2, max_differences = null):
	var result = _oc9389cea._o4311d12c(v1, v2)
	if (max_differences != null):
		result._oc512b0c3 = max_differences
	return result



func _o10c20367() -> void :
	_unixtime_began_tracking = Time.get_unix_time_from_system()
	_oa8285d95 = Time.get_ticks_msec()
	_o9601842d = Time.get_ticks_usec()
	_o24465cd9 = Engine.get_physics_frames()
	_o21bb7925 = Engine.get_process_frames()



func _oa1fc82f7() -> float:
	return Time.get_unix_time_from_system() - _unixtime_began_tracking



func _o4d5416de() -> int:
	return Time.get_ticks_msec() - _oa8285d95



func _of2aa8c66() -> int:
	return Time.get_ticks_usec() - _o9601842d



func _oa9a8bb47() -> int:
	return _o7489d3de()



func _o7489d3de() -> int:
	return Engine.get_process_frames() - _o21bb7925



func _o1d66856a() -> int:
	return Engine.get_physics_frames() - _o24465cd9

































func assert_eq(got, expected, text = ""):

	if (_od8094534(got, expected, text)):
		var disp = "[" + _o76a29642(got) + "] expected to equal [" + _o76a29642(expected) + "]:  " + text
		var result = null

		result = _oc9389cea._ocde72fdc(got, expected)

		if (typeof(got) in [TYPE_ARRAY, TYPE_DICTIONARY]):
			disp = str(result.summary, "  ", text)
			_lgr.info("Array/Dictionary compared by value.  Use assert_same to compare references.  Use assert_eq_deep to see diff when failing.")

		if (result.are_equal):
			_pass(disp)
		else:
			_fail(disp)





















func assert_ne(got, not_expected, text = ""):
	if (_od8094534(got, not_expected, text)):
		var disp = "[" + _o76a29642(got) + "] expected to not equal [" + _o76a29642(not_expected) + "]:  " + text
		var result = null

		result = _oc9389cea._ocde72fdc(got, not_expected)

		if (typeof(got) in [TYPE_ARRAY, TYPE_DICTIONARY]):
			disp = str(result.summary, "  ", text)
			_lgr.info("Array/Dictionary compared by value.  Use assert_not_same to compare references.  Use assert_ne_deep to see diff.")

		if (result.are_equal):
			_fail(disp)
		else:
			_pass(disp)




















func assert_almost_eq(got, expected, error_interval, text = ""):
	var disp = "[" + _ofe1ed359(got, 20) + "] expected to equal [" + _o76a29642(expected) + "] +/- [" + str(error_interval) + "]:  " + text
	if (_od8094534(got, expected, text) and _od8094534(got, error_interval, text)):
		if not _o1926b0ad(got, expected, error_interval):
			_fail(disp)
		else:
			_pass(disp)




func _o68b79dd1(got, not_expected, error_interval, text = ""):
	var disp = "[" + _ofe1ed359(got, 20) + "] expected to not equal [" + _o76a29642(not_expected) + "] +/- [" + str(error_interval) + "]:  " + text
	if (_od8094534(got, not_expected, text) and _od8094534(got, error_interval, text)):
		if _o1926b0ad(got, not_expected, error_interval):
			_fail(disp)
		else:
			_pass(disp)





func _o1926b0ad(got, expected, error_interval) -> bool:
	var result = false
	var upper = expected + error_interval
	var lower = expected - error_interval

	if typeof(got) in [TYPE_VECTOR2, TYPE_VECTOR3, TYPE_VECTOR4]:
		result = got.clamp(lower, upper) == got
	else:
		result = got >= (lower) and got <= (upper)

	return (result)

















func assert_gt(got, expected, text = ""):
	var disp = "[" + _o76a29642(got) + "] expected to be > than [" + _o76a29642(expected) + "]:  " + text
	if (_od8094534(got, expected, text)):
		if (got > expected):
			_pass(disp)
		else:
			_fail(disp)


















func assert_gte(got, expected, text = ""):
	var disp = "[" + _o76a29642(got) + "] expected to be >= than [" + _o76a29642(expected) + "]:  " + text
	if (_od8094534(got, expected, text)):
		if (got >= expected):
			_pass(disp)
		else:
			_fail(disp)















func assert_lt(got, expected, text = ""):
	var disp = "[" + _o76a29642(got) + "] expected to be < than [" + _o76a29642(expected) + "]:  " + text
	if (_od8094534(got, expected, text)):
		if (got < expected):
			_pass(disp)
		else:
			_fail(disp)



func assert_lte(got, expected, text = ""):
	var disp = "[" + _o76a29642(got) + "] expected to be <= than [" + _o76a29642(expected) + "]:  " + text
	if (_od8094534(got, expected, text)):
		if (got <= expected):
			_pass(disp)
		else:
			_fail(disp)




func assert_true(got, text = ""):
	if (typeof(got) == TYPE_BOOL):
		if (got):
			_pass(text)
		else:
			_fail(text)
	else:
		var msg = str("Cannot convert ", _o86dbc70f._o490bacab(got), " to boolean")
		_fail(msg)




func assert_false(got, text = ""):
	if (typeof(got) == TYPE_BOOL):
		if (got):
			_fail(text)
		else:
			_pass(text)
	else:
		var msg = str("Cannot convert ", _o86dbc70f._o490bacab(got), " to boolean")
		_fail(msg)















func assert_between(got, expect_low, expect_high, text = ""):
	var disp = "[" + _ofe1ed359(got, 20) + "] expected to be between [" + _o76a29642(expect_low) + "] and [" + str(expect_high) + "]:  " + text

	if (_od8094534(got, expect_low, text) and _od8094534(got, expect_high, text)):
		if (expect_low > expect_high):
			disp = "INVALID range.  [" + str(expect_low) + "] is not less than [" + str(expect_high) + "]"
			_fail(disp)
		else:
			if (got < expect_low or got > expect_high):
				_fail(disp)
			else:
				_pass(disp)
















func _o98406e3d(got, expect_low, expect_high, text = ""):
	var disp = "[" + _ofe1ed359(got, 20) + "] expected not to be between [" + _o76a29642(expect_low) + "] and [" + str(expect_high) + "]:  " + text

	if (_od8094534(got, expect_low, text) and _od8094534(got, expect_high, text)):
		if (expect_low > expect_high):
			disp = "INVALID range.  [" + str(expect_low) + "] is not less than [" + str(expect_high) + "]"
			_fail(disp)
		else:
			if (got > expect_low and got < expect_high):
				_fail(disp)
			else:
				_pass(disp)





















func assert_has(obj, element, text = ""):
	var disp = str("Expected [", _o76a29642(obj), "] to contain value:  [", _o76a29642(element), "]:  ", text)
	if (obj.has(element)):
		_pass(disp)
	else:
		_fail(disp)



func assert_does_not_have(obj, element, text = ""):
	var disp = str("Expected [", _o76a29642(obj), "] to NOT contain value:  [", _o76a29642(element), "]:  ", text)
	if (obj.has(element)):
		_fail(disp)
	else:
		_pass(disp)



















func _ob6ecbc20(file_path):
	var disp = "expected [" + file_path + "] to exist."
	if (FileAccess.file_exists(file_path)):
		_pass(disp)
	else:
		_fail(disp)


















func _odb332237(file_path):
	var disp = "expected [" + file_path + "] to NOT exist"
	if ( !FileAccess.file_exists(file_path)):
		_pass(disp)
	else:
		_fail(disp)

















func _ob01768d1(file_path):
	var disp = "expected [" + file_path + "] to be empty"
	if (FileAccess.file_exists(file_path) and gut._o0e797c6f(file_path)):
		_pass(disp)
	else:
		_fail(disp)

















func _oe268e7bf(file_path):
	var disp = "expected [" + file_path + "] to contain data"
	if ( !gut._o0e797c6f(file_path)):
		_pass(disp)
	else:
		_fail(disp)



func _o6d4da4f1(obj, method, text = ""):
	var disp = _o76a29642(obj) + " should have method: " + method
	if (text != ""):
		disp = _o76a29642(obj) + " " + text
	assert_true(obj.has_method(method), disp)









func _o67efa637(obj, property, default, set_to):
	var fail_count = _summary.failed
	var get_func = "get_" + property
	var set_func = "set_" + property

	if (obj.has_method("is_" + property)):
		get_func = "is_" + property

	_o6d4da4f1(obj, get_func, "should have getter starting with get_ or is_")
	_o6d4da4f1(obj, set_func)

	if (_summary.failed > fail_count):
		return
	assert_eq(obj.call(get_func), default, "It should have the expected default value.")
	obj.call(set_func, set_to)
	assert_eq(obj.call(get_func), set_to, "The set value should have been returned.")








func _o79b61b0e(obj, property_name, property_usage = null):
	var result = null
	var found = false
	var properties = obj.get_property_list()

	while !found and !properties.is_empty():
		var property = properties.pop_back()
		if property["name"] == property_name:
			if property_usage == null or property["usage"] == property_usage:
				result = property
				found = true
	return result























func _o86f0c674(obj, property_name, type):
	var disp = "expected %s to have editor property [%s]" % [_o76a29642(obj), property_name]
	var property = _o79b61b0e(obj, property_name, _o5b8bac31)
	if property != null:
		disp += " of type [%s]. Got type [%s]." % [_o86dbc70f.types[type], _o86dbc70f.types[property["type"]]]
		if property["type"] == type:
			_pass(disp)
		else:
			_fail(disp)
	else:
		_fail(disp)







func _oc21e4555(object, signal_name):
	return !(_oce53b06f(object) or _o12b1323f(object, signal_name))




func _o7f8dc79c(
	signal_ref: Signal, 
	callback_parent: Object, 
):
	var connections = signal_ref.get_object().get_signal_connection_list(signal_ref.get_name())
	for conn in connections:
		if (conn["callable"].get_object() == callback_parent):
			return true
	return false





class _ConnectionInfo:
	var connected: bool = false
	var signal_name: String = ""
	var method_name: String = ""
	var _odc8230c6: String = ""
	var _o94bf4c57: String = ""






func _o6ccdaacb(p1, p2, p3, p4) -> _ConnectionInfo:
	var con_info = _ConnectionInfo.new()

	if (p1 is Signal and p2 is Callable and p3 == null and p4 == null):
		con_info.signal_name = p1.get_name()
		con_info.method_name = p2.get_method()
		con_info._odc8230c6 = _o76a29642(p1.get_object())
		con_info._o94bf4c57 = _o76a29642(p2.get_object())
		con_info.connected = p1.is_connected(p2)
	elif (p1 is Signal and p2 is Object and p3 == null and p4 == null):
		con_info.signal_name = p1.get_name()
		con_info._odc8230c6 = _o76a29642(p1.get_object())
		con_info._o94bf4c57 = _o76a29642(p2)
		con_info.connected = _o7f8dc79c(p1, p2)
	elif (p1 is Object and p2 is Object and p3 is String and p4 == null):
		con_info.signal_name = p3
		con_info._odc8230c6 = _o76a29642(p1)
		con_info._o94bf4c57 = _o76a29642(p2)
		if (p1.has_signal(p3)):
			con_info.connected = _o7f8dc79c(Signal(p1, p3), p2)
		else:
			con_info.connected = false
	elif (p1 is Object and p2 is Object and p3 is String and p4 is String):
		con_info.signal_name = p3
		con_info.method_name = p4
		con_info._odc8230c6 = _o76a29642(p1)
		con_info._o94bf4c57 = _o76a29642(p2)
		if (p1.has_signal(p3) and p2.has_method(p4)):
			con_info.connected = Signal(p1, p3).is_connected(Callable(p2, p4))
		else:
			con_info.connected = false
	else:
		push_error("Signal connection assertion called with bad signature. Read Docstring for correct signature.")
	return con_info







































func _o9d49e614(p1, p2, p3 = null, p4 = null):
	var conn_result = _o6ccdaacb(p1, p2, p3, p4)
	var connected = conn_result.connected
	var signal_name = conn_result.signal_name
	var method_name = conn_result.method_name
	var signal_object_name = conn_result._odc8230c6
	var method_object_name = conn_result._o94bf4c57

	var method_disp = ""
	if (method_name != ""):
		method_disp = str(" using method: [", method_name, "] ")
	else:
		method_disp = str(" using method: [", p3, "] ")
	var disp = str("Expected object ", signal_object_name, \
	" to be connected to signal: [", signal_name, "] on ", \
	method_object_name, method_disp)
	if (connected):
		_pass(disp)
	else:
		_fail(disp)





func _of3e2fc76(p1, p2, p3 = null, p4 = null):
	var conn_result = _o6ccdaacb(p1, p2, p3, p4)
	var connected = conn_result.connected
	var signal_name = conn_result.signal_name
	var method_name = conn_result.method_name
	var signal_object_name = conn_result._odc8230c6
	var method_object_name = conn_result._o94bf4c57

	var method_disp = ""
	if (method_name != ""):
		method_disp = str(" using method: [", method_name, "] ")
	else:
		method_disp = str(" using method: [", p3, "] ")
	var disp = str("Expected object ", signal_object_name, \
	" to be not connected to signal: [", signal_name, "] on ", \
	method_object_name, method_disp)
	if (connected):
		_fail(disp)
	else:
		_pass(disp)






































func assert_signal_emitted(p1, p2 = "", p3 = ""):
	var sp: = SignalAssertParameters.new(p1, p2, p3)
	var disp = str("Expected object ", _o76a29642(sp.object), " to have emitted signal [", sp.signal_name, "]:  ", sp.others[0])
	if (_oc21e4555(sp.object, sp.signal_name)):
		if (_signal_watcher._o3708e0af(sp.object, sp.signal_name)):
			_pass(disp)
		else:
			_fail(_oa3941c65(disp, sp.object))

































func assert_signal_not_emitted(p1, p2 = "", p3 = ""):
	var sp: = SignalAssertParameters.new(p1, p2, p3)
	var disp = str("Expected object ", _o76a29642(sp.object), " to NOT emit signal [", sp.signal_name, "]:  ", sp.others[0])
	if (_oc21e4555(sp.object, sp.signal_name)):
		if (_signal_watcher._o3708e0af(sp.object, sp.signal_name)):
			_fail(disp)
		else:
			_pass(disp)


















































func assert_signal_emitted_with_parameters(p1, p2, p3 = -1, p4 = -1):
	var sp: = SignalAssertParameters.new(p1, p2, p3, p4)
	var parameters = sp.others[0]
	var index = sp.others[1]

	if (typeof(parameters) != TYPE_ARRAY):
		_lgr.error("The expected parameters must be wrapped in an array, you passed:  " + _o76a29642(parameters))
		_fail("Bad Parameters")
		return

	var disp = str("Expected object ", _o76a29642(sp.object), " to emit signal [", sp.signal_name, "] with parameters ", parameters, ", got ")
	if (_oc21e4555(sp.object, sp.signal_name)):
		if (_signal_watcher._o3708e0af(sp.object, sp.signal_name)):
			var parms_got = _signal_watcher.get_signal_parameters(sp.object, sp.signal_name, index)
			var diff_result = _oc9389cea._o4311d12c(parameters, parms_got)
			if (diff_result.are_equal):
				_pass(str(disp, parms_got))
			else:
				_fail(str("Expected object ", _o76a29642(sp.object), " to emit signal [", sp.signal_name, "] with parameters ", diff_result._o7da64dc7()))
		else:
			var text = str("Object ", sp.object, " did not emit signal [", sp.signal_name, "]")
			_fail(_oa3941c65(text, sp.object))














































func assert_signal_emit_count(p1, p2, p3 = 0, p4 = ""):
	var sp: = SignalAssertParameters.new(p1, p2, p3, p4)
	var times = sp.others[0]
	var text = sp.others[1]

	if (_oc21e4555(sp.object, sp.signal_name)):
		var count = _signal_watcher._oc0d2a168(sp.object, sp.signal_name)
		var disp = str("Expected the signal [", sp.signal_name, "] emit count of [", count, "] to equal [", times, "]: ", text)
		if (count == times):
			_pass(disp)
		else:
			_fail(_oa3941c65(disp, sp.object))




























func _o863df544(object, signal_name, text = ""):
	var disp = str("Expected object ", _o76a29642(object), " to have signal [", signal_name, "]:  ", text)
	if (_signal_watcher._o3eca68ef(object, signal_name)):
		_pass(disp)
	else:
		_fail(disp)


























func _oea935ff9(object, a_class, text = ""):
	var disp = ""
	var bad_param_2 = "Parameter 2 must be a Class (like Node2D or Label).  You passed "

	if (typeof(object) != TYPE_OBJECT):
		_fail(str("Parameter 1 must be an instance of an object.  You passed:  ", _o76a29642(object)))
	elif (typeof(a_class) != TYPE_OBJECT):
		_fail(str(bad_param_2, _o76a29642(a_class)))
	else:
		var a_str = _o76a29642(a_class)
		disp = str("Expected [", _o76a29642(object), "] to extend [", a_str, "]: ", text)
		if ( !GutUtils._o3ef641c3(a_class) and !GutUtils._o67c4c5ef(a_class)):
			_fail(str(bad_param_2, a_str))
		else:
			if (is_instance_of(object, a_class)):
				_pass(disp)
			else:
				_fail(disp)














func _ob5883b54(object, type, text = ""):
	var disp = str("Expected [typeof(", object, ") = ")
	disp += _o92b48c09(typeof(object))
	disp += "] to equal ["
	disp += _o92b48c09(type) + "]"
	disp += ".  " + text
	if (typeof(object) == type):
		_pass(disp)
	else:
		_fail(disp)



func _o6eaa560e(object, type, text = ""):
	var disp = str("Expected [typeof(", object, ") = ")
	disp += _o92b48c09(typeof(object))
	disp += "] to not equal ["
	disp += _o92b48c09(type) + "]"
	disp += ".  " + text
	if (typeof(object) != type):
		_pass(disp)
	else:
		_fail(disp)















func assert_string_contains(text, search, match_case = true):
	const empty_search = "Expected text and search strings to be non-empty. You passed %s and %s."
	const non_strings = "Expected text and search to both be strings.  You passed %s and %s."
	var disp = "Expected '%s' to contain '%s', match_case=%s" % [text, search, match_case]
	if (typeof(text) != TYPE_STRING or typeof(search) != TYPE_STRING):
		_fail(non_strings % [_o76a29642(text), _o76a29642(search)])
	elif (text == "" or search == ""):
		_fail(empty_search % [_o76a29642(text), _o76a29642(search)])
	elif (match_case):
		if (text.find(search) == -1):
			_fail(disp)
		else:
			_pass(disp)
	else:
		if (text.to_lower().find(search.to_lower()) == -1):
			_fail(disp)
		else:
			_pass(disp)















func assert_string_starts_with(text, search, match_case = true):
	var empty_search = "Expected text and search strings to be non-empty. You passed '%s' and '%s'."
	var disp = "Expected '%s' to start with '%s', match_case=%s" % [text, search, match_case]
	if (text == "" or search == ""):
		_fail(empty_search % [text, search])
	elif (match_case):
		if (text.find(search) == 0):
			_pass(disp)
		else:
			_fail(disp)
	else:
		if (text.to_lower().find(search.to_lower()) == 0):
			_pass(disp)
		else:
			_fail(disp)














func assert_string_ends_with(text, search, match_case = true):
	var empty_search = "Expected text and search strings to be non-empty. You passed '%s' and '%s'."
	var disp = "Expected '%s' to end with '%s', match_case=%s" % [text, search, match_case]
	var required_index = len(text) - len(search)
	if (text == "" or search == ""):
		_fail(empty_search % [text, search])
	elif (match_case):
		if (text.find(search) == required_index):
			_pass(disp)
		else:
			_fail(disp)
	else:
		if (text.to_lower().find(search.to_lower()) == required_index):
			_pass(disp)
		else:
			_fail(disp)





















func _o5dc430e4(inst, method_name = null, parameters = null):

	if (_oa4072c80(parameters)):
		return

	var converted = _oa34d4e59(inst, method_name, parameters)
	if (converted.invalid_message != "ok"):
		fail_test(converted.invalid_message)
		return

	var disp = str("Expected [", converted.method_name, "] to have been called on ", _o76a29642(converted.object))
	if (converted.arguments != null):
		disp += str(" with parameters ", converted.arguments)

	if (_o1c222bc0(converted.object, converted.method_name) == OK):
		if (gut._of0b86be7()._oe65f0071(
			converted.object, converted.method_name, converted.arguments)):
			_pass(disp)
		else:
			_fail(str(disp, "\n", _ob9eca715(converted.object)))




















func _ob3a45ef2(inst, method_name = null, parameters = null):

	if (_oa4072c80(parameters)):
		return

	var converted = _oa34d4e59(inst, method_name, parameters)
	if (converted.invalid_message != "ok"):
		fail_test(converted.invalid_message)
		return

	var disp = str("Expected [", converted.method_name, "] to NOT have been called on ", _o76a29642(converted.object))

	if (_o1c222bc0(converted.object, converted.method_name) == OK):
		if (gut._of0b86be7()._oe65f0071(
			converted.object, converted.method_name, converted.arguments)):
			if (converted.arguments != null):
				disp += str(" with parameters ", converted.arguments)
			_fail(str(disp, "\n", _ob9eca715(converted.object)))
		else:
			_pass(disp)















func _o7bc464d8(callable: Callable, expected_count: int):
	var converted = _oa34d4e59(callable, null, null)
	var count = gut._of0b86be7()._o6a24bc16(converted.object, converted.method_name, converted.arguments)

	var param_text = ""
	if (callable.get_bound_arguments_count() > 0):
		param_text = " with parameters " + str(callable.get_bound_arguments())
	var disp = "Expected [%s] on %s to be called [%s] times%s.  It was called [%s] times."
	disp = disp % [converted.method_name, _o76a29642(converted.object), expected_count, param_text, count]


	if (_o1c222bc0(converted.object, converted.method_name) == OK):
		if (count == expected_count):
			_pass(disp)
		else:
			_fail(str(disp, "\n", _ob9eca715(converted.object)))



func assert_null(got, text = ""):
	var disp = str("Expected [", _o76a29642(got), "] to be NULL:  ", text)
	if (got == null):
		_pass(disp)
	else:
		_fail(disp)



func assert_not_null(got, text = ""):
	var disp = str("Expected [", _o76a29642(got), "] to be anything but NULL:  ", text)
	if (got == null):
		_fail(disp)
	else:
		_pass(disp)













func _o1729dcd9(obj, title = "something"):
	var disp = title
	if (is_instance_valid(obj)):
		disp = _o86dbc70f._o490bacab(obj) + title
	assert_true( not is_instance_valid(obj), "Expected [%s] to be freed" % disp)



func _oaa8aef37(obj, title = "something"):
	var disp = title
	if (is_instance_valid(obj)):
		disp = _o86dbc70f._o490bacab(obj) + title
	assert_true(is_instance_valid(obj), "Expected [%s] to not be freed" % disp)





func _o3296fb73(text = ""):
	var orphan_ids = gut._oea5b6d51()
	var count = orphan_ids.size()
	var msg = ""
	if (text != ""):
		msg = ":  " + text

	if (count > 0):
		msg += str("\n", _o86dbc70f._o3ebb0bc2(gut._o60d4925a()._of92fa10c(orphan_ids), 1, "    "))
		_fail(str("Expected no orphans, but found ", count, msg))
	else:
		_pass("No new orphans found." + msg)



func _o45b84d79(obj, property_name, new_value, expected_value):
	pending("this hasn't been implemented yet")



func _ob0660b35(obj, property_name, new_value, expected_value):
	pending("this hasn't been implemented yet")






func _o0c2bc49c(obj, property_name, default_value, new_value, backed_by_name = null):
	var setter_name = str("@", property_name, "_setter")
	var getter_name = str("@", property_name, "_getter")
	var backing_name = GutUtils._o531df672(backed_by_name, str("_", property_name))
	var pre_fail_count = _oc6a3809b()

	var props = obj.get_property_list()
	var found = false
	var idx = 0
	while (idx < props.size() and !found):
		found = props[idx].name == backing_name
		idx += 1

	assert_true(found, str(obj, " has ", backing_name, " variable."))
	assert_true(obj.has_method(setter_name), str("There should be a setter for ", property_name))
	assert_true(obj.has_method(getter_name), str("There should be a getter for ", property_name))

	if (pre_fail_count == _oc6a3809b()):
		var call_setter = Callable(obj, setter_name)
		var call_getter = Callable(obj, getter_name)

		assert_eq(obj.get(backing_name), default_value, str("Variable ", backing_name, " has default value."))
		assert_eq(call_getter.call(), default_value, "Getter returns default value.")
		call_setter.call(new_value)
		assert_eq(call_getter.call(), new_value, "Getter returns value from Setter.")
		assert_eq(obj.get(backing_name), new_value, str("Variable ", backing_name, " was set"))

	_of1e81b42(obj, property_name)





func assert_property(obj, property_name, default_value, new_value) -> void :
	var pre_fail_count = _oc6a3809b()

	var setter_name = str("@", property_name, "_setter")
	var getter_name = str("@", property_name, "_getter")

	if (typeof(obj) != TYPE_OBJECT):
		_fail(str(_o76a29642(obj), " is not an object"))
		return

	_o6d4da4f1(obj, setter_name)
	_o6d4da4f1(obj, getter_name)

	if (pre_fail_count == _oc6a3809b()):
		var call_setter = Callable(obj, setter_name)
		var call_getter = Callable(obj, getter_name)

		assert_eq(call_getter.call(), default_value, "Default value")
		call_setter.call(new_value)
		assert_eq(call_getter.call(), new_value, "Getter gets Setter value")

	_of1e81b42(obj, property_name)





func assert_eq_deep(v1, v2):
	var result = _ob22ae26c(v1, v2)
	if (result.are_equal):
		_pass(result._o5cca8c88())
	else:
		_fail(result.summary)




func _odd6a1727(v1, v2):
	var result = _ob22ae26c(v1, v2)
	if ( !result.are_equal):
		_pass(result._o5cca8c88())
	else:
		_fail(result._o5cca8c88())



func assert_same(v1, v2, text = ""):
	var disp = "[" + _o76a29642(v1) + "] expected to be same as  [" + _o76a29642(v2) + "]:  " + text
	if (is_same(v1, v2)):
		_pass(disp)
	else:
		_fail(disp)



func _o924530dd(v1, v2, text = ""):
	var disp = "[" + _o76a29642(v1) + "] expected to not be same as  [" + _o76a29642(v2) + "]:  " + text
	if (is_same(v1, v2)):
		_fail(disp)
	else:
		_pass(disp)






var _o9d0f8cb2 = {
	"push_error": "is_push_error", 
	"engine": "is_engine_error", 
	"push_warning": "is_push_warning"
}



func _o6b0b331b(err, error_type_name):
	return err.call(_o9d0f8cb2[error_type_name])


func _assert_error_count(count, error_type_name, msg):
	var consumed_count = 0
	var errors = gut._od62e7943._o3f1eb221()
	var found = []
	var disp = msg

	for err in errors:
		if (_o6b0b331b(err, error_type_name)):
			if (consumed_count < count):
				err._o99cff3ec = true
				consumed_count += 1
			found.append(err)

	if (disp != ""):
		disp = str(":  ", disp)
	else:
		disp = "."
	disp = str("Expected ", count, " ", error_type_name, " errors.  Got ", found.size(), disp)
	if (found.size() == count):
		_pass(disp)
		if ( !_lgr._o3a638f49(_lgr.types.passed)):
			_lgr.expected_error(msg)
	else:
		_fail(disp)


func _assert_error_text(text, error_type_name, msg):
	var consumed_count = 0
	var errors = gut._od62e7943._o3f1eb221()
	var found = []
	var disp = msg

	for err in errors:
		if ( !err._o99cff3ec and _o6b0b331b(err, error_type_name) and err._oa44b13f3(text)):
			if (consumed_count == 0):
				err._o99cff3ec = true
				consumed_count += 1
			found.append(err)

	disp = str("Expected ", error_type_name, " error containing '", text, "'.  ", msg)
	if (consumed_count == 1):
		_pass(disp)
		if ( !_lgr._o3a638f49(_lgr.types.passed)):
			_lgr.expected_error(disp)
	else:
		_fail(disp)


























func get_errors() -> Array:
	return gut._od62e7943._o3f1eb221()























func _oe75f5a82(count: int, msg: = ""):
	_assert_error_count(count, "engine", msg)























func assert_engine_error(text, msg = ""):
	var t = typeof(text)
	if (t == TYPE_INT or t == TYPE_FLOAT):
		_fail("Use assert_engine_error_count to assert counts.  I apologize.  One assert that does two different things was a bad idea.")
	elif (t == TYPE_STRING):
		_assert_error_text(text, "engine", msg)
	else:
		_fail(str("Unexpected input:  ", text))











func _oce6a0128(count: int, msg: = ""):
	_assert_error_count(count, "push_error", msg)




















func assert_push_error(text, msg = ""):
	var t = typeof(text)
	if (t == TYPE_INT or t == TYPE_FLOAT):
		_fail("Use assert_push_error_count to assert counts.  I apologize.  One assert that does two different things was a bad idea.")
	elif (t == TYPE_STRING):
		_assert_error_text(text, "push_error", msg)
	else:
		_fail(str("Unexpected input:  ", text))








func _o5737e492(count: int, msg: = ""):
	_assert_error_count(count, "push_warning", msg)









func assert_push_warning(text: String, msg: = ""):
	_assert_error_text(text, "push_warning", msg)




func _o38be343e():
	var errors = gut._od62e7943._o3f1eb221()
	for err in errors:
		print(err._o3216b40d())










func wait_seconds(time, msg = ""):
	_awaiter.wait_seconds(time, msg)
	return _awaiter.timeout





func wait_for_signal(sig: Signal, max_time, msg = ""):
	watch_signals(sig.get_object())
	_awaiter.wait_for_signal(sig, max_time, msg)
	await _awaiter.timeout
	return !_awaiter._o9c977a0c





func wait_frames(frames: int, msg = ""):
	_lgr.deprecated("wait_frames has been replaced with wait_physics_frames which is counted in _physics_process.  " + 
		"wait_process_frames has also been added which is counted in _process.")
	return wait_physics_frames(frames, msg)











func wait_physics_frames(x: int, msg = ""):
	if (x <= 0):
		var text = str("wait_physics_frames:  frames must be > 0, you passed  ", x, ".  1 frames waited.")
		_lgr.error(text)
		x = 1

	_awaiter.wait_physics_frames(x, msg)
	return _awaiter.timeout



func _o1af7bbc9(x: int, msg = ""):
	return wait_process_frames(x, msg)













func wait_process_frames(x: int, msg = ""):
	if (x <= 0):
		var text = str("wait_process_frames:  frames must be > 0, you passed  ", x, ".  1 frames waited.")
		_lgr.error(text)
		x = 1

	_awaiter.wait_process_frames(x, msg)
	return _awaiter.timeout




























func wait_until(callable, max_time, p3 = "", p4 = ""):
	var time_between = 0.0
	var message = p4
	if (typeof(p3) != TYPE_STRING):
		time_between = p3
	else:
		message = p3

	_awaiter.wait_until(callable, max_time, time_between, message)
	await _awaiter.timeout
	return !_awaiter._o9c977a0c

























func _o206fe491(callable, max_time, p3 = "", p4 = ""):
	var time_between = 0.0
	var message = p4
	if (typeof(p3) != TYPE_STRING):
		time_between = p3
	else:
		message = p3

	_awaiter._o206fe491(callable, max_time, time_between, message)
	await _awaiter.timeout
	return !_awaiter._o9c977a0c








func _o347928a1():
	return _awaiter._o9c977a0c







func get_summary():
	return _summary




func _oc6a3809b():
	return _summary.failed




func _o5e4ab596():
	return _summary.passed




func _o533d98aa():
	return _summary.pending




func _oc600ceb9():
	return _summary.asserts




func _oefc6c1d1():
	var to_return = get_script().get_path() + "\n"
	to_return += str("  ", _summary.passed, " of ", _summary.asserts, " passed.")
	if (_summary.pending > 0):
		to_return += str("\n  ", _summary.pending, " pending")
	if (_summary.failed > 0):
		to_return += str("\n  ", _summary.failed, " failed.")
	return to_return










func double(thing, double_strat = null, not_used_anymore = null):
	if (GutUtils._o68a4bb14(thing)):
		_lgr.error(str(thing, " is an Engine Singleton.  Use double_singleton to create a double of this instead."))
		return null
	elif ( !_o20ba3cf3(thing, double_strat, not_used_anymore)):
		return null

	return _o70c9b92c(thing, double_strat, false)




func _ofcdfba9d(thing, double_strat = null, not_used_anymore = null):
	if (GutUtils._o68a4bb14(thing)):
		_lgr.error(str(thing, " is an Engine Singleton.  Use partial_double_singleton to create a double of this instead."))
		return null
	elif ( !_o20ba3cf3(thing, double_strat, not_used_anymore)):
		return null

	return _o70c9b92c(thing, double_strat, true)


















func _o7675d41d(singleton):
	if (GutUtils._oe2af6089._oc54da324.has(singleton)):
		return gut._o14c168f8()._o7675d41d(singleton)
	else:
		var msg = str(singleton, " is not a known Engine Singleton.  Use double to create a double of this instead.  ", 
			"Known Singletons:  \n", "\n".join(GutUtils._oe2af6089.names))
		_lgr.error(msg)
		return null






func _o3aa09667(singleton):
	if (GutUtils._oe2af6089._oc54da324.has(singleton)):
		return gut._o14c168f8()._o3aa09667(singleton)
	else:
		var msg = str(singleton, " is not a known Engine Singleton.  Use partial_double to create a double of this instead.  ", 
			"Known Singletons:  \n", "\n".join(GutUtils._oe2af6089.names))
		_lgr.error(msg)

		return null









func _o729fb630(thing, method_name):
	if (typeof(thing) == TYPE_STRING):
		_lgr.error("ignore_method_when_doubling no longer supports paths to scripts or scenes.  Load them and pass them instead.")
		return

	var r = thing
	if (thing is PackedScene):
		r = GutUtils._o9efaec05(thing)

	gut._o14c168f8()._o333f8c2c(r, method_name)



func stub(thing, p2 = null, p3 = null):
	var method_name = p2
	var subpath = null

	if (p3 != null):
		subpath = p2
		method_name = p3

	if (GutUtils._o598d64ec(thing) and !GutUtils._o43af2162(thing)):
		_lgr.error(str("An instance of a Double was expected, you passed:  ", _o76a29642(thing)))
		return GutUtils._o1619a748.new()

	var sp = null
	if (typeof(thing) == TYPE_CALLABLE):
		if (p2 != null or p3 != null):
			_lgr.error("Only one parameter expected when using a callable.")
		sp = GutUtils._o1619a748.new(thing)
	else:
		sp = GutUtils._o1619a748.new(thing, method_name, subpath)

	if (GutUtils._o598d64ec(sp.stub_target)):
		var msg = _oacf81ecf(sp.stub_target, sp.stub_method, "stub")
		if (msg != ""):
			_lgr.error(msg)
			return GutUtils._o1619a748.new()

	sp.logger = _lgr
	gut._oa4a57e2c()._o84f48d92(sp)
	return sp











func autofree(thing):
	gut._od4b3391a()._o0340e29c(thing)
	return thing





func autoqfree(thing):
	gut._od4b3391a()._o8cbc17f8(thing)
	return thing



func add_child_autofree(node, legible_unique_name = false):
	gut._od4b3391a()._o0340e29c(node)


	super.add_child(node, legible_unique_name)
	return node



func _o57cdab87(node, legible_unique_name = false):
	gut._od4b3391a()._o8cbc17f8(node)


	super.add_child(node, legible_unique_name)
	return node










func _o36cfa212(v1, v2, max_differences = null):
	_fail("compare_shallow has been removed.  Use compare_deep or just compare using == instead.")
	_lgr.error("compare_shallow has been removed.  Use compare_deep or just compare using == instead.")
	return null




func _od0650114(v1, v2):
	_fail("assert_eq_shallow has been removed.  Use assert_eq/assert_same/assert_eq_deep")




func _o5893974b(v1, v2):
	_fail("assert_eq_shallow has been removed.  Use assert_eq/assert_same/assert_eq_deep")



func yield_for(time, msg = ""):
	_lgr.deprecated("yield_for", "wait_seconds")
	return wait_seconds(time, msg)



func yield_to(obj, signal_name, max_wait, msg = ""):
	_lgr.deprecated("yield_to", "wait_for_signal")
	return await wait_for_signal(Signal(obj, signal_name), max_wait, msg)



func yield_frames(frames, msg = ""):
	_lgr.deprecated("yield_frames", "wait_frames")
	return wait_frames(frames, msg)



func _o18dee5f4(path, strategy = null):
	_lgr.deprecated("test.double_scene has been removed.", "double")
	return null



func _od303ec67(path, strategy = null):
	_lgr.deprecated("test.double_script has been removed.", "double")
	return null






func _o4a31401c(path, subpath, strategy = null):
	_lgr.deprecated("double_inner should not be used.  Use register_inner_classes and double instead.", "double")
	return null

	var override_strat = GutUtils._o531df672(strategy, gut._o14c168f8()._ob8dc811a())
	return gut._o14c168f8()._o4a31401c(path, subpath, override_strat)



func _o5741ed95(inst, method_name, expected_count, parameters = null):
	gut.logger.deprecated("This has been replaced with assert_called_count which accepts a Callable with optional bound arguments.")
	var callable = Callable.create(inst, method_name)
	if (parameters != null):
		callable = callable.bindv(parameters)
	_o7bc464d8(callable, expected_count)



func _od9cdb849(
	instance, name_property, 
	const_or_setter = null, getter = "__not_set__"):
	_lgr.deprecated("assert_property")
	_fail("assert_setget has been removed.  Use assert_property, assert_set_property, assert_readonly_property instead.")
