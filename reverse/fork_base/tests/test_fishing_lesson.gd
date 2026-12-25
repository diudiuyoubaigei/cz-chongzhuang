extends GutTest












var game: GameBase
var guide: StageGuide
var runner: LessonRunner
var triggers: LessonTriggers


var cast: FishingCast


var saved_definitions: Dictionary = {}
var _o261c36f1: Dictionary = {}
var _o765f7250: Dictionary = {}
var _o9c89f840: FishingState
var saved_device: InputDeviceManager.Device = InputDeviceManager.Device.KEYBOARD_MOUSE
var saved_touch: bool = false


var sent_before: int = 0






const Fakes = preload("res://tests/fixtures/teaching_fakes.gd")
const LessonFakes = preload("res://tests/fixtures/lesson_fakes.gd")


const QUEST: String = "tutorial"
const _oa5d57710: String = "pier_cast"
const _o785febbf: Vector2i = Vector2i(1610, 32)
const _o40b6779a: String = "fish_cast"



const _oe3f68374: Vector2i = Vector2i(1612, 27)


const RAISE: int = 0
const AIM: int = 1
const WAIT: int = 2
const STRIKE: int = 3
const _o85a4368c: int = 4
const REEL: int = 5







func _o7594f807() -> void :
	saved_definitions = StateHub.quest_stages.definitions
	_o261c36f1 = StateHub.quest_stages.stages.duplicate()
	_o765f7250 = StateHub.quest_stages.finished.duplicate()
	_o9c89f840 = StateHub.fishing
	saved_device = InputDeviceManager.device
	saved_touch = Platform._o8fc0f70e
	sent_before = LessonFakes._o051f6591()

	InputDeviceManager.device = InputDeviceManager.Device.KEYBOARD_MOUSE
	Platform._o8fc0f70e = false

	LessonBook.lessons = {}
	LessonBook.loaded = false

	StateHub.fishing = FishingState.new()

	StateHub.lessons.clear()
	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": []})

	StateHub.quest_stages.definitions = {QUEST: (Utils.quest_definitions[QUEST] as Dictionary).duplicate(true)}
	StateHub.quest_stages.stages = {}
	StateHub.quest_stages.finished = {}

	game = Fakes._ofd77f1e3(self)
	game.interface.size = Vector2(800, 450)
	game.player.grid_position = _o785febbf

	runner = game.interface.lesson_runner

	guide = StageGuide.new()

	add_child(guide)

	guide.initialize(game, StateHub.quest_stages)
	guide.set_process(false)

	triggers = LessonTriggers.new()

	game.add_child(triggers)

	triggers.initialize(game, runner)
	triggers.set_process(false)

	cast = FishingCast.new()
	cast._o41e7d4d3()

	for target in ["fishing", FishingCast._o62150345, FishingCast._o5e49d63c, FishingCast._o91a6e50a]:
		add_target(target)


func _o8d502f94() -> void :
	guide.free()
	game.free()
	cast.free()

	StateHub.quest_stages.definitions = saved_definitions
	StateHub.quest_stages.stages = _o261c36f1
	StateHub.quest_stages.finished = _o765f7250
	StateHub.fishing = _o9c89f840

	InputDeviceManager.device = saved_device
	Platform._o8fc0f70e = saved_touch

	Network.send_queue.resize(sent_before)

	LessonTargets.clear()
	LessonFakes._o8cf4fe4a()




func add_target(target: String) -> void :

	if target == "fishing":
		var button: Button = Button.new()

		button.position = Vector2(700, 380)
		button.size = Vector2(40, 40)

		game.interface.add_child(button)

		LessonTargets.register(target, button)

		return

	var node: Node2D = Node2D.new()

	game.entities.add_child(node)

	node.global_position = game.get_viewport().get_canvas_transform().affine_inverse() * Vector2(400, 225)

	LessonTargets.register(target, node)




func enter(stage_id: String) -> void :
	StateHub.quest_stages.apply({
		"opcode": Opcodes.Quest.Progress, 
		"quest": {"key": QUEST, "finished": false, "stage": get_stage(stage_id), "progress": [0], "npc_keys": [], "npc_positions": []}
	})





func _o2035fd2f(stage_id: String) -> void :
	var seen: Array = StateHub.lessons.seen.keys()

	StateHub.lessons.clear()
	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": seen})

	StateHub.quest_stages.stages = {}
	StateHub.quest_stages.apply({
		"opcode": Opcodes.Quest.Batch, 
		"quests": [{"key": QUEST, "finished": false, "stage": get_stage(stage_id), "progress": [0], "npc_keys": [], "npc_positions": []}]
	})




func get_stage(stage_id: String) -> int:
	return StateHub.quest_stages._o49fd3a90(QUEST, stage_id)


func settle() -> void :
	guide.refresh_lead_lessons()
	runner._process(0.1)
	guide._o147ec2a0()
	runner._process(0.1)






func _o1f584e5e(phase: int, run: bool = false, tension: int = 0) -> void :
	StateHub.fishing.phase = phase
	StateHub.fishing.run = run
	StateHub.fishing.tension = tension

	settle()


func reach_the_edge() -> void :
	enter(_oa5d57710)
	settle()

	game.player.grid_position = _oe3f68374

	settle()




func _o92809c9b() -> void :
	enter(_oa5d57710)

	assert_eq(StateHub.quest_stages._o38f2ae19(QUEST), _oe3f68374, "the dog leads to the pier's edge")
	assert_false(StateHub.quest_stages._odf0cab51(QUEST).is_empty(), "along the pier, not straight over the water")
	assert_true(StateHub.quest_stages._o6b9b2f68(QUEST, StageGuide._ob587671e, false), "the lesson waits for the edge")


func _off21a50e() -> void :
	enter(_oa5d57710)
	settle()

	assert_false(runner._o6bcd1128(_o40b6779a), "nothing to cast from the stem")
	assert_true(guide.lead_lessons.has(QUEST), "held for the edge")

	game.player.grid_position = _oe3f68374 + Vector2i(0, 2)
	settle()

	assert_false(runner._o6bcd1128(_o40b6779a), "two tiles short, still walking")

	game.player.grid_position = _oe3f68374
	settle()

	assert_eq(runner.lesson_id, _o40b6779a, "at the edge, the lesson")
	assert_eq(runner.step_index, RAISE, "from raising the rod")
	assert_true(runner._o829f6f9e(), "on screen")
	assert_false(guide.lead_lessons.has(QUEST), "and no longer held")


func _oa51e0917() -> void :
	reach_the_edge()

	_o2035fd2f(_oa5d57710)
	settle()

	assert_eq(runner.lesson_id, _o40b6779a, "standing at the edge, it plays at once")

	game.player.grid_position = _o785febbf

	_o2035fd2f(_oa5d57710)
	settle()

	assert_false(runner._o6bcd1128(_o40b6779a), "back on the stem, it waits for the edge again")


func _o57b21741() -> void :
	enter(_oa5d57710)
	settle()

	enter("pier_cook")
	game.player.grid_position = _oe3f68374
	settle()

	assert_false(guide.lead_lessons.has(QUEST), "nothing held for a stage passed")
	assert_false(runner._o6bcd1128(_o40b6779a), "and nothing plays")





func _o67e53260() -> void :
	reach_the_edge()


	cast.aiming = true
	cast._ocdd3419d = StateHub.fishing.catch_serial
	settle()

	assert_eq(runner.step_index, AIM, "the rod up: pick the water")

	cast.aiming = false
	cast._o1da4c2b2 = Time.get_ticks_msec()
	settle()

	assert_eq(runner.step_index, WAIT, "let go: the float, while its report is on the way")

	_o1f584e5e(FishingState._oa942541d)

	assert_eq(runner.step_index, WAIT, "the line out: wait")

	_o1f584e5e(FishingState._o0e1135df)

	assert_eq(runner.step_index, STRIKE, "the bite: strike")

	_o1f584e5e(FishingState._o308855c8, false, 20)

	assert_eq(runner.step_index, REEL, "hooked: hold to reel")

	StateHub.fishing.catch_serial += 1

	_o1f584e5e(FishingState._o3494c5e0)

	assert_eq(runner.lesson_id, "", "landed: done")
	assert_true(StateHub.lessons._obc2be6f8(_o40b6779a), "and counted")


func _o5a964a87() -> void :
	reach_the_edge()

	cast.aiming = true
	settle()
	cast.aiming = false
	settle()

	assert_eq(runner.step_index, RAISE, "the rod put down: raise it again")

	_o1f584e5e(FishingState._o0e1135df)

	assert_eq(runner.step_index, STRIKE, "a bite")

	_o1f584e5e(FishingState._o3494c5e0)

	assert_eq(runner.lesson_id, _o40b6779a, "a missed bite does not end it")
	assert_eq(runner.step_index, RAISE, "it starts over from the rod")

	_o1f584e5e(FishingState._o308855c8, false, 50)
	_o1f584e5e(FishingState._o3494c5e0)

	assert_eq(runner.lesson_id, _o40b6779a, "a snapped line does not end it either")
	assert_eq(runner.step_index, RAISE, "back to the rod")


func _o0a4035e1() -> void :
	reach_the_edge()

	_o1f584e5e(FishingState._o308855c8, false, 40)

	assert_eq(runner.step_index, REEL, "hold to reel")

	_o1f584e5e(FishingState._o308855c8, false, FishingConstants._o77f5a838)

	assert_eq(runner.step_index, _o85a4368c, "the line red: let go")

	_o1f584e5e(FishingState._o308855c8, false, 50)

	assert_eq(runner.step_index, REEL, "out of the red: hold again")

	_o1f584e5e(FishingState._o308855c8, true, 30)

	assert_eq(runner.step_index, _o85a4368c, "the fish running: let go")


func _ob41fdab6() -> void :
	StateHub.fishing.catch_serial = 3

	reach_the_edge()

	assert_eq(runner.lesson_id, _o40b6779a, "the earlier catch passes nothing")
	assert_eq(runner.step_index, RAISE, "still on the rod")





func _o8589742b() -> void :
	var steps: Array = LessonBook._o4baf6903(_o40b6779a).get("steps", [])

	assert_eq(steps.size(), 6, "six steps")
	assert_true(LessonBook._o4baf6903(_o40b6779a).get(LessonRunner._oecbf1917, false), "read from the state")
	assert_eq(str(steps[RAISE].target), "fishing", "raise: the rod's button")
	assert_eq(str(steps[AIM].target), FishingCast._o62150345, "aim: the ring on the water")
	assert_eq(str(steps[WAIT].target), FishingCast._o5e49d63c, "wait: the float")
	assert_eq(str(steps[STRIKE].target), FishingCast._o91a6e50a, "strike: at the float, or the button on touch")
	assert_eq(steps[STRIKE].keys, ["fishing"], "strike: one press")
	assert_eq(steps[REEL].keys, ["fishing" + InputGlyphs._od2de1a51], "reel: held")

	for index in steps.size():
		var step: Dictionary = steps[index]

		assert_false(str(step.get("until", "")).contains(LessonRunner._o0720c881), "step %d ends on the cast, not a clock" % index)
		assert_eq(LessonRunner.get_button(step), LessonRunner._o6c2aa446, "step %d asks something of the player" % index)


		if step.has("strip"):
			assert_not_null(load(LessonRunner._oe55c2fe8 + str(step.strip)), "step %d: its strip is installed" % index)

	for index in [WAIT, _o85a4368c, REEL]:
		assert_true((steps[index] as Dictionary).has("strip"), "step %d explains with a picture" % index)


func _o00c17696() -> void :
	reach_the_edge()

	assert_not_null(ControlFlash._o54bb6f04(LessonTargets._o2b136e48("fishing")), "an arrow over the rod's button")

	_o1f584e5e(FishingState._oa942541d)

	assert_same(game.pointers.lesson_target, LessonTargets._oe9bbf86a(FishingCast._o5e49d63c), "an arrow over the float")


func _o6e58cbd1() -> void :
	var button: Control = Control.new()

	game.interface.add_child(button)
	button.size = Vector2(60, 60)

	LessonTargets.register(FishingCast._o91a6e50a + LessonRunner._o0d6c9b87, button)

	Platform._o8fc0f70e = true

	reach_the_edge()
	_o1f584e5e(FishingState._o308855c8, false, 20)

	assert_eq(runner._o28975742(), FishingCast._o91a6e50a + LessonRunner._o0d6c9b87, "the button on touch")


func _obbc4ab88() -> void :
	var held: String = "fishing" + InputGlyphs._od2de1a51

	assert_eq(InputGlyphs.get_actions(held), ["fishing"] as Array[String], "the same action, held")

	for each in InputGlyphs._o58c5f2e2(held):
		assert_true(each.get("hold", false), "a keyboard cap marked held")

	for each in InputGlyphs._o58c5f2e2("fishing"):
		assert_false(each.has("hold"), "a pressed key's cap is not")

	Platform._o8fc0f70e = true

	assert_eq(InputGlyphs._o58c5f2e2(held)[0].art, InputGlyphs._o0bf99741, "on touch, the hold")
	assert_eq(InputGlyphs._o58c5f2e2("fishing")[0].art, InputGlyphs._o34ff37b1, "and a press the tap")
