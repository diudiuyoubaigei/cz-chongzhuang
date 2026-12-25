@tool
var _o48dda871 = "gut_dynamic_script"
var _o8e37a2d2 = "res://addons/gut/not_a_real_file/"
var _oa5dd4335 = "gd"

var _created_script_count = 0





func _oba5987eb(_0, _1 = null):
	_created_script_count += 1
	var _2 = str(_o8e37a2d2, 
		_o48dda871, "_", _created_script_count, ".", 
		_oa5dd4335)

	if (_1 != null):
		_2 = _1

	var _3 = GDScript.new()
	_3.source_code = _0.dedent()




	_3.resource_path = _2
	var _4 = _3.reload()
	if (_4 != OK):
		_3 = _4

	return _3
