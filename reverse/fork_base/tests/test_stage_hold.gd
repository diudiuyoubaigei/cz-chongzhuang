extends GutTest











var stages: QuestStageData
var bar: Node
var hold: StageHold


var game: GameBase
var guide: StageGuide


var sent_before: int = 0






const Fixture = preload("res://tests/fixtures/tutorial_quest_fixture.gd")
const Fakes = preload("res://tests/fixtures/teaching_fakes.gd")


const _oa07efba3: String = "res://scenes/entities/mob.tscn"


const DASH_STAGE: int = 1
const _oe86d0fbf: int = 2






func _o7594f807() -> void :
	HintLadder.used_keys.clear()

	sent_before = Network.send_queue.size()

	stages = _od32b99a6()

	bar = Fakes.FakeHotbar.new()

	add_child_autofree(bar)

	bar.build()
	_oe588a87c(_oe86d0fbf)

	hold = StageHold.new()
	hold.initialize(stages, bar)


func _o8d502f94() -> void :
	hold.release()

	if is_instance_valid(guide):
		guide.free()

	if is_instance_valid(game):
		game.free()

	Network.send_queue.resize(sent_before)

	HintLadder.used_keys.clear()


func _o7184dc15() -> void :
	stages.apply(Fixture.progress(0))

	assert_false(hold._oc80e9e40(), "the stage before names no hold")

	stages.apply(Fixture.progress(DASH_STAGE))

	assert_true(hold._oc80e9e40(), "the Dash stage holds the player")
	assert_true(StageHold.is_holding(), "and movement hears it")

	_oe588a87c(-1)

	assert_false(hold._oc80e9e40(), "without Dash on the bar there is nothing to press, so no hold")


func _o53a48978() -> void :
	stages.apply(Fixture.progress(DASH_STAGE))

	NetEvents.ability_received.emit({"opcode": Opcodes.Ability.Cooldown, "key": "dash", "remaining_ms": 1000})

	assert_true(hold._oc80e9e40(), "after the first dash the player is still held for the next")

	stages.apply(Fixture.progress(2))

	assert_false(hold._oc80e9e40(), "the next stage holds nothing")



func _ofed46fdd() -> void :
	stages.apply(Fixture.progress(DASH_STAGE))

	NetEvents.ability_received.emit({"opcode": Opcodes.Ability.Cooldown, "key": "dash", "remaining_ms": 1000})

	stages.clear()

	assert_false(hold._oc80e9e40(), "between the drop and the new quest list, nothing holds")

	stages.apply({"opcode": Opcodes.Quest.Batch, "quests": [Fixture.block(DASH_STAGE)]})

	assert_true(hold._oc80e9e40(), "back on the Dash stage, held again as the server holds them")



func _oc33e49c2() -> void :
	var player: Mob = make_player()

	stages.apply(Fixture.progress(DASH_STAGE))

	player.movement_controller.set_movement_vector(Vector2.RIGHT)
	step(player, 3)

	player.movement_controller.stop()

	assert_false(player.movement_controller.holding_heading, "the stop on death drops the heading")
	assert_true(hold._oc80e9e40(), "and the stage still holds the player once up")


func _o1b21ee84() -> void :
	var player: Mob = make_player()
	var start: Vector2 = player.position
	var refused: Array[int] = [0]

	hold.walk_refused.connect( func() -> void : refused[0] += 1)
	stages.apply(Fixture.progress(DASH_STAGE))

	player.movement_controller.set_movement_vector(Vector2.RIGHT)
	step(player, 6)

	assert_eq(player.position, start, "the player stays where they stand")
	assert_false(player.movement_controller.is_moving(), "and is not walking")
	assert_eq(player.animation.orientation, Orientation.Points.Right, "but turns to the input")
	assert_eq(player.movement_controller._o1fd6c587, Vector2.RIGHT, "and reports the heading")
	assert_eq(refused[0], 1, "one press is one refused walk")

	player.movement_controller.set_movement_vector(Vector2.ZERO)
	step(player, 2)

	assert_eq(player.movement_controller._o1fd6c587, Vector2.ZERO, "letting go reports no heading")

	player.movement_controller.set_movement_vector(Vector2.UP)
	step(player, 1)

	assert_eq(refused[0], 2, "a new press is refused again")

	stages.apply(Fixture.progress(2))
	step(player, 6)

	assert_lt(player.position.y, start.y, "once the stage moves on the same input walks")


func _o0b030179() -> void :
	game = Fakes._ofd77f1e3(self)
	guide = StageGuide.new()

	add_child(guide)

	guide.initialize(game, stages)
	guide.ladder._o7d81f924 = Callable()

	(game.interface.hotbar.grid.get_child(_oe86d0fbf) as Fakes.FakeSlot).key = "dash"

	stages.apply(Fixture.progress(DASH_STAGE))

	assert_eq(guide._o460ce842("hotbar_1"), "hotbar_%d" % (_oe86d0fbf + 1), "the cap names Dash's own slot")
	assert_eq(guide._o460ce842("move"), "move", "other keys are themselves")

	guide.hold._o8ec0b02e()

	assert_eq(guide.ladder._o1cc93d28, HintLadder.Rung.DEMO, "a refused walk shows the dash again")

	guide.hold._o8ec0b02e()

	assert_eq(guide.ladder._o1cc93d28, HintLadder.Rung.PULSE, "and then pulses the slot")



func _oab04a413() -> void :
	var player: Mob = make_player()
	var start: Vector2 = player.position

	_o15fbdb8b("up")
	stages.apply(Fixture.progress(DASH_STAGE))

	assert_eq(hold._o3ff5c169(), Orientation.Points.Up, "the stage keeps the player facing north")

	player.set_orientation(Orientation.Points.Down)

	assert_eq(player.animation.orientation, Orientation.Points.Up, "a turn toward an NPC to the south leaves them facing north")

	player.movement_controller.set_movement_vector(Vector2.DOWN)
	step(player, 6)

	assert_eq(player.animation.orientation, Orientation.Points.Up, "walk input does not turn them")
	assert_eq(player.position, start, "nor move them")

	player.movement_controller.set_movement_vector(Vector2.ZERO)
	step(player, 1)
	stages.apply(Fixture.progress(2))

	player.set_orientation(Orientation.Points.Down)

	assert_eq(hold._o3ff5c169(), StageHold._o6e132403, "the next stage keeps no facing")
	assert_eq(player.animation.orientation, Orientation.Points.Down, "so the player turns again")



func _o4c85087c() -> void :
	game = Fakes._ofd77f1e3(self)
	guide = StageGuide.new()

	add_child(guide)

	guide.initialize(game, stages)
	guide.ladder._o7d81f924 = Callable()

	(game.interface.hotbar.grid.get_child(_oe86d0fbf) as Fakes.FakeSlot).key = "dash"

	stages.apply(Fixture.progress(DASH_STAGE))

	var key: String = "hotbar_%d" % (_oe86d0fbf + 1)

	guide.ladder.mark_used(key)
	guide._o398dbcd1()

	assert_eq(guide.ladder._o85a26e9e(), "", "the ladder has nothing left to hint")
	assert_eq(guide._o71e19bb1, key, "but the stage still shows Dash's own slot")
	assert_true(is_instance_valid(guide.key_caps) or is_instance_valid(guide.pulsed_control), "with its cap or its pulse")
	assert_true(guide.is_holding(), "and the dog's arrow stays up across the way")

	game.interface.covered = true
	guide._o398dbcd1()

	assert_eq(guide._o71e19bb1, "", "it waits behind what covers play, one thing at a time")

	game.interface.covered = false
	guide._o398dbcd1()

	assert_eq(guide._o71e19bb1, key, "and comes back after")

	stages.apply(Fixture.progress(2))
	guide._o398dbcd1()

	assert_eq(guide._o71e19bb1, "", "the next stage shows it no more")
	assert_false(is_instance_valid(guide.key_caps), "and takes its cap down")


func _od32b99a6() -> QuestStageData:
	var made: QuestStageData = Fixture._od32b99a6()
	var definitions: Dictionary = Fixture._o3d256e84.duplicate(true)

	definitions[Fixture.QUEST_KEY].stages[DASH_STAGE][StageHold._o4e3a7714] = "dash"

	made.definitions = definitions

	return made




func _o15fbdb8b(facing: String) -> void :
	stages.definitions[Fixture.QUEST_KEY].stages[DASH_STAGE][StageHold._o9eb95cc7] = facing




func _oe588a87c(slot: int) -> void :
	var grid: Node = bar.get("grid") as Node

	for index in grid.get_child_count():
		(grid.get_child(index) as Fakes.FakeSlot).key = "dash" if index == slot else ""


func make_player() -> Mob:
	var mob: Mob = (load(_oa07efba3) as PackedScene).instantiate() as Mob

	add_child_autofree(mob)

	mob._o97410544({"instance": "1-held", "key": "tutorialboar", "x": 10.5, "y": 12.5, "movement_speed": 64})
	mob.spawn()
	mob._o6271739c(Modules.MovementMode.Hybrid, null, true)
	mob.set_orientation(Orientation.Points.Down)

	return mob





func step(player: Mob, frames: int) -> void :
	for frame in frames:
		player.movement_controller.process(1.0 / 60.0)
