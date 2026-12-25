extends GutTest















var effect: EffectEntity






const _o152ad164: PackedScene = preload("res://scenes/entities/effect.tscn")


const _o24831dda: String = "convergence_"


const _o6a276af0: Array = ["arcane", "water", "air", "lightning", "void", "holy"]
const _o68a6a36b: Array = ["earth", "fire", "puddle"]


const _o168731c9: int = 128


const _odf56cfdc: float = 1.0
const _oac5355d7: float = 4.6
const _o8bec2414: float = 1.2






func _o7594f807() -> void :
	effect = _o152ad164.instantiate() as EffectEntity

	add_child_autofree(effect)







func load_sheet(key: String, grow: float = 0.0, dissolve: float = 0.0, total: float = 0.0) -> void :
	var definition: Dictionary = Utils._o3fc11ae8(key)

	effect.set_sprite("effectentity", key, definition.get("animation", ""), definition.get("frameDuration", 0.15), 
		not definition.get("oneTime", false), grow, dissolve, total)




func _oe8ce089d(time: float) -> int:
	var animation: Animation = effect.animation.get_animation("effect")

	return int(animation.track_get_key_value(0, animation.track_find_key(0, time)))


func _o4f51cbcb() -> void :
	for sheet in _o6a276af0 + _o68a6a36b:
		var key: String = _o24831dda + sheet

		assert_false(Utils._o3fc11ae8(key).is_empty(), key + " has data")
		assert_not_null(EffectEntity._o88b09eed("effectentity", key), key + " has a drawing")

		load_sheet(key)

		var frames: Vector2 = Vector2(effect.base_sprite.hframes, effect.base_sprite.vframes)

		assert_eq(effect.base_sprite.texture.get_size(), frames * _o168731c9, key + " cuts into whole frames")


func _o6d377f4e() -> void :
	for sheet in _o6a276af0:
		var key: String = _o24831dda + sheet

		load_sheet(key)

		assert_true(Utils._o3fc11ae8(key).get("oneTime", false), key + " plays once")
		assert_eq(effect.base_sprite.vframes, 1, key + " is one row")
		assert_eq(effect.animation.get_animation("effect").loop_mode, Animation.LOOP_NONE, key + " does not loop")


func _o03ac7ec7() -> void :
	for sheet in _o68a6a36b:
		var key: String = _o24831dda + sheet

		load_sheet(key)

		assert_eq(effect.base_sprite.vframes, 3, key + " has a row per phase")
		assert_false(Utils._o3fc11ae8(key).has("size"), key + " draws at its own size")
		assert_eq(effect._o96e68803(Utils._o3fc11ae8(key)), Vector2.ONE, key + " is not rescaled")


func _od56496b8() -> void :
	load_sheet(_o24831dda + "puddle", _odf56cfdc, _o8bec2414, _oac5355d7)

	var stride: int = effect.base_sprite.hframes
	var drying: float = _oac5355d7 - _o8bec2414

	assert_almost_eq(effect._o26e3de79, _oac5355d7, 0.001, "it lasts as long as it was told to")
	assert_eq(_oe8ce089d(0.0), 0, "it opens on the first row")
	assert_eq(_oe8ce089d(_odf56cfdc - 0.01), stride - 1, "which ends as the ring passes")
	assert_eq(_oe8ce089d(_odf56cfdc + 0.01), stride, "it holds on the second row")
	assert_eq(_oe8ce089d(drying - 0.01), stride + 7, "which closes on its last frame")
	assert_eq(_oe8ce089d(drying + 0.01), stride * 2, "it dries on the third row")
	assert_eq(_oe8ce089d(_oac5355d7 - 0.01), stride * 2 + 5, "down to its last frame")


func _oab99bea1() -> void :
	load_sheet(_o24831dda + "puddle", _odf56cfdc, _o8bec2414, _oac5355d7)

	var puddle_layer: int = effect.base_sprite.z_index

	load_sheet(_o24831dda + "water")

	assert_lt(puddle_layer, effect.base_sprite.z_index, "the ring draws over its puddle")
	assert_lt(effect.base_sprite.z_index, CharacterAnimation._o0d2ef0fd, "and a character over the ring")
