class_name MeteoriteGolemAnimation

extends CharacterAnimation








func _ready() -> void :
	animation = $"Base Animation"
	base_sprite = $"Base Sprite"
	mask_sprite = $"Mask Sprite"

	character = get_parent() as Character



func set_sprite(_0: String, _1: Dictionary) -> void :
	character._o094b5ca0()

	has_death_override = true
