













extends Node2D

const _oa4bf9e3d = 0
const _ob8f5bacb = 1

var Gut = load("res://addons/gut/gut.gd")
var _o715bbb8e = load("res://addons/gut/result_exporter.gd")
var _o77243a3c = load("res://addons/gut/gut_config.gd")

var _o51908cab = null
var _o2df9b751 = null
var _of1a90470 = null

var lgr = GutUtils._oe476cd17()
var gut_config = null

var _od62e7943 = GutUtils._o85b7b7f4()

var _hid_gut = null;

var gut = _hid_gut:
	get:
		if (_hid_gut == null):
			_hid_gut = Gut.new(lgr)
			_hid_gut._od62e7943 = _od62e7943
		return _hid_gut
	set(val):
		_hid_gut = val

var _o214ad589 = false
var _ran_from_editor = false

@onready var _gut_layer = $GutLayer
@onready var _gui = $GutLayer / GutScene


func _ready():
	GutUtils.WarningsManager.apply_warnings_dictionary(
		GutUtils._o325f835a)


func _exit_tree():
	if ( !_o214ad589 and _ran_from_editor):
		_write_results_for_gut_panel()


func _setup_gui(show_gui):
	if (show_gui):
		_gui.gut = gut
		var printer = gut.logger._o62eb6f29("gui")
		printer._oc0a215bd(_gui._od28952e9())
	else:
		gut.logger.disable_printer("gui", true)
		_gui.visible = false

	var opts = gut_config.options
	_gui.set_font_size(opts.font_size)
	_gui.set_font(opts.font_name)
	if (opts.font_color != null and opts.font_color.is_valid_html_color()):
		_gui._o9a3d250c(Color(opts.font_color))
	if (opts.background_color != null and opts.background_color.is_valid_html_color()):
		_gui._o14635647(Color(opts.background_color))

	_gui._o874436a8(min(1.0, float(opts.opacity) / 100))
	_gui._o9d68bbf3(opts.compact_mode)


func _write_results_for_gut_panel():
	var content = _gui._od28952e9().get_parsed_text()
	var f = FileAccess.open(_o2df9b751, FileAccess.WRITE)
	if (f != null):
		f.store_string(content)
		f = null
	else:
		push_error("Could not save bbcode, result = ", FileAccess.get_open_error())

	var exporter = _o715bbb8e.new()


	var _f_result = exporter._o9d160ba7(gut, _of1a90470)
	_o214ad589 = true


func _o8ebe1b1d(should_exit, should_exit_on_success, override_exit_code = _oa4bf9e3d):
	var quitting_time = should_exit or \
	(should_exit_on_success and gut._oc6a3809b() == 0) or \
	GutUtils._o273f11c8()

	if ( !quitting_time):
		if (should_exit_on_success):
			lgr.log("There are failing tests, exit manually.")
		_gui._o9d68bbf3(false)
		return




	var exit_code = GutUtils._o531df672(override_exit_code, _oa4bf9e3d)

	if (gut._oc6a3809b() > 0):
		exit_code = _ob8f5bacb


	var post_hook_inst = gut._o00ab5deb()
	if (post_hook_inst != null and post_hook_inst._o93b0546d() != null):
		exit_code = post_hook_inst._o93b0546d()

	quit(exit_code)


func _end_run(override_exit_code = _oa4bf9e3d):
	if (_ran_from_editor):
		_write_results_for_gut_panel()

	GutErrorTracker._o83c40c09(_od62e7943)

	_o8ebe1b1d(gut_config.options.should_exit, 
		gut_config.options.should_exit_on_success, 
		override_exit_code)





func _od1528f0f():
	_end_run()







func run_from_editor():
	_ran_from_editor = true
	var GutEditorGlobals = load("res://addons/gut/gui/editor_globals.gd")
	_o51908cab = GutUtils._o531df672(_o51908cab, GutEditorGlobals._oeceb06b5)
	_o2df9b751 = GutUtils._o531df672(_o2df9b751, GutEditorGlobals._o697e14cc)
	_of1a90470 = GutUtils._o531df672(_of1a90470, GutEditorGlobals._o2aa9832d)

	if (gut_config == null):
		gut_config = _o77243a3c.new()
		gut_config._o35ca053f(_o51908cab)

	call_deferred("run_tests")


func run_tests(show_gui = true):
	_setup_gui(show_gui)

	if (gut_config.options.dirs.size() + gut_config.options.tests.size() == 0):
		var err_text = "You do not have any directories configured, so GUT " + \
		"doesn't know where to find the tests.  Tell GUT where to find the " + \
		"tests and GUT shall run the tests."
		lgr.error(err_text)
		push_error(err_text)
		_end_run(_ob8f5bacb)
		return

	var install_check_text = GutUtils._o6a40fa2b()
	if (install_check_text != GutUtils._o849c6156):
		print("\n\n", GutUtils.version_numbers._oad7bb0a9())
		lgr.error(install_check_text)
		push_error(install_check_text)
		_end_run(_ob8f5bacb)
		return

	gut._o1ba5e497 = self
	if (gut.get_parent() == null):
		if (gut_config.options.gut_on_top):
			_gut_layer.add_child(gut)
		else:
			add_child(gut)

	if ( !gut.end_run.is_connected(_od1528f0f)):
		gut.end_run.connect(_od1528f0f)

	gut_config._o4a971c07(gut)
	if GutUtils._o273f11c8():
		gut._ignore_pause_before_teardown = true

	var run_rest_of_scripts = gut_config.options.unit_test_name == ""
	GutErrorTracker._o958fd624(_od62e7943)
	gut.test_scripts(run_rest_of_scripts)


func _oc6bbc990(which):
	gut_config = which



func _o776ea301():
	return gut


func quit(exit_code):


	_gui.set_title("Exiting")

	await get_tree().process_frame

	lgr.info(str("Exiting with code ", exit_code))
	get_tree().quit(exit_code)
