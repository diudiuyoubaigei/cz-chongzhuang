extends GutTest









var effect: EffectEntity






const _o152ad164: PackedScene = preload("res://scenes/entities/effect.tscn")


const _o4fec0031: String = "fire"
const _ofbfc2927: String = "effect_animation_10_frames_z"
const _o8fd736bf: String = "effect_animation_4_frames"






func _o7594f807() -> void :
	effect = _o152ad164.instantiate() as EffectEntity

	add_child_autofree(effect)



func _oc783b27a() -> void :
	effect.set_sprite("effectentity", _o4fec0031, _ofbfc2927, 0.15, false)
	effect._o484c0ac5(true, _o4fec0031)


	effect.back_sprite.texture = effect.base_sprite.texture
	effect.sync_back()

	assert_eq(effect.back_sprite.z_index, EffectEntity._o9311f89f, "the back strip draws under the body")
	assert_lt(EffectEntity._o9311f89f, CharacterAnimation._o0d2ef0fd, "which is the body layer")
	assert_eq(effect.base_sprite.z_index, EffectEntity._od82c7373, "the sheet draws over it")
	assert_gt(EffectEntity._od82c7373, CharacterAnimation._o0d2ef0fd, "above the body")
	assert_true(effect.back_sprite.visible, "the back strip shows")

	effect.base_sprite.frame = 3

	assert_eq(effect.back_sprite.frame, 3, "frame for frame")
	assert_eq(effect.back_sprite.hframes, effect.base_sprite.hframes, "cut the same way")

	effect.base_sprite.hide()

	assert_false(effect.back_sprite.visible, "a spent one-shot hides both")


func _o0a5bf396() -> void :
	effect.set_sprite("effectentity", _o4fec0031, _ofbfc2927, 0.15, false)
	effect._o484c0ac5(true, _o4fec0031)

	assert_null(effect.back_sprite.texture, "no back art")
	assert_false(effect.back_sprite.visible, "so nothing behind")


func _o58da56cf() -> void :
	effect.set_sprite("effectentity", _o4fec0031, _ofbfc2927, 0.15, false)
	effect._o484c0ac5(true, _o4fec0031)
	effect.back_sprite.texture = effect.base_sprite.texture

	effect.set_sprite("effectentity", _o4fec0031, _o8fd736bf, 0.15, false)
	effect._o484c0ac5(false, _o4fec0031)

	assert_false(effect.back_sprite.visible, "the back strip is gone")
	assert_eq(effect.base_sprite.z_index, EffectEntity._o0a0d953d, "and the sheet is back on its own layer")

	effect.base_sprite.show()

	assert_false(effect.back_sprite.visible, "and stays gone when the sheet shows again")
