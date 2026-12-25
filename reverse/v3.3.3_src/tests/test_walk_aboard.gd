extends GutTest










var game: GameBase
var stages: QuestStageData
var guide: StageGuide


var ship_game: GameBase
var controller: AmbientController






const Fixture = preload("res://tests/fixtures/tutorial_quest_fixture.gd")
const Fakes = preload("res://tests/fixtures/teaching_fakes.gd")
const ShipFakes = preload("res://tests/fixtures/ambient_fakes.gd")


const DEPARTURE: String = "gullhaven_departure"
const BOARD_TILE: Vector2i = Fakes._o20f40944 + Vector2i(4, 0)
const SEE_OFF_TILE: Vector2i = Fakes._o20f40944 + Vector2i(2, 2)


const _o3d256e84: Dictionary = {
	"tutorial": {
		"name": "tutorial:NAME", 
		"stages": [
			{
				"id": "to_ferry", 
				"objectives": [{"task": Enums.QuestStageTask.Trigger, "keys": ["ferry"]}], 
				"lead": {"x": 1580, "y": 108}
			}, 
			{
				"id": "depart", 
				"objectives": [{"task": 1, "keys": ["tutorialwynne"]}], 
				"lead": {"x": 1581, "y": 109}, 
				"camera": {"finish": DEPARTURE}, 
				"seeOff": {"x": SEE_OFF_TILE.x, "y": SEE_OFF_TILE.y}, 
				"board": {"x": BOARD_TILE.x, "y": BOARD_TILE.y}
			}
		]
	}
}


const HOME: Vector2i = Vector2i(400, 400)
const BERTH: Vector2i = Vector2i(402, 400)


const _o80eb54f2: Dictionary = {"boat": "gullhaven_ferry", "ms": 375, "trigger": "camera:gullhaven_departure", "travel_x": -30, "travel_ms": 1000}


const _o0809b20d: Vector2i = BERTH + Vector2i(7, 1)






func _o8d502f94() -> void :
	if is_instance_valid(guide):
		guide.free()

	if is_instance_valid(game):
		game.free()

	if is_instance_valid(ship_game):
		ship_game.free()


func make_guide() -> void :
	game = Fakes._ofd77f1e3(self)
	stages = QuestStageData.new()
	stages.definitions = _o3d256e84
	guide = StageGuide.new()

	add_child(guide)

	guide.initialize(game, stages)


func make_ferry() -> void :
	ship_game = ShipFakes._ofd77f1e3(self, HOME)
	controller = AmbientController._ofaaa954f(ship_game, AmbientData.from_dictionary({"emitters": [_o80eb54f2.merged({"kind": "ship", "x": BERTH.x, "y": BERTH.y})]}), ShipFakes._od32b99a6(-1), PlayerState.new())
	controller._of78400c8 = ShipFakes._o0cb082c0(HOME)
	controller.set_process(false)

	ship_game.add_child(controller)

	controller.step(AmbientController._o1b2defa3)


func _oeccabce6() -> Vector2:
	return AmbientStrips.get_anchor({"tile": BERTH})



func _o1b4fe582() -> void :
	stages = QuestStageData.new()
	stages.definitions = _o3d256e84

	stages.apply(Fixture.progress(1))
	stages.apply(Fixture.progress(1, true))

	assert_eq(stages._o699bed54("tutorial").get("id"), "depart", "finished from the departure")
	assert_eq(stages._o91722125("tutorial"), BOARD_TILE, "which boards at the gangway")

	stages.clear()
	stages.apply({"opcode": Opcodes.Quest.Batch, "quests": [Fixture.block(0, true)]})

	assert_true(stages.is_finished("tutorial"), "a login reports it finished")
	assert_null(stages._o91722125("tutorial"), "and walks nobody aboard")



func _o453af0a8() -> void :
	make_guide()

	var camera_path: CameraPathPlayer = CameraPathPlayer.new()

	game.add_child(camera_path)
	game.camera_path = camera_path

	camera_path.set_process(false)
	camera_path.set_process_input(false)

	stages.apply(Fixture.progress(1))

	assert_true(game.player.walks.is_empty(), "nothing walks the player on the stage")

	stages.apply(Fixture.progress(1, true))

	assert_eq(game.player.walks.size(), 1, "the finish walks the player")
	assert_eq(game.player.walks[0].back(), BOARD_TILE, "to the gangway")
	assert_eq(game.player.walks[0].front(), Fakes._o20f40944, "from where they stand")
	assert_false(game.player._o2dfba0f7, "as a click walks them")
	assert_eq(guide._o5b11026f, DEPARTURE, "the dog sees them off from the walk on")
	assert_true(guide.companion.visible, "out on the pier")
	assert_eq(guide.companion.state, Companion.State.SEE_OFF)


	camera_path._odaffe3b4 = DEPARTURE

	StateHub.camera_path_requested.emit(DEPARTURE)

	await wait_process_frames(2)

	assert_eq(guide._o5b11026f, DEPARTURE, "the sailing keeps the dog out")
	assert_true(guide.companion.visible)

	StateHub.camera_path_ended.emit(DEPARTURE)

	assert_eq(guide._o5b11026f, "", "the departure over")
	assert_false(guide.companion.visible, "the dog goes home")



func _o880ab1fe() -> void :
	make_guide()

	stages.apply(Fixture.progress(1))
	stages.apply(Fixture.progress(1, true))

	assert_eq(guide._o5b11026f, DEPARTURE, "seeing the player off")

	game.player.grid_position = Fakes._o20f40944 + Vector2i(StageGuide._ocdd3d0b2 * 2, 0)

	guide.refresh()

	assert_eq(guide._o5b11026f, "", "the player is gone")
	assert_false(guide.companion.visible, "and so is the dog")


func _o58d33707() -> void :
	make_guide()

	stages.definitions = Fixture._o3d256e84

	stages.apply(Fixture.progress(2))
	stages.apply(Fixture.progress(2, true))

	assert_true(game.player.walks.is_empty(), "no walk")
	assert_eq(guide._o5b11026f, "", "and no see-off before a path plays")



func _o390dcfd4() -> void :
	make_ferry()

	var player: ShipFakes.FakeWalker = ship_game.get("player") as ShipFakes.FakeWalker
	var ship: AmbientShip

	player.place(_o0809b20d)

	ship = controller._od49a539d._od49a539d[0].node as AmbientShip

	var climb: float = controller._od49a539d._od9f46132(controller._od49a539d._od49a539d[0])
	var deck: Vector2 = AmbientShips._oca8d7bb7(ship)
	var foot: Vector2 = player.position - _oeccabce6()

	assert_almost_eq(climb, foot.distance_to(deck) / MapParser.tile_size * AmbientShips._o1d39c66e, 0.001, "a walk at the player's pace")

	StateHub.camera_path_requested.emit(DEPARTURE)

	var passenger: NPC = controller._od49a539d._od49a539d[0].passenger as NPC
	var rig: PlayerAnimation = passenger.animation as PlayerAnimation

	assert_eq(passenger.position, foot, "the doll starts where the player stands")
	assert_false(player.visible, "and takes their place at once")
	assert_eq(passenger.modulate.a, 1.0, "with no fade")
	assert_eq(rig.orientation, Orientation.Points.Up, "walking up the gangway")

	await wait_seconds(climb * 0.5)

	assert_eq(ship.position, _oeccabce6(), "the ship waits at its berth")
	assert_eq(ship.hull.texture.resource_path.get_file(), "gullhaven_ferry_hull.png", "furled, gangway down")
	assert_between(passenger.position.y, deck.y, foot.y, "the doll part way up")

	await wait_seconds(climb * 0.5 + 0.15)

	assert_eq(passenger.position, deck, "the doll stands on deck")
	assert_eq(rig.orientation, Orientation.Points.Right, "looking back at the island")
	assert_lt(ship.position.x, _oeccabce6().x, "and only now the ship sails west")

	StateHub.camera_path_ended.emit(DEPARTURE)

	assert_true(player.visible, "the ferry done, the player shows again")


func _ob432bb14() -> void :
	make_ferry()

	var player: ShipFakes.FakeWalker = ship_game.get("player") as ShipFakes.FakeWalker
	var ship: Dictionary = controller._od49a539d._od49a539d[0]

	player.place(HOME)

	assert_eq(controller._od49a539d._od9f46132(ship), 0.0, "off to the side")

	player.place(BERTH + Vector2i(3, -1))

	assert_eq(controller._od49a539d._od9f46132(ship), 0.0, "aboard already")

	player.place(_o0809b20d + Vector2i(0, 2))

	assert_eq(controller._od49a539d._od9f46132(ship), 0.0, "too far down the pier")
