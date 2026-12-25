extends GutTest



















var bed: Decoration


var character: Character






const BED_KEY: String = "gut_rest_bed"
const WIDE_KEY: String = "gut_rest_wide"


const _o6fe268be: Vector2 = Vector2(-3, -9)


const _o69e5a9ee: Vector2 = Vector2(4, 12)


const _o56f212c5: Vector2 = Vector2(-8, 0)
const _o6acaeb34: Vector2 = Vector2(8, 0)
const _o22024af8: Vector2 = Vector2(0, 0)


const _oa0b14d9b: Vector2 = Vector2(4, 12)
const _o19bf688f: Vector2 = Vector2(4, 0)
const _o6ab5c72f: Vector2 = Vector2(4, -10)


const _o88eb3c35: String = "gut_cap"





func _o7594f807() -> void :
	Utils._o78099ae8[BED_KEY] = {
		"name": "Test Bed", 
		"width": 1, 
		"height": 2, 
		"collision": true, 
		"action": "rest", 
		"restOffsets": [point(_o6fe268be)], 
		"rotations": {
			"down": {"width": 1, "height": 2}, 
			"right": {"width": 2, "height": 1, "restOffsets": [point(_o69e5a9ee)]}
		}
	}

	var left: Dictionary = point(_o56f212c5)

	left["capFlipped"] = true

	Utils._o78099ae8[WIDE_KEY] = {
		"name": "Test Wide Bed", 
		"width": 2, 
		"height": 2, 
		"collision": true, 
		"action": "rest", 
		"restOffsets": [left, point(_o6acaeb34)], 
		"sweetheartOffset": point(_o22024af8), 
		"rotations": {
			"down": {"width": 2, "height": 2}, 
			"right": {"width": 2, "height": 2, "restOffsets": [point(_oa0b14d9b), point(_o19bf688f)], "sweetheartOffset": point(_o6ab5c72f)}
		}
	}

	bed = _o81b9b8d5(BED_KEY, "gut-bed", 10)
	character = _o96c82f79("gut-sleeper")

func _o8d502f94() -> void :
	Utils._o78099ae8.erase(BED_KEY)
	Utils._o78099ae8.erase(WIDE_KEY)
	Resources._o5b851ce3.erase(Decoration._o7f761fc5 + _o88eb3c35 + Decoration._o24fc1443)




func point(offset: Vector2) -> Dictionary:
	return {"x": offset.x, "y": offset.y}






func _o81b9b8d5(key: String, id: String, x: int) -> Decoration:
	var decoration: Decoration = (load("res://scenes/entities/decoration.tscn") as PackedScene).instantiate() as Decoration

	add_child_autofree(decoration)

	decoration._o97410544({"instance": id, "key": key, "x": x, "y": 20})

	return decoration




func _o96c82f79(id: String) -> Character:
	var spawned: Character = (load("res://scenes/entities/character.tscn") as PackedScene).instantiate() as Character

	add_child_autofree(spawned)

	spawned.instance = id

	return spawned




func layers(decoration: Decoration) -> Array:
	var drawn: Array = decoration.sleeper_layer.get_children()

	drawn.sort_custom( func(a: Sprite2D, b: Sprite2D) -> bool: return a.z_index < b.z_index or (a.z_index == b.z_index and a.get_index() < b.get_index()))

	return drawn





func art(decoration: Decoration, offset: Vector2) -> Vector2:
	return decoration.base_sprite.offset + (Vector2( - offset.x, offset.y) if decoration.base_sprite.flip_h else offset)



func _o3493c552() -> void :
	assert_eq(Enums.Effects.Resting, 107)
	assert_eq(Enums.Effects.Sweethearts, 108)
	assert_eq(Opcodes.Appearance.Nightcap, 1)
	assert_eq(Opcodes.Social.Sweetheart, 10)

func _o76ec60ce() -> void :
	assert_null(Utils._oa1d66526(Modules.Effects.Resting))
	assert_null(Utils._oa1d66526(Modules.Effects.Sweethearts))

func _o83741ea8() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Appearance, Opcodes.Appearance.Update)

	outgoing.write_data({"a_byte": 1, "b_byte": 2, "c_byte": 3, "d_byte": 4, "e_byte": 5, "f_byte": 6, "g_byte": 7, "h_byte": 8, "i_byte": 9, "cap_string": "nightcap_frog"})

	var info: Dictionary = AppearanceHandler.read(IncomingPacket.new(outgoing.buffer))

	assert_eq(info.legs_type, 9)
	assert_eq(info.nightcap, "nightcap_frog")

func _o7991152b() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Social, Opcodes.Social.Sweetheart)

	outgoing.write_data({"name_string": "Bea"})

	var social: SocialState = SocialState.new()

	social.apply(SocialHandler.read(IncomingPacket.new(outgoing.buffer)))

	assert_true(social._o70318c93("bea"), "names match whatever their case")
	assert_false(social._o70318c93("Cyd"))

	social.clear()

	assert_false(social._o70318c93("Bea"), "a relog forgets it until the server says again")



func _o4d52f370() -> void :
	character._oe69c2c5c(Modules.Effects.Resting)

	assert_true(character._oa12c8d2e(), "the dissolve machinery hides the sprite")
	assert_eq(character.entity_info.modulate.a, 0.0, "the name and bars go with it")

func _ob9ff4e39() -> void :
	character._oe69c2c5c(Modules.Effects.Resting)
	character._o90cd75b7(Modules.Effects.Resting)

	assert_false(character._oa12c8d2e())
	assert_eq(character.entity_info.modulate.a, 1.0)

func _o4152b65d() -> void :
	character._oe69c2c5c(Modules.Effects.Resting)
	character._oe69c2c5c(Modules.Effects.TeleportOut)
	character._o90cd75b7(Modules.Effects.Resting)

	assert_true(character._oa12c8d2e(), "the departure goes on dissolving the character")

func _ofee07767() -> void :
	character.set_grid_position(Vector2i(10, 24))
	character._oe69c2c5c(Modules.Effects.Resting)
	character._o5d1bae37(Vector2i(10, 20))

	var sprite: Sprite2D = character.animation.base_sprite
	var feet: float = (sprite.get_global_transform() * sprite.get_rect()).end.y

	assert_eq(character.reveal_material.get_shader_parameter("foot_y"), feet, "the sweep moved up with the sleeper")

func _o02845dc1() -> void :
	assert_eq(character._o226a8a1d(), Character._o93a24352)



func _of24ef2db() -> void :
	assert_true(bed._o596eb7b6())
	assert_eq(bed._o0ecd3c96(), 1)
	assert_eq(_o81b9b8d5(WIDE_KEY, "gut-wide", 14)._o0ecd3c96(), 2)

func _o6286b358() -> void :
	character._oe69c2c5c(Modules.Effects.Resting)
	character.lie_in(bed, 0)

	var drawn: Array = layers(bed)

	assert_true(bed.sleeper_layer.visible)
	assert_eq(drawn.size(), 3, "the head, the cap, and the z")
	assert_eq(drawn[0].texture, Resources._o0ffa3c53(Decoration._oabe13c5e))
	assert_eq(drawn[1].texture, Resources._o0ffa3c53(Decoration._o7f761fc5 + Character._o93a24352))
	assert_eq(drawn[2].texture, Resources._o0ffa3c53(Decoration._o4757b337))

	for layer in drawn:
		assert_eq(layer.position, bed.base_sprite.offset + _o6fe268be)
		assert_eq(layer.hframes, 12, "twelve frames of the same strip contract")

func _o3ed3b4e4() -> void :
	character.lie_in(bed, 0)
	bed.set_flipped(true)

	var drawn: Array = layers(bed)

	assert_false(drawn[0].flip_h, "the head")
	assert_true(drawn[1].flip_h, "the cap")
	assert_false(drawn[2].flip_h, "the z")
	assert_eq(drawn[0].position, art(bed, _o6fe268be))

func _o23b3595c() -> void :
	bed._o23e77e64 = 90

	character.lie_in(bed, 0)

	assert_eq(layers(bed)[0].position, bed.base_sprite.offset + _o69e5a9ee)

func _ofa817f30() -> void :
	var wide: Decoration = _o81b9b8d5(WIDE_KEY, "gut-wide", 14)
	var other: Character = _o96c82f79("gut-other")

	character.lie_in(wide, 0)
	other.lie_in(wide, 1)

	var drawn: Array = layers(wide)
	var caps: Array = drawn.filter( func(layer: Sprite2D) -> bool: return layer.texture == Resources._o0ffa3c53(Decoration._o7f761fc5 + Character._o93a24352))

	assert_eq(drawn.size(), 6)
	assert_eq(caps.size(), 2)

	for cap in caps:
		assert_eq(cap.flip_h, cap.position == art(wide, _o56f212c5), "only the left pillow mirrors its cap, so both tails fall outward")

	character.leave_bed()

	assert_true(wide.sleeper_layer.visible, "one sleeper is still in it")
	assert_eq(wide._of6ae9dca(), [other])

func _o6086846f() -> void :
	var wide: Decoration = _o81b9b8d5(WIDE_KEY, "gut-wide", 14)
	var other: Character = _o96c82f79("gut-other")

	wide._o23e77e64 = 90

	character.lie_in(wide, 0)
	other.lie_in(wide, 1)

	var drawn: Array = layers(wide)

	assert_eq(drawn[0].position, wide.base_sprite.offset + _o19bf688f, "the back sleeper draws first")
	assert_eq(drawn[2].position, wide.base_sprite.offset + _oa0b14d9b)
	assert_eq(drawn[4].z_index, Decoration._o44a0f89d)
	assert_eq(drawn[5].z_index, Decoration._o44a0f89d)

func _occ7ddee5() -> void :
	var plain: String = Decoration._o7f761fc5 + _o88eb3c35
	var right: String = plain + Decoration._o24fc1443

	assert_eq(Decoration._oae8326b5(_o88eb3c35, true), plain, "no right strip, so the usual one")

	Resources._o5b851ce3[right] = "res://gut/" + right + ".png"

	assert_eq(Decoration._oae8326b5(_o88eb3c35, true), right)
	assert_eq(Decoration._oae8326b5(_o88eb3c35, false), plain, "facing down keeps the usual strip")

func _occ9dae10() -> void :
	var wide: Decoration = _o81b9b8d5(WIDE_KEY, "gut-wide", 14)
	var other: Character = _o96c82f79("gut-other")
	var emblem: Texture = Resources._o0ffa3c53(Decoration._o6467bf6e)

	character.lie_in(wide, 0)
	other.lie_in(wide, 1)
	character._oe69c2c5c(Modules.Effects.Sweethearts)

	assert_false(wide._o300be1e8(), "one marked is not a pair")

	other._oe69c2c5c(Modules.Effects.Sweethearts)

	var drawn: Array = layers(wide).filter( func(layer: Sprite2D) -> bool: return layer.texture == emblem)

	assert_true(wide._o300be1e8())
	assert_eq(drawn.size(), 1, "one emblem per bed")
	assert_eq(drawn[0].position, art(wide, _o22024af8))
	assert_eq(drawn[0].z_index, Decoration._od6513bb6, "over the caps and under the z")

	other._o90cd75b7(Modules.Effects.Sweethearts)

	assert_false(layers(wide).any( func(layer: Sprite2D) -> bool: return layer.texture == emblem))

func _o0bd1c22d() -> void :
	var wide: Decoration = _o81b9b8d5(WIDE_KEY, "gut-wide", 14)

	wide._o23e77e64 = 90

	assert_eq(wide.get_art_point("sweetheartOffset"), wide.base_sprite.offset + _o6ab5c72f)

func _oc03ec793() -> void :
	assert_true(bed.static_collision_active)

	character.lie_in(bed, 0)

	assert_false(bed.static_collision_active, "the sleeper is never pushed out of it")

func _o8fd39161() -> void :
	character._oe69c2c5c(Modules.Effects.Resting)
	character.lie_in(bed, 0)
	character._o90cd75b7(Modules.Effects.Resting)

	assert_false(bed.sleeper_layer.visible)
	assert_true(bed.sleepers.is_empty())
	assert_true(bed.static_collision_active)
	assert_null(character.bed)

func _ocaef0a08() -> void :
	character._oe69c2c5c(Modules.Effects.Resting)
	character.lie_in(bed, 0)
	character.death(true)

	assert_false(bed.sleeper_layer.visible)
	assert_false(character._oa12c8d2e(), "the body is shown where it fell")

func _o33e27134() -> void :
	var other: Decoration = _o81b9b8d5(BED_KEY, "gut-other-bed", 12)

	character.lie_in(bed, 0)
	character.lie_in(other, 0)

	assert_eq(character.bed, bed)
	assert_true(other.sleepers.is_empty())
