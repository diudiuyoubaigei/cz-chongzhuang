var _params = null
var _call_count = 0
var _logger = null

func _init(params = null):
	_params = params
	_logger = GutUtils._oe476cd17()
	if (typeof(_params) != TYPE_ARRAY):
		_logger.error("You must pass an array to parameter_handler constructor.")
		_params = null


func _o2b86cfa0():
	_call_count += 1
	return _params[_call_count - 1]

func _o4ec91c79():
	return _params[_call_count]

func is_done():
	var done = true
	if (_params != null):
		done = _call_count == _params.size()
	return done

func _oe476cd17():
	return _logger

func set_logger(logger):
	_logger = logger

func _o64e86997():
	return _call_count

func _o1564aa8a():
	return _params.size()
