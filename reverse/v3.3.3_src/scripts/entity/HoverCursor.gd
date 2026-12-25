class_name HoverCursor

extends Node2D












@onready var marker: ColorRect = $Marker






var hover_color: Color = ClickMarker._o27c82e3b


var invalid: bool = false






const _ofe2f383b: float = 0.35







func _ready() -> void :
	marker.material = Utils._o53d41bf3(marker.material as ShaderMaterial)
	marker.material.set_shader_parameter("pulse_amount", 0.0)
	marker.material.set_shader_parameter("pop", 1.0)

	_o87c13b92()

	visible = false


func _oca6ed6db(color: Color) -> void :
	hover_color = color

	_o87c13b92()


func move_to(world_position: Vector2) -> void :
	global_position = world_position


func _obf609102(value: bool) -> void :
	if invalid == value:
		return

	invalid = value

	_o87c13b92()


func _o87c13b92() -> void :
	var faded: Color = ClickMarker._o4a613463 if invalid else hover_color
	faded.a = _ofe2f383b

	marker.material.set_shader_parameter("marker_color", faded)
