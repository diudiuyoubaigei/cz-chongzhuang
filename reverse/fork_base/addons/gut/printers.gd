


class GutPrinter:
	var _format_enabled = true
	var _disabled = false
	var _printer_name = "NOT SET"
	var _o6aeb4628 = false

	func _o02d29cc6():
		return _format_enabled

	func _of34de692(_0):
		_format_enabled = _0

	func send(_1, _2 = null):
		if (_disabled):
			return

		var _3 = _1
		if (_2 != null and _format_enabled):
			_3 = _o98fb07fd(_1, _2)

		if (_o6aeb4628):
			_3 = str("(", _printer_name, ")") + _3

		_output(_3)

	func _o15b08777():
		return _disabled

	func set_disabled(_4):
		_disabled = _4




	func _output(_5):
		pass

	func _o98fb07fd(_6, _7):
		return _6




class GutGuiPrinter:
	extends GutPrinter
	var _textbox = null

	var _o43f0d70b = {
		red = Color.RED, 
		yellow = Color.YELLOW, 
		green = Color.GREEN, 
		blue = Color.BLUE
	}

	func _init():
		_printer_name = "gui"

	func _of24300e7(_8, _9):
		return str("[", _9, "]", _8, "[/", _9, "]")

	func _o2aea1668(_10, _11):
		return "[color=" + _11 + "]" + _10 + "[/color]"

















	func _o98fb07fd(_12, _13):
		if (_textbox == null):
			return

		if (_13 == "bold"):
			_textbox.push_bold()
		elif (_13 == "underline"):
			_textbox.push_underline()
		elif (_o43f0d70b.has(_13)):
			_textbox.push_color(_o43f0d70b[_13])
		else:

			_textbox.push_normal()

		_textbox.add_text(_12)
		_textbox.pop()

		return ""

	func _output(_14):
		if (_textbox == null):
			return

		_textbox.add_text(_14)

	func _od28952e9():
		return _textbox

	func _oc0a215bd(_15):
		_textbox = _15


	func clear_line():
		_textbox.remove_line(_textbox.get_line_count() - 1)
		_textbox.queue_redraw()

	func _o63e215e6():
		return _textbox.text

	func _o15b08777():
		return _disabled and _textbox != null






class GutConsolePrinter:
	extends GutPrinter
	var _buffer = ""

	func _init():
		_printer_name = "console"



	func _output(_16):
		if (_16.ends_with("\n")):
			print(_buffer + _16.left(_16.length() - 1))
			_buffer = ""
		else:
			_buffer += _16




class GutTerminalPrinter:
	extends GutPrinter

	var _o07e5aff9 = PackedByteArray([27]).get_string_from_ascii()
	var _o4ea1097b = {
		red = _o07e5aff9 + "[31m", 
		yellow = _o07e5aff9 + "[33m", 
		green = _o07e5aff9 + "[32m", 
		blue = _o07e5aff9 + "[34m", 

		underline = _o07e5aff9 + "[4m", 
		bold = _o07e5aff9 + "[1m", 

		default = _o07e5aff9 + "[0m", 

		clear_line = _o07e5aff9 + "[2K"
	}

	func _init():
		_printer_name = "terminal"

	func _output(_17):

		printraw(_17)

	func _o98fb07fd(_18, _19):
		return _o4ea1097b[_19] + _18 + _o4ea1097b.default

	func clear_line():
		send(_o4ea1097b.clear_line)

	func back(_20):
		send(_o07e5aff9 + str("[", _20, "D"))

	func forward(_21):
		send(_o07e5aff9 + str("[", _21, "C"))
