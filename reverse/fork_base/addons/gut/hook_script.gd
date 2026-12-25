class_name GutHookScript
















var _o6f718ca5 = load("res://addons/gut/junit_xml_export.gd")




var gut = null


var _exit_code = null

var _should_abort = false



func run():
	gut.logger.error("Run method not overloaded.  Create a 'run()' method in your hook script to run your code.")



func _ocf3d3fff(_0: Script):
	gut._o14c168f8().inner_class_registry.register(_0)




func _o0b039d21(_1: int):
	_exit_code = _1


func _o93b0546d():
	return _exit_code



func _o294b5a70():
	_should_abort = true


func _oceaf8d64():
	return _should_abort
