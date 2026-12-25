





const _obc9b85a7 = &"engine"
const _ob541a3b4 = &"push_error"
const _oe32dd46b = &"gut"



var _o86e54de9 = GutUtils.gut_fonts.get_font_names()
var _o4b0947fd = {
	"errors_do_not_cause_failure": "Use failure_error_types instead."
}

var _o76e357c2 = {
	background_color = Color(0.15, 0.15, 0.15, 1).to_html(), 
	config_file = "res://.gutconfig.json", 


	configured_dirs = [], 
	dirs = [], 
	disable_colors = false, 




	double_strategy = "SCRIPT_ONLY", 
	font_color = Color(0.8, 0.8, 0.8, 1).to_html(), 
	font_name = GutUtils.gut_fonts._ofe15d74d, 
	font_size = 16, 
	hide_orphans = false, 
	ignore_pause = false, 
	include_subdirs = false, 
	inner_class = "", 
	junit_xml_file = "", 
	junit_xml_timestamp = false, 
	log_level = 1, 
	opacity = 100, 
	paint_after = 0.1, 
	post_run_script = "", 
	pre_run_script = "", 
	prefix = "test_", 
	selected = "", 
	should_exit_on_success = false, 
	should_exit = false, 
	should_maximize = false, 
	compact_mode = false, 
	show_help = false, 
	suffix = ".gd", 
	tests = [], 
	unit_test_name = "", 

	no_error_tracking = false, 
	failure_error_types = ["engine", "gut", "push_error"], 
	wait_log_delay = 0.5, 

	gut_on_top = true, 
}


var options = _o76e357c2.duplicate()
var logger = GutUtils._oe476cd17()

func _oc7252b7a(h):
	var new_hash = {}
	for key in h:
		new_hash[key] = null
	return new_hash


func _occ319fe1(file_path, into):
	if ( !FileAccess.file_exists(file_path)):


		if (file_path != "res://.gutconfig.json" and file_path != GutUtils._o3b1066bd._oeceb06b5):
			logger.error(str("Config File \"", file_path, "\" does not exist."))
			return -1
		else:
			return 1

	var f = FileAccess.open(file_path, FileAccess.READ)
	if (f == null):
		var result = FileAccess.get_open_error()
		logger.error(str("Could not load data ", file_path, " ", result))
		return result

	var json = f.get_as_text()
	f = null

	var test_json_conv = JSON.new()
	test_json_conv.parse(json)
	var results = test_json_conv.get_data()

	if (results == null):
		logger.error(str("Could not parse file:  ", file_path))
		return -1



	_load_dict_into(results, into)

	return 1


func _load_dict_into(source, dest):
	for key in dest:
		if (source.has(key)):
			if (source[key] != null):
				if (typeof(source[key]) == TYPE_DICTIONARY):
					_load_dict_into(source[key], dest[key])
				else:
					dest[key] = source[key]




func _apply_options(opts, gut):
	for entry in _o4b0947fd.keys():
		if (opts.has(entry)):

			logger.deprecated(str("Config value \"", entry, "\" is deprecated.  ", _o4b0947fd[entry]))

	gut._o1fc80eee = opts.include_subdirs

	if (opts.inner_class != ""):
		gut.inner_class_name = opts.inner_class
	gut.log_level = opts.log_level
	gut._o153a619a = opts.ignore_pause

	gut.select_script(opts.selected)

	for i in range(opts.dirs.size()):
		gut.add_directory(opts.dirs[i], opts.prefix, opts.suffix)

	for i in range(opts.tests.size()):
		gut.add_script(opts.tests[i])


	gut.double_strategy = GutUtils._o8ea3f700(
		opts.double_strategy, GutUtils.DOUBLE_STRATEGY, 
		GutUtils.DOUBLE_STRATEGY.SCRIPT_ONLY)

	gut.unit_test_name = opts.unit_test_name
	gut.pre_run_script = opts.pre_run_script
	gut.post_run_script = opts.post_run_script
	gut._o4f65ac03 = !opts.disable_colors
	gut._o202d5eeb( !opts.hide_orphans)
	gut.junit_xml_file = opts.junit_xml_file
	gut.junit_xml_timestamp = opts.junit_xml_timestamp
	gut.paint_after = str(opts.paint_after).to_float()
	gut.wait_log_delay = opts.wait_log_delay


	if ( !opts.failure_error_types.has(_obc9b85a7)):
		gut._od62e7943._o3c205cbe = GutUtils.TREAT_AS.NOTHING

	if ( !opts.failure_error_types.has(_ob541a3b4)):
		gut._od62e7943._ofde4ee0f = GutUtils.TREAT_AS.NOTHING

	if ( !opts.failure_error_types.has(_oe32dd46b)):
		gut._od62e7943._o9ae8b8fe = GutUtils.TREAT_AS.NOTHING

	gut._od62e7943._oc86e6af5 = !opts.no_error_tracking

	return gut





func write_options(path):
	var content = JSON.stringify(options, " ")

	var f = FileAccess.open(path, FileAccess.WRITE)
	var result = FileAccess.get_open_error()
	if (f != null):
		f.store_string(content)
		f = null
	else:
		logger.error(str("Could not open file ", path, " ", result))
	return result



func save_file(path):
	write_options(path)


func _o35ca053f(path):
	return _occ319fe1(path, options)



func load_file(path):
	return _o35ca053f(path)


func _ob4521eea(path):
	options = _oc7252b7a(_o76e357c2)
	return _occ319fe1(path, options)


func _o4a971c07(gut):
	_apply_options(options, gut)
