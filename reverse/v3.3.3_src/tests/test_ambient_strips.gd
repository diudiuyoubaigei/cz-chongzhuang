extends GutTest










var game: GameBase
var stages: QuestStageData
var state: PlayerState
var controller: AmbientController






const Fakes = preload("res://tests/fixtures/ambient_fakes.gd")


const HOME: Vector2i = Vector2i(400, 400)
const PROP: Vector2i = Vector2i(402, 400)






func _o8d502f94() -> void :
	if is_instance_valid(game):
		game.free()






func build(strips: Array, stage: int = -1, account: int = Modules.AccountType.Normal) -> void :
	var emitters: Array = []

	for index in strips.size():
		emitters.append((strips[index] as Dictionary).merged({"kind": "strip", "x": PROP.x, "y": PROP.y}))

	game = Fakes._ofd77f1e3(self, HOME)
	stages = Fakes._od32b99a6(stage)
	state = PlayerState.new()
	state.account_type = account
	controller = AmbientController._ofaaa954f(game, AmbientData.from_dictionary({"emitters": emitters}), stages, state)
	controller._of78400c8 = Fakes._o0cb082c0(HOME)
	controller.set_process(false)

	game.add_child(controller)

	controller.step(AmbientController._o1b2defa3)




func _o3429224a(index: int) -> PropStrip:
	var node: Variant = controller.strips.strips[index].node

	return node as PropStrip if is_instance_valid(node) else null




func _oaa2d8194(tile: Vector2i) -> int:
	return (game.get("map") as Fakes.FakeMap).get_layer(1).get_cell_source_id(tile)


func _oeed6e411() -> void :
	var gate: Dictionary = {"sprite": "decorations/miscellaneous_pen_gate_side_swing", "frames": 4, "trigger": "stage:yard_melee", "quest": "tutorial", "hold": true, "cover_w": 2, "cover_h": 4}

	build([gate], 1)

	assert_null(_o3429224a(0), "nothing before the stage")

	var layer: TileMapLayer = (game.get("map") as Fakes.FakeMap).get_layer(1)



	layer.set_cell(PROP + Vector2i(1, -3), 0, AmbientStrips._o18a1028f.position)
	layer.set_cell(PROP + Vector2i(1, -2), 1, Vector2i(0, 0))
	layer.set_cell(PROP + Vector2i(0, -1), 0, Vector2i(0, 0))

	Fakes._o5ee0127f(stages, 2)

	var node: PropStrip = _o3429224a(0)

	assert_not_null(node, "the gate swings on its stage")
	assert_eq(node.frame, 0, "from its first frame")
	assert_eq(node.position, AmbientStrips.get_anchor({"tile": PROP}), "at the prop")
	assert_eq(node.get_rect(), Rect2(0, -64, 32, 64), "a 2x4 tile frame standing up from the bottom-left")
	assert_eq(_oaa2d8194(PROP + Vector2i(1, -3)), -1, "the closed gate is off the map")
	assert_eq(_oaa2d8194(PROP + Vector2i(1, -2)), 1, "the path under it stays")
	assert_eq(_oaa2d8194(PROP + Vector2i(0, -1)), 0, "and so does a tile of the same sheet outside the props block")

	node.advance(1.0)

	assert_true(node.finished, "done")
	assert_eq(node.frame, 3, "held open")
	assert_true(is_instance_valid(node) and not node.is_queued_for_deletion(), "and stays")

	game.free()
	build([gate], 4)

	assert_not_null(_o3429224a(0), "a later login draws it")
	assert_eq(_o3429224a(0).frame, 3, "already open")



func _o86ad14bc() -> void :
	var gate: Dictionary = {"sprite": "decorations/miscellaneous_pen_gate_side_swing", "frames": 4, "trigger": "stage:yard_melee", "quest": "tutorial", "cover_w": 2, "cover_h": 4}
	build([gate], 1)

	var layer: TileMapLayer = (game.get("map") as Fakes.FakeMap).get_layer(1)
	var closed: Vector2i = PROP + Vector2i(1, -3)
	var leaf: Vector2i = PROP + Vector2i(0, -3)
	var open: Vector2i = AmbientStrips._o18a1028f.position + Vector2i(1, 0)

	layer.set_cell(closed, 0, AmbientStrips._o18a1028f.position)

	Fakes._o5ee0127f(stages, 2)

	assert_eq(_oaa2d8194(closed), -1, "the closed gate is off the map")


	layer.set_cell(leaf, 0, open)
	layer.set_cell(closed, 0, open)

	controller.step(0.0)

	assert_eq(_oaa2d8194(leaf), -1, "the open leaf drawn meanwhile is taken off too")
	assert_eq(_oaa2d8194(closed), -1, "and the gate cell the map drew again")

	_o3429224a(0).advance(1.0)

	assert_eq(layer.get_cell_atlas_coords(leaf), open, "the open gate is given back when the strip ends")
	assert_eq(layer.get_cell_atlas_coords(closed), open, "over the closed one it replaced")


func _o2afe4bf4() -> void :
	build([{"sprite": "decorations/miscellaneous_training_dummy_wobble", "frames": 6, "ms": 120, "trigger": "demo:apprentice:hit", "cover_w": 2, "cover_h": 2}])

	var layer: TileMapLayer = (game.get("map") as Fakes.FakeMap).get_layer(1)

	layer.set_cell(PROP + Vector2i(1, -1), 0, AmbientStrips._o18a1028f.position + Vector2i(1, 0))

	controller.demo_struck.emit("tutorialbrask")

	assert_null(_o3429224a(0), "not for another NPC")

	controller.demo_struck.emit("tutorialapprentice")

	var node: PropStrip = _o3429224a(0)

	assert_not_null(node, "the apprentice hit it")
	assert_eq(_oaa2d8194(PROP + Vector2i(1, -1)), -1, "the still dummy is off the map")

	node.advance(1.0)

	assert_eq(_oaa2d8194(PROP + Vector2i(1, -1)), 0, "and back once the wobble ends")
	assert_true(node.is_queued_for_deletion(), "the strip goes")

	controller.demo_struck.emit("tutorialapprentice")

	assert_not_null(_o3429224a(0), "the next hit wobbles it again")


func _o6e6ddf12() -> void :
	build([{"sprite": "decorations/miscellaneous_ferry_bell_ring", "frames": 4, "trigger": "camera:gullhaven_departure"}])

	StateHub.camera_path_requested.emit("gullhaven_arrival")

	assert_null(_o3429224a(0), "not on another path")

	StateHub.camera_path_requested.emit("gullhaven_departure")

	assert_not_null(_o3429224a(0), "played on its path")


func _o419835af() -> void :
	build([{"sprite": "decorations/miscellaneous_ferry_bell_ring", "frames": 4, "trigger": "talk:wynne", "repeat": 2}])

	var wynne: Node2D = (game as Fakes.FakeGame)._o65875b3c("npc-1", HOME + Vector2i(1, 0))

	wynne.set("key", "tutorialwynne")

	NetEvents.npc_received.emit({"instance": "npc-1", "text": ""})

	assert_null(_o3429224a(0), "a closing packet rings nothing")

	NetEvents.npc_received.emit({"instance": "npc-1", "text": "All aboard."})

	var node: PropStrip = _o3429224a(0)

	assert_not_null(node, "the talk rings it")

	node.advance(0.65)

	assert_false(node.finished, "once round, still ringing")

	node.advance(0.65)

	assert_true(node.finished, "twice round, done")



func _o49aca7b4() -> void :
	var lit: Dictionary = {"sprite": "decorations/miscellaneous_wayshrine_standard_ironman_lit", "frames": 4, "ms": 250, "trigger": "account:ironman", "loop": true, "cover_w": 1, "cover_h": 2}
	var flare: Dictionary = {"sprite": "effects/standardflare", "frames": 10, "trigger": "account:ironman", "dx": -16, "dy": -10}
	var other: Dictionary = {"sprite": "decorations/miscellaneous_wayshrine_standard_hardcore_ironman_lit", "frames": 4, "trigger": "account:hardcore_ironman", "loop": true}

	build([lit, flare, other])

	assert_null(_o3429224a(0), "dark before the choice")

	state.account_type = Modules.AccountType.Ironman
	state.emit_changed()

	assert_not_null(_o3429224a(0), "lit on the choice")
	assert_not_null(_o3429224a(1), "with its flare")
	assert_eq(_o3429224a(1).position, AmbientStrips.get_anchor({"tile": PROP}) + Vector2(-16, -10), "the flare stands over the bowl")
	assert_null(_o3429224a(2), "the other standard stays dark")

	var flare_node: PropStrip = _o3429224a(1)

	_o3429224a(0).advance(5.0)
	flare_node.advance(1.6)

	assert_false(_o3429224a(0).finished, "the flame keeps burning")
	assert_true(flare_node.is_queued_for_deletion(), "the flare plays once")

	game.free()
	build([lit, flare, other], -1, Modules.AccountType.Ironman)

	assert_not_null(_o3429224a(0), "a later login shows it lit")
	assert_null(_o3429224a(1), "without the flare")


func _o4610b693() -> void :
	assert_eq(AmbientStrips._ob6a5cf7e(Modules.AccountType.HardcoreUltimatePacifistIronman), "hardcore_ultimate_pacifist_ironman")
	assert_eq(AmbientStrips._ob6a5cf7e(Modules.AccountType.Ironman), "ironman")
	assert_eq(AmbientStrips._ob6a5cf7e(99), "")


func _oa06fb10f() -> void :
	build([{"sprite": "decorations/miscellaneous_pen_gate_side_swing", "frames": 4, "trigger": "stage:boar", "quest": "tutorial", "hold": true}], 5)

	assert_not_null(_o3429224a(0), "drawn near")

	controller._of78400c8 = Fakes._o0cb082c0(HOME + Vector2i(90, 0))
	controller.step(AmbientController._o1b2defa3)

	assert_null(_o3429224a(0), "let go far away")

	controller._of78400c8 = Fakes._o0cb082c0(HOME)
	controller.step(AmbientController._o1b2defa3)

	assert_not_null(_o3429224a(0), "drawn again on return")
