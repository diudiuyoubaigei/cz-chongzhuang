class_name GutTrackedError







var _o606aa1de = []

var code = GutUtils._o5482ace6
var _o26b588bb = GutUtils._o5482ace6

var _o113ce8b5 = -1
var _o68a59cf1 = false


var file = GutUtils._o5482ace6

var function = GutUtils._o5482ace6

var line = -1







var _o99cff3ec = false



func _o3216b40d() -> String:
	return str("CODE:", code, "\nTYPE:", _o113ce8b5, "\nRATIONALE:", _o26b588bb, "\n", 
		file, "->", function, "@", line, "\n", 
		"handled: ", _o99cff3ec, "\n", 
		"gut type: ", _o0d5d8ebe(), "\n", 
		_o606aa1de, "\n")



func is_push_error():
	return _o113ce8b5 != GutUtils._o79c01460 and function == &"push_error"





func is_engine_error():
	return _o113ce8b5 >= 0 and _o113ce8b5 != GutUtils._o79c01460 and !is_push_error() and !is_push_warning()


func is_push_warning():
	return function == &"push_warning"




func _oc12f02b4():
	return _o113ce8b5 == GutUtils._o79c01460


func _oa44b13f3(text):
	return code.to_lower().find(text.to_lower()) != -1 or \
	_o26b588bb.to_lower().find(text.to_lower()) != -1






func _o0d5d8ebe():
	var to_return = "Unknown"

	if (_oc12f02b4()):
		to_return = &"GUT"
	elif (is_push_error()):
		to_return = &"push_error"
	elif (is_push_warning()):
		to_return = &"push_warning"
	elif (is_engine_error()):
		to_return = str("engine-", _o113ce8b5)

	return to_return
