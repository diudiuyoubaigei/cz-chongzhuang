class_name ShadeMotherAnimation

extends CharacterAnimation
















const _oc23ea783: Array[String] = ["death", "DEAD"]






func _ready() -> void :
	animation = $"Base Animation"
	base_sprite = $"Base Sprite"
	mask_sprite = $"Mask Sprite"


	_o33fd6148 = false

	character = get_parent() as Character



func set_sprite(_key: String, _sprite_info: Dictionary) -> void :
	character._o094b5ca0()

	has_death_override = true

	if not character.activated:
		play("DEAD")




func play(new_animation: String) -> void :

	if character != null and not character.activated and new_animation not in _oc23ea783:
		return

	super.play(new_animation)



func _o758a9d5d() -> void :

	if current_animation in _oc23ea783:
		return

	play("DEAD")


func _process(_delta: float) -> void :
	mask_sprite.frame = base_sprite.frame
	mask_sprite.transform.y = base_sprite.transform.y

	if _oac535964:
		shadow_sprite.frame = base_sprite.frame
		shadow_sprite.transform.y = base_sprite.transform.y
