class_name FishSpot

extends ResourceEntity








@onready var sprite: Sprite2D = $"Sprite"






var animation_player: AnimationPlayer






func _o97410544(info: Dictionary, sync: bool = false) -> void :
	super._o97410544(info, sync)

	set_sprite(info.key)



func set_sprite(sprite_key: String, horizontal_frames = 2, vertical_frames = 1) -> void :
	sprite.texture = Resources._o9e3e1171(sprite_key)

	var width = sprite.texture.get_width() / 2


	if sprite.texture.get_height() != width:
		vertical_frames = sprite.texture.get_height() / width

		animation_player = Utils._ofd8e5f4c(vertical_frames)
		add_child(animation_player)

		animation_player.play("idle")

	sprite.hframes = horizontal_frames
	sprite.vframes = vertical_frames

	sprite.material = Utils._o53d41bf3(sprite.material as ShaderMaterial)
	(sprite.material as ShaderMaterial).set_shader_parameter("outline_enabled", false)
	(sprite.material as ShaderMaterial).set_shader_parameter("alpha_threshold", 128.0 / 255.0)


func deplete(_var1: bool = false) -> void :
	if animation_player != null:
		animation_player.stop()

	sprite.frame_coords = Vector2i(1, 0)

	depleted = true
	hide_outline()

	if hovering:
		Cursor.update()


func replenish() -> void :
	sprite.flip_h = not sprite.flip_h
	sprite.frame_coords = Vector2i(0, 0)

	depleted = false

	if animation_player != null:
		animation_player.play("idle")

	if hovering:
		show_outline()
		Cursor.update("fishing", instance, display_name)


func get_particle_color() -> Color:
	return Color(0.6, 0.85, 1.0, 0.85)


func get_particle_offset() -> Vector2:
	return Vector2(0, sprite.position.y)


func show_outline() -> void :
	if depleted:
		return

	(sprite.material as ShaderMaterial).set_shader_parameter("outline_enabled", true)


func hide_outline() -> void :
	(sprite.material as ShaderMaterial).set_shader_parameter("outline_enabled", false)


func handle_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void :
	super.handle_input_event(viewport, event, shape_idx)


func mouse_entered() -> void :
	if Modules._o8fc0f70e:
		return

	hovering = true

	if depleted:
		return

	Cursor.update("fishing", instance, display_name)
	Cursor._o32cb5c09("fishing", instance, display_name)

	show_outline()


func mouse_exited() -> void :
	if Modules._o8fc0f70e:
		return

	hovering = false

	hide_outline()

	Cursor.update()
	Cursor.mouse_left(instance)
