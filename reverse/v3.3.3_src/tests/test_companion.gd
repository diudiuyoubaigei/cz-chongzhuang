extends GutTest











var dog: Companion
var player_tile: Vector2i = Vector2i.ZERO


var game: GameBase
var stages: QuestStageData
var guide: StageGuide


var saved_inventory: Array[Dictionary] = []
var _oefa7c286: Array[Dictionary] = []


var _oe15b6333: bool = false






const Fixture = preload("res://tests/fixtures/tutorial_quest_fixture.gd")
const Fakes = preload("res://tests/fixtures/teaching_fakes.gd")


const _o6bcac873: PackedScene = preload("res://resources/teaching/companion.tscn")


const _o7d1bf206: Vector2i = Vector2i(100, 100)
const LEAD: Vector2i = Vector2i(105, 100)


const FRAME: float = 1.0 / 60.0


const RACK: String = "tutorialrack_sword"
const YARD_LEAD: Vector2i = Vector2i(1586, 110)
const _o84d4e7f3: Dictionary = {
	"id": "yard_melee", 
	"objectives": [{"task": Enums.QuestStageTask.Kill, "keys": ["tutorialrat"]}], 
	"inputs": ["interact", "attack"], 
	"bubbles": [{"target": RACK, "icons": ["item:coppersword", "item:woodenshield"]}], 
	"lead": {"x": YARD_LEAD.x, "y": YARD_LEAD.y, "path": [[1583, 110]]}
}






func _o7594f807() -> void :
	player_tile = _o7d1bf206

	dog = _o6bcac873.instantiate() as Companion

	add_child_autofree(dog)

	dog._o6392efbc = func() -> Vector2i: return player_tile
	dog.set_process(false)


func _o8d502f94() -> void :
	if _oe15b6333:
		StateHub.inventory.slots.assign(saved_inventory)
		StateHub.equipment.slots.assign(_oefa7c286)

		saved_inventory.clear()
		_oefa7c286.clear()
		_oe15b6333 = false

	if is_instance_valid(guide):
		guide.free()

	if is_instance_valid(game):
		game.free()




func run(seconds: float) -> void :
	var steps: int = int(seconds / 0.05)

	for index in steps:
		dog.step(0.05)



func _ob6c84b2e() -> void :
	var path: Array[Vector2i] = [Vector2i(104, 100), Vector2i(108, 104)]
	var lead: Vector2i = Vector2i(112, 104)

	dog._o3012154d(lead, [], path)
	dog.set_shown(true)

	assert_eq(dog.waypoints.back(), lead, "the route ends at the lead")
	assert_eq(dog.waypoint_index, 0, "from the first waypoint, the one beside the player")

	run(2.0)

	assert_true(dog.waypoint_index >= 1, "past the first waypoint")
	assert_eq(dog.state, Companion.State.HOLD, "the player stayed behind, so it stopped to wait")
	assert_true(Utils._oc8e552cf(dog.tile, _o7d1bf206) > Companion._of50a4a99 - 1, "a leash ahead")

	var held: Vector2i = dog.tile

	run(1.0)

	assert_eq(dog.tile, held, "it holds while the player stands still")


	player_tile = lead - Vector2i(2, 0)

	run(4.0)

	assert_eq(dog.tile, lead, "the player caught up, so it trotted on to the lead")
	assert_eq(dog.state, Companion.State.WAIT, "and waits there")



func _o4d48da44() -> void :
	var path: Array[Vector2i] = [Vector2i(110, 100), Vector2i(120, 100)]

	dog._o3012154d(Vector2i(130, 100), [], path)
	dog.set_shown(true)

	assert_eq(dog._of55b7b12(), Companion._o571489cf, "with the player close it trots faster than they walk")

	player_tile = Vector2i(108, 100)

	dog.step(0.05)

	assert_eq(dog.state, Companion.State.LEAD, "a player gone on ahead is not waited for")
	assert_eq(dog._o044f2f8f(Vector2i(112, 100)), 1, "and a fresh lead picks up from the waypoint past them")


func _o0e05dc0c() -> void :
	watch_signals(dog)

	dog._o3012154d(LEAD, [])
	dog.set_shown(true)

	assert_eq(dog.state, Companion.State.LEAD, "shown, it leads")

	run(2.0)

	assert_eq(dog.tile, LEAD, "it reached the spot")
	assert_eq(dog.state, Companion.State.WAIT, "and waits")
	assert_eq(dog.facing, Orientation.Points.Left, "facing the player, who is to its left")
	assert_signal_emit_count(dog, "barked_at_player", 1, "it barked on arriving")


func _ob8d05dea() -> void :
	watch_signals(dog)

	dog._o3012154d(LEAD, [])
	dog.set_shown(true)

	run(2.0 + Companion._o3f79c2c9 * 3.0)

	assert_lte(Utils._oc8e552cf(dog.tile, LEAD), Companion._o61415e19, "it stays within a tile or two of the spot")
	assert_signal_emit_count(dog, "barked_at_player", 1, "one bark for the stage, however often it comes back")


	player_tile = LEAD

	dog._o5161970a()
	dog._o3012154d(LEAD + Vector2i(3, 0), [])

	run(3.0)

	assert_signal_emit_count(dog, "barked_at_player", 2, "a new stage allows one more")


func _ofdf340d8() -> void :
	dog._o3012154d(LEAD, [])
	dog.set_shown(true)

	run(2.0)

	player_tile = LEAD - Vector2i(Companion._o6dade2d9 + 5, 0)

	dog.step(0.05)

	assert_eq(dog.state, Companion.State.RETURN, "the player is far, so it runs back")

	var steps: int = 0

	while dog.state == Companion.State.RETURN and steps < 200:
		dog.step(0.05)
		steps += 1

	assert_eq(dog.state, Companion.State.WAIT, "it keeps by the player")
	assert_lte(Utils._oc8e552cf(dog.tile, player_tile), Companion._o4a1cc066, "once it has reached them")

	run(Companion._of41343e7 + 0.1)

	assert_eq(dog.state, Companion.State.LEAD, "and leads again once they have stood still")



func _oe46bd794() -> void :
	dog._o3012154d(LEAD, [])
	dog.set_shown(true)

	run(1.0)

	player_tile = _o7d1bf206 + Vector2i(Companion._ob35ba3cf + 20, 30)

	dog.step(0.05)

	assert_ne(dog.state, Companion.State.RETURN, "it does not run after them")
	assert_lte(Utils._oc8e552cf(dog.tile, player_tile), 1, "it stands beside them")


func _o1e331789() -> void :
	dog._o3012154d(LEAD, [LEAD])
	dog.set_shown(true)

	run(2.0)

	assert_ne(dog.tile, LEAD, "not on the target")
	assert_eq(Utils._oc8e552cf(dog.tile, LEAD), 1, "but right beside it")


func _od361f6d0() -> void :
	dog._o3012154d(LEAD, [])
	dog.set_shown(true)
	dog.set_shown(false)

	assert_eq(dog.state, Companion.State.HIDDEN, "hidden")
	assert_false(dog.visible, "and not drawn")


func _o86906e1f() -> void :
	watch_signals(dog)

	dog._oc01a8537(LEAD)

	assert_true(dog.visible, "hidden, it comes out")
	assert_eq(dog.state, Companion.State.SEE_OFF, "to see the player off")

	player_tile = _o7d1bf206 + Vector2i(Companion._o6dade2d9 * 3, 0)

	run(2.0)

	assert_eq(dog.tile, LEAD, "it ran to its tile, ignoring the player")
	assert_eq(dog.state, Companion.State.SEE_OFF, "and stays there")

	var barks: int = get_signal_emit_count(dog, "barked_at_player")

	run(Companion._od56af274 * 2.0 + 0.1)

	assert_gt(barks, 0, "it barked on arriving")

	assert_between(get_signal_emit_count(dog, "barked_at_player") - barks, 2, 3, "and keeps barking")

	dog.set_shown(true)

	assert_eq(dog.state, Companion.State.SEE_OFF, "the stages do not call it back")

	dog.set_shown(false)

	assert_false(dog.visible, "until it is hidden")



func _o87bbfe60() -> void :
	game = Fakes._ofd77f1e3(self)
	stages = Fixture._od32b99a6()
	guide = StageGuide.new()

	add_child(guide)

	guide.initialize(game, stages)

	var camera_path: CameraPathPlayer = CameraPathPlayer.new()

	game.add_child(camera_path)
	game.camera_path = camera_path


	camera_path.set_process(false)
	camera_path.set_process_input(false)
	camera_path._odaffe3b4 = Fixture.SEE_OFF_PATH

	StateHub.camera_path_requested.emit("another_path")

	assert_eq(guide._o5b11026f, "", "another path is not the departure")

	StateHub.camera_path_requested.emit(Fixture.SEE_OFF_PATH)

	assert_true(guide.companion.visible, "the departure brings the dog out")
	assert_eq(guide.companion.state, Companion.State.SEE_OFF, "to see the player off")
	assert_eq(guide.companion.route.back() if not guide.companion.route.is_empty() else guide.companion.tile, Fixture.SEE_OFF_TILE, "from the pier end")

	await wait_process_frames(2)

	stages.apply(Fixture.progress(2, true))

	assert_true(guide.companion.visible, "the tutorial ending does not hide it while the path plays")

	StateHub.camera_path_ended.emit(Fixture.SEE_OFF_PATH)

	assert_eq(guide._o5b11026f, "", "the path ended")
	assert_false(guide.companion.visible, "so it is gone")

	camera_path._odaffe3b4 = ""

	StateHub.camera_path_requested.emit(Fixture.SEE_OFF_PATH)

	await wait_process_frames(1)

	assert_eq(guide._o5b11026f, "", "a path that did not play sends it home at once")
	assert_false(guide.companion.visible, "hidden")



func _o58eb75ac() -> void :
	game = Fakes._ofd77f1e3(self)
	stages = Fixture._od32b99a6()
	guide = StageGuide.new()

	add_child(guide)

	guide.initialize(game, stages)

	assert_false(guide.companion.visible, "no tutorial stage, no dog")

	stages.apply(Fixture.progress(1))

	assert_true(guide.companion.visible, "on a tutorial stage near the player it is out")
	assert_eq(guide.companion._oaed8b6d5, Vector2i(1590, 97), "leading to the stage lead")

	stages.apply(Fixture.progress(2))

	assert_eq(guide.companion._oaed8b6d5, Vector2i(1618, 58), "the next stage moves it on")
	assert_true(guide.companion.avoid_tiles.has(Vector2i(1620, 58)), "and the fire bubble tile is kept clear")

	stages.apply(Fixture.progress(2, true))

	assert_false(guide.companion.visible, "the tutorial is finished, so it is gone")



func _oda90b662() -> void :
	make_guide()

	stages.apply(Fixture.progress(3))
	guide._o147ec2a0()

	assert_eq(guide.companion.waypoints.size(), Fixture.FOLLOW_PATH.size() + 1, "the route and the lead")
	assert_eq(guide.companion.waypoints.back(), Fixture.FOLLOW_LEAD, "ending at the lead")
	assert_eq(game.pointers.guide_targets, [guide.companion] as Array[Node2D], "the arrow stands over the dog")
	assert_false(game.pointers.quest_shown, "the stage pointers wait for it to arrive")
	assert_false(game.pointers.edge_arrows, "and nothing stands on the screen edge")

	game.player.grid_position = Fixture.FOLLOW_LEAD
	guide._o147ec2a0()

	assert_true(game.pointers.guide_targets.is_empty(), "arrived, the arrow over the dog goes")
	assert_true(game.pointers.quest_shown, "and the stage pointers show")

	game.player.grid_position = Fakes._o20f40944

	stages.apply(Fixture.progress(2))
	guide._o147ec2a0()

	assert_true(guide.companion.waypoints.is_empty(), "a stage with a spot only has no route")
	assert_true(game.pointers.guide_targets.is_empty(), "and no arrow over the dog")


func _o2370774c() -> void :
	make_guide()

	stages.apply(Fixture.progress(3))

	var button: Button = Button.new()

	add_child_autofree(button)

	ControlFlash.apply(button)
	guide._o147ec2a0()

	assert_true(game.pointers.guide_targets.is_empty(), "no arrow over the dog while the control has one")
	assert_false(game.pointers.quest_shown, "nor the stage pointers")
	assert_true(guide.companion.paused, "and the dog waits")

	ControlFlash.stop(button)


	await wait_process_frames(1)

	guide._o147ec2a0()

	assert_eq(game.pointers.guide_targets, [guide.companion] as Array[Node2D], "the control done, the dog leads again")
	assert_false(guide.companion.paused, "and walks on")



func _oe12b02ae() -> void :
	saved_inventory = StateHub.inventory.slots.duplicate()
	_oefa7c286 = StateHub.equipment.slots.duplicate()
	_oe15b6333 = true

	StateHub.inventory.slots.assign([{"index": 0, "key": ""}])
	StateHub.equipment.slots.assign([{"type": 0, "key": ""}])

	make_guide()

	var definitions: Dictionary = Fixture._o3d256e84.duplicate(true)

	(definitions.tutorial.stages as Array).append(_o84d4e7f3)

	stages.definitions = definitions

	var rack: NPC = add_npc(RACK)

	stages.apply(Fixture.progress(4))
	guide._o147ec2a0()

	assert_eq(game.pointers.guide_targets, [rack] as Array[Node2D], "first an arrow over the rack")
	assert_false(game.pointers.quest_shown, "and none on the pen")
	assert_true(guide.companion.paused, "while the dog waits")
	var used: Dictionary = HintLadder.used_keys.duplicate()


	if guide.ladder._o85a26e9e() == StageGuide._o7e2b7186:
		guide.ladder.mark_used(StageGuide._o7e2b7186)

	assert_true(guide._of44c7c4c(), "the fight is not hinted until the player is armed")

	HintLadder.used_keys = used

	StateHub.inventory.slots.assign([{"index": 0, "key": "coppersword"}])
	guide._o147ec2a0()

	assert_true(game.pointers.guide_targets.is_empty(), "taken, the world arrows give way to the equip lesson")
	assert_false(game.pointers.quest_shown, "the pen still waiting")

	StateHub.inventory.slots.assign([{"index": 0, "key": ""}])
	StateHub.equipment.slots.assign([{"type": 0, "key": "coppersword"}])
	guide._o147ec2a0()

	assert_eq(game.pointers.guide_targets, [guide.companion] as Array[Node2D], "worn, the dog leads to the pen")
	assert_false(guide.companion.paused, "and walks")



func _oab847bda() -> void :
	var path: Array[Vector2i] = [Vector2i(100, 106), Vector2i(108, 106), Vector2i(108, 98)]
	var lead: Vector2i = Vector2i(114, 98)
	var tiles: Array[Vector2i] = [_o7d1bf206]

	dog._o3012154d(lead, [], path)
	dog.set_shown(true)


	for waypoint in path + [lead]:
		tiles.append_array(dog._o5db59bff(tiles.back(), waypoint))

	var last: Vector2 = dog.position
	var last_along: float = 0.0
	var reach: float = MapParser.tile_size * maxf(Companion._o571489cf, Companion._od0541bcb) * FRAME * sqrt(2.0) + 0.01
	var frames: int = 0

	while dog.state != Companion.State.WAIT and frames < 3000:
		frames += 1


		if frames % 120 < 80:
			player_tile = tiles[clampi(tiles.find(dog.tile) - 2, 0, tiles.size() - 1)]


		if frames % 37 == 0:
			dog.lead_on()

		dog.step(FRAME)

		var along: float = get_progress(tiles, dog.position)

		assert_lte(last.distance_to(dog.position), reach, "no jump at frame %d" % frames)
		assert_gte(along, last_along - 0.01, "no step back along the route at frame %d" % frames)

		last = dog.position
		last_along = along

	assert_eq(dog.state, Companion.State.WAIT, "it reached the lead")
	assert_eq(dog.tile, lead, "at the lead")





func get_progress(tiles: Array[Vector2i], point: Vector2) -> float:
	var best: float = 0.0
	var best_distance: float = INF

	for index in tiles.size() - 1:
		var from: Vector2 = Vector2(MapParser._o66ae2dbe(tiles[index]))
		var to: Vector2 = Vector2(MapParser._o66ae2dbe(tiles[index + 1]))
		var closest: Vector2 = Geometry2D.get_closest_point_to_segment(point, from, to)
		var distance: float = closest.distance_to(point)

		if distance < best_distance:
			best_distance = distance
			best = index + from.distance_to(closest) / from.distance_to(to)

	return best


func make_guide() -> void :
	game = Fakes._ofd77f1e3(self)
	stages = Fixture._od32b99a6()
	guide = StageGuide.new()

	add_child(guide)

	guide.initialize(game, stages)




func add_npc(npc_key: String) -> NPC:
	var npc: NPC = (load("res://scenes/entities/npc.tscn") as PackedScene).instantiate() as NPC

	game.entities.add_child(npc)

	npc.key = npc_key
	npc.instance = npc_key + "-1"

	game.entities.entities[npc.instance] = npc

	return npc
