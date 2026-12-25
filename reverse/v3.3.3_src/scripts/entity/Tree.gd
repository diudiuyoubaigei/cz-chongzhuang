class_name TreeObject

extends ResourceEntity








@onready var bottom: Sprite2D = $"Bottom"
@onready var top: Sprite2D = $"Top"
@onready var shadow: Sprite2D = $"Shadow"


@onready var _oe8135939: CPUParticles2D = $"Particles"






var _oa1eb10b6: float = 0.5 * randf_range(0.8, 1.2)
var _o6b3e255c: float = randf_range(1.5, 3.0)
var _o497e8736: float = 0.0
var _o5cb95388: String = ""


var is_falling: bool = false
var _oa88ad96c: float = 1.0
var fall_timer: float = 0.0
var fall_direction: int = 0
var _o2415cb75: float = 0.0
var _odde5af1e: float = - PI / 2.5
var start_position: Vector2
var _o23802e4f: float = 10







func _o97410544(info: Dictionary, sync: bool = false) -> void :
	super._o97410544(info, sync)

	var definition: Dictionary = Utils._o8053ff6d(info.key)

	variety = definition.get("variety", 1)
	variety_index = info.get("variety_index", 0)

	set_sprite(info.key, definition.get("animation", ""))



func apply_resource_state(info: Dictionary) -> void :
	if info.get("state", Modules.ResourceState.Default) == Modules.ResourceState.Depleted:
		deplete(false)



func set_sprite(sprite_key: String, animation_override: String = "") -> void :
	var sprite_info: Dictionary = Utils._oeca0ba78("tree", animation_override)

	_o5cb95388 = sprite_key

	bottom.texture = Resources._odcd1b677(sprite_key)
	shadow.texture = Resources._o46899434(sprite_key)

	top.texture = bottom.texture

	bottom.hframes = sprite_info.horizontal_frames * variety
	bottom.vframes = sprite_info.vertical_frames
	top.hframes = sprite_info.horizontal_frames * variety
	top.vframes = sprite_info.vertical_frames

	shadow.hframes = sprite_info.horizontal_frames

	if "offset_y" in sprite_info:
		top.offset.y = sprite_info.offset_y
		bottom.offset.y = sprite_info.offset_y
		shadow.offset.y = sprite_info.offset_y

	if "offset_x" in sprite_info:
		top.offset.x = sprite_info.offset_x
		bottom.offset.x = sprite_info.offset_x
		shadow.offset.x = sprite_info.offset_x

	top.frame_coords = Vector2i(variety_index * 2, 0)
	bottom.frame_coords = Vector2i(variety_index * 2, 1)



	(top.material as ShaderMaterial).set_shader_parameter("suppress_upper_y", 
		_o9abd544d(bottom.texture, sprite_info.vertical_frames, 0))
	(bottom.material as ShaderMaterial).set_shader_parameter("suppress_lower_y", 
		_o50bdc514(bottom.texture, sprite_info.vertical_frames, 1))


func _o6dbddd70() -> void :
	if not Modules.GameSettings.particles or not _o2afdc132:
		return

	_oe8135939.color = get_particle_color()
	_oe8135939.emitting = true


func deplete(with_fall: bool = true) -> void :
	var direction = Utils.get_orientation(grid_position, player_position)


	if direction == Orientation.Points.Up or direction == Orientation.Points.Down:
		fall_direction = randi() % 2
	else:
		fall_direction = 0 if direction == Orientation.Points.Right else 1

	if with_fall:
		is_falling = true
		fall_timer = 0.0
		_o2415cb75 = top.rotation
		start_position = top.position
	else:
		handle_tree_fallen()

	depleted = true
	hide_outline()
	bottom.frame_coords = Vector2i(variety_index * 2 + 1, 1)

	if hovering:
		Cursor.update()


func replenish() -> void :
	bottom.flip_h = not bottom.flip_h
	top.flip_h = bottom.flip_h
	shadow.flip_h = bottom.flip_h

	bottom.frame_coords = Vector2i(variety_index * 2, 1)

	top.rotation = 0.0
	top.position = Vector2.ZERO

	top.show()

	if shadow.texture != null:
		shadow.frame_coords = Vector2i(0, 0)

	depleted = false

	if hovering:
		show_outline()
		Cursor.update("axe", instance, display_name)


func mouse_entered() -> void :
	if Modules._o8fc0f70e or shaking:
		return

	hovering = true

	if depleted:
		return

	Cursor.update("axe", instance, display_name)
	Cursor._o32cb5c09("axe", instance, display_name)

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


func show_outline() -> void :
	if depleted:
		return

	(top.material as ShaderMaterial).set_shader_parameter("outline_enabled", true)
	(bottom.material as ShaderMaterial).set_shader_parameter("outline_enabled", true)


func hide_outline() -> void :
	(top.material as ShaderMaterial).set_shader_parameter("outline_enabled", false)
	(bottom.material as ShaderMaterial).set_shader_parameter("outline_enabled", false)


func handle_tree_fallen() -> void :
	top.hide()

	if shadow.texture != null:
		shadow.frame_coords = Vector2i(1, 0)

	is_falling = false

	if hovering:
		Cursor.update()


func process_shaking(delta: float) -> void :
	if _o391b1140 >= _o62ca5e12:
		top.rotation = angle_indexes[current_angle_index] * _o50c9e012

		current_angle_index += 1
		_o391b1140 = 0

	if current_angle_index >= angle_indexes.size():
		current_angle_index = 0
		shaking = false
		return

	_o391b1140 += delta


func _process(delta: float) -> void :
	if is_falling:
		fall_timer += delta
		var t = fall_timer / _oa88ad96c

		top.rotation = lerp(_o2415cb75, _odde5af1e, t) if fall_direction == 0 else - lerp(_o2415cb75, _odde5af1e, t)
		top.position = start_position.lerp(start_position + Vector2(0, _o23802e4f), t)

		if fall_timer >= _oa88ad96c:
			handle_tree_fallen()
	elif shaking:
		process_shaking(delta)
	elif ResourceEntity.sway_enabled and not hovering:


		var sway_rotation: float = _o6b3e255c * sin(_o497e8736 + _oa1eb10b6 * ResourceEntity._o4c40f2e0) * _o50c9e012

		if absf(sway_rotation - top.rotation) > _o634b530b:
			top.rotation = sway_rotation
	elif top.rotation != 0.0:




		top.rotation = 0
