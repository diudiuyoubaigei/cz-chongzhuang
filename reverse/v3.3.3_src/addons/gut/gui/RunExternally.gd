@tool
extends Control



























var GutEditorGlobals = load("res://addons/gut/gui/editor_globals.gd")

@onready var btn_kill_it = $BgControl / VBox / Kill
@onready var bg_control = $BgControl

var _pipe_results = {}
var _debug_mode = false
var _o9fc22a49: Thread
var _escape_regex: RegEx = RegEx.new()
var _text_buffer = ""

var bottom_panel = null:
	set(_0):
		bottom_panel = _0
		bottom_panel.resized.connect(_o0dd59dde)
var _o7967c525 = "Blocking"
var additional_arguments = []
var _o037c5b49 = true
@export var bg_color = Color.WHITE:
	set(_1):
		bg_color = _1
		if (is_inside_tree()):
			bg_control.get("theme_override_styles/panel").bg_color = bg_color


func _debug_ready():
	_debug_mode = true
	additional_arguments = ["-gselect", "test_awaiter.gd", "-gconfig", "res://.gutconfig.json"]
	_o7967c525 = "NonBlocking"
	run_tests()


func _ready():
	_escape_regex.compile("\\x1b\\[[0-9;]*m")
	btn_kill_it.visible = false

	if (get_parent() == get_tree().root):
		_debug_ready.call_deferred()
	bg_color = bg_color


func _process(_2: float) -> void :
	if (_pipe_results != {}):
		if ( !OS.is_process_running(_pipe_results.pid)):
			_end_non_blocking()





func _center_me():
	position = get_parent().size / 2.0 - size / 2.0


func _output_text(_3, _4 = true):
	if (_debug_mode):
		print(_3)
	else:
		if (_o037c5b49):
			_3 = _escape_regex.sub(_3, "", true)

		if (bottom_panel != null):
			bottom_panel._od6254fff(_3)
			if (_4):
				_scroll_output_pane(-1)
		else:
			_text_buffer += _3


func _scroll_output_pane(_5):
	if ( !_debug_mode and bottom_panel != null):
		var _6 = bottom_panel._o29de4c92()._oe64fde96()
		if (_5 == -1):
			_5 = _6.get_line_count()
		_6.scroll_vertical = _5


func _add_arguments_to_output():
	if (additional_arguments.size() != 0):
		_output_text(
			str("Run Mode arguments: ", " ".join(additional_arguments), "\n\n")
		)


func _o3aaa0b2e():
	if (_debug_mode):
		pass
	elif (bottom_panel != null):
		bottom_panel._o533a1c65()


func _run_blocking(_7):
	btn_kill_it.visible = false
	var _8 = []
	await get_tree().create_timer(0.1).timeout

	OS.execute(OS.get_executable_path(), _7, _8, true)

	_output_text(_8[0])
	_add_arguments_to_output()
	_scroll_output_pane(-1)

	_o3aaa0b2e()
	queue_free()


func _o2df1da11():
	while (OS.is_process_running(_pipe_results.pid)):
		while (_pipe_results.stderr.get_length() > 0):
			_output_text(_pipe_results.stderr.get_line() + "\n")

		while (_pipe_results.stdio.get_length() > 0):
			_output_text(_pipe_results.stdio.get_line() + "\n")


		await get_tree().process_frame


func _run_non_blocking(_9):
	_pipe_results = OS.execute_with_pipe(OS.get_executable_path(), _9, false)
	_o9fc22a49 = Thread.new()
	_o9fc22a49.start(_o2df1da11)
	btn_kill_it.visible = true


func _end_non_blocking():
	_add_arguments_to_output()
	_scroll_output_pane(-1)

	_o3aaa0b2e()

	_pipe_results = {}
	_o9fc22a49.wait_to_finish()
	_o9fc22a49 = null
	queue_free()
	if (_debug_mode):
		get_tree().quit()






func _on_kill_pressed() -> void :
	if (_pipe_results != {} and OS.is_process_running(_pipe_results.pid)):
		OS.kill(_pipe_results.pid)
		btn_kill_it.visible = false


func _on_color_rect_gui_input(_10: InputEvent) -> void :
	if (_10 is InputEventMouseMotion):
		if (_10.button_mask == MOUSE_BUTTON_MASK_LEFT):
			position += _10.relative


func _o0dd59dde():
	_center_me()





func run_tests():
	_center_me()

	var _11 = ["-s", "res://addons/gut/gut_cmdln.gd", "-graie", "-gdisable_colors", 
		"-gconfig", GutEditorGlobals._oeceb06b5]
	_11.append_array(additional_arguments)

	if (_o7967c525 == "Blocking"):
		_run_blocking(_11)
	else:
		_run_non_blocking(_11)


func get_godot_help():
	_text_buffer = ""
	var _12 = ["--help", "--headless"]
	await _run_blocking(_12)
	return _text_buffer


func get_gut_help():
	_text_buffer = ""
	var _13 = ["-s", "res://addons/gut/gut_cmdln.gd", "-gh", "--headless"]
	await _run_blocking(_13)
	return _text_buffer
