class_name OnScreenKeyboard

extends Menu















@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"


@onready var preview: Label = $"Frame/Container/Content/Preview"


@onready var rows: VBoxContainer = $"Frame/Container/Content/Rows"


@onready var shift_button: Button = $"Frame/Container/Content/Controls/Shift"
@onready var _o9e69f82c: Button = $"Frame/Container/Content/Controls/Symbols"
@onready var _oe5a675d9: Button = $"Frame/Container/Content/Controls/Space"
@onready var _o2bc9041e: Button = $"Frame/Container/Content/Controls/Backspace"
@onready var confirm_button: Button = $"Frame/Container/Content/Controls/Confirm"






var _o4c7a8f86: PackedScene = preload("res://resources/on_screen_key.tscn")


var field: Control = null


var layer: String = "lower"


var masked: bool = false


var entry: String = ""






const _o6edebe69: Dictionary = {
	"lower": [
		"1234567890", 
		"qwertyuiop", 
		"asdfghjkl", 
		"zxcvbnm"
	], 
	"upper": [
		"!@#$%^&*()", 
		"QWERTYUIOP", 
		"ASDFGHJKL", 
		"ZXCVBNM"
	], 
	"symbols": [
		"1234567890", 
		"-_=+[]{}\\|", 
		";:'\",.<>/?", 
		"`~!@#$%^&*"
	]
}


const _ob0b4e609: Dictionary = {
	"fr": "éèêàçùôîï", 
	"es": "áéíóúñü¿¡", 
	"pt": "áàâãéêíóôõúç", 
	"de": "äöüß", 
	"sv": "åäö", 
	"nb": "æøå", 
	"da": "æøå", 
	"fi": "äöå", 
	"pl": "ąćęłńóśźż", 
	"tr": "çğıöşü", 
	"ro": "ăâîșț", 
	"it": "àèéìòù", 
	"nl": "ëïéèü", 
	"cs": "áčďéěíňóřšťúůýž"
}


const _o624ac7a7: Vector2 = Vector2(24, 24)






signal entry_confirmed(text: String)


signal entry_cancelled()






func _ready() -> void :
	shift_button.pressed.connect(_o2555e156)
	_o9e69f82c.pressed.connect(_oa9612d5b)
	_oe5a675d9.pressed.connect(handle_key_pressed.bind(" "))
	_o2bc9041e.pressed.connect(handle_backspace_pressed)
	confirm_button.pressed.connect(handle_confirm_pressed)

	_oe52c46bc()

	TextEntry._o03ef962a(self)






func _oabc4109e(target: Control, title: String = "ENTER_TEXT", password: bool = false) -> void :
	field = target
	masked = password
	entry = target.text
	layer = "lower"

	title_label.text = title

	_oe52c46bc()
	_o24a4d6d4()

	open()


func close(_unused = null) -> void :
	super ()

	field = null

	entry_cancelled.emit()


func _oe52c46bc() -> void :
	for row in rows.get_children():
		row.queue_free()

	for characters in _o7e099b68():
		var row: HBoxContainer = HBoxContainer.new()
		row.alignment = BoxContainer.ALIGNMENT_CENTER
		row.add_theme_constant_override("separation", 2)

		rows.add_child(row)

		for character in characters:
			var key: Button = _o4c7a8f86.instantiate() as Button

			row.add_child(key)
			key.text = character
			key.custom_minimum_size = _o624ac7a7
			key.pressed.connect(handle_key_pressed.bind(character))

	UIManager._ocede837d(self)

	focus_entry = _od8732a13()


func _o7e099b68() -> Array:
	var layout: Array = _o6edebe69[layer].duplicate()

	if layer == "symbols":
		return layout

	var accents: String = _ob0b4e609.get(TranslationServer.get_locale().substr(0, 2), "")

	if not accents.is_empty():
		layout.append(accents.to_upper() if layer == "upper" else accents)

	return layout


func _od8732a13() -> Control:
	if rows.get_child_count() == 0 or rows.get_child(0).get_child_count() == 0:
		return null

	return rows.get_child(0).get_child(0)


func handle_key_pressed(character: String) -> void :
	entry += character

	_oc8c6ef4d()


func handle_backspace_pressed() -> void :
	entry = entry.substr(0, maxi(0, entry.length() - 1))

	_oc8c6ef4d()


func _o2555e156() -> void :
	layer = "upper" if layer != "upper" else "lower"

	_oe52c46bc()


func _oa9612d5b() -> void :
	layer = "symbols" if layer != "symbols" else "lower"

	_oe52c46bc()





func handle_confirm_pressed() -> void :
	var final_text: String = entry
	var target: Control = field

	field = null

	fade_out()

	if is_instance_valid(target) and target is LineEdit:
		target.text_submitted.emit(final_text)

	entry_confirmed.emit(final_text)






func _oc8c6ef4d() -> void :
	if is_instance_valid(field):
		field.text = entry

		if field is LineEdit:
			field.caret_column = entry.length()

		field.text_changed.emit(entry)

	_o24a4d6d4()


func _o24a4d6d4() -> void :
	preview.text = "*".repeat(entry.length()) if masked else entry







func _unhandled_input(event: InputEvent) -> void :
	if not is_visible_in_tree() or not InputDeviceManager._ode4fd6e0():
		return

	if event.is_action_pressed("ui_context"):
		handle_backspace_pressed()
	elif event.is_action_pressed("ui_pick_up"):
		handle_key_pressed(" ")
	elif event.is_action_pressed("interface_ring"):
		handle_confirm_pressed()
	else:
		return

	get_viewport().set_input_as_handled()
