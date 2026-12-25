class_name BossAnimationBase

extends CharacterAnimation



























var nameplate_offset: int = 0



var _ode6cfeac: bool = true



var _o522bb1ae: bool = false




var mask_sync: MaskedSprite.SyncMode = MaskedSprite.SyncMode.TRANSFORM








var directional: bool = false














var _oe20de3a5: bool = false



var plain_animation: String = "idle"







const _ob2deef31: Array[String] = ["walk", "idle", "attack"]







func _ready() -> void :
	animation = $"Base Animation"
	base_sprite = $"Base Sprite"
	mask_sprite = $"Mask Sprite"


	_o33fd6148 = directional

	character = get_parent() as Character



func play(new_animation: String) -> void :
	if _oe20de3a5 and new_animation in _ob2deef31:
		return

	var clip: String = _o20905a41(new_animation)

	super.play(clip)


	if current_animation == clip:
		plain_animation = new_animation




func set_sprite(_key: String, _sprite_info: Dictionary) -> void :

	character.nameplate_offset = nameplate_offset
	character._o094b5ca0()

	has_death_override = _ode6cfeac


	if _o522bb1ae and animation:
		var library: AnimationLibrary = animation.get_animation_library("")

		if library:
			Utils.build_death_animation(library)



func _o20905a41(clip: String) -> String:

	if character.variety_index <= 1:
		return clip

	var phase_clip: String = clip + "_" + str(character.variety_index)


	return phase_clip if animation.has_animation(phase_clip) else clip



func _o38ba9f31() -> void :

	if character.dead:
		return


	play(plain_animation)



func _process(_delta: float) -> void :



	mask_sprite.frame = base_sprite.frame

	if mask_sync == MaskedSprite.SyncMode.FLIP or mask_sync == MaskedSprite.SyncMode.BOTH:
		mask_sprite.flip_h = base_sprite.flip_h

	if mask_sync == MaskedSprite.SyncMode.TRANSFORM or mask_sync == MaskedSprite.SyncMode.BOTH:
		mask_sprite.transform.y = base_sprite.transform.y

	if _oac535964:
		shadow_sprite.frame = base_sprite.frame

		if mask_sync == MaskedSprite.SyncMode.FLIP or mask_sync == MaskedSprite.SyncMode.BOTH:
			shadow_sprite.flip_h = base_sprite.flip_h

		if mask_sync == MaskedSprite.SyncMode.TRANSFORM or mask_sync == MaskedSprite.SyncMode.BOTH:
			shadow_sprite.transform.y = base_sprite.transform.y
