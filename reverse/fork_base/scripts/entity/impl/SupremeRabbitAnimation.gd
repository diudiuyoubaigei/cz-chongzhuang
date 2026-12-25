class_name SupremeRabbitAnimation

extends BossAnimation
















func replay(_0: String) -> void :

	animation.speed_scale = 1.0

	if current_animation != _0:
		play(_0)
		return

	change_animation(_0 + Orientation.get_suffix(orientation), false)










func _o4aace898(_1: float) -> void :
	var _2: float = animation.current_animation_length

	if _2 <= 0.0 or _1 <= 0.0:
		return

	if _1 > _2:
		animation.speed_scale = _2 / _1
		return

	animation.advance(_2 - _1)
