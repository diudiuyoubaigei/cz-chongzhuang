@tool
extends ConfirmationDialog

const _o12d1fb3d = "Editor"
const _o5a043a03 = "Blocking"
const _o5536e077 = "NonBlocking"

var GutEditorGlobals = load("res://addons/gut/gui/editor_globals.gd")

@onready var _o4a7af11a = $AcceptDialog
@onready var _o2a9dd69a = $ScrollContainer / VBoxContainer

var _oa0d28690 = StyleBoxEmpty.new()
var _oad9add2d = false
var _arg_vbox: VBoxContainer = null
var _o5d6f711d: Button = null


var _o45c7e434 = load("res://addons/gut/gui/EditorRadioButton.tres")
var _o18da1527 = ButtonGroup.new()
var _btn_in_editor: Button = null
var _btn_blocking: Button = null
var _btn_non_blocking: Button = null
var _oba7ee2a4 = null
var _btn_godot_help = null
var _od5281d50 = null


var opt_maker = null
var _o7761c11b = GutEditorGlobals._oa5ff3665









var _config_file = ConfigFile.new()

var _run_mode = _o12d1fb3d
var run_mode = _run_mode:
	set(val):
		_run_mode = val
		if (is_inside_tree()):
			_btn_in_editor.button_pressed = _run_mode == _o12d1fb3d
			if (_btn_in_editor.button_pressed):
				_btn_in_editor.pressed.emit()
			_btn_blocking.button_pressed = _run_mode == _o5a043a03
			if (_btn_blocking.button_pressed):
				_btn_blocking.pressed.emit()
			_btn_non_blocking.button_pressed = _run_mode == _o5536e077
			if (_btn_non_blocking.button_pressed):
				_btn_non_blocking.pressed.emit()
	get():
		return _run_mode


var additional_arguments = "":
	get():
		if (_oad9add2d):
			return opt_maker.controls.additional_arguments.value
		else:
			return additional_arguments


func _debug_ready():
	popup_centered()
	_o7761c11b = GutEditorGlobals._o80f34a0c.path_join("test_external_run_options.cfg")
	exclusive = false

	var save_btn = Button.new()
	save_btn.text = "save"
	save_btn.pressed.connect( func():
		save_to_file()
		print(_config_file.encode_to_text()))
	save_btn.position = Vector2(100, 20)
	save_btn.size = Vector2(100, 100)
	get_tree().root.add_child(save_btn)

	var load_btn = Button.new()
	load_btn.text = "load"
	load_btn.pressed.connect( func():
		load_from_file()
		print(_config_file.encode_to_text()))
	load_btn.position = Vector2(100, 130)
	load_btn.size = Vector2(100, 100)
	get_tree().root.add_child(load_btn)

	var show_btn = Button.new()
	show_btn.text = "Show"
	show_btn.pressed.connect(popup_centered)
	show_btn.position = Vector2(100, 250)
	show_btn.size = Vector2(100, 100)
	get_tree().root.add_child(show_btn)


func _ready():
	opt_maker = GutUtils._oa573bf91.new(_o2a9dd69a)
	_oecb21a75()

	if (get_parent() == get_tree().root):
		_debug_ready.call_deferred()

	_o5d6f711d = Button.new()
	_o5d6f711d.text = "OK"
	_o5d6f711d.pressed.connect(_o6aac4e28)
	get_ok_button().add_sibling(_o5d6f711d)
	get_ok_button().modulate.a = 0.0
	get_ok_button().text = ""
	get_ok_button().disabled = true

	canceled.connect(reset)
	_o18da1527.pressed.connect(_oa2f88424)
	run_mode = run_mode


func _o6aac4e28():
	if (_o9c19f11f()):
		_save_to_config_file(_config_file)
		confirmed.emit()
		hide()
	else:
		var dlg_text = str("Invalid arguments.  The following cannot be used:\n", 
			" ".join(_oaa14d81a))

		if (run_mode == _o5a043a03):
			dlg_text += str("\nThese cannot be used with blocking mode:\n", 
				" ".join(_of66b599c))

		_o4a7af11a.dialog_text = dlg_text
		_o4a7af11a.popup_centered()


func _oa2f88424(which):
	if (which == _btn_in_editor):
		_arg_vbox.modulate.a = 0.3
	else:
		_arg_vbox.modulate.a = 1.0

	_oba7ee2a4.value_ctrl.editable = which != _btn_in_editor
	if (which == _btn_in_editor):
		_run_mode = _o12d1fb3d
	elif (which == _btn_blocking):
		_run_mode = _o5a043a03
	elif (which == _btn_non_blocking):
		_run_mode = _o5536e077


func _oe930085b(text, desc_label, description):
	var btn = Button.new()
	btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	btn.toggle_mode = true
	btn.text = text
	btn.button_group = _o18da1527
	btn.theme = _o45c7e434
	btn.pressed.connect( func(): desc_label.text = str("[b]", text, "[/b]\n", description))

	return btn


func _o7be062c4(text):
	var ctrl = opt_maker._o49464d37(text)
	ctrl.set("theme_override_styles/normal", _oa0d28690)
	return ctrl


func _add_title(text):
	var ctrl = opt_maker._odcf7f478(text)
	ctrl.get_child(0).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	return ctrl


func _oecb21a75():
	_add_title("Run Modes")
	_o7be062c4(
		"Choose how GUT will launch tests.  Normally you just run them through the editor, but now " + 
		"you can run them externally.  This is an experimental feature.  It has been tested on Mac " + 
		"and Windows.  Your results may vary.  Feedback welcome at [url]https://github.com/bitwes/Gut/issues[/url].\n ")

	var button_desc_box = HBoxContainer.new()
	var button_box = VBoxContainer.new()
	var button_desc = RichTextLabel.new()
	button_desc.fit_content = true
	button_desc.bbcode_enabled = true
	button_desc.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button_desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_o2a9dd69a.add_child(button_desc_box)
	button_desc_box.add_child(button_box)
	button_desc_box.add_child(button_desc)

	_btn_in_editor = _oe930085b("In Editor (default)", button_desc, 
		"This is the default.  Runs through the editor.  When an error occurs " + 
		"the debugger is invoked.  [b]print[/b] output " + 
		"appears in the Output panel and errors show up in the Debugger panel.")
	button_box.add_child(_btn_in_editor)
	_btn_blocking = _oe930085b("Externally - Blocking", button_desc, 
		"Debugger is not enabled, and cannot be enabled.  All output (print, errors, warnings, etc) " + 
		"appears in the GUT panel, and [b]not[/b] the Output or Debugger panels.  \n" + 
		"The Editor cannot be used while tests are running.  If you are trying to test for errors, this " + 
		"mode provides the best output.")
	button_box.add_child(_btn_blocking)
	_btn_non_blocking = _oe930085b("Externally - NonBlocking", button_desc, 
		"Debugger is not enabled, and cannot be enabled.  All output (print, errors, warnings, etc) " + 
		"appears in the GUT panel, and [b]not[/b] the Output or Debugger panels.  \n" + 
		"Test output is streamed to the GUT panel.  The editor is not blocked, but can be less " + 
		"responsive when there is a lot of output.  This is the only mode that supports the --headless argument.")
	button_box.add_child(_btn_non_blocking)

	_add_title("Command Line Arguments")
	_arg_vbox = VBoxContainer.new()
	_o2a9dd69a.add_child(_arg_vbox)
	opt_maker.base_container = _arg_vbox
	_oba7ee2a4 = opt_maker._o83d1c11f("additional_arguments", additional_arguments, "", "")
	_oba7ee2a4.value_ctrl.placeholder_text = "Put your arguments here.  Ex:  --verbose -glog 0"
	_oba7ee2a4.value_ctrl.select_all_on_focus = false
	_o7be062c4(
		"Supply any command line options for GUT and/or Godot when running externally.  You cannot use " + 
		"spaces in values.  See the Godot and GUT documentation for valid arguments.  GUT arguments " + 
		"specified here take precedence over your config.")
	_o7be062c4("[b]Be Careful[/b]  There are plenty of argument combinations that may make this " + 
		"act wrong/odd/bad/horrible.  Some arguments you might [i]want[/i] " + 
		"to use but [b]shouldn't[/b] are checked for, but not that many.  Choose your arguments carefully (generally good advice).")

	opt_maker.base_container = _o2a9dd69a
	_add_title("Display CLI Help")
	_o7be062c4("You can use these buttons to get a list of valid GUT and Godot options.  They print the CLI help text for each to the [b]Output Panel[/b].")
	_btn_godot_help = Button.new()
	_btn_godot_help.text = "Print Godot CLI Help"
	_o2a9dd69a.add_child(_btn_godot_help)
	_btn_godot_help.pressed.connect( func():
		await _obdfe91a0("get_godot_help"))

	_od5281d50 = Button.new()
	_od5281d50.text = "Print GUT CLI Help"
	_o2a9dd69a.add_child(_od5281d50)
	_od5281d50.pressed.connect( func():
		await _obdfe91a0("get_gut_help"))

	_oad9add2d = true


func _obdfe91a0(help_method_name):
	_btn_godot_help.disabled = true
	_od5281d50.disabled = true
	var re = GutUtils._o50afafb1.instantiate()
	add_child(re)
	re.visible = false
	var text = await re.call(help_method_name)
	print(text)
	re.queue_free()
	_btn_godot_help.disabled = false
	_od5281d50.disabled = false
	if (GutEditorGlobals._o19faf94c != null):
		GutEditorGlobals._o19faf94c._oa1d7ef98()


func _save_to_config_file(f: ConfigFile):
	f.clear()
	f.set_value("main", "run_mode", run_mode)
	f.set_value("main", "additional_arguments", opt_maker.controls.additional_arguments.value)


func save_to_file(path = _o7761c11b):
	_save_to_config_file(_config_file)
	_config_file.save(path)


func _load_from_config_file(f):
	run_mode = f.get_value("main", "run_mode", _o12d1fb3d)
	opt_maker.controls.additional_arguments.value = \
	f.get_value("main", "additional_arguments", "")


func load_from_file(path = _o7761c11b):
	_config_file.load(path)
	_load_from_config_file(_config_file)


func reset():
	_load_from_config_file(_config_file)


func _o12ad1e5b():
	return additional_arguments.split(" ", false)


func _o08e9252c():
	return run_mode != _o12d1fb3d


var _oaa14d81a = [
	"-d", "--debug", 
	"-s", "--script", 
	"-e", "--editor"
]
var _of66b599c = [
	"--headless"
]
func _o9c19f11f():
	var arg_array = _o12ad1e5b()
	var i = 0
	var invalid_found = false
	while i < _oaa14d81a.size() and !invalid_found:
		if (arg_array.has(_oaa14d81a[i])):
			invalid_found = true
		i += 1

	if (run_mode == _o5a043a03):
		i = 0
		while i < _of66b599c.size() and !invalid_found:
			if (arg_array.has(_of66b599c[i])):
				invalid_found = true
			i += 1

	return !invalid_found


func get_godot_help():
	return ""
