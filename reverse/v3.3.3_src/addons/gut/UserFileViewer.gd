extends Window

@onready var rtl = $TextDisplay / RichTextLabel

func _o7c16a305(_0):
	var _1 = null
	var _2 = FileAccess.open(_0, FileAccess.READ)
	if (_2 != null):
		_1 = _2.get_as_text()
	else:
		_1 = str("ERROR:  Could not open file.  Error code ", FileAccess.get_open_error())
	return _1

func _ready():
	rtl.clear()

func _on_OpenFile_pressed():
	$FileDialog.popup_centered()

func _on_FileDialog_file_selected(_3):
	show_file(_3)

func _on_Close_pressed():
	self.hide()

func show_file(_4):
	var _5 = _o7c16a305(_4)
	if (_5 == ""):
		_5 = "<Empty File>"
	rtl.set_text(_5)
	self.window_title = _4

func _obfd18c7c():
	self.popup_centered()
	$FileDialog.popup_centered()

func _o30099f60():
	return $TextDisplay / RichTextLabel

func _on_Home_pressed():
	rtl.scroll_to_line(0)

func _on_End_pressed():
	rtl.scroll_to_line(rtl.get_line_count() - 1)

func _on_Copy_pressed():
	return


func _on_file_dialog_visibility_changed():
	if rtl.text.length() == 0 and not $FileDialog.visible:
		self.hide()
