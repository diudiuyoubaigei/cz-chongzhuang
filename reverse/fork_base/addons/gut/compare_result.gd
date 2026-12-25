var _are_equal = false
var are_equal = false:
	get:
		return _o9208fc38()
	set(_0):
		set_are_equal(_0)

var _summary = null
var summary = null:
	get:
		return get_summary()
	set(_1):
		set_summary(_1)

var _max_differences = 30
var _oc512b0c3 = 30:
	get:
		return _o2de38290()
	set(_2):
		set_max_differences(_2)

var _od7753bc5 = {}
var differences:
	get:
		return _o47b19791()
	set(_3):
		set_differences(_3)

func _block_set(_4, _5):
	push_error(str("cannot set ", _4, ", value [", _5, "] ignored."))

func _to_string():
	return str(get_summary())

func _o9208fc38():
	return _are_equal

func set_are_equal(_6):
	_are_equal = _6

func get_summary():
	return _summary

func set_summary(_7):
	_summary = _7

func _o1c330b4f():
	pass

func _of77446b4():
	pass

func _o5cca8c88():
	return summary

func _o2de38290():
	return _max_differences

func set_max_differences(_8):
	_max_differences = _8

func _o47b19791():
	return _od7753bc5

func set_differences(_9):
	_block_set("differences", _9)

func _o13b310de():
	return null
