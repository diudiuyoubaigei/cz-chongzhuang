class_name Rock

extends ResourceEntity








@onready var sprite: Sprite2D = $"Sprite"






var animation_player: AnimationPlayer






func _o97410544(info: Dictionary, sync: bool = false) -> void :
	super._o97410544(info, sync)

	set_sprite(info.key)



func set_sprite(sprite_key: String, horizontal_frames = 2, vertical_frames = 1) -> void :
	sprite.texture = Resources._o8f01d27a(sprite_key)

	sprite.hframes = horizontal_frames
	sprite.vframes = vertical_frames

	sprite.material = Utils._o53d41bf3(sprite.material as ShaderMaterial)
	(sprite.material as ShaderMaterial).set_shader_parameter("outline_enabled", false)


func deplete(_var1: bool = false) -> void :
	sprite.frame_coords = Vector2i(1, 0)

	depleted = true
	hide_outline()

	if hovering:
		Cursor.update()


func replenish() -> void :
	sprite.flip_h = not sprite.flip_h
	sprite.frame_coords = Vector2i(0, 0)

	depleted = false

	if hovering:
		show_outline()
		Cursor.update("pickaxe", instance, display_name)


func handle_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void :
	super.handle_input_event(viewport, event, shape_idx)


func mouse_entered() -> void :
	if Modules._o8fc0f70e or shaking:
		return

	hovering = true

	if depleted:
		return

	Cursor.update("pickaxe", instance, display_name)
	Cursor._o32cb5c09("pickaxe", instance, display_name)

	show_outline()


func mouse_exited() -> void :
	if Modules._o8fc0f70e:
		return

	hovering = false

	hide_outline()

	Cursor.update()
	Cursor.mouse_left(instance)


func _oe04ac4d3() -> Sprite2D:
	return sprite



func _o1d155c13() -> Array[Vector2i]:
	return _o97095027(sprite)


func get_particle_offset() -> Vector2:
	if not sprite.texture:
		return Vector2(0, 0)

	return Vector2(0, - sprite.texture.get_height() / 4)


func show_outline() -> void :
	if depleted:
		return

	(sprite.material as ShaderMaterial).set_shader_parameter("outline_enabled", true)


func hide_outline() -> void :
	(sprite.material as ShaderMaterial).set_shader_parameter("outline_enabled", false)


func _o90750592() -> Array[Sprite2D]:
	return [sprite]


func _process(delta: float) -> void :
	if not shaking:
		return

	if current_angle_index >= angle_indexes.size():
		shaking = false
		return

	if _o391b1140 >= _o62ca5e12:
		sprite.rotation = angle_indexes[current_angle_index] * _o50c9e012

		current_angle_index += 1
		_o391b1140 = 0

	_o391b1140 += delta
