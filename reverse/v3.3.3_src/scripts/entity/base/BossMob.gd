class_name BossMob

extends Mob



















var projectile_spawn_offset: Vector2 = Vector2.ZERO




var uses_basic_attack: bool = false





var action_clips: Dictionary = {}






const _oa0d28559: String = "idle"


const _o50f7e238: NodePath = ^"Base Sprite:frame"







func _o5344236c() -> bool:
	return false



func attack() -> void :
	if uses_basic_attack:
		super.attack()


func attack_bow() -> void :
	if uses_basic_attack:
		super.attack_bow()


func _o1c44fc26() -> Vector2:
	return projectile_spawn_offset






func measure_artwork_bounds() -> Rect2:

	if artwork_row < 0:
		artwork_row = _ocb38a174()

	return super.measure_artwork_bounds()


func _ocb38a174() -> int:
	var _0: AnimationPlayer = animation.animation


	if _0 == null or not _0.has_animation(_oa0d28559):
		return -1

	var _1: Animation = _0.get_animation(_oa0d28559)
	var _2: int = _1.find_track(_o50f7e238, Animation.TYPE_VALUE)


	if _2 < 0 or _1.track_get_key_count(_2) == 0:
		return -1

	@warning_ignore("integer_division")
	return int(_1.track_get_key_value(_2, 0)) / maxi(animation.base_sprite.hframes, 1)





func play_clip(_3: String) -> void :
	animation.play(_3)




func _o66642375(_4: Modules.Actions) -> void :
	if action_clips.has(_4):
		animation.play(action_clips[_4])
