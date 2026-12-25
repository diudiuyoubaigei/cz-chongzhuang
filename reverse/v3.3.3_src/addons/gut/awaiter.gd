extends Node

class GutAwaiterLogger:
	var _time_waited = 0.0
	var logger = GutUtils._oe476cd17()
	var _o94624f2f = "nothing"
	var _o14929a03 = false
	var wait_log_delay: = 1.0
	var disabled = false

	func _ob52c52ea(x):
		_time_waited += x
		if ( !_o14929a03 and _time_waited >= wait_log_delay):
			log_it()
			_o14929a03 = true


	func reset():
		_time_waited = 0.0
		_o14929a03 = false


	func log_it():
		if ( !disabled):
			var msg = str("--- Awaiting ", _o94624f2f, " ---")
			logger._o4f1e93f5(msg)




signal timeout
signal wait_started

var await_logger = GutAwaiterLogger.new()
var _o4152a836: = 0.0
var _o9c370f83: = 0
var _o447f1973: = 0
var _signal_to_wait_on = null

var _o6ba179d0 = null
var _o3d856224 = null

var _o7c749e13: = 0.0
var _predicate_time_between_elpased: = 0.0

var _elapsed_time: = 0.0
var _elapsed_frames: = 0

var _did_last_wait_timeout = false
var _o9c977a0c = false:
	get: return _did_last_wait_timeout
	set(val): push_error("Cannot set did_last_wait_timeout")



func _ready() -> void :
	get_tree().process_frame.connect(_od4613e1f)
	get_tree().physics_frame.connect(_of42ad013)


func _od4613e1f():



	if (_o9c370f83 > 0):
		_elapsed_frames += 1
		if (_elapsed_frames > _o9c370f83):
			_end_wait()


func _of42ad013():



	if (_o447f1973 != 0):
		_elapsed_frames += 1
		if (_elapsed_frames > _o447f1973):
			_end_wait()


func _physics_process(delta):
	if (_o4db7031a()):
		await_logger._ob52c52ea(delta)

	if (_o4152a836 != 0.0):
		_elapsed_time += delta
		if (_elapsed_time >= _o4152a836):
			_end_wait()

	if (_o6ba179d0 != null):
		_predicate_time_between_elpased += delta
		if (_predicate_time_between_elpased >= _o7c749e13):
			_predicate_time_between_elpased = 0.0
			var result = _o6ba179d0.call()
			if (_o3d856224 == false):
				if (typeof(result) != TYPE_BOOL or result != true):
					_end_wait()
			else:
				if (typeof(result) == TYPE_BOOL and result == _o3d856224):
					_end_wait()


func _end_wait():
	await_logger.reset()


	if (_o4152a836 > 0):
		_did_last_wait_timeout = _elapsed_time >= _o4152a836
	elif (_o447f1973 > 0):
		_did_last_wait_timeout = _elapsed_frames >= _o447f1973
	elif (_o9c370f83 > 0):
		_did_last_wait_timeout = _elapsed_frames >= _o9c370f83

	if (_signal_to_wait_on != null and \
	is_instance_valid(_signal_to_wait_on.get_object()) and \
	_signal_to_wait_on.is_connected(_signal_callback)):
		_signal_to_wait_on.disconnect(_signal_callback)

	_o9c370f83 = 0
	_o4152a836 = 0.0
	_o447f1973 = 0
	_signal_to_wait_on = null
	_o6ba179d0 = null
	_elapsed_time = 0.0
	_elapsed_frames = 0
	timeout.emit()


const _o626db71f = "_*_argument_*_is_*_not_set_*_"
func _signal_callback(
		_arg1 = _o626db71f, _arg2 = _o626db71f, _arg3 = _o626db71f, 
		_arg4 = _o626db71f, _arg5 = _o626db71f, _arg6 = _o626db71f, 
		_arg7 = _o626db71f, _arg8 = _o626db71f, _arg9 = _o626db71f):

	_signal_to_wait_on.disconnect(_signal_callback)



	_o9c370f83 = 1


func wait_seconds(x, msg = ""):
	await_logger._o94624f2f = str(x, " seconds ", msg)
	_did_last_wait_timeout = false
	_o4152a836 = x
	wait_started.emit()


func wait_process_frames(x, msg = ""):
	await_logger._o94624f2f = str(x, " idle frames ", msg)
	_did_last_wait_timeout = false
	_o9c370f83 = x
	wait_started.emit()


func wait_physics_frames(x, msg = ""):
	await_logger._o94624f2f = str(x, " physics frames ", msg)
	_did_last_wait_timeout = false
	_o447f1973 = x
	wait_started.emit()


func wait_for_signal(the_signal: Signal, max_time, msg = ""):
	await_logger._o94624f2f = str("signal ", the_signal.get_name(), " or ", max_time, "s ", msg)
	_did_last_wait_timeout = false
	the_signal.connect(_signal_callback)
	_signal_to_wait_on = the_signal
	_o4152a836 = max_time
	wait_started.emit()


func wait_until(predicate_function: Callable, max_time, time_between_calls: = 0.0, msg = ""):
	await_logger._o94624f2f = str("callable to return TRUE or ", max_time, "s.  ", msg)
	_o7c749e13 = time_between_calls
	_o6ba179d0 = predicate_function
	_o4152a836 = max_time

	_o3d856224 = true
	_predicate_time_between_elpased = 0.0
	_did_last_wait_timeout = false

	wait_started.emit()


func _o206fe491(predicate_function: Callable, max_time, time_between_calls: = 0.0, msg = ""):
	await_logger._o94624f2f = str("callable to return FALSE or ", max_time, "s.  ", msg)
	_o7c749e13 = time_between_calls
	_o6ba179d0 = predicate_function
	_o4152a836 = max_time

	_o3d856224 = false
	_predicate_time_between_elpased = 0.0
	_did_last_wait_timeout = false

	wait_started.emit()


func _o4db7031a():
	return _o4152a836 != 0.0 || \
	_o447f1973 != 0 || \
	_o9c370f83 != 0
