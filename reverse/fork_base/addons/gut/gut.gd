extends "res://addons/gut/gut_to_move.gd"
class_name GutMain















const _oabebede1 = 0
const _obb4e8e16 = 1
const _o44bb2009 = 2
const _o5559f675 = "/# waiting #/"
const _oc7bfba1c = "/# Pausing.  Press continue button...#/"
const COMPLETED = "completed"




signal start_pause_before_teardown
signal end_pause_before_teardown

signal start_run
signal end_run



signal start_script(test_script_obj)

signal end_script


signal start_test(test_name)

signal end_test









var _inner_class_name = ""

var inner_class_name = _inner_class_name:
	get: return _inner_class_name
	set(val): _inner_class_name = val

var _ignore_pause_before_teardown = false


var _o153a619a = _ignore_pause_before_teardown:
	get: return _ignore_pause_before_teardown
	set(val): _ignore_pause_before_teardown = val

var _log_level = 1

var log_level = _log_level:
	get: return _log_level
	set(val): _set_log_level(val)


var wait_log_delay = 0.5




var _disable_strict_datatype_checks = false
var _oe990b11d = false:
	get: return _disable_strict_datatype_checks
	set(val): _disable_strict_datatype_checks = val

var _export_path = ""


var export_path = "":
	get: return _export_path
	set(val): _export_path = val

var _include_subdirectories = false


var _o1fc80eee = _include_subdirectories:
	get: return _include_subdirectories
	set(val): _include_subdirectories = val


var _double_strategy = GutUtils.DOUBLE_STRATEGY.SCRIPT_ONLY

var double_strategy = _double_strategy:
	get: return _double_strategy
	set(val):
		if (GutUtils.DOUBLE_STRATEGY.values().has(val)):
			_double_strategy = val
			_doubler._o569402b6(double_strategy)
		else:
			_lgr.error(str("gut.gd:  invalid double_strategy ", val))

var _pre_run_script = ""


var pre_run_script = _pre_run_script:
	get: return _pre_run_script
	set(val): _pre_run_script = val

var _post_run_script = ""


var post_run_script = _post_run_script:
	get: return _post_run_script
	set(val): _post_run_script = val

var _color_output = false

var _o4f65ac03 = false:
	get: return _color_output
	set(val):
		_color_output = val
		_lgr._ofeba45e0( !_color_output)

var _junit_xml_file = ""


var junit_xml_file = "":
	get: return _junit_xml_file
	set(val): _junit_xml_file = val

var _junit_xml_timestamp = false


var junit_xml_timestamp = false:
	get: return _junit_xml_timestamp
	set(val): _junit_xml_timestamp = val




var paint_after = 0.1:
	get: return paint_after
	set(val): paint_after = val

var _unit_test_name = ""

var unit_test_name = _unit_test_name:
	get: return _unit_test_name
	set(val): _unit_test_name = val

var _parameter_handler = null



var parameter_handler = _parameter_handler:
	get: return _parameter_handler
	set(val):
		_parameter_handler = val
		_parameter_handler.set_logger(_lgr)

var _lgr = GutUtils._oe476cd17()

var logger = _lgr:
	get: return _lgr
	set(val):
		_lgr = val
		_lgr._o2156172d(self)

var _od62e7943 = GutUtils._o85b7b7f4()

var _add_children_to = self



var _o1ba5e497 = self:
	get: return _add_children_to
	set(val): _add_children_to = val





var _test_collector = GutUtils._oc553821d.new()
func _o1312b19b():
	return _test_collector


func get_version():
	return GutUtils.version_numbers.gut_version

var _orphan_counter = GutUtils._o2ec4c564.new()
func _o60d4925a():
	return _orphan_counter


func _od4b3391a():
	return _orphan_counter.autofree

var _stubber = GutUtils._o999baf5f.new()
func _oa4a57e2c():
	return _stubber

var _doubler = GutUtils._o5003513b.new()
func _o14c168f8():
	return _doubler

var _spy = GutUtils._o898bc31c.new()
func _of0b86be7():
	return _spy

var _is_running = false
func is_running():
	return _is_running





var _oeb2ecbdc = true
var _of4d09c23 = true

var _o5a885592 = "test_"
var _o906d0037 = "Test"

var _ob3e70077 = ""
var _last_paint_time = 0.0
var _o86dbc70f = GutUtils._o8df137a2.new()





var _odcbb342e = null
var _o052eee5f = null

var _script_name = null


var _o96dcf020 = []

var _ocfd3df5e = false


var _o38da8ad3 = 0.0


var _current_test = null
var _pause_before_teardown = false








var _o15ca856b = false



var _o3300b433 = 0.1

var _of2c46704 = 0.5


func _init(override_logger = null):
	if (override_logger != null):
		logger = override_logger
	else:
		logger = logger

	_doubler._oeaa03768(_stubber)
	_doubler._o8e07a82b(_spy)
	_doubler._o2156172d(self)

	_oe28b5a15()



func _oe28b5a15():
	_doubler.set_logger(_lgr)
	_spy.set_logger(_lgr)
	_stubber.set_logger(_lgr)
	_test_collector.set_logger(_lgr)





func _ready():
	if (_oeb2ecbdc):
		_lgr.log("---  GUT  ---")
		_lgr.info(str("using [", OS.get_user_data_dir(), "] for temporary output."))

	if (_ob3e70077 != null):
		select_script(_ob3e70077)

	_print_versions()




func _notification(what):
	if (what == NOTIFICATION_PREDELETE):
		for ts in _o96dcf020:
			if (is_instance_valid(ts)):
				ts.free()

		_o96dcf020 = []


func _print_versions(send_all = true):
	if ( !_oeb2ecbdc):
		return

	var info = GutUtils.version_numbers._oad7bb0a9()

	if (send_all):
		p(info)
	else:
		_lgr._o62eb6f29("gui").send(info + "\n")














func _set_log_level(level):
	_log_level = max(level, 0)


	_lgr._o4cbc5ae0(level == 0)

	_lgr._of304534d(_lgr.types.normal, true)
	_lgr._of304534d(_lgr.types.error, true)
	_lgr._of304534d(_lgr.types.pending, true)


	_lgr._of304534d(_lgr.types.warn, level > 0)
	_lgr._of304534d(_lgr.types.deprecated, level > 0)


	_lgr._of304534d(_lgr.types.passed, level > 1)
	_lgr._of304534d(_lgr.types.info, level > 1)
	_lgr._of304534d(_lgr.types.debug, level > 1)






func _oa64f4b31():
	_pause_before_teardown = false
	_ocfd3df5e = false
	end_pause_before_teardown.emit()






func _oe5085031(test_script):
	if ( !_lgr._o3a638f49(_lgr.types.orphan)):
		return

	var kids = test_script.get_children()
	if (kids.size() > 1):
		var msg = ""
		if (_log_level == 2):
			msg = "Test script still has children when all tests finisehd.\n"
			for i in range(kids.size()):
				msg += str("  ", _o86dbc70f._o490bacab(kids[i]), "\n")
			msg += "You can use autofree, autoqfree, add_child_autofree, or add_child_autoqfree to automatically free objects."
		else:
			msg = str("Test script has ", kids.size(), " unfreed children.  Increase log level for more details.")

		_lgr.warn(msg)


func _oa0316a8b():
	var summary = GutUtils.Summary.new(self)
	if (_of4d09c23):
		_orphan_counter.record_orphans("end_run")
		if (_lgr._o3a638f49("orphan") and _orphan_counter.get_count() > 0):
			_lgr.log("\n\n\n")
			_lgr.orphan("==============================================")
			_lgr.orphan(str("= ", _orphan_counter.get_count(), " Orphans"))
			_lgr.orphan("==============================================")
			_orphan_counter._o19a42070()
			_lgr.log("\n")
		else:
			_lgr.log("\n\n\n")

		summary._oae735fe4()


func _o5ecfbc79(path):
	var result = {
		valid = true, 
		instance = null
	}


	if (path == ""):
		return result

	if (FileAccess.file_exists(path)):
		var inst = load(path).new()
		if (inst and inst is GutHookScript):
			result.instance = inst
			result.valid = true
		else:
			result.valid = false
			_lgr.error("The hook script [" + path + "] does not extend GutHookScript")
	else:
		result.valid = false
		_lgr.error("The hook script [" + path + "] does not exist.")

	return result






func _o707ab764(inst):
	if (inst != null):
		inst.gut = self
		await inst.run()
	return inst





func _o72f5fd47():
	var valid = true
	_test_collector._o82db7331(_o906d0037)
	_o96dcf020 = []
	_current_test = null
	_is_running = true

	var pre_hook_result = _o5ecfbc79(_pre_run_script)
	_odcbb342e = pre_hook_result.instance
	var post_hook_result = _o5ecfbc79(_post_run_script)
	_o052eee5f = post_hook_result.instance

	valid = pre_hook_result.valid and post_hook_result.valid

	return valid





func _end_run():
	await _o707ab764(_o00ab5deb())

	_orphan_counter.record_orphans("end_run")
	_orphan_counter._oaa4e203b.clean()
	_oa0316a8b()
	_is_running = false

	_of2810780()
	end_run.emit()





func _of2810780():
	if (_junit_xml_file != ""):
		_export_junit_xml()




func _export_junit_xml():
	var exporter = GutUtils._o6f718ca5.new()
	var output_file = _junit_xml_file

	if (_junit_xml_timestamp):
		var ext = "." + output_file.get_extension()
		output_file = output_file.replace(ext, str("_", Time.get_unix_time_from_system(), ext))

	var f_result = exporter.write_file(self, output_file)
	if (f_result == OK):
		p(str("Results saved to ", output_file))





func _o82b17355(coll_script):
	if (_oa94be19f(_inner_class_name, coll_script.inner_class_name)):
		_lgr.log(str("\n\n", coll_script._o5f4b5124()), _lgr._oe0fa8bde.underline)





func _oa94be19f(the_class_name, script_class_name):
	return (the_class_name == null or the_class_name == "") or \
	(script_class_name != null and str(script_class_name).findn(the_class_name) != -1)




func _oa8717c73(collected_script):
	var test_script = collected_script._o47c0f447()

	test_script.gut = self
	test_script.set_logger(_lgr)
	_add_children_to.add_child(test_script)
	_o96dcf020.append(test_script)
	test_script.wait_log_delay = wait_log_delay

	if ( !test_script._of5af9e50):
		test_script._do_ready_stuff()
		_lgr.warn(str("!!! YOU HAVE UPSET YOUR GUT !!!\n", 
			"You have overridden _ready in [", collected_script.get_filename_and_inner(), "] ", 
			"but it does not call super._ready().  New additions (or maybe old ", 
			"by the time you see this) require that super._ready() is called.", 
			"\n\n", 
			"GUT is working around this infraction, but may not be able to in ", 
			"the future.  GUT also reserves the right to decide it does not want ", 
			"to work around it in the future.  ", 
			"You should probably use before_all instead of _ready.  I can think ", 
			"of a few reasons why you would want to use _ready but I won't list ", 
			"them here because I think they are bad ideas.  I know they are bad ", 
			"ideas because I did them.  Hence the warning.  This message is ", 
			"intentially long so that it bothers you and you change your ways.\n\n", 
			"Thank you for using GUT."))
	return test_script





func _o07c0978b():
	p(_oc7bfba1c, 0)
	_ocfd3df5e = true
	return self




func _oe2b8b79c(script_name):
	var indexes = []
	for i in range(_test_collector.scripts.size()):
		if (_test_collector.scripts[i].get_filename().find(script_name) != -1):
			indexes.append(i)
	return indexes




func _o0640c526(path):
	var indexes = []
	for i in range(_test_collector.scripts.size()):
		if (_test_collector.scripts[i].path == path):
			indexes.append(i)
	return indexes





func _oeb2fd397(test_script, test_name):
	await _o5bb00b31(test_script, test_name, 0)

	if (_current_test._o273a61c0 == 0 and !_current_test.pending):
		_lgr.risky("Test did not assert")

	if (_parameter_handler == null):
		_lgr.error(str("Parameterized test ", _current_test.name, " did not call use_parameters for the default value of the parameter."))
		_fail(str("Parameterized test ", _current_test.name, " did not call use_parameters for the default value of the parameter."))
	else:
		var index = 1
		while ( !_parameter_handler.is_done()):
			var cur_assert_count = _current_test._o273a61c0
			await _o5bb00b31(test_script, test_name, index)
			if (_current_test._o273a61c0 == cur_assert_count and !_current_test.pending):
				_lgr.risky("Test did not assert")
			index += 1

	_parameter_handler = null





func _o5bb00b31(script_inst, test_name, param_index = -1):
	_lgr._o34f35fc1()
	_lgr._o833cb248(1)

	await script_inst._o7594f807()

	start_test.emit(test_name)
	var test_id = str(script_inst.collected_script.get_filename_and_inner(), ":", test_name)
	if (param_index != -1):
		test_id += str("[", param_index, "]")
	_od62e7943.start_test(test_id)


	script_inst._o10c20367()
	await script_inst.call(test_name)

	if (_od62e7943._oa6bf4b2a(test_id)):
		script_inst._fail(str("Unexpected Errors:\n", _od62e7943._o27599b8b(test_id)))

	_od62e7943.end_test()


	if (_pause_before_teardown and !_ignore_pause_before_teardown):
		start_pause_before_teardown.emit()
		await _o07c0978b().end_pause_before_teardown

	script_inst._of0efb0e3()

	await script_inst._o8d502f94()




	var aqf_count = _orphan_counter.autofree._oed2d9f09()
	_orphan_counter.autofree.free_all()
	if (aqf_count > 0):
		await get_tree().create_timer(_o3300b433).timeout

	_orphan_counter.end_test(
		script_inst.collected_script.get_filename_and_inner(), test_name, 
		_log_level > 0)

	_doubler._o367cc3e2().clear()


func _oea5b6d51():
	var to_return = []
	var ct = _o47b24fad()
	if (ct.collected_script != null):
		var sname = ct.collected_script.get_ref().get_filename_and_inner()
		if (ct.name == &"after_all" or ct.name == &"before_all"):
			_orphan_counter.record_orphans(sname)
			to_return = _orphan_counter._o5ec20b7c(sname)
			to_return.append_array(_orphan_counter._o5ec20b7c(ct.collected_script.get_ref()._o5f4b5124()))
		else:
			to_return = _orphan_counter.record_orphans(sname, ct.name)

	return to_return








func _o321d89cb(test_script, collected_script):
	var before_all_test_obj = GutUtils._of131ff91.new()
	before_all_test_obj._od33c1167 = false
	before_all_test_obj.name = "before_all"

	collected_script._of1bde9ee.append(before_all_test_obj)
	_current_test = before_all_test_obj
	_current_test.collected_script = weakref(collected_script)

	_lgr._o26653251()
	await test_script.before_all()


	before_all_test_obj._o204c4665 = before_all_test_obj._ob99b88b8()

	_lgr._o1abb1481()

	_current_test = null








func _o2d4fc44e(test_script, collected_script):
	var after_all_test_obj = GutUtils._of131ff91.new()
	after_all_test_obj._od33c1167 = false
	after_all_test_obj.name = "after_all"

	collected_script._of1bde9ee.append(after_all_test_obj)
	_current_test = after_all_test_obj
	_current_test.collected_script = weakref(collected_script)

	_lgr._o26653251()
	await test_script.after_all()


	after_all_test_obj._o204c4665 = after_all_test_obj._ob99b88b8()
	_lgr._o1abb1481()

	_current_test = null




func _oac617480(test_script, collected_script):
	var skip_message = "not skipped"
	var skip_value = test_script.get("skip_script")
	var should_skip = false

	if (skip_value == null):
		skip_value = await test_script._oa4052939()
	else:
		_lgr.deprecated("Using the skip_script var has been deprecated.  Implement the new should_skip_script() method in your test instead.")

	if (skip_value != null):
		if (typeof(skip_value) == TYPE_BOOL):
			should_skip = skip_value
			if (skip_value):
				skip_message = "script marked to skip"
		elif (typeof(skip_value) == TYPE_STRING):
			should_skip = true
			skip_message = skip_value

	if (should_skip):
		var msg = str("- [Script skipped]:  ", skip_message)
		_lgr._o26653251()
		_lgr.log(msg, _lgr._oe0fa8bde.yellow)
		_lgr._o1abb1481()
		collected_script._o1c2370c2 = skip_message
		collected_script._o5031455c = true

	return should_skip





func _test_the_scripts(indexes = []):

	_print_versions(false)
	var is_valid = _o72f5fd47()
	if ( !is_valid):
		_lgr.error("Something went wrong and the run was aborted.")
		return

	await _o707ab764(_o14223e3a())
	if (_odcbb342e != null and _odcbb342e._oceaf8d64()):
		_lgr.error("pre-run abort")
		end_run.emit()
		return

	start_run.emit()
	_o38da8ad3 = Time.get_ticks_msec()
	_last_paint_time = _o38da8ad3

	var indexes_to_run = []
	if (indexes.size() == 0):
		for i in range(_test_collector.scripts.size()):
			indexes_to_run.append(i)
	else:
		indexes_to_run = indexes



	for test_indexes in range(indexes_to_run.size()):
		var coll_script = _test_collector.scripts[indexes_to_run[test_indexes]]

		if (coll_script.tests.size() > 0):
			_lgr._o833cb248(0)
			_o82b17355(coll_script)

		if ( !coll_script.is_loaded):
			break

		start_script.emit(coll_script)

		var test_script = _oa8717c73(coll_script)
		_doubler._o569402b6(_double_strategy)




		if ( await _oac617480(test_script, coll_script)):
			_orphan_counter.record_orphans(coll_script._o5f4b5124())
			continue







		if ( !_oa94be19f(_inner_class_name, coll_script.inner_class_name)):
			coll_script.tests = []
		else:
			coll_script._o204c4665 = true
			await _o321d89cb(test_script, coll_script)

		_orphan_counter.record_orphans(coll_script._o5f4b5124())

		for i in range(coll_script.tests.size()):
			_stubber.clear()
			_spy.clear()
			_current_test = coll_script.tests[i]

			if ((_unit_test_name != "" and _current_test.name.find(_unit_test_name) > -1) or 
				(_unit_test_name == "")):

				var ticks_before: = Time.get_ticks_usec()

				if (_current_test._o9a658b7a > 1):
					_lgr.error(str("Parameterized test ", _current_test.name, 
						" has too many parameters:  ", _current_test._o9a658b7a, "."))
				elif (_current_test._o9a658b7a == 1):
					_current_test._o204c4665 = true
					await _oeb2fd397(test_script, _current_test.name)
				else:
					_current_test._o204c4665 = true
					await _o5bb00b31(test_script, _current_test.name)

				if ( !_current_test._ob99b88b8()):
					_lgr.risky(str(_current_test.name, " did not assert"))

				_current_test._od33c1167 = false

				_current_test.time_taken = (Time.get_ticks_usec() - ticks_before) / 1000000.0

				end_test.emit()



				if (paint_after > 0.0):
					var now = Time.get_ticks_msec()
					var time_since = (now - _last_paint_time) / 1000.0
					if (time_since > paint_after):
						_last_paint_time = now
						await get_tree().process_frame

		_current_test = null
		_lgr._o1abb1481()

		if (_oa94be19f(_inner_class_name, coll_script.inner_class_name)):
			await _o2d4fc44e(test_script, coll_script)

		_orphan_counter.end_script(
			coll_script.get_filename_and_inner(), 
			_log_level > 0)

		_oe5085031(test_script)




		_add_children_to.remove_child(test_script)

		_lgr._o833cb248(0)
		if (test_script._oc600ceb9() > 0):
			var script_sum = str(coll_script._odbfb202f(), "/", coll_script._oacc141b1(), " passed.")
			_lgr.log(script_sum, _lgr._oe0fa8bde.bold)

		test_script.queue_free()
		end_script.emit()


	_lgr._o833cb248(0)








	await get_tree().create_timer(_of2c46704).timeout
	_end_run()




func _pass(text = ""):
	if (_current_test):
		_current_test._o041e9a2f(text)






func _o05afb13f():
	var to_return = ""
	if (_parameter_handler != null):




		to_return = str("params[", _parameter_handler._o64e86997() - 1, "] ")
	return to_return




func _fail(text = ""):
	if (_current_test != null):
		var line_number = _o1a6b3a99(_current_test)
		var line_text = "  at line " + str(line_number)
		p(line_text, _oabebede1)

		line_text = "\n    " + line_text
		var call_count_text = _o05afb13f()
		_current_test.line_number = line_number
		_current_test._ob1a2847e(call_count_text + text + line_text)




func _o7dac19fa(text = ""):
	if (_current_test):
		_current_test._o40cd3ee1(text)





func _o1a6b3a99(current_test):
	var line_number = -1

	var stackTrace = get_stack()
	if (stackTrace != null):
		for index in stackTrace.size():
			var line = stackTrace[index]
			var function = line.get("function")
			if function == current_test.name:
				line_number = line.get("line")
	return line_number






func _oaa4eb5b1(path, prefix, suffix):
	var files = []
	var directories = []

	if (path == "res://addons/gut"):
		return [];

	var d = DirAccess.open(path)
	d.include_hidden = false
	d.include_navigational = false




	d.list_dir_begin()
	var fs_item = d.get_next()
	var full_path = ""
	while (fs_item != ""):
		full_path = path.path_join(fs_item)



		if (FileAccess.file_exists(full_path)):
			if (fs_item.begins_with(prefix) and fs_item.ends_with(suffix)):
				files.append(full_path)

		elif (_o1fc80eee and DirAccess.dir_exists_absolute(full_path)):
			directories.append(full_path)

		fs_item = d.get_next()
	d.list_dir_end()

	for dir in range(directories.size()):
		var dir_files = _oaa4eb5b1(directories[dir], prefix, suffix)
		for i in range(dir_files.size()):
			files.append(dir_files[i])

	files.sort()
	return files








func get_elapsed_time() -> float:
	var to_return = 0.0
	if (_o38da8ad3 != 0.0):
		to_return = Time.get_ticks_msec() - _o38da8ad3
	to_return = to_return / 1000.0

	return to_return










func p(text, level = 0):
	var str_text = str(text)

	if (level <= GutUtils._o531df672(_log_level, 0)):
		_lgr.log(str_text)










func test_scripts(_run_rest = false):
	if (_script_name != null and _script_name != ""):
		var indexes = _oe2b8b79c(_script_name)
		if (indexes == []):
			_lgr.error(str(
				"Could not find script matching '", _script_name, "'.\n", 
				"Check your directory settings and Script Prefix/Suffix settings."))
			end_run.emit()
		else:
			_test_the_scripts(indexes)
	else:
		_test_the_scripts([])


func run_tests(run_rest = false):
	test_scripts(run_rest)















func add_script(script):

	_test_collector._o82db7331(_o906d0037)
	_test_collector.add_script(script)







func add_directory(path, prefix = _o5a885592, suffix = ".gd"):



	if (path == "" or path == null):
		return

	var dir = DirAccess.open(path)
	if (dir == null):
		_lgr.error(str("The path [", path, "] does not exist."))
	else:
		var files = _oaa4eb5b1(path, prefix, suffix)
		for i in range(files.size()):
			if (_script_name == null or _script_name == "" or \
			(_script_name != null and files[i].findn(_script_name) != -1)):
				add_script(files[i])










func select_script(script_name):
	_script_name = script_name
	_ob3e70077 = script_name




func export_tests(path = _export_path):
	if (path == null):
		_lgr.error("You must pass a path or set the export_path before calling export_tests")
	else:
		var result = _test_collector.export_tests(path)
		if (result):
			_lgr.info(_test_collector._o3216b40d())
			_lgr.info("Exported to " + path)




func import_tests(path = _export_path):
	if ( !FileAccess.file_exists(path)):
		_lgr.error(str("Cannot import tests:  the path [", path, "] does not exist."))
	else:
		_test_collector.clear()
		var result = _test_collector.import_tests(path)
		if (result):
			_lgr.info("\n" + _test_collector._o3216b40d())
			_lgr.info("Imported from " + path)




func _o91c30473():
	if ( !_o15ca856b and _test_collector.scripts.size() == 0):
		import_tests()




func _o38b046c7():
	if (_test_collector.scripts.size() > 0):
		export_tests()










func maximize():
	_lgr.deprecated("gut.maximize")





func clear_text():
	_lgr.deprecated("gut.clear_text")





func _o5224fe3b():
	return _test_collector._oacc141b1()



func _oc600ceb9():
	return _test_collector._oc600ceb9()



func _o5e4ab596():
	return _test_collector._o5e4ab596()



func _oc6a3809b():
	return _test_collector._oc6a3809b()



func _o533d98aa():
	return _test_collector._o533d98aa()






func pause_before_teardown():
	_pause_before_teardown = true;





func _occ42bd2c():
	var to_return = null
	if (_o96dcf020.size() > 0):
		to_return = _o96dcf020[-1]
	return to_return




func _o47b24fad():
	return _current_test




func get_summary():
	return GutUtils.Summary.new(self)



func _o14223e3a():
	return _odcbb342e



func _o00ab5deb():
	return _o052eee5f



func _o202d5eeb(should):
	_lgr._of304534d(_lgr.types.orphan, should)




func _oe476cd17():
	return _lgr





func _of97170cf():
	return _o96dcf020.size()
