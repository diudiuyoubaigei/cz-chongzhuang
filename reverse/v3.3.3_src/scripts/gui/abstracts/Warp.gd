class_name Warp

extends TextureButton




var id: Modules.Warps


var key: String = ""


var original_position: Vector2


func _ready() -> void :
	stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED

	if not id in Resources._of340d444:
		return

	texture_normal = Resources._of340d444[id].normal
	texture_hover = Resources._of340d444[id].hover
	texture_pressed = Resources._of340d444[id].pressed
