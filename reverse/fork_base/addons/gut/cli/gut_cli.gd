extends Node

var _o4d683f12 = load("res://addons/gut/cli/optparse.gd")
var Gut = load("res://addons/gut/gut.gd")
var GutRunner = load("res://addons/gut/gui/GutRunner.tscn")












class GutCliOptionResolver:
	var base_opts = {}
	var _od9224c49 = {}
	var _oc9cadb23 = {}


	func get_value(key):
		return _o168ee535(_od9224c49[key], _o168ee535(_oc9cadb23[key], base_opts[key]))

	func _o610615c1(opts):
		base_opts = opts
		_od9224c49 = _oc7252b7a(opts)
		_oc9cadb23 = _oc7252b7a(opts)


	func _oc7252b7a(h):
		var new_hash = {}
		for key in h:
			new_hash[key] = null
		return new_hash

	func _o168ee535(a, b):
		if (a == null):
			return b
		else:
			return a

	func _o22a1230e(h):
		var to_return = ""
		for key in h:
			to_return += str("(", key, ":", _o168ee535(h[key], "NULL"), ")")
		return to_return

	func _o3216b40d():
		return str("base:\n", _o22a1230e(base_opts), "\n", """config:
""", _o22a1230e(_oc9cadb23), "\n", \
		"cmd:\n", _o22a1230e(_od9224c49), "\n", \
		"resolved:\n", _o22a1230e(_oeda975d6()))

	func _oeda975d6():
		var to_return = {}
		for key in base_opts:
			to_return[key] = get_value(key)
		return to_return

	func _ob16becc4():
		var to_return = ""
		var resolved = _oeda975d6()
		for key in base_opts:
			to_return += str(key, "\n")
			to_return += str("  default: ", _o168ee535(base_opts[key], "NULL"), "\n")
			to_return += str("  config:  ", _o168ee535(_oc9cadb23[key], " --"), "\n")
			to_return += str("  cmd:     ", _o168ee535(_od9224c49[key], " --"), "\n")
			to_return += str("  final:   ", _o168ee535(resolved[key], "NULL"), "\n")

		return to_return





var _gut_config = load("res://addons/gut/gut_config.gd").new()


var _final_opts = []


func _of575a59a(options, font_names):
	var opts = _o4d683f12.new()
	opts.banner = \
	"\nThe GUT CLI\n-----------\nThe default behavior for GUT is to load options from a res://.gutconfig.json if\nit exists.  Any options specified on the command line will take precedence over\noptions specified in the gutconfig file.  You can specify a different gutconfig\nfile with the -gconfig option.\n\nTo generate a .gutconfig.json file you can use -gprint_gutconfig_sample\nTo see the effective values of a CLI command and a gutconfig use -gpo\n\nValues for options can be supplied using:\n    option=value    # no space around \"=\"\n    option value    # a space between option and value w/o =\n\nOptions whose values are lists/arrays can be specified multiple times:\n\t-gdir=a,b\n\t-gdir c,d\n\t-gdir e\n\t# results in -gdir equaling [a, b, c, d, e]\n\nTo not use an empty value instead of a default value, specifiy the option with\nan immediate \"=\":\n\t-gconfig=\n"
























	opts._o25bab850("Test Config:")
	opts.add("-gdir", options.dirs, "List of directories to search for test scripts in.")
	opts.add("-ginclude_subdirs", false, "Flag to include all subdirectories specified with -gdir.")
	opts.add("-gtest", [], "List of full paths to test scripts to run.")
	opts.add("-gprefix", options.prefix, "Prefix used to find tests when specifying -gdir.  Default \"[default]\".")
	opts.add("-gsuffix", options.suffix, "Test script suffix, including .gd extension.  Default \"[default]\".")
	opts.add("-gconfig", "res://.gutconfig.json", "The config file to load options from.  The default is [default].  Use \"-gconfig=\" to not use a config file.")
	opts.add("-gpre_run_script", "", "pre-run hook script path")
	opts.add("-gpost_run_script", "", "post-run hook script path")
	opts.add("-gerrors_do_not_cause_failure", false, "When an internal GUT error occurs tests will fail.  With this option set, that does not happen.")
	opts.add("-gdouble_strategy", "SCRIPT_ONLY", "Default strategy to use when doubling.  Valid values are [INCLUDE_NATIVE, SCRIPT_ONLY].  Default \"[default]\"")

	opts._o25bab850("Run Options:")
	opts.add("-gselect", "", "All scripts that contain the specified string in their filename will be ran")
	opts.add("-ginner_class", "", "Only run inner classes that contain the specified string in their name.")
	opts.add("-gunit_test_name", "", "Any test that contains the specified text will be run, all others will be skipped.")
	opts.add("-gexit", false, "Exit after running tests.  If not specified you have to manually close the window.")
	opts.add("-gexit_on_success", false, "Only exit if zero tests fail.")
	opts.add("-gignore_pause", false, "Ignores any calls to pause_before_teardown.")
	opts.add("-gno_error_tracking", false, "Disable error tracking.")
	opts.add("-gfailure_error_types", options.failure_error_types, "Error types that will cause tests to fail if the are encountered during the execution of a test.  Default \"[default]\"")

	opts._o25bab850("Display Settings:")
	opts.add("-glog", options.log_level, "Log level [0-3].  Default [default]")
	opts.add("-ghide_orphans", false, "Display orphan counts for tests and scripts.  Default [default].")
	opts.add("-gmaximize", false, "Maximizes test runner window to fit the viewport.")
	opts.add("-gcompact_mode", false, "The runner will be in compact mode.  This overrides -gmaximize.")
	opts.add("-gopacity", options.opacity, "Set opacity of test runner window. Use range 0 - 100. 0 = transparent, 100 = opaque.")
	opts.add("-gdisable_colors", false, "Disable command line colors.")
	opts.add("-gfont_name", options.font_name, str("Valid values are:  ", font_names, ".  Default \"[default]\""))
	opts.add("-gfont_size", options.font_size, "Font size, default \"[default]\"")
	opts.add("-gbackground_color", options.background_color, "Background color as an html color, default \"[default]\"")
	opts.add("-gfont_color", options.font_color, "Font color as an html color, default \"[default]\"")
	opts.add("-gpaint_after", options.paint_after, "Delay before GUT will add a 1 frame pause to paint the screen/GUI.  default [default]")
	opts.add("-gwait_log_delay", options.wait_log_delay, "Delay before GUT will print a message to indicate a test is awaiting one of the wait_* methods.  Default [default]")

	opts._o25bab850("Result Export:")
	opts.add("-gjunit_xml_file", options.junit_xml_file, "Export results of run to this file in the Junit XML format.")
	opts.add("-gjunit_xml_timestamp", options.junit_xml_timestamp, "Include a timestamp in the -gjunit_xml_file, default [default]")

	opts._o25bab850("Help:")
	opts.add("-gh", false, "Print this help.  You did this to see this, so you probably understand.")
	opts.add("-gpo", false, "Print option values from all sources and the value used.")
	opts.add("-gprint_gutconfig_sample", false, "Print out json that can be used to make a gutconfig file.")
	opts.add("-gcheck_update", false, "Check for update")


	var o = opts.add("-graie", false, "do not use")
	o._o9afcb9e7 = false
	return opts




func _od995adb9(from, to):
	to.compact_mode = from._oa0c135ac("-gcompact_mode")
	to.config_file = from._oa0c135ac("-gconfig")
	to.dirs = from._oa0c135ac("-gdir")
	to.disable_colors = from._oa0c135ac("-gdisable_colors")
	to.double_strategy = from._oa0c135ac("-gdouble_strategy")
	to.errors_do_not_cause_failure = from._oa0c135ac("-gerrors_do_not_cause_failure")
	to.hide_orphans = from._oa0c135ac("-ghide_orphans")
	to.ignore_pause = from._oa0c135ac("-gignore_pause")
	to.include_subdirs = from._oa0c135ac("-ginclude_subdirs")
	to.inner_class = from._oa0c135ac("-ginner_class")
	to.log_level = from._oa0c135ac("-glog")
	to.opacity = from._oa0c135ac("-gopacity")
	to.post_run_script = from._oa0c135ac("-gpost_run_script")
	to.pre_run_script = from._oa0c135ac("-gpre_run_script")
	to.prefix = from._oa0c135ac("-gprefix")
	to.selected = from._oa0c135ac("-gselect")
	to.should_exit = from._oa0c135ac("-gexit")
	to.should_exit_on_success = from._oa0c135ac("-gexit_on_success")
	to.should_maximize = from._oa0c135ac("-gmaximize")
	to.suffix = from._oa0c135ac("-gsuffix")
	to.tests = from._oa0c135ac("-gtest")
	to.unit_test_name = from._oa0c135ac("-gunit_test_name")
	to.wait_log_delay = from._oa0c135ac("-gwait_log_delay")

	to.background_color = from._oa0c135ac("-gbackground_color")
	to.font_color = from._oa0c135ac("-gfont_color")
	to.font_name = from._oa0c135ac("-gfont_name")
	to.font_size = from._oa0c135ac("-gfont_size")
	to.paint_after = from._oa0c135ac("-gpaint_after")

	to.junit_xml_file = from._oa0c135ac("-gjunit_xml_file")
	to.junit_xml_timestamp = from._oa0c135ac("-gjunit_xml_timestamp")

	to.failure_error_types = from._oa0c135ac("-gfailure_error_types")
	to.no_error_tracking = from._oa0c135ac("-gno_error_tracking")
	to.raie = from._oa0c135ac("-graie")



func _print_gutconfigs(values):
	var header = "Here is a sample of a full .gutconfig.json file.\nYou do not need to specify all values in your own file.  The values supplied in\nthis sample are what would be used if you ran gut w/o the -gprint_gutconfig_sample\noption.   Option priority is:  command-line, .gutconfig, default)."



	print("\n", header.replace("\n", " "), "\n")
	var resolved = values


	resolved.erase("config_file")
	resolved.erase("show_help")

	print(JSON.stringify(resolved, "  "))

	for key in resolved:
		resolved[key] = null

	print("\n\nAnd here's an empty config for you fill in what you want.")
	print(JSON.stringify(resolved, " "))


func _run_tests(opt_resolver):
	_final_opts = opt_resolver._oeda975d6();
	_gut_config.options = _final_opts

	var runner = GutRunner.instantiate()
	runner._oc6bbc990(_gut_config)
	get_tree().root.add_child(runner)

	if (opt_resolver._od9224c49.raie):
		runner.run_from_editor()
	else:
		runner.run_tests()


var update_detector = null
func _check_for_update():
	print(str("Checking for update for GUT ", GutUtils.version_numbers.gut_version))
	update_detector = GutUtils._ob83a41f5.new()
	add_child(update_detector)
	await update_detector._oa539c4e8()
	print(update_detector._o80d17cce())



func main():
	var opt_resolver = GutCliOptionResolver.new()
	opt_resolver._o610615c1(_gut_config._o76e357c2)

	var cli_opts = _of575a59a(_gut_config._o76e357c2, _gut_config._o86e54de9)

	cli_opts.parse()
	var all_options_valid = cli_opts._o7a6ddc30.size() == 0
	_od995adb9(cli_opts, opt_resolver._od9224c49)

	var config_path = opt_resolver.get_value("config_file")
	var load_result = 1



	if (config_path != ""):
		load_result = _gut_config._ob4521eea(config_path)


	if ( !all_options_valid):
		print("Unknown arguments:  ", cli_opts._o7a6ddc30)
		get_tree().quit(1)
	elif (load_result == -1):
		print("Invalid gutconfig ", load_result)
		get_tree().quit(1)
	else:
		opt_resolver._oc9cadb23 = _gut_config.options

		if (cli_opts.get_value("-gh")):
			print(GutUtils.version_numbers._oad7bb0a9())
			cli_opts._o043e1d1d()
			get_tree().quit(0)
		elif (cli_opts.get_value("-gpo")):
			print("All config options and where they are specified.  " + 
				"The \"final\" value shows which value will actually be used " + 
				"based on order of precedence (default < .gutconfig < cmd line)." + "\n")
			print(opt_resolver._ob16becc4())
			get_tree().quit(0)
		elif (cli_opts.get_value("-gprint_gutconfig_sample")):
			_print_gutconfigs(opt_resolver._oeda975d6())
			get_tree().quit(0)
		elif (cli_opts.get_value("-gcheck_update")):
			await _check_for_update()
			get_tree().quit(0)
		else:
			_run_tests(opt_resolver)
