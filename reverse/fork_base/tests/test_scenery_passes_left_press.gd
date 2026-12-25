extends GutTest










var controller: EntityController
var router: EntityInputRouter
var tree: NPC
var lantern: NPC


var saved_touch: bool = false






const _ofb2264d6: Vector2i = Vector2i(169, 55)
const _o529a34ef: Vector2i = Vector2i(168, 56)






func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	Platform._o8fc0f70e = true

	controller = EntityController.new()
	add_child_autofree(controller)

	router = EntityInputRouter.new()
	controller.add_child(router)

	tree = _oad0ab8a4("npc-tree", "winterlight_tree", _ofb2264d6, Vector2i(4, 3))
	lantern = _oad0ab8a4("npc-lantern", "winterlight_lantern_post", _o529a34ef, Vector2i.ONE)


func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch


func _oa41eff19() -> void :
	var pet: Pet = (load("res://scenes/entities/pet.tscn") as PackedScene).instantiate() as Pet

	add_child_autofree(pet)

	assert_true(pet._of6648fe9(), "a pet, as before")
	assert_true(lantern.prop, "the lantern is scenery in its definition")
	assert_true(lantern._of6648fe9(), "a prop")
	assert_false(tree._of6648fe9(), "an NPC")


func _o6bdeee4a() -> void :
	await wait_physics_frames(2)

	var overlap: Rect2 = _of6fa4841(lantern).intersection(_of6fa4841(tree))

	assert_true(overlap.has_area(), "the lantern reaches over the tree's corner")
	assert_has(router._oa20d60a8(overlap.get_center()), lantern, "so both are under the finger")

	router._od16ac9f3(lantern, _od84a2aff(overlap.get_center()))

	assert_eq(router._o99e1d0de, tree, "the tree wins the tap")
	assert_false(router._o3866c731, "and keeps it")
	assert_eq(router._o7d4a5bde(overlap.get_center()), tree, "and the hover lights the tree")


func _of649e13b() -> void :
	await wait_physics_frames(2)

	var alone: Vector2 = _of745e69d()

	router._od16ac9f3(lantern, _od84a2aff(alone))

	assert_true(router._o3866c731, "the tap goes to the ground")
	assert_null(router.hovered_character, "and nothing is outlined")
	assert_eq(router._o4c7c1d71, lantern, "a long press opens its menu")
	assert_eq(router._o7d4a5bde(alone), lantern, "with nothing behind it, the hover still finds it")


func _of745e69d() -> Vector2:
	var area: Rect2 = _of6fa4841(lantern)
	var point: Vector2 = Vector2(area.position.x + 2.0, area.get_center().y)

	assert_false(_of6fa4841(tree).has_point(point), "clear of the tree")

	return point


func _oad0ab8a4(instance: String, key: String, anchor: Vector2i, size: Vector2i) -> NPC:
	var npc: NPC = (load("res://scenes/entities/npc.tscn") as PackedScene).instantiate() as NPC

	controller.add_child(npc)

	npc._o97410544({
		"instance": instance, 
		"key": key, 
		"x": anchor.x + 0.5, 
		"y": anchor.y + 0.5, 
		"movement_speed": 0, 
		"width": size.x, 
		"height": size.y
	})

	return npc


func _of6fa4841(character: Character) -> Rect2:
	var bounds: Rect2 = character.interaction_shape.shape.get_rect()

	return Rect2(character.interaction_area.global_position + character.interaction_shape.position + bounds.position, bounds.size)


func _od84a2aff(world_point: Vector2) -> InputEventMouseButton:
	var press: InputEventMouseButton = InputEventMouseButton.new()

	press.button_index = MOUSE_BUTTON_LEFT
	press.pressed = true
	press.position = router.get_viewport().canvas_transform * world_point

	router.left_button_down = true

	return press
