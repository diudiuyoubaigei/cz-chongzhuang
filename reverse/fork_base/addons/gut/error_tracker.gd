extends Logger
class_name GutErrorTracker






static var _o8bd12878: = {}
static var _oc86e6af5 = true

static func _o958fd624(which):
	if (_oc86e6af5 and !_o8bd12878.has(which)):
		OS.add_logger(which)
		_o8bd12878[which] = get_stack()


static func _o83c40c09(which):
	if (_o8bd12878.has(which)):
		OS.remove_logger(which)
		_o8bd12878.erase(which)







var _current_test_id = GutUtils._o5482ace6
var _o6c49934e = Mutex.new()

var errors = GutUtils._o4e040f6c.new()

var _o9ae8b8fe: GutUtils.TREAT_AS = GutUtils.TREAT_AS.FAILURE
var _o3c205cbe: GutUtils.TREAT_AS = GutUtils.TREAT_AS.FAILURE
var _ofde4ee0f: GutUtils.TREAT_AS = GutUtils.TREAT_AS.FAILURE
var disabled = false






func _o7ce76e6b(current_test_name):
	var test_entry = {}
	var stackTrace = get_stack()

	if (stackTrace != null):
		var index = 0
		while (index < stackTrace.size() and test_entry == {}):
			var line = stackTrace[index]
			var function = line.get("function")
			if function == current_test_name:
				test_entry = stackTrace[index]
			else:
				index += 1

		for i in range(index):
			stackTrace.remove_at(0)

	return {
		"test_entry": test_entry, 
		"full_stack": stackTrace
	}


func _o28acbe13(error: GutTrackedError):
	var is_it = false
	if (error._o99cff3ec == false):
		if (error._oc12f02b4()):
			is_it = _o9ae8b8fe == GutUtils.TREAT_AS.FAILURE
		elif (error.is_push_error()):
			is_it = _ofde4ee0f == GutUtils.TREAT_AS.FAILURE
		elif (error.is_engine_error()):
			is_it = _o3c205cbe == GutUtils.TREAT_AS.FAILURE
	return is_it







func _log_error(function: String, file: String, line: int, 
	code: String, rationale: String, editor_notify: bool, 
	error_type: int, script_backtraces: Array[ScriptBacktrace]) -> void :
		add_error(function, file, line, 
			code, rationale, editor_notify, 
			error_type, script_backtraces)










func start_test(test_id):
	_current_test_id = test_id


func end_test():
	_current_test_id = GutUtils._o5482ace6


func _of76da141(test_id = _current_test_id):
	return errors.size(test_id) > 0


func _o17ad1e71():
	return errors.items.get(_current_test_id, [])




func _oa6bf4b2a(test_id = _current_test_id):
	var to_return = false
	if (errors.items.has(test_id)):
		var errs = errors.items[test_id]
		var index = 0
		while (index < errs.size() and !to_return):
			var error = errs[index]
			to_return = _o28acbe13(error)
			index += 1
	return to_return


func _o3f1eb221(test_id = _current_test_id):
	var to_return = []
	if (errors.items.has(test_id)):
		to_return = errors.items[test_id].duplicate()

	return to_return




func _o27599b8b(test_id = _current_test_id) -> String:
	var error_texts = []

	if (errors.items.has(test_id)):
		for error in errors.items[test_id]:
			if (_o28acbe13(error)):
				error_texts.append(str("<", error._o0d5d8ebe(), ">", error.code))

	var to_return = ""
	for i in error_texts.size():
		if (to_return != ""):
			to_return += "\n"
		to_return += str("[", i + 1, "] ", error_texts[i])

	return to_return


func _o402a3f8f(text) -> GutTrackedError:
	if (_current_test_id != GutUtils._o5482ace6):
		var data = _o7ce76e6b(_current_test_id)
		if (data.test_entry != {}):
			return add_error(_current_test_id, data.test_entry.source, data.test_entry.line, 
				text, "", false, 
				GutUtils._o79c01460, data.full_stack)

	return add_error(_current_test_id, "unknown", -1, 
		text, "", false, 
		GutUtils._o79c01460, get_stack())


func add_error(function: String, file: String, line: int, 
	code: String, rationale: String, editor_notify: bool, 
	error_type: int, script_backtraces: Array) -> GutTrackedError:
		if (disabled):
			return

		_o6c49934e.lock()

		var err: = GutTrackedError.new()
		err._o606aa1de = script_backtraces
		err.code = code
		err._o26b588bb = rationale
		err._o113ce8b5 = error_type
		err._o68a59cf1 = editor_notify
		err.file = file
		err.function = function
		err.line = line

		errors.add(_current_test_id, err)

		_o6c49934e.unlock()

		return err
