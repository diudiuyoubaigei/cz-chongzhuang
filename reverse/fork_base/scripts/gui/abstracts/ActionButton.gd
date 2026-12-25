class_name ActionButton

extends TextureButton




var type: String = "drop_one"


var textures: Dictionary = {}


func _ready() -> void :

	var _0: Dictionary = textures if not textures.is_empty() else Resources._o288e26dc[type]

	texture_normal = _0.normal
	texture_hover = _0.hover
	texture_pressed = _0.pressed
