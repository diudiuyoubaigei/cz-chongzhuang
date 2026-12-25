class_name PopupButtons

extends HBoxContainer













@onready var accept_button: Button = $"Accept"



@onready var alternate_button: Button = $"Alternate"


@onready var decline_button: Button = $"Decline"








@export var accept_text: String = "OK":
	set(_0):
		accept_text = _0

		if is_node_ready():
			accept_button.text = _0


@export var decline_text: String = "CANCEL":
	set(_1):
		decline_text = _1

		if is_node_ready():
			decline_button.text = _1



@export var button_width: int = 96:
	set(_2):
		button_width = _2

		if is_node_ready():
			apply_width()



@export var alternate_text: String = "":
	set(_3):
		alternate_text = _3

		if is_node_ready():
			apply_alternate()



@export var green_accept: bool = false:
	set(_4):
		green_accept = _4

		if is_node_ready():
			apply_accept_skin()


@export var show_decline: bool = true:
	set(_5):
		show_decline = _5

		if is_node_ready():
			decline_button.visible = _5


var _of143bb1b: int = 0







const _obcfb379d: int = 16


const _ocfebf16f: Dictionary = {
	"normal": preload("res://styles/simple_buttons/button_green.tres"), 
	"hover": preload("res://styles/simple_buttons/button_green_hover.tres"), 
	"pressed": preload("res://styles/simple_buttons/button_green_pressed.tres")
}






signal accepted


signal alternated


signal declined







func _ready() -> void :
	accept_button.pressed.connect(accepted.emit)
	alternate_button.pressed.connect(alternated.emit)
	decline_button.pressed.connect(declined.emit)

	_of143bb1b = get_theme_constant("separation")

	accept_button.text = accept_text
	decline_button.text = decline_text
	decline_button.visible = show_decline

	apply_alternate()
	apply_width()
	apply_accept_skin()






func _o1c05e338(_6: String, _7: String) -> void :
	accept_text = _6
	decline_text = _7


func apply_width() -> void :
	accept_button.custom_minimum_size.x = button_width
	alternate_button.custom_minimum_size.x = button_width
	decline_button.custom_minimum_size.x = button_width


func apply_accept_skin() -> void :
	for _8 in _ocfebf16f:

		if green_accept:
			accept_button.add_theme_stylebox_override(_8, _ocfebf16f[_8])
		else:
			accept_button.remove_theme_stylebox_override(_8)


func apply_alternate() -> void :
	alternate_button.text = alternate_text
	alternate_button.visible = not alternate_text.is_empty()

	add_theme_constant_override("separation", _obcfb379d if alternate_button.visible else _of143bb1b)





func _o0df99a29(_9: bool) -> void :
	accept_button.visible = _9





func _o57c9e3a5(_10: bool) -> void :
	show_decline = _10
