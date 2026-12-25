extends GutTest












var controller: EntityController
var router: EntityInputRouter
var saved_touch: bool = false






const _ode089cc6: Array[String] = ["shipimmobile", "ability_workbench", "anniversaryvendor", "octocat"]


const _o2e724f30: String = "lucky_lyra_npc"
const _o4ba57c8b: String = "winterlight_candle"


const _oa47feabe: String = "wishingwellnpc"
const _o7566dca5: String = "res://scenes/entities/impl/wishing_well.tscn"


const HOME: Vector2i = Vector2i(237, 311)






func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	Platform._o8fc0f70e = true

	controller = EntityController.new()
	add_child_autofree(controller)

	router = EntityInputRouter.new()
	controller.add_child(router)


func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch


func _obca04014() -> void :
	for key in _ode089cc6:
		var npc: NPC = _oad0ab8a4("npc-" + key, key, HOME)
		var covered: Rect2 = _of6fa4841(npc)
		var art: Rect2 = _o4e0f22db(npc)

		assert_true(art.size.x > Character._o12a3c39c.x or art.size.y > Character._o12a3c39c.y, key + " is drawn larger than the cap")
		assert_true(covered.grow(0.01).encloses(art), key + ": all of its art")
		assert_true(covered.grow(0.01).encloses(npc._of57b9172()), key + ": its tile")


func _ofb63de86() -> void :
	var ship: NPC = _oad0ab8a4("npc-ship", "shipimmobile", HOME)

	await wait_physics_frames(2)

	var art: Rect2 = _o4e0f22db(ship)

	assert_has(router._oa20d60a8(ship.position + Vector2(art.position.x + 4.0, art.get_center().y)), ship, "the bow")
	assert_has(router._oa20d60a8(ship.position + Vector2(art.end.x - 4.0, art.get_center().y)), ship, "the stern")


func _oaf8cd636() -> void :
	var lyra: NPC = _oad0ab8a4("npc-lyra", _o2e724f30, HOME)
	var covered: Rect2 = _of6fa4841(lyra)
	var art: Rect2 = _o4e0f22db(lyra)

	assert_gt(art.end.y, lyra._of57b9172().end.y, "drawn below her tile")
	assert_true(covered.grow(0.01).encloses(art), "all of her art")
	assert_true(covered.grow(0.01).encloses(lyra._of57b9172()), "her tile")


func _oa5722f04() -> void :
	var candle: NPC = _oad0ab8a4("npc-candle", _o4ba57c8b, HOME)
	var covered: Rect2 = _of6fa4841(candle)

	assert_lt(_o4e0f22db(candle).size.x, Character._o5c6316c6, "drawn narrower than a fingertip")
	assert_gte(covered.size.x, Character._o5c6316c6, "as wide as the touch floor")
	assert_gte(covered.size.y, Character._o5c6316c6, "as tall as it")



func _o4440a4d2() -> void :
	var well: NPC = _oad0ab8a4("npc-well", _oa47feabe, HOME, _o7566dca5)
	var sprite: Sprite2D = well.animation.base_sprite
	var whole: Rect2 = SpriteBounds.measure(sprite.texture, sprite.hframes, sprite.vframes)
	var resting: Rect2 = _o4e0f22db(well)
	var covered: Rect2 = _of6fa4841(well)
	var tile: Rect2 = well._of57b9172()

	assert_gt(whole.size.y, resting.size.y + MapParser.tile_size * 2, "the open clip reaches far above the well")
	assert_true(covered.grow(0.01).encloses(resting), "all of the well")
	assert_true(covered.grow(0.01).encloses(tile), "its tile")
	assert_almost_eq(covered.size.y, maxf(resting.merge(tile).size.y, Character._o5c6316c6), 0.01, "nothing above the well but the touch floor")


func _o7a9c1afa() -> void :
	var mob: Character = (load("res://scenes/entities/mob.tscn") as PackedScene).instantiate() as Character
	var npc: NPC = _oad0ab8a4("npc-plain", _o4ba57c8b, HOME)

	assert_false(mob._o6deaed6e(), "a creature on one tile")
	assert_true(npc._o6deaed6e(), "an NPC on one tile")

	mob.free()


func _oad0ab8a4(instance: String, key: String, tile: Vector2i, scene: String = "res://scenes/entities/npc.tscn") -> NPC:
	var npc: NPC = (load(scene) as PackedScene).instantiate() as NPC

	controller.add_child(npc)

	npc._o97410544({
		"instance": instance, 
		"key": key, 
		"x": tile.x + 0.5, 
		"y": tile.y + 0.5, 
		"movement_speed": 0
	})

	return npc


func _of6fa4841(character: Character) -> Rect2:
	var box: RectangleShape2D = character.interaction_shape.shape as RectangleShape2D

	assert_not_null(box, character.key + " is boxed")

	if box == null:
		return Rect2()

	var centre: Vector2 = character.interaction_area.position + character.interaction_shape.position

	return Rect2(centre - box.size / 2.0, box.size)


func _o4e0f22db(character: Character) -> Rect2:
	var sprite: Sprite2D = character.animation.base_sprite
	var bounds: Rect2 = character.measure_artwork_bounds()

	return Rect2(sprite.get_relative_transform_to_parent(character).origin + sprite.offset + bounds.position, bounds.size)
