class_name EmojiButton

extends Button








@export var membership: bool = false


@export var chatbox_value: String = ""


var is_locked: bool = false






const _oc8d5bf04: StyleBoxTexture = preload("res://styles/simple_buttons/button.tres")
const _o51712ddb: StyleBoxTexture = preload("res://styles/simple_buttons/button_hover.tres")
const _oac5c5db3: StyleBoxTexture = preload("res://styles/simple_buttons/button_pressed.tres")
const _o9b9408ab: StyleBoxTexture = preload("res://styles/simple_buttons/button_disabled.tres")






func _ready() -> void :
	is_locked = membership


func enable() -> void :
	is_locked = false

	add_theme_stylebox_override("normal", _oc8d5bf04)
	add_theme_stylebox_override("hover", _o51712ddb)
	add_theme_stylebox_override("pressed", _oac5c5db3)


func _oed4c866e() -> void :
	is_locked = true

	add_theme_stylebox_override("normal", _o9b9408ab)
	add_theme_stylebox_override("hover", _o9b9408ab)
	add_theme_stylebox_override("pressed", _o9b9408ab)
