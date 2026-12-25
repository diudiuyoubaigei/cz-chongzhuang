extends GutTest









var controller: EntityController
var map: Map
var router: PointedRouter
var npc: NPC


var game: TakenGame


var saved_touch: bool = false






const NPC_TILE: Vector2i = Vector2i(1613, 54)






func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	Platform._o8fc0f70e = false

	map = Map.new()
	map.width = MapParser.width

	game = TakenGame.new()
	add_child_autofree(game)

	controller = EntityController.new()
	controller.map = map

	add_child_autofree(controller)


	controller.game = game

	router = PointedRouter.new()
	controller.add_child(router)

	npc = (load("res://scenes/entities/npc.tscn") as PackedScene).instantiate() as NPC
	controller.add_child(npc)
	npc.set_entity_position(NPC_TILE.x + 0.5, NPC_TILE.y + 0.5)

	router._o7c1c8ee2 = npc


func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch

	map.free()


func _o34f193dd() -> void :
	router.update_hover()

	assert_eq(router.hovered_character, npc, "the NPC under the pointer is hovered")

	game.taken = true
	router.update_hover()

	assert_null(router.hovered_character, "a path has the screen, so it loses its hover")

	game.taken = false
	router.update_hover()

	assert_eq(router.hovered_character, npc, "and gets it back after")








class TakenGame extends GameBase:

	var taken: bool = false


	func is_screen_taken() -> bool:
		return taken


class PointedRouter extends EntityInputRouter:

	var _o7c1c8ee2: Entity


	func _o7d4a5bde(_world_point: Vector2, _tolerance: float = 0.0) -> Entity:
		return _o7c1c8ee2
