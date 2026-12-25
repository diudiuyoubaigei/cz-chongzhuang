extends GutTest










var game: GameBase
var stages: QuestStageData
var controller: AmbientController






const Fakes = preload("res://tests/fixtures/ambient_fakes.gd")


const HOME: Vector2i = Vector2i(300, 300)
const NEST: Vector2i = Vector2i(300, 295)






func _o8d502f94() -> void :
	if is_instance_valid(game):
		game.free()







func build(kind: String, perches: Array = [], new_stages: QuestStageData = null) -> AmbientCreature:
	var raw: Dictionary = {
		"creatures": [{"kind": kind, "x": NEST.x - 4, "y": NEST.y - 2, "width": 8, "height": 4, "count": 1}], 
		"perches": perches.map( func(tile: Vector2i) -> Dictionary: return {"x": tile.x, "y": tile.y})
	}

	game = Fakes._ofd77f1e3(self, HOME)
	stages = new_stages if new_stages != null else Fakes._od32b99a6(-1)
	controller = AmbientController._ofaaa954f(game, AmbientData.from_dictionary(raw), stages, PlayerState.new())
	controller._of78400c8 = Fakes._o0cb082c0(HOME)
	controller.set_process(false)

	game.add_child(controller)

	controller.step(AmbientController._o1b2defa3)


	controller.threats.clear()

	return controller.areas[0].creatures[0]





func run(creature: AmbientCreature, seconds: float) -> void :
	for index in int(seconds / 0.05):
		creature.step(0.05)






func _oea95ba18(creature: AmbientCreature, wanted: int, seconds: float) -> void :
	for index in int(seconds / 0.05):
		if creature.state == wanted:
			return

		creature.step(0.05)


func _o1581e6d5() -> void :
	var perch: Vector2i = NEST + Vector2i(1, 0)
	var gull: Gull = build("gull", [perch]) as Gull

	gull.state_time = 0.0
	gull.step(0.05)

	assert_eq(gull.state, Gull.State.LAND, "it heads for the perch")
	assert_true(controller.perches_taken.has(perch), "and holds it")

	_oea95ba18(gull, Gull.State.PERCH, 20.0)

	assert_eq(gull.state, Gull.State.PERCH, "it has landed")
	assert_eq(gull.altitude, 0.0, "on the perch")
	assert_almost_eq(gull.position, Fakes.point(perch), Vector2(0.05, 0.05), "standing on it, to the frame step")

	controller.threats.append(Fakes.point(perch + Vector2i(2, 0)))
	gull.step(0.05)

	assert_eq(gull.state, Gull.State.TAKE_OFF, "a player two tiles off sends it up")
	assert_false(controller.perches_taken.has(perch), "the perch is free again")

	run(gull, 2.0)

	assert_eq(gull.state, Gull.State.GLIDE, "gliding again")
	assert_eq(gull.altitude, Gull._o6a7691de, "at its height")
	assert_lt(gull.position.x, Fakes.point(perch).x, "away from the player")


func _o1450ca76() -> void :
	var perch: Vector2i = NEST
	var gull: Gull = build("gull", [perch]) as Gull

	gull.state_time = 0.0
	_oea95ba18(gull, Gull.State.PERCH, 20.0)

	assert_eq(gull.state, Gull.State.PERCH)

	gull.state_time = 30.0
	controller.threats.append(Fakes.point(perch + Vector2i(6, 0)))
	run(gull, 1.0)

	assert_eq(gull.state, Gull.State.PERCH, "six tiles off, it stays")


func _ob005d940() -> void :
	var perch: Vector2i = NEST
	var with_bubble: QuestStageData = Fakes._od32b99a6(-1)

	with_bubble.definitions.tutorial.stages[0]["bubbles"] = [{"target": [perch.x + 1, perch.y], "icons": []}]
	Fakes._o5ee0127f(with_bubble, 0)

	var gull: Gull = build("gull", [perch], with_bubble) as Gull

	assert_null(controller._ob16b235d(gull), "not beside a bubble")

	game.free()

	gull = build("gull", [perch]) as Gull
	controller.threats.append(Fakes.point(perch + Vector2i(1, 1)))

	assert_null(controller._ob16b235d(gull), "not beside a player")

	controller.threats.clear()

	assert_eq(controller._ob16b235d(gull), Fakes.point(perch), "free otherwise")
	assert_null(controller._ob16b235d(gull), "and then taken")


func _o275cefd8() -> void :
	var crab: Crab = build("crab") as Crab

	controller.threats.append(crab.position + Vector2(16, 0))
	crab.step(0.05)

	assert_eq(crab.state, Crab.State.DIG_IN, "a player a tile off sends it under")

	run(crab, 1.0)

	assert_eq(crab.state, Crab.State.BURIED, "buried")

	run(crab, 15.0)

	assert_eq(crab.state, Crab.State.BURIED, "still under while the player stands there")

	controller.threats.clear()
	run(crab, 1.0)

	assert_eq(crab.state, Crab.State.IDLE, "out once alone")


func _o707b2fe8() -> void :
	var crab: Crab = build("crab") as Crab
	var map: Fakes.FakeMap = game.get("map")
	var crab_tile: Vector2i = Vector2i((crab.position / MapParser.tile_size).floor())

	map._oa63910ba(Rect2i(crab_tile.x - 20, crab_tile.y - 20, 40, 40))
	map.water.erase(crab_tile)

	run(crab, 20.0)

	assert_eq(Vector2i((crab.position / MapParser.tile_size).floor()), crab_tile, "the crab stays on its dry tile")



func _o332e291d() -> void :
	var crab: Crab = build("crab") as Crab
	var map: Fakes.FakeMap = game.get("map")
	var props: TileMapLayer = map.get_layer(1)
	var crab_tile: Vector2i = Vector2i((crab.position / MapParser.tile_size).floor())
	var mast: Vector2i = Vector2i(1, 0)
	var path: Vector2i = Vector2i(0, 0)

	(props.tile_set.get_source(0) as TileSetAtlasSource).get_tile_data(mast, 0).z_index = 4

	for x in range(crab_tile.x - 20, crab_tile.x + 20):
		props.set_cell(Vector2i(x, crab_tile.y), 0, mast)

	props.set_cell(crab_tile, 0, path)

	var next_door: Vector2 = Vector2(crab_tile + Vector2i.RIGHT) * MapParser.tile_size

	assert_false(controller._oe0e04c80(next_door), "a raised prop is not ground")
	assert_true(controller._oe0e04c80(crab.position), "a flat tile on the prop layer is")

	run(crab, 20.0)

	assert_eq(Vector2i((crab.position / MapParser.tile_size).floor()), crab_tile, "the crab stays off the props")

	var cover: CellCover = CellCover.new()

	cover.take(map, Rect2i(crab_tile + Vector2i.RIGHT, Vector2i.ONE))
	controller.strips.strips.append({"cover": cover})

	assert_false(controller._oe0e04c80(next_door), "a prop a strip has taken off the map for the moment is still no ground")

	controller.strips.strips.pop_back()
	cover.taken.clear()

	assert_true(controller._oe0e04c80(next_door), "one gone for good frees its tile")




func _o4dc3992e() -> void :
	var crab: Crab = build("crab") as Crab
	var map: Fakes.FakeMap = game.get("map")
	var shore: int = int(crab.area.position.x / MapParser.tile_size)
	var row: int = int(crab.position.y / MapParser.tile_size)

	map._oa63910ba(Rect2i(shore - 10, row - 10, 10, 20))
	crab.position.x = crab.area.position.x + MapParser.tile_size * 1.5


	crab.idle()

	var lowest: float = crab.position.x

	assert_false(controller._oc5ef55a1(Vector2(crab.area.position.x, crab.position.y)), "the beach's edge has the water under one side")
	assert_true(controller._oc5ef55a1(crab.position), "a tile in has footing")

	for index in int(60.0 / 0.05):
		crab.step(0.05)
		lowest = minf(lowest, crab.position.x)

	assert_gte(lowest - AmbientController._o93d88a99, crab.area.position.x, "no part of it went over the water")


func _oaa1cfe77() -> void :
	build("crab")

	var map: Fakes.FakeMap = game.get("map")

	controller.despawn(controller.areas[0])
	map._oa63910ba(Rect2i(NEST - Vector2i(10, 10), Vector2i(20, 20)))
	controller.step(AmbientController._o1b2defa3)

	assert_true(controller.areas[0].creatures.is_empty(), "no crab on the water")



func _o2a1ee1bf() -> void :
	build("crab")

	var map: Fakes.FakeMap = game.get("map")

	controller.despawn(controller.areas[0])
	map.drawn = false
	controller.step(AmbientController._o1b2defa3)

	assert_true(controller.areas[0].creatures.is_empty(), "no crab before the beach is drawn")

	map.drawn = true
	controller.step(AmbientController._o1b2defa3)

	assert_false(controller.areas[0].creatures.is_empty(), "placed once it is")


func _o2e12d353() -> void :
	var crab: Crab = build("crab") as Crab
	var y: float = crab.position.y

	run(crab, 30.0)

	assert_eq(crab.position.y, y, "only sideways")
	assert_true(crab.area.grow(0.5).has_point(crab.position), "on its beach")


func _obed183f3() -> void :
	var hen: Hen = build("hen") as Hen
	var threat: Vector2 = hen.position + Vector2(-20, 0)

	controller.threats.append(threat)
	hen.step(0.05)

	assert_eq(hen.state, Hen.State.SCATTER, "it runs")

	run(hen, 0.5)

	assert_gt(hen.position.distance_to(threat), 20.0, "away from the player")

	controller.threats.clear()
	run(hen, 1.0)

	assert_eq(hen.state, Hen.State.PECK, "and pecks again")


func _o4808cc1d() -> void :
	var butterfly: Drifter = build("butterfly") as Drifter
	var start: Vector2 = butterfly.position

	run(butterfly, 60.0)

	assert_ne(butterfly.position, start, "it moved")
	assert_true(butterfly.area.grow(48.0).has_point(butterfly.position), "near its patch")


func _o673698d7() -> void :
	var fish: FishJump = build("fish_jump") as FishJump
	var map: Fakes.FakeMap = game.get("map")

	map._oa63910ba(Rect2i(NEST - Vector2i(6, 4), Vector2i(12, 8)))

	run(fish, 16.0)

	var splashes: int = controller.get_children().filter( func(child: Node) -> bool: return child is PropStrip).size()

	assert_gt(splashes, 0, "a splash played")

	map.water.clear()

	for child in controller.get_children():
		if child is PropStrip:
			child.free()

	run(fish, 16.0)

	splashes = controller.get_children().filter( func(child: Node) -> bool: return child is PropStrip).size()

	assert_eq(splashes, 0, "never on dry land")



func _o11588f80() -> void :
	var crab: Crab = build("crab") as Crab

	crab.sprite.texture = ImageTexture.create_from_image(Image.create(64, 176, false, Image.FORMAT_RGBA8))

	var cell: Vector2 = crab.sprite.get_rect().size

	assert_eq(cell, Vector2(16, 16), "a cell is 16 px")
	assert_eq(cell.y / 2.0 + crab.sprite.offset.y, 3.0, "the cell bottom sits 3 px under the point, so row 13 stands on it")
