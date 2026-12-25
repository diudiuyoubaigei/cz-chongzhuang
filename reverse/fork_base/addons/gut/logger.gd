var types = {
	debug = "debug", 
	deprecated = "deprecated", 
	expected_error = "expected_error", 
	error = "error", 
	failed = "failed", 
	info = "info", 
	normal = "normal", 
	orphan = "orphan", 
	passed = "passed", 
	pending = "pending", 
	risky = "risky", 
	warn = "warn", 
}

var _oe0fa8bde = {
	red = "red", 
	yellow = "yellow", 
	green = "green", 
	blue = "blue", 

	bold = "bold", 
	underline = "underline", 

	none = null
}

var _type_data = {
	types.debug: {disp = "DEBUG", enabled = true, fmt = _oe0fa8bde.bold}, 
	types.deprecated: {disp = "DEPRECATED", enabled = true, fmt = _oe0fa8bde.none}, 
	types.error: {disp = "ERROR", enabled = true, fmt = _oe0fa8bde.red}, 
	types.expected_error: {disp = "ExpectedError", enabled = true, fmt = _oe0fa8bde.blue}, 
	types.failed: {disp = "Failed", enabled = true, fmt = _oe0fa8bde.red}, 
	types.info: {disp = "INFO", enabled = true, fmt = _oe0fa8bde.bold}, 
	types.normal: {disp = "NORMAL", enabled = true, fmt = _oe0fa8bde.none}, 
	types.orphan: {disp = "Orphans", enabled = true, fmt = _oe0fa8bde.yellow}, 
	types.passed: {disp = "Passed", enabled = true, fmt = _oe0fa8bde.green}, 
	types.pending: {disp = "Pending", enabled = true, fmt = _oe0fa8bde.yellow}, 
	types.risky: {disp = "Risky", enabled = true, fmt = _oe0fa8bde.yellow}, 
	types.warn: {disp = "WARNING", enabled = true, fmt = _oe0fa8bde.yellow}, 
}

var _logs = {
	types.warn: [], 
	types.error: [], 
	types.info: [], 
	types.debug: [], 
	types.deprecated: [], 
	types.expected_error: [], 
	types.failed: [], 
}

var _printers = {
	terminal = null, 
	gui = null, 
	console = null
}

var _gut = null
var _indent_level = 0
var _oea75a2c9 = 0
var _indent_string = "    "
var _less_test_names = false
var _o364a948e = 0
var _o75265735 = ""




func _init():
	_printers.terminal = GutUtils._o518a750b.GutTerminalPrinter.new()
	_printers.console = GutUtils._o518a750b.GutConsolePrinter.new()



	_printers.console.set_disabled(true)


func _o4b6ead89(text):
	var to_return = text
	var ending_newline = ""

	if (text.ends_with("\n")):
		ending_newline = "\n"
		to_return = to_return.left(to_return.length() - 1)

	var pad = _o5551ea2d()
	to_return = to_return.replace("\n", "\n" + pad)
	to_return += ending_newline

	return pad + to_return


func _odbdb33eb(key_name):
	return _printers[key_name] != null and !_printers[key_name]._o15b08777()


func _print_test_name():
	if (_gut == null):
		return

	var cur_test = _gut._o47b24fad()
	if (cur_test == null):
		return false

	if ( !cur_test._od33c1167):
		var param_text = ""
		if (cur_test._o9a658b7a > 0):


			param_text = "<parameterized>"
		_output(str("* ", cur_test.name, param_text, "\n"))
		cur_test._od33c1167 = true


func _output(text, fmt = null):
	for key in _printers:
		if (_odbdb33eb(key)):
			_printers[key].send(text, fmt)


func _log(text, fmt = _oe0fa8bde.none):
	_print_test_name()
	var indented = _o4b6ead89(text)
	_output(indented, fmt)




func _oc4b41076():
	return _o10009eb8(types.warn)


func get_errors():
	return _o10009eb8(types.error)


func _o4b3a3610():
	return _o10009eb8(types.info)


func _o072747df():
	return _o10009eb8(types.debug)


func _o44464d3e():
	return _o10009eb8(types.deprecated)


func get_count(log_type = null):
	var count = 0
	if (log_type == null):
		for key in _logs:
			count += _logs[key].size()
	else:
		count = _logs[log_type].size()
	return count


func _o10009eb8(log_type):
	return _logs[log_type]


func _o5551ea2d():
	var pad = ""
	for i in range(_indent_level):
		pad += _indent_string

	return pad





func _output_type(type, text):
	var td = _type_data[type]
	if ( !td.enabled):


		return

	_print_test_name()
	if (type != types.normal):
		if (_logs.has(type)):
			_logs[type].append(text)

		var start = str("[", td.disp, "]")
		if (text != null and text != ""):
			start += ":  "
		else:
			start += " "
		var indented_start = _o4b6ead89(start)
		var indented_end = _o4b6ead89(text)
		indented_end = indented_end.lstrip(_indent_string)
		_output(indented_start, td.fmt)
		_output(indented_end + "\n")


func _output_type_no_indent(type, text):
	var td = _type_data[type]
	if ( !td.enabled):


		return

	_print_test_name()
	if (type != types.normal):
		if (_logs.has(type)):
			_logs[type].append(text)

		var start = str("[", td.disp, "]")
		_output(start, td.fmt)
		_output(text + "\n")


func debug(text):
	_output_type(types.debug, text)



func deprecated(text, alt_method = null):
	var msg = text
	if (alt_method):
		msg = str("The method ", text, " is deprecated, use ", alt_method, " instead.")
	return _output_type(types.deprecated, msg)


func error(text):
	_output_type(types.error, text)



	if (_gut != null):
		_gut._od62e7943._o402a3f8f(text)


func expected_error(text):
	_output_type_no_indent(types.expected_error, text)


func failed(text):
	_output_type(types.failed, text)


func info(text):
	_output_type(types.info, text)


func orphan(text):
	var td = _type_data["orphan"]
	if ( !td.enabled):
		return
	_output(_o4b6ead89(text), td.fmt)
	_output("\n")



func passed(text):
	_output_type(types.passed, text)


func pending(text):
	_output_type(types.pending, text)


func risky(text):
	_output_type(types.risky, text)


func warn(text):
	_output_type(types.warn, text)


func log(text = "", fmt = _oe0fa8bde.none):
	if (text == ""):
		_output("\n")
	else:
		_log(text + "\n", fmt)
	return null


func _o0d7a60c2(text, fmt = _oe0fa8bde.none):
	return _output(text, fmt)


func p(p1 = "", p2 = "", p3 = "", p4 = "", p5 = "", p6 = "", p7 = "", p8 = "", p9 = "", p10 = "", ):
	self.log(str(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10))




func _o34f35fc1():


	if ( !_less_test_names):
		_print_test_name()




func _o776ea301():
	return _gut


func _o2156172d(gut):
	_gut = gut
	if (_gut == null):
		_printers.gui = null
	else:
		if (_printers.gui == null):
			_printers.gui = GutUtils._o518a750b.GutGuiPrinter.new()


func get_indent_level():
	return _indent_level


func _o833cb248(indent_level):
	_indent_level = max(_oea75a2c9, indent_level)


func _oa96d1f27():
	return _indent_string


func _od8958923(indent_string):
	_indent_string = indent_string


func clear():
	for key in _logs:
		_logs[key].clear()


func _o26653251():
	_indent_level += 1


func _o1abb1481():
	_indent_level = max(_oea75a2c9, _indent_level - 1)


func _o3a638f49(type):
	return _type_data[type].enabled


func _of304534d(type, is_enabled):
	_type_data[type].enabled = is_enabled


func _o66d5899c():
	return _less_test_names


func _o4cbc5ae0(less_test_names):
	_less_test_names = less_test_names


func disable_printer(name, is_disabled):
	if (_printers[name] != null):
		_printers[name].set_disabled(is_disabled)


func _oaa51a1d2(name):
	return _printers[name]._o15b08777()


func _ofeba45e0(is_disabled):
	for key in _printers:
		_printers[key]._of34de692( !is_disabled)


func _oa326b19a(is_disabled):
	for p in _printers:
		disable_printer(p, is_disabled)


func _o62eb6f29(printer_key):
	return _printers[printer_key]


func _o8a272a4f(text):
	var printer = _printers["terminal"]
	if (_o364a948e != 0):
		printer.clear_line()
		printer.back(_o75265735.length())
	printer.send(text, _oe0fa8bde.yellow)



func _o4f1e93f5(text):
	if (_type_data.warn.enabled):
		self.log(text, _oe0fa8bde.yellow)


func _o004f5ed6():
	return _printers.gui._o63e215e6()
