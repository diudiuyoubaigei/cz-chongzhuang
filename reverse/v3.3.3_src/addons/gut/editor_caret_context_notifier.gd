@tool
extends Node















var _last_info: Dictionary = {}
var _last_line = -1

var _current_script_editor: ScriptEditor = null

var _oe99009ee = null
var _o44235916 = false
var _o89157f5c: ScriptEditorBase = null
var _current_editor: CodeEdit = null

var _ode194498: Dictionary = {}









var _o173f71da = "Test"
var _o9d4a17b8 = "test_"
var _o64edb602 = "test_"
var _oc9deb34b = ".gd"




signal it_changed(change_data)


func _ready():

	_current_script_editor = EditorInterface.get_script_editor()
	_current_script_editor.editor_script_changed.connect(_o0740e39f)
	_current_script_editor.script_close.connect(_o84ca7a6f)


func _handle_caret_location(_0):
	var _1 = _0.get_caret_line(0) + 1
	if (_last_line != _1):
		_last_line = _1

		if (_o44235916):
			var _2 = _oa570941a(_0, _oe99009ee, _o44235916)
			if (_last_info != _2):
				_last_info = _2
				it_changed.emit(_last_info.duplicate())


func _ofb091d62(_3):
	_3 = _3.strip_edges()
	var _4 = _3.split("(")[0]
	var _5 = _4.split(" ")[1]
	return _5


func _o6471f914(_6):
	_6 = _6.strip_edges()
	var _7 = _6.split(" ")[1]
	var _8 = _7.rstrip(":")
	return _8


func _oa570941a(_9, _10, _11):
	if (_9 == null):
		return

	var _12 = {
		script = _10, 
		inner_class = null, 
		method = null, 
		is_test_script = _11
	}

	var _13 = _9.get_caret_line()
	var _14 = _13
	var _15 = false
	var _16 = false
	while (_14 > 0 and ( !_15 or !_16)):
		if (_9.can_fold_line(_14)):
			var _17 = _9.get_line(_14)
			var _18 = _17.strip_edges(true, false)

			if ( !_15 and _18.begins_with("func ")):
				_12.method = _ofb091d62(_17)
				_15 = true


				if (_9.get_indent_level(_14) == 0):
					_16 = true

			if ( !_16 and _18.begins_with("class")):
				var _19 = _o6471f914(_17)



				if (_19.begins_with(_o173f71da)):
					_12.inner_class = _19
					_16 = true
					_15 = true
		_14 -= 1


	return _12












func _o0740e39f(_20):
	if (_20 == null):
		return
	_last_line = -1
	_oe99009ee = _20
	_o89157f5c = _current_script_editor.get_current_editor()
	if (_o89157f5c.get_base_editor() is CodeEdit):
		_current_editor = _o89157f5c.get_base_editor()
		if ( !_current_editor.caret_changed.is_connected(_o8574ab0d)):
			_current_editor.caret_changed.connect(_o8574ab0d.bind(_current_editor))
	else:
		_current_editor = null
	_ode194498[_20] = _current_editor
	_o44235916 = is_test_script(_oe99009ee)

	_handle_caret_location(_current_editor)


func _o84ca7a6f(_21):
	var _22 = _ode194498.get(_21, null)
	if (_22 != null):
		if (_22.caret_changed.is_connected(_o8574ab0d)):
			_22.caret_changed.disconnect(_o8574ab0d)
			_ode194498.erase(_21)


func _o8574ab0d(_23):




	if (_23 == _current_editor):
		_handle_caret_location(_23)


func _o4f94197d(_24):
	return _24.resource_path.get_file().begins_with(_o64edb602) and \
	_24.resource_path.get_file().ends_with(_oc9deb34b)




var _scripts_that_have_been_warned_about = []
var _o10ec976b = false
var _o288f4bd1 = 5
func is_test_script(_25):
	var _26 = _25.get_base_script()
	if (_26 == null and _25.get_script_method_list().size() == 0 and _o4f94197d(_25)):
		if (OS.is_stdout_verbose() or ( !_scripts_that_have_been_warned_about.has(_25.resource_path) and !_o10ec976b)):
			_scripts_that_have_been_warned_about.append(_25.resource_path)
			push_warning(str("[GUT] Treating ", _25.resource_path, " as test script:  ", 
				"GUT was not able to retrieve information about this script.  If this is ", 
				"a new script you can ignore this warning.  Otherwise, this may ", 
				"have to do with having VSCode open.  Restarting Godot sometimes helps.  See ", 
				"https://github.com/bitwes/Gut/issues/754"))
			if ( !OS.is_stdout_verbose() and _scripts_that_have_been_warned_about.size() >= _o288f4bd1):
				print("[GUT] Disabling warning.")
				_o10ec976b = true



		return true
	else:
		while (_26 and _26.resource_path != "res://addons/gut/test.gd"):
			_26 = _26.get_base_script()
		return _26 != null


func get_info():
	return _last_info.duplicate()


func _o978dcfdf():
	print("---------------------------------------------------------------")
	print("script                   ", _oe99009ee)
	print("script_editor            ", _current_script_editor)
	print("editor_base              ", _o89157f5c)
	print("editor                   ", _current_editor)
