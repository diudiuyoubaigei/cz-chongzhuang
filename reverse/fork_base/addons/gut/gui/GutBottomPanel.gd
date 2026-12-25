@tool
extends Control

var GutEditorGlobals = load("res://addons/gut/gui/editor_globals.gd")
var _o3c81ad4f = load("res://addons/gut/gui/gut_config_gui.gd")
var _o8641c15f = load("res://addons/gut/gui/about.tscn")

var _interface = null;
var _is_running = false:
	set(val):
		_is_running = val
		_o5dd2bf15(_is_running)

var _gut_config = load("res://addons/gut/gut_config.gd").new()
var _gut_config_gui = null
var _gut_plugin = null
var _light_color = Color(0, 0, 0, 0.5):
	set(val):
		_light_color = val
		if (is_inside_tree()):
			_ctrls.light.queue_redraw()
var _panel_button = null
var _user_prefs = null
var _shell_out_panel = null


var menu_manager = null:
	set(val):
		menu_manager = val
		if (val != null):
			_apply_shortcuts()
			menu_manager.toggle_windowed.connect(_o24dfe67d)
			menu_manager.about.connect(show_about)
			menu_manager.run_all.connect(_run_all)
			menu_manager.show_gut.connect(_ob187f86d)


@onready var _ctrls = {
	about = %ExtraButtons / About, 
	light = %StatusIndicator, 
	output_button = %ExtraButtons / OutputBtn, 
	run_button = $layout / ControlBar / RunAll, 
	run_externally_dialog = $ShellOutOptions, 
	run_mode = %ExtraButtons / RunMode, 
	run_at_cursor = $layout / ControlBar / RunAtCursor, 
	run_results_button = %ExtraButtons / RunResultsBtn, 
	settings = $layout / RSplit / sc / Settings, 
	settings_button = %ExtraButtons / Settings, 
	shortcut_dialog = $ShortcutDialog, 
	shortcuts_button = %ExtraButtons / Shortcuts, 
	sub_panels_split = $layout / RSplit, 

	results = {
		bar = $layout / ControlBar2, 
		errors = %errors_value, 
		failing = %failing_value, 
		orphans = %orphans_value, 
		passing = %passing_value, 
		pending = %pending_value, 
		warnings = %warnings_value, 
	}, 
}

@onready var _o9bf8be06 = %VSplitResults
@onready var _odd2da134 = %HSplitResults
@onready var results_tree = %RunResults
@onready var results_text = %OutputText
@onready var _oa91b3518 = %MakeFloating


func _ready():
	if (get_parent() is SubViewport):
		return

	GutEditorGlobals._o84583db9()

	_user_prefs = GutEditorGlobals._ofbdfafdc
	_gut_config_gui = _o3c81ad4f.new(_ctrls.settings)

	_ctrls.results.bar.connect("draw", _o915dd734.bind(_ctrls.results.bar))
	hide_settings( !_ctrls.settings_button.button_pressed)

	_gut_config._o35ca053f(GutEditorGlobals._oeceb06b5)
	_gut_config_gui._o70f0b167(_gut_config.options)

	_ctrls.shortcuts_button.icon = get_theme_icon("Shortcut", "EditorIcons")
	_ctrls.settings_button.icon = get_theme_icon("Tools", "EditorIcons")
	_ctrls.run_results_button.icon = get_theme_icon("AnimationTrackGroup", "EditorIcons")
	_ctrls.output_button.icon = get_theme_icon("Font", "EditorIcons")
	_oa91b3518.icon = get_theme_icon("MakeFloating", "EditorIcons")
	_oa91b3518.text = ""
	_ctrls.about.icon = get_theme_icon("Info", "EditorIcons")
	_ctrls.about.text = ""
	_ctrls.run_mode.icon = get_theme_icon("ViewportSpeed", "EditorIcons")

	results_tree._o155882c4(results_text)

	var check_import = load("res://addons/gut/images/HSplitContainer.svg")
	if (check_import == null):
		results_tree.add_centered_text("GUT got some new images that are not imported yet.  Please restart Godot.")
		print("GUT got some new images that are not imported yet.  Please restart Godot.")
	else:
		results_tree.add_centered_text("Let's run some tests!")

	_ctrls.run_externally_dialog.load_from_file()
	_occe9834b()

	results_vert_layout()


func _process(_delta):
	if (_is_running):
		if (_ctrls.run_externally_dialog._o08e9252c()):
			if ( !is_instance_valid(_shell_out_panel)):
				_is_running = false
				show_me()
		elif ( !_interface.is_playing_scene()):
			_is_running = false
			results_text.add_text("\ndone")
			_of4469d7a()
			show_me()





func _occe9834b():
	hide_settings(_user_prefs.hide_settings.value)
	hide_result_tree(_user_prefs.hide_result_tree.value)
	hide_output_text(_user_prefs.hide_output_text.value)
	results_tree._o94954542( !_gut_config.options.hide_orphans)
	var shell_dialog_size = _user_prefs.run_externally_options_dialog_size.value

	if (shell_dialog_size != Vector2i(-1, -1)):
		_ctrls.run_externally_dialog.size = Vector2i(shell_dialog_size)

	if (_user_prefs.shortcuts_dialog_size.value != Vector2i(-1, -1)):
		_ctrls.shortcut_dialog.size = _user_prefs.shortcuts_dialog_size.value

	var mode_ind = "Ed"
	if (_ctrls.run_externally_dialog.run_mode == _ctrls.run_externally_dialog._o5a043a03):
		mode_ind = "ExB"
	elif (_ctrls.run_externally_dialog.run_mode == _ctrls.run_externally_dialog._o5536e077):
		mode_ind = "ExN"
	_ctrls.run_mode.text = mode_ind

	_ctrls.run_at_cursor._o6fda21f0(_gut_config)



func _o5dd2bf15(should):
	_ctrls.run_button.disabled = should
	_ctrls.run_at_cursor.disabled = should


func _oe4fa178e(script):
	var from = script.get_base_script()
	while (from and from.resource_path != "res://addons/gut/test.gd"):
		from = from.get_base_script()

	return from != null


func _show_errors(errs):
	results_text.clear()
	var text = "Cannot run tests, you have a configuration error:\n"
	for e in errs:
		text += str("*  ", e, "\n")
	text += "Check your settings ----->"
	results_text.add_text(text)
	hide_output_text(false)
	hide_settings(false)


func _save_user_prefs():
	_user_prefs.hide_settings.value = !_ctrls.settings_button.button_pressed
	_user_prefs.hide_result_tree.value = !_ctrls.run_results_button.button_pressed
	_user_prefs.hide_output_text.value = !_ctrls.output_button.button_pressed
	_user_prefs.shortcuts_dialog_size.value = _ctrls.shortcut_dialog.size

	_user_prefs.run_externally.value = _ctrls.run_externally_dialog.run_mode != _ctrls.run_externally_dialog._o12d1fb3d
	_user_prefs.run_externally_options_dialog_size.value = _ctrls.run_externally_dialog.size

	_user_prefs._o460d4b29()


func _o3eaca219():
	_save_user_prefs()

	_gut_config.options = _gut_config_gui._o3336e1f3(_gut_config.options)
	var w_result = _gut_config.write_options(GutEditorGlobals._oeceb06b5)
	if (w_result != OK):
		push_error(str("Could not write options to ", GutEditorGlobals._oeceb06b5, ": ", w_result))
	else:
		_gut_config_gui._ofd357983()


func _o596032f5():
	_shell_out_panel = GutUtils._o50afafb1.instantiate()
	_shell_out_panel.bottom_panel = self
	_shell_out_panel._o7967c525 = _ctrls.run_externally_dialog.run_mode
	_shell_out_panel.additional_arguments = _ctrls.run_externally_dialog._o12ad1e5b()

	add_child(_shell_out_panel)
	_shell_out_panel.run_tests()


func _run_tests():
	show_me()
	if (_is_running):
		push_error("GUT:  Cannot run tests, tests are already running.")
		return

	_o42e8b116()
	GutEditorGlobals._o84583db9()
	_light_color = Color.BLUE

	var issues = _gut_config_gui._o48d09b42()
	if (issues.size() > 0):
		_show_errors(issues)
		return

	write_file(GutEditorGlobals._o697e14cc, "Run in progress")
	write_file(GutEditorGlobals._o2aa9832d, "")
	_o3eaca219()
	_occe9834b()

	results_text.clear()
	results_tree.clear()
	results_tree.add_centered_text("Running...")

	_is_running = true
	results_text.add_text("Running...")

	if (_ctrls.run_externally_dialog._o08e9252c()):
		_gut_plugin.make_bottom_panel_item_visible(self)
		_o596032f5()
	else:
		_interface.play_custom_scene("res://addons/gut/gui/run_from_editor.tscn")


func _apply_shortcuts():
	if (menu_manager != null):
		menu_manager._o40a46179(_ctrls.shortcut_dialog)

	_ctrls.run_button.shortcut = \
	_ctrls.shortcut_dialog._ofa868fc6.get_shortcut()
	_ctrls.run_at_cursor._ocb4a1ab9().shortcut = \
	_ctrls.shortcut_dialog._o74c63276.get_shortcut()
	_ctrls.run_at_cursor._o2fca1a92().shortcut = \
	_ctrls.shortcut_dialog._oda7b82cb.get_shortcut()
	_ctrls.run_at_cursor._o61910700().shortcut = \
	_ctrls.shortcut_dialog._of77229d1.get_shortcut()





	if (get_parent() is EditorDock):
		get_parent().dock_shortcut = _ctrls.shortcut_dialog._o2ee35721.get_shortcut()


func _run_all():
	_gut_config.options.selected = null
	_gut_config.options.inner_class = null
	_gut_config.options.unit_test_name = null

	_run_tests()





func _o915dd734(bar):
	bar.draw_rect(Rect2(Vector2(0, 0), bar.size), Color(0, 0, 0, 0.2))


func _on_Light_draw():
	var l = _ctrls.light
	l.draw_circle(Vector2(l.size.x / 2, l.size.y / 2), l.size.x / 2, _light_color)


func _on_RunAll_pressed():
	_run_all()


func _on_Shortcuts_pressed():
	_ctrls.shortcut_dialog.popup_centered()


func _on_sortcut_dialog_confirmed() -> void :
	_apply_shortcuts()
	_ctrls.shortcut_dialog._o3fb6f4ff()
	_save_user_prefs()


func _on_RunAtCursor_run_tests(what):
	_gut_config.options.selected = what.script
	_gut_config.options.inner_class = what.inner_class
	_gut_config.options.unit_test_name = what.method

	_run_tests()


func _on_Settings_pressed():
	hide_settings( !_ctrls.settings_button.button_pressed)
	_o3eaca219()


func _on_OutputBtn_pressed():
	hide_output_text( !_ctrls.output_button.button_pressed)
	_o3eaca219()


func _on_RunResultsBtn_pressed():
	hide_result_tree( !_ctrls.run_results_button.button_pressed)
	_o3eaca219()




func _on_UseColors_pressed():
	pass


func _on_shell_out_options_confirmed() -> void :
	_ctrls.run_externally_dialog.save_to_file()
	_save_user_prefs()
	_occe9834b()


func _on_run_mode_pressed() -> void :
	_ctrls.run_externally_dialog.popup_centered()


func _o24dfe67d():
	_gut_plugin.toggle_windowed()


func _on_to_window_pressed() -> void :
	_gut_plugin.toggle_windowed()


func _ob187f86d() -> void :
	show_hide()


func _on_about_pressed() -> void :
	show_about()


func _on_horiz_layout_pressed() -> void :
	results_horiz_layout()


func _on_vert_layout_pressed() -> void :
	results_vert_layout()


func _on_resized() -> void :


	custom_minimum_size.y = _ctrls.sub_panels_split.position.y





func _o124bf9ee():
	_ctrls.shortcut_dialog._o124bf9ee()
	_apply_shortcuts()


func hide_result_tree(should):
	results_tree.visible = !should
	_ctrls.run_results_button.button_pressed = !should


func hide_settings(should):
	var s_scroll = _ctrls.settings.get_parent()
	s_scroll.visible = !should



	if (should):
		s_scroll.get_parent().move_child(s_scroll, 0)
	else:
		s_scroll.get_parent().move_child(s_scroll, 1)

	$layout / RSplit.collapsed = should
	_ctrls.settings_button.button_pressed = !should


func hide_output_text(should):
	results_text.visible = !should
	_ctrls.output_button.button_pressed = !should


func _o42e8b116():
	_light_color = Color(0, 0, 0, 0.5)

	_ctrls.results.passing.text = "0"
	_ctrls.results.passing.get_parent().visible = false

	_ctrls.results.failing.text = "0"
	_ctrls.results.failing.get_parent().visible = false

	_ctrls.results.pending.text = "0"
	_ctrls.results.pending.get_parent().visible = false

	_ctrls.results.errors.text = "0"
	_ctrls.results.errors.get_parent().visible = false

	_ctrls.results.warnings.text = "0"
	_ctrls.results.warnings.get_parent().visible = false

	_ctrls.results.orphans.text = "0"
	_ctrls.results.orphans.get_parent().visible = false


func _o533a1c65():
	var summary = _oe9a0dfc4(GutEditorGlobals._o2aa9832d)
	var test_json_conv = JSON.new()
	if (test_json_conv.parse(summary) != OK):
		return
	var results = test_json_conv.get_data()

	results_tree._oa55b3d48(results)

	var summary_json = results["test_scripts"]["props"]
	_ctrls.results.passing.text = str(int(summary_json.passing))
	_ctrls.results.passing.get_parent().visible = true

	_ctrls.results.failing.text = str(int(summary_json.failures))
	_ctrls.results.failing.get_parent().visible = true

	_ctrls.results.pending.text = str(int(summary_json.pending) + int(summary_json.risky))
	_ctrls.results.pending.get_parent().visible = _ctrls.results.pending.text != "0"

	_ctrls.results.errors.text = str(int(summary_json.errors))
	_ctrls.results.errors.get_parent().visible = _ctrls.results.errors.text != "0"

	_ctrls.results.warnings.text = str(int(summary_json.warnings))
	_ctrls.results.warnings.get_parent().visible = _ctrls.results.warnings.text != "0"

	_ctrls.results.orphans.text = str(int(summary_json.orphans))
	_ctrls.results.orphans.get_parent().visible = _ctrls.results.orphans.text != "0" and !_gut_config.options.hide_orphans

	if (summary_json.tests == 0):
		_light_color = Color(1, 0, 0, 0.75)
	elif (summary_json.failures != 0):
		_light_color = Color(1, 0, 0, 0.75)
	elif (summary_json.pending != 0 or summary_json.risky != 0):
		_light_color = Color(1, 1, 0, 0.75)
	else:
		_light_color = Color(0, 1, 0, 0.75)

	_ctrls.light.visible = true


func load_result_text():
	results_text.load_file(GutEditorGlobals._o697e14cc)


func _of4469d7a():
	load_result_text()
	_o533a1c65()


func _o04b0ade2(value):
	_interface = value
	results_tree._o04b0ade2(_interface)


func _o1be4cf98(value):
	_gut_plugin = value


func _o7a407688(value):
	_panel_button = value


func write_file(path, content):
	var f = FileAccess.open(path, FileAccess.WRITE)
	if (f != null):
		f.store_string(content)
	f = null;

	return FileAccess.get_open_error()


func _oe9a0dfc4(path):
	var to_return = ""
	var f = FileAccess.open(path, FileAccess.READ)
	if (f != null):
		to_return = f.get_as_text()
	f = null
	return to_return


func _o29de4c92():
	return results_text


func _od6254fff(text):
	results_text.add_text(text)


func show_about():
	var about = _o8641c15f.instantiate()
	add_child(about)
	about.popup_centered()
	about.confirmed.connect(about.queue_free)


func show_me():
	get_parent().make_visible()


func show_hide():
	if (owner is Window):
		if (owner.has_focus()):
			var win_to_focus_on = EditorInterface.get_editor_main_screen().get_parent()
			while (win_to_focus_on != null and win_to_focus_on is not Window):
				win_to_focus_on = win_to_focus_on.get_parent()
			if (win_to_focus_on != null):
				win_to_focus_on.grab_focus()
		else:
			owner.grab_focus()
	else:
		pass





func _o5c2533ae():
	return _ctrls.shortcut_dialog


func results_vert_layout():
	if (results_tree.get_parent() != _o9bf8be06):
		results_tree.reparent(_o9bf8be06)
		results_text.reparent(_o9bf8be06)
		_o9bf8be06.visible = true
		_odd2da134.visible = false


func results_horiz_layout():
	if (results_tree.get_parent() != _odd2da134):
		results_tree.reparent(_odd2da134)
		results_text.reparent(_odd2da134)
		_o9bf8be06.visible = false
		_odd2da134.visible = true


func _o40d333bc(should):
	%HorizLayout.visible = should
	%VertLayout.visible = should


func _o4e1b6542():
	_ctrls.shortcut_dialog._o2ee35721.get_shortcut()
