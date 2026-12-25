extends GutTest










var controller: EntityController
var map: Map
var router: EntityInputRouter
var npc: NPC


var saved_touch: bool = false






const NPC_TILE: Vector2i = Vector2i(1613, 54)
const FIRE_TILE: Vector2i = Vector2i(1612, 53)


const _o2357856f: Vector2i = Vector2i(1614, 53)






func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e

	map = Map.new()
	map.width = MapParser.width
	map.objects[map.coord_to_index(FIRE_TILE.x, FIRE_TILE.y)] = {"cursor": "talk"}

	controller = EntityController.new()
	controller.map = map

	add_child_autofree(controller)

	router = EntityInputRouter.new()
	controller.add_child(router)

	npc = (load("res://scenes/entities/npc.tscn") as PackedScene).instantiate() as NPC
	controller.add_child(npc)
	npc.set_entity_position(NPC_TILE.x + 0.5, NPC_TILE.y + 0.5)


func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch

	map.free()


func _o756f3675() -> void :
	Platform._o8fc0f70e = true

	assert_true(router._o40365bf6(npc, get_point(FIRE_TILE)), "the fire takes it")


func _o1c0e6a47() -> void :
	Platform._o8fc0f70e = true

	assert_false(router._o40365bf6(npc, get_point(NPC_TILE)), "its own tile")
	assert_false(router._o40365bf6(npc, get_point(_o2357856f)), "no object there")


func _ob6b069e4() -> void :
	Platform._o8fc0f70e = false

	assert_false(router._o40365bf6(npc, get_point(FIRE_TILE)), "the mouse is unchanged")



func _o3fff5a18() -> void :
	Platform._o8fc0f70e = true

	var press: InputEventMouseButton = InputEventMouseButton.new()

	press.button_index = MOUSE_BUTTON_LEFT
	press.pressed = true
	press.position = router.get_viewport().canvas_transform * get_point(FIRE_TILE)

	router._od16ac9f3(npc, press)

	assert_eq(router.state, EntityInputRouter.PressState.IDLE, "the tap resolved at once")
	assert_true(router._o33709458, "and its press is still the ground's")


func _o17a914c8() -> void :
	Platform._o8fc0f70e = true

	router._od16ac9f3(npc, _od84a2aff(FIRE_TILE))

	assert_true(router._o3866c731, "the fire takes the tap")
	assert_null(router.hovered_character, "and nothing is outlined")


func _ob2a830a8() -> void :
	Platform._o8fc0f70e = true

	var pet: Pet = (load("res://scenes/entities/pet.tscn") as PackedScene).instantiate() as Pet

	pet.instance = "pet-test"
	pet.key = "rat"
	controller.add_child(pet)
	pet.set_entity_position(_o2357856f.x + 0.5, _o2357856f.y + 0.5)

	router._od16ac9f3(pet, _od84a2aff(_o2357856f))

	assert_true(router._o3866c731, "the pet passes the tap on")
	assert_null(router.hovered_character, "and is not outlined")


func _o15bbf127() -> void :
	Platform._o8fc0f70e = true

	router._od16ac9f3(npc, _od84a2aff(NPC_TILE))

	assert_false(router._o3866c731, "the NPC keeps the tap")
	assert_eq(router.hovered_character, npc, "and is outlined")


func _od84a2aff(tile: Vector2i) -> InputEventMouseButton:
	var press: InputEventMouseButton = InputEventMouseButton.new()

	press.button_index = MOUSE_BUTTON_LEFT
	press.pressed = true
	press.position = router.get_viewport().canvas_transform * get_point(tile)

	router.left_button_down = true

	return press


func get_point(tile: Vector2i) -> Vector2:
	return Vector2(MapParser._o66ae2dbe(tile))
