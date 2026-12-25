class_name Bush

extends ResourceEntity








@onready var bottom: Sprite2D = $"Bottom"
@onready var top: Sprite2D = $"Top"


@onready var _of481daa2: Area2D = $"Area2D"






var _oa1eb10b6: float = 0.8 * randf_range(0.8, 1.7)
var _o6b3e255c: float = randf_range(0.8, 2.5)
var _o497e8736: float = 0.0






func _ready() -> void :
	angle_indexes = [1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 1, 0, -1, -2, -3, -4, -5, -6, -5, -4, -3, -2, -1, 0]


func _o97410544(info: Dictionary, sync: bool = false) -> void :
	super._o97410544(info, sync)

	set_sprite(info.key)



func set_sprite(sprite_key: String, horizontal_frames = 2, vertical_frames = 2) -> void :
	bottom.texture = Resources._o819229f9(sprite_key)
	top.texture = bottom.texture

	if not bottom.texture:
		bottom.texture = Resources._o819229f9("cuminbush")
		top.texture = bottom.texture

	bottom.hframes = horizontal_frames
	bottom.vframes = vertical_frames
	top.hframes = horizontal_frames
	top.vframes = vertical_frames

	@warning_ignore("integer_division")
	var height = bottom.texture.get_height() / 2

	top.position.y = 8
	bottom.position.y = 8
	_of481daa2.position.y = 2

	if floor(height / 16) > 1:
		top.position.y -= height / (height / 8)
		bottom.position.y -= height / (height / 8)

		_of481daa2.position.y -= height / (height / 4)



	(top.material as ShaderMaterial).set_shader_parameter("suppress_upper_y", 
		_o9abd544d(bottom.texture, vertical_frames, 0))
	(bottom.material as ShaderMaterial).set_shader_parameter("suppress_lower_y", 
		_o50bdc514(bottom.texture, vertical_frames, 1))


func deplete(_var1: bool = false) -> void :
	dead = true

	bottom.frame_coords = Vector2i(1, 1)
	top.frame_coords = Vector2i(1, 0)

	depleted = true
	hide_outline()

	if hovering:
		Cursor.update()


func replenish() -> void :
	dead = false


	bottom.flip_h = not bottom.flip_h
	top.flip_h = not top.flip_h
	bottom.frame_coords = Vector2i(0, 1)


	top.modulate = Color(randf_range(0.9, 0.99), randf_range(0.9, 0.99), randf_range(0.9, 0.99), randf_range(0.9, 0.99))

	top.frame_coords = Vector2i(0, 0)

	depleted = false

	if hovering:
		show_outline()
		Cursor.update("foraging", instance, display_name)


func process_shaking(delta: float) -> void :
	if current_angle_index >= angle_indexes.size():
		shaking = false
		return

	if _o391b1140 >= _o62ca5e12:
		top.rotation = angle_indexes[current_angle_index] * _o50c9e012

		current_angle_index += 1
		_o391b1140 = 0

	_o391b1140 += delta


func mouse_entered() -> void :
	if Modules._o8fc0f70e or shaking:
		return

	hovering = true

	if depleted:
		return

	Cursor.update("foraging", instance, display_name)
	Cursor._o32cb5c09("foraging", instance, display_name)

	show_outline()


func mouse_exited() -> void :
	if Modules._o8fc0f70e:
		return

	hovering = false

	hide_outline()

	Cursor.update()
	Cursor.mouse_left(instance)


func _oe04ac4d3() -> Sprite2D:
	return top



func _o1d155c13() -> Array[Vector2i]:
	return _o97095027(top)


func get_particle_offset() -> Vector2:
	if not top.texture:
		return Vector2(0, 0)

	return Vector2(0, - top.texture.get_height() / 2)


func show_outline() -> void :
	if depleted:
		return

	(top.material as ShaderMaterial).set_shader_parameter("outline_enabled", true)
	(bottom.material as ShaderMaterial).set_shader_parameter("outline_enabled", true)


func hide_outline() -> void :
	(top.material as ShaderMaterial).set_shader_parameter("outline_enabled", false)
	(bottom.material as ShaderMaterial).set_shader_parameter("outline_enabled", false)



func _o90750592() -> Array[Sprite2D]:
	return [top, bottom]


func _process(delta: float) -> void :
	if shaking:
		process_shaking(delta)
	elif ResourceEntity.sway_enabled:


		var sway_rotation: float = _o6b3e255c * sin(_o497e8736 + _oa1eb10b6 * ResourceEntity._o4c40f2e0) * _o50c9e012

		if absf(sway_rotation - top.rotation) > _o634b530b:
			top.rotation = sway_rotation
	elif top.rotation != 0.0:


		top.rotation = 0
