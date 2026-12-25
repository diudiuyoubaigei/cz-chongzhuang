class_name BossAnimation

extends CharacterAnimation









func _ready() -> void :
	animation = $"Base Animation"
	base_sprite = $"Base Sprite"
	mask_sprite = $"Mask Sprite"

	character = get_parent() as Character



func set_sprite(_0: String, _1: Dictionary) -> void :
	character._o094b5ca0()

	var _2: AnimationLibrary = animation.get_animation_library("")

	if _2:
		Utils.build_death_animation(_2)
