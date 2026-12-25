class_name CharacterAnimation

extends Node2D









@onready var status_effects: Node2D






var _o2bd229e8: Texture = preload("res://images/sprites/death.png")


@export var shadow_sprite: Sprite2D = Sprite2D.new()
@export var base_sprite: Sprite2D = Sprite2D.new()
@export var mask_sprite: Sprite2D = Sprite2D.new()


var shore_z_index: int = -1



var boarded: bool = false




var masked: bool = true


@export var animation: AnimationPlayer


var _oac535964: bool = false


var has_spawn_override: bool = false


var has_death_override: bool = false


var character: Character


var _oa70c008a: Texture2D = preload("res://images/sprites/shadow.png")



var shadow_caster: ShadowCaster = ShadowCaster.new()



var _oe668c1b0: bool = false






var _o33fd6148: bool = true







var _o9dc30467: bool = false


var orientation: = Orientation.Points.Down:
	set = set_orientation


var current_animation: = "idle":
	set = play


var _oed607056: ShaderMaterial = null


var _ob4b9fb6a: float = 0.0







const _o089cdd20: int = 1
const _o0d2ef0fd: int = 3
const _od71683b0: int = 5


const _o52946f7d: float = 0.25


const _o335c8d1f: int = -8
const _o5417e433: int = -5


const DEATH_FRAMES: int = 18


const _od1ac69f9: int = 1






func _ready() -> void :
	character = get_parent() as Character

	_o7954c154()



func _o7954c154() -> void :
	shadow_sprite.name = "Shadow"
	base_sprite.name = "Base Sprite"
	mask_sprite.name = "Mask Sprite"

	shadow_sprite.z_index = _o089cdd20

	base_sprite.z_index = _o0d2ef0fd
	base_sprite.y_sort_enabled = true

	shadow_sprite.texture = _oa70c008a

	mask_sprite.modulate.a = _o52946f7d
	mask_sprite.z_index = _od71683b0
	mask_sprite.y_sort_enabled = true

	base_sprite.offset.y = _o5417e433 if character.is_npc() else _o335c8d1f
	mask_sprite.offset.y = _o5417e433 if character.is_npc() else _o335c8d1f

	add_child(shadow_sprite)
	add_child(base_sprite)
	add_child(mask_sprite)

	OmniaCompat.set_override_snap_2d_transforms(shadow_sprite)
	OmniaCompat.set_override_snap_2d_transforms(base_sprite)
	OmniaCompat.set_override_snap_2d_transforms(mask_sprite)
	_o71c11452()









func _o527ac7e0(aboard: bool) -> void :
	boarded = aboard

	if base_sprite == null:
		return

	if shore_z_index < 0:
		shore_z_index = base_sprite.z_index

	base_sprite.z_index = _od1ac69f9 if aboard else shore_z_index


func _o6c0a056d(flash_material: ShaderMaterial) -> void :
	if character and character.dead:
		return

	_oed607056 = base_sprite.material
	base_sprite.material = flash_material


func _of868ff44() -> void :
	if character and character.dead:
		base_sprite.material = null
		_oed607056 = null
		return

	base_sprite.material = _oed607056
	_oed607056 = null


func _o7af33ce0() -> void :
	if animation:
		animation.stop()



	disable_dynamic_shadow()

	base_sprite.z_index = _o0d2ef0fd

	shadow_sprite.offset = Vector2.ZERO
	shadow_sprite.texture = _oa70c008a
	shadow_sprite.hframes = 1
	shadow_sprite.vframes = 1

	mask_sprite.modulate.a = _o52946f7d
	mask_sprite.z_index = _od71683b0
	mask_sprite.y_sort_enabled = true

	base_sprite.offset.y = _o5417e433 if character.is_npc() else _o335c8d1f
	mask_sprite.offset.y = _o5417e433 if character.is_npc() else _o335c8d1f





func _oc54d68d1(height: float) -> void :
	var change: float = height - _ob4b9fb6a

	_ob4b9fb6a = height
	base_sprite.position.y -= change
	mask_sprite.position.y -= change



func _ocfb1d2b8() -> void :
	shadow_caster.enable()


func disable_dynamic_shadow() -> void :
	shadow_caster._oed4c866e()





func _odf1d19c7(target_lean: Vector2, target_strength: float, delta: float) -> void :
	shadow_caster.drive(target_lean, target_strength, delta)





func _o71c11452() -> void :
	shadow_caster._oc1956575(shadow_sprite, _oa70c008a)
	shadow_caster.add_layer(shadow_sprite, base_sprite)


func play(new_animation: String) -> void :



	if new_animation == current_animation:
		return


	if new_animation.begins_with("walk"):
		animation.speed_scale = character._o89b31401
	else:
		animation.speed_scale = 1





	var animation_suffix: String = Orientation.get_suffix(orientation, false, _o33c76b35())
	var cardinal_suffix: String = Orientation.get_suffix(orientation)

	if animation.has_animation(new_animation + animation_suffix):
		current_animation = new_animation
		change_animation(new_animation + animation_suffix, false)
	elif animation.has_animation(new_animation + cardinal_suffix):
		current_animation = new_animation
		change_animation(new_animation + cardinal_suffix, false)
	elif animation.has_animation(new_animation):
		current_animation = new_animation
		change_animation(new_animation, false)


func set_orientation(new_orientation: Orientation.Points) -> void :
	if orientation == new_orientation:
		return

	orientation = new_orientation



	_oe668c1b0 = new_orientation == Orientation.Points.Left\
	or new_orientation == Orientation.Points.UpLeft\
	or new_orientation == Orientation.Points.DownLeft

	if _o33fd6148:
		base_sprite.flip_h = _oe668c1b0
		mask_sprite.flip_h = _oe668c1b0

	var animation_suffix: String = Orientation.get_suffix(new_orientation, false, _o33c76b35())




	if not animation:
		return

	if animation.has_animation(current_animation + animation_suffix):
		change_animation(current_animation + animation_suffix, true)
	else:

		var fallback_suffix: String = Orientation.get_suffix(new_orientation)

		if animation.has_animation(current_animation + fallback_suffix):
			change_animation(current_animation + fallback_suffix, true)
		elif animation.has_animation(current_animation):
			change_animation(current_animation, true)






func _o33c76b35() -> bool:
	return character != null and character.movement_mode != Modules.MovementMode.Grid



func change_animation(new_animation: String, keep_position: bool) -> void :
	var next_animation = animation.get_animation(new_animation)

	if not next_animation:
		return

	var current_position_ratio = 0

	if keep_position and animation.current_animation:
		current_position_ratio = animation.current_animation_position / animation.current_animation_length

	if animation.has_animation("RESET"):
		animation.play("RESET")
		animation.advance(0)

	animation.play(new_animation)
	animation.advance(current_position_ratio * next_animation.length)












func _oabf70655(sprite_info: Dictionary) -> void :
	if "z_index" in sprite_info:
		var layer: int = sprite_info.z_index

		shadow_sprite.z_index = layer - (_o0d2ef0fd - _o089cdd20)
		base_sprite.z_index = layer
		mask_sprite.z_index = layer
	else:
		shadow_sprite.z_index = _o089cdd20
		base_sprite.z_index = _o0d2ef0fd
		mask_sprite.z_index = _od71683b0


	masked = sprite_info.get("mask", true)



func set_sprite(key: String, sprite_info: Dictionary) -> void :
	var texture: Texture = Resources._o992c0b9f(key)


	if texture == null:
		texture = Resources._o992c0b9f("rat")
		key = "rat"

	base_sprite.texture = texture


	var mask_texture: Texture = Resources._o992c0b9f(key + "_mask")

	if mask_texture != null:
		mask_sprite.texture = mask_texture
	else:
		mask_sprite.texture = base_sprite.texture

	has_spawn_override = false
	has_death_override = false


	if "animations" in sprite_info:
		for animation_info in sprite_info.animations:
			if "spawn" in animation_info:
				has_spawn_override = true

			if "death" in animation_info:
				has_death_override = true

	var animation_player = Utils._o6b65d908(sprite_info)

	base_sprite.hframes = sprite_info.horizontal_frames
	base_sprite.vframes = sprite_info.vertical_frames
	mask_sprite.hframes = sprite_info.horizontal_frames
	mask_sprite.vframes = sprite_info.vertical_frames

	if "offset_x" in sprite_info:
		base_sprite.offset.x = sprite_info.offset_x
		mask_sprite.offset.x = sprite_info.offset_x

	if "offset_y" in sprite_info:
		base_sprite.offset.y = sprite_info.offset_y
		mask_sprite.offset.y = sprite_info.offset_y

	_oabf70655(sprite_info)

	if animation:
		animation.queue_free()

	add_child(animation_player)

	animation = animation_player

	animation.play("idle_down")

	character._o094b5ca0()


	var mob_shadow_texture: Texture = Resources._o992c0b9f(key + "_shadow")

	_oac535964 = mob_shadow_texture != null

	if _oac535964:



		disable_dynamic_shadow()

		shadow_sprite.texture = mob_shadow_texture

		shadow_sprite.hframes = sprite_info.horizontal_frames
		shadow_sprite.vframes = sprite_info.vertical_frames

		if "offset_x" in sprite_info:
			shadow_sprite.offset.x = sprite_info.offset_x

		if "offset_y" in sprite_info:
			shadow_sprite.offset.y = sprite_info.offset_y



func _o494a2d21() -> void :
	base_sprite.material = null

	if has_death_override:
		return animation.play("death")

	base_sprite.texture = _o2bd229e8
	mask_sprite.texture = base_sprite.texture

	base_sprite.hframes = DEATH_FRAMES
	base_sprite.vframes = 1
	mask_sprite.hframes = DEATH_FRAMES
	mask_sprite.vframes = 1

	base_sprite.frame = 0
	mask_sprite.frame = 0

	base_sprite.offset = Vector2.ZERO
	mask_sprite.offset = Vector2.ZERO

	animation.play("death")


func _o752eeb3b(_state: bool) -> void :
	pass


func _obe04bd03(new_direction: Vector2) -> void :
	if new_direction.is_equal_approx(Vector2.ZERO):
		return

	var use_8_dir: bool = character and character.movement_mode != Modules.MovementMode.Grid
	var direction_value: Orientation.Points

	if use_8_dir:
		direction_value = Orientation._o0746371a(new_direction.angle())
	else:
		direction_value = Orientation._o74cf157d(new_direction.angle())

	set_orientation(direction_value)







func _o2b1066c5(frame: int) -> void :
	if animation == null or animation.current_animation.is_empty():
		return

	var clip: Animation = animation.get_animation(animation.current_animation)

	if clip == null or clip.get_track_count() == 0:
		return

	if frame < 0 or frame >= clip.track_get_key_count(0):
		return

	animation.seek(clip.track_get_key_time(0, frame), true)
	animation.pause()


func _ob35c11f2() -> void :
	if animation == null:
		return


	animation.play()






func _oc2500a43(frame: int) -> bool:

	if animation == null or not animation.is_playing() or animation.current_animation.is_empty():
		return false

	var clip: Animation = animation.get_animation(animation.current_animation)


	if clip == null or clip.get_track_count() == 0 or frame >= clip.track_get_key_count(0):
		return false

	return animation.current_animation_position < clip.track_get_key_time(0, frame)


func _process(_delta: float) -> void :
	mask_sprite.frame = base_sprite.frame




	if mask_sprite.transform.y != base_sprite.transform.y:
		mask_sprite.transform.y = base_sprite.transform.y

	if _oac535964:
		shadow_sprite.frame = base_sprite.frame
		shadow_sprite.transform.y = base_sprite.transform.y
		shadow_sprite.flip_h = base_sprite.flip_h
	elif shadow_caster.active:
		shadow_caster.sync()
