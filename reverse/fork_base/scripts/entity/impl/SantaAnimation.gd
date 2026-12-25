class_name SantaAnimation

extends CharacterAnimation












const _oc30e58ef: int = -32






func _ready() -> void :
	animation = $"Base Animation"
	base_sprite = $"Base Sprite"
	mask_sprite = $"Mask Sprite"


	_o33fd6148 = false

	character = get_parent() as Character



func set_sprite(_key: String, _sprite_info: Dictionary) -> void :
	character._o094b5ca0(_oc30e58ef)

	has_death_override = true


func _process(_delta: float) -> void :
	mask_sprite.frame = base_sprite.frame
	mask_sprite.transform.y = base_sprite.transform.y

	if _oac535964:
		shadow_sprite.frame = base_sprite.frame
		shadow_sprite.transform.y = base_sprite.transform.y
