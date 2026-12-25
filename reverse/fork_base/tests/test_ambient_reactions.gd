extends GutTest









var game: GameBase
var controller: AmbientController


var saved_level: Variant






const Fakes = preload("res://tests/fixtures/ambient_fakes.gd")


const HOME: Vector2i = Vector2i(500, 500)
const SPLASH: Rect2i = Rect2i(500, 500, 4, 1)
const RUSTLE: Vector2i = Vector2i(500, 502)






func _o7594f807() -> void :
	saved_level = Modules.GameSettings.get("ambient_life")
	Modules.GameSettings.ambient_life = AmbientController.Level.FULL

	game = Fakes._ofd77f1e3(self, HOME)
	controller = AmbientController._ofaaa954f(game, AmbientData.from_dictionary({
		"splash": [{"x": SPLASH.position.x, "y": SPLASH.position.y, "width": SPLASH.size.x, "height": SPLASH.size.y}], 
		"rustle": [{"x": RUSTLE.x, "y": RUSTLE.y, "width": 1, "height": 1}]
	}), Fakes._od32b99a6(-1), PlayerState.new())
	controller._of78400c8 = Fakes._o0cb082c0(HOME)
	controller.set_process(false)

	game.add_child(controller)

	controller.step(AmbientController._o1b2defa3)


func _o8d502f94() -> void :
	if is_instance_valid(game):
		game.free()

	Modules.GameSettings.ambient_life = saved_level




func walk_to(tile: Vector2i) -> void :
	(game.get("player") as Fakes.FakeWalker).place(tile)

	controller.step(0.01)


func _ocb5718a4() -> Array:
	return controller._o7fb255fe.get_children().filter( func(child: Node) -> bool: return child is PropStrip and not child.is_queued_for_deletion())


func _o50407955() -> void :
	Modules.GameSettings.ambient_life = AmbientController.Level.OFF
	controller.step(AmbientController._o1b2defa3)

	controller._o7fb255fe._o860fd76d(game.get("player"), HOME + Vector2i(-2, 0), HOME + Vector2i(3, 0))

	var strips: Array = _ocb5718a4()

	assert_eq(strips.size(), 6, "three sprays, a back and a front half each")

	controller._o7fb255fe._o860fd76d(game.get("player"), HOME + Vector2i(0, 5), HOME + Vector2i(4, 5))

	assert_eq(_ocb5718a4().size(), 6, "a dash off the splash ground throws none")



func _o3c8f8ba0() -> void :
	var layer: TileMapLayer = (game.get("map") as Fakes.FakeMap).get_layer(1)

	layer.set_cell(RUSTLE, 0, Vector2i(1, 0))

	walk_to(RUSTLE)

	var copies: Array = controller._o7fb255fe.get_children().filter( func(child: Node) -> bool: return child is Sprite2D and (child as Sprite2D).region_enabled)
	var leaves: Array = controller._o7fb255fe.get_children().filter( func(child: Node) -> bool: return child is AmbientEmitter)

	assert_eq(copies.size(), 1, "a copy of the plant sways")
	assert_eq(layer.get_cell_source_id(RUSTLE), -1, "with the tile lifted")
	assert_eq(leaves.size(), 1, "and a leaf falls")

	await wait_seconds(0.7)

	assert_eq(layer.get_cell_source_id(RUSTLE), 0, "the tile is back")

	walk_to(RUSTLE + Vector2i(1, 0))
	walk_to(RUSTLE)

	copies = controller._o7fb255fe.get_children().filter( func(child: Node) -> bool: return child is Sprite2D and (child as Sprite2D).region_enabled and not child.is_queued_for_deletion())

	assert_eq(copies.size(), 0, "the same plant rests a moment before it rustles again")


func _o54971e14() -> void :
	var player: Fakes.FakeWalker = game.get("player")

	controller._o7fb255fe.step(0.01)

	assert_eq(_o86c630d2(), 0, "nothing without the sand")

	player.effects.append(Modules.Effects.Mired)
	controller._o7fb255fe.step(0.01)

	assert_eq(_o86c630d2(), 1, "a puff on stepping in")

	controller._o7fb255fe._o3212aa78 -= 1000
	controller._o7fb255fe.step(0.01)

	assert_eq(_o86c630d2(), 1, "none while standing")

	player.position.x += 8
	controller._o7fb255fe.step(0.01)

	assert_eq(_o86c630d2(), 2, "another as the feet move")


func _o86c630d2() -> int:
	return controller._o7fb255fe.get_children().filter( func(child: Node) -> bool: return child is CPUParticles2D and not child is AmbientEmitter).size()


func _ocb8b8870() -> void :
	assert_eq(AmbientReactions.get_line(Vector2i(0, 0), Vector2i(3, 0)), [Vector2i(0, 0), Vector2i(1, 0), Vector2i(2, 0), Vector2i(3, 0)] as Array[Vector2i])
	assert_eq(AmbientReactions.get_line(Vector2i(2, 2), Vector2i(2, 2)), [Vector2i(2, 2)] as Array[Vector2i])
