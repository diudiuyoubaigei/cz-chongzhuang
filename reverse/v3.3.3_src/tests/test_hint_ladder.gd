extends GutTest










var ladder: HintLadder


var game: GameBase
var stages: QuestStageData
var guide: StageGuide


var saved_device: InputDeviceManager.Device = InputDeviceManager.Device.KEYBOARD_MOUSE
var saved_touch: bool = false






const Fixture = preload("res://tests/fixtures/tutorial_quest_fixture.gd")
const Fakes = preload("res://tests/fixtures/teaching_fakes.gd")






func _o7594f807() -> void :
	saved_device = InputDeviceManager.device
	saved_touch = Platform._o8fc0f70e

	InputDeviceManager.device = InputDeviceManager.Device.KEYBOARD_MOUSE
	Platform._o8fc0f70e = false

	HintLadder.used_keys.clear()

	ladder = HintLadder.new()

	add_child_autofree(ladder)


func _o8d502f94() -> void :
	HintLadder.used_keys.clear()

	InputDeviceManager.device = saved_device
	Platform._o8fc0f70e = saved_touch

	if is_instance_valid(guide):
		guide.free()

	if is_instance_valid(game):
		game.free()


func _oc71192e4() -> void :
	ladder.start(["hotbar_1"])

	ladder.advance(HintLadder._od28f6c78 - 0.1)
	assert_eq(ladder._o1cc93d28, HintLadder.Rung.NONE, "nothing before 4 s")

	ladder.advance(0.2)
	assert_eq(ladder._o1cc93d28, HintLadder.Rung.CAP, "the cap after 4 s")

	ladder.advance(HintLadder._obdff0255 - HintLadder._od28f6c78)
	assert_eq(ladder._o1cc93d28, HintLadder.Rung.PULSE, "the pulse once the player is still stuck")


func _ob64783ec() -> void :
	ladder.start(["hotbar_1"])
	ladder.advance(HintLadder._od28f6c78 + 0.1)

	var press: InputEventAction = InputEventAction.new()

	press.action = "1"
	press.pressed = true

	ladder._input(press)

	assert_eq(ladder._o1cc93d28, HintLadder.Rung.NONE, "the hint comes down on use")
	assert_true(HintLadder.used_keys.has("hotbar_1"), "the key is remembered")

	ladder.start(["hotbar_1"])
	ladder.advance(HintLadder._obdff0255 + 1.0)

	assert_eq(ladder._o1cc93d28, HintLadder.Rung.NONE, "a later stage teaching the same key stays quiet")


func _o7610934f() -> void :
	ladder.start(["hotbar_1"])

	ladder._oea89cd55()
	assert_eq(ladder._o1cc93d28, HintLadder.Rung.DEMO, "a failure replays the demo")

	ladder._oea89cd55()
	assert_eq(ladder._o1cc93d28, HintLadder.Rung.PULSE, "a second one pulses the control")


func _o2a7070dc() -> void :
	var on_screen: Array[bool] = [false]

	ladder._o7d81f924 = func() -> bool: return on_screen[0]
	ladder.start(["hotbar_1"])

	ladder.advance(HintLadder._od28f6c78 * 2.0)
	assert_eq(ladder._o1cc93d28, HintLadder.Rung.NONE, "off screen, nothing counts")

	on_screen[0] = true

	ladder.advance(HintLadder._od28f6c78 + 0.1)
	assert_eq(ladder._o1cc93d28, HintLadder.Rung.CAP, "on screen, it counts")


func _oe58565d3() -> void :
	ladder.start(["move", "hotbar_1"])
	ladder.advance(HintLadder._od28f6c78 + 0.1)

	assert_eq(ladder._o85a26e9e(), "move", "the first key is hinted first")

	ladder.mark_used("move")

	assert_eq(ladder._o85a26e9e(), "hotbar_1", "then the next")
	assert_eq(ladder._o1cc93d28, HintLadder.Rung.NONE, "from the bottom")


func _ocdff9633() -> void :
	build_guide()

	stages.apply(Fixture.progress(1))
	guide.ladder.advance(HintLadder._od28f6c78 + 0.1)

	assert_not_null(guide.key_caps, "caps are up")
	assert_eq(guide.key_caps.get_parent(), game.player.entity_info, "over the player")
	assert_eq(guide.key_caps.get_child_count(), 1, "one cap for slot one")



func _o66f3acf5() -> void :
	build_guide()

	stages.apply(Fixture.progress(1))
	guide.ladder.advance(HintLadder._od28f6c78 + 0.1)

	assert_not_null(guide.key_caps, "caps are up")

	game.interface.open["npc_dialogue"] = true
	guide._o0cfb253d()

	assert_null(guide.key_caps, "put away behind the dialogue")
	assert_false(guide._o30520233(), "and hesitation does not count")

	game.interface.open["npc_dialogue"] = false
	guide._o0cfb253d()

	assert_not_null(guide.key_caps, "back once it closes")

	game.interface.lesson_runner.caption.visible = true
	guide._o0cfb253d()

	assert_null(guide.key_caps, "and put away again while a lesson caption is up")

	game.interface.lesson_runner.caption.visible = false


func _od2fe2338() -> void :
	Platform._o8fc0f70e = true

	build_guide()

	stages.apply(Fixture.progress(1))
	guide.ladder.advance(HintLadder._obdff0255 + 0.1)

	var slot: Control = game.interface.hotbar.grid.get_child(0)

	assert_null(guide.key_caps, "no floating cap on touch")
	assert_eq(guide.pulsed_control, slot, "slot one pulses")
	assert_true(slot.has_meta(ControlFlash._ob99b4f47), "with a running pulse")
	var arrow: Node2D = ControlFlash._o54bb6f04(slot)

	assert_not_null(arrow, "and an arrow")

	var covers: Rect2 = ControlFlash._oe82eeac3(arrow.global_position, Vector2.DOWN.rotated(arrow.global_rotation), arrow.global_scale.y)

	assert_false(covers.intersects(slot.get_global_rect()), "clear of the thumb on the slot")


func _of43ffc55() -> void :
	build_guide()

	stages.apply(Fixture.progress(1))

	(game.interface.hotbar.grid.get_child(0) as Button).pressed.emit()

	assert_true(HintLadder.used_keys.has("hotbar_1"), "the slot press marked the key used")


func _o5e8c8ed0() -> void :
	build_guide()

	stages.apply(Fixture.progress(1))

	guide._o1a43180e({"opcode": Opcodes.Effect.Add, "type": Modules.Effects.Mired})

	assert_eq(guide.ladder._o1cc93d28, HintLadder.Rung.DEMO, "the ladder climbed to the demo")


func build_guide() -> void :
	game = Fakes._ofd77f1e3(self)
	stages = Fixture._od32b99a6()
	guide = StageGuide.new()

	add_child(guide)

	guide.initialize(game, stages)


	guide.ladder._o7d81f924 = Callable()
