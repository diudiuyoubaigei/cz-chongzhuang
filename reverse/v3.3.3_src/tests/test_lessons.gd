extends GutTest










var game: GameBase
var runner: LessonRunner


var target: Button


var sent_before: int = 0






const Fakes = preload("res://tests/fixtures/lesson_fakes.gd")


const TWO_STEPS: Dictionary = {
	"icon": "interface/lessons/lesson_equip.png", 
	"steps": [
		{"target": "test:target", "caption": "lessons:DASH", "until": "test:first"}, 
		{"target": "test:target", "caption": "lessons:COOLDOWN", "until": "test:second|seconds:30"}
	]
}






func _o7594f807() -> void :
	Fakes._o4d703307()

	LessonBook.lessons["two_steps"] = TWO_STEPS

	sent_before = Fakes._o051f6591()

	game = Fakes._ofd77f1e3(self)
	runner = game.interface.lesson_runner

	target = Button.new()
	target.position = Vector2(300, 200)
	target.size = Vector2(40, 40)

	game.interface.add_child(target)

	LessonTargets.register("test:target", target)


func _o8d502f94() -> void :
	game.free()

	Network.send_queue.resize(sent_before)

	Fakes._o8cf4fe4a()




func _o912c6e25() -> void :
	LessonBook.lessons["timed"] = {"steps": [{"caption": "lessons:WORKBENCH", "until": "seconds:12"}]}

	game.set("screen_taken", true)
	runner.request("timed")

	for second in 30:
		runner._process(1.0)

	assert_eq(runner.lesson_id, "timed", "thirty seconds behind a path leave the card waiting")
	assert_false(runner.is_on_screen(), "never in front of the player")
	assert_eq(runner.step_seconds, 0.0, "with its clock still")

	game.set("screen_taken", false)

	for second in 11:
		runner._process(1.0)

	assert_eq(runner.lesson_id, "timed", "eleven seconds on screen are not its twelve")

	for second in 3:
		runner._process(1.0)

	assert_eq(runner.lesson_id, "", "its twelve seconds on screen end it")
	assert_true(StateHub.lessons._obc2be6f8("timed"), "and count it seen")



func _o9a5f8470() -> void :
	LessonBook.lessons["timed"] = {"steps": [{"caption": "lessons:WORKBENCH", "until": "test:done|seconds:12"}]}

	game.set("screen_taken", true)
	runner.request("timed")
	runner._process(1.0)

	StateHub.lessons.report("test:done")
	runner._process(1.0)

	assert_eq(runner.lesson_id, "", "its step met behind the path ends it")
	assert_false(StateHub.lessons._obc2be6f8("timed"), "but it was never seen, so it is not counted")

	game.set("screen_taken", false)
	runner.request("timed")
	runner._process(1.0)
	runner.request("two_steps", true)

	assert_eq(runner.lesson_id, "two_steps", "a stage's lesson takes the screen")
	assert_false(StateHub.lessons._obc2be6f8("timed"), "the card it pushed aside is not counted")
	assert_true(runner._off727ee6("timed"), "and waits its turn again")


func _o23a781df() -> void :
	assert_eq(LessonTargets._o2b136e48("test:target"), target, "a registered control is found")

	target.visible = false

	assert_null(LessonTargets._o2b136e48("test:target"), "a hidden control is not a target")

	target.visible = true

	var other: Button = Button.new()

	game.interface.add_child(other)

	LessonTargets.register("test:target", other)
	LessonTargets.release("test:target", target)

	assert_eq(LessonTargets._o2b136e48("test:target"), other, "the old holder letting go keeps the new one")

	other.free()

	assert_false(LessonTargets.targets.has("test:target"), "a freed control is let go")

	LessonTargets._o28395965("interface:test", func() -> bool: return true)

	assert_true(runner._ofb21a8e9("interface:test"), "a registered state answers its condition")


func _oeb053688() -> void :
	StateHub.lessons.clear()

	runner.request("two_steps")

	assert_eq(runner.lesson_id, "", "nothing plays before the list")

	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": ["two_steps"]})

	assert_eq(runner.lesson_id, "", "a seen lesson does not play once the list is in")

	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": []})
	runner.request("two_steps")

	assert_eq(runner.lesson_id, "two_steps", "an unseen lesson plays")



func _oa2bd640a() -> void :
	LessonBook.lessons["other"] = TWO_STEPS
	LessonBook.lessons["third"] = TWO_STEPS

	runner.request("two_steps")
	runner.request("other")

	assert_eq(runner.lesson_id, "two_steps", "the first plays")

	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": ["two_steps", "other"]})

	assert_eq(runner.lesson_id, "", "the one on screen closed, and the one waiting with it")

	runner.replay(["two_steps"])
	runner.request("third")

	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": ["two_steps", "other"]})

	assert_eq(runner.lesson_id, "two_steps", "a replay plays on")
	assert_true(runner._off727ee6("third"), "and a lesson the list does not name still waits")

	LessonBook.lessons.erase("other")
	LessonBook.lessons.erase("third")


func _o71c1b43c() -> void :
	runner.request("two_steps")

	await wait_process_frames(1)

	assert_eq(runner.step_index, 0, "the first step is up")
	assert_true(runner.caption.visible, "its caption shows")
	assert_eq(runner.caption.text_label.text, tr("lessons:DASH"), "with its line")
	assert_true(target.has_meta(ControlFlash._ob99b4f47), "its target pulses")
	assert_false(runner.caption.get_rect().intersects(target.get_rect()), "the caption stands beside the target")

	StateHub.lessons.report("test:other")
	await wait_process_frames(1)

	assert_eq(runner.step_index, 0, "another fact does not move it")

	StateHub.lessons.report("test:first")
	await wait_process_frames(1)

	assert_eq(runner.step_index, 1, "its own fact does")

	runner.step_seconds = 31.0
	await wait_process_frames(1)

	assert_eq(runner.lesson_id, "", "a time in the alternatives ends the last step")
	assert_false(target.has_meta(ControlFlash._ob99b4f47), "and the pulse stops")
	assert_true(StateHub.lessons._obc2be6f8("two_steps"), "a finished lesson is seen")
	assert_eq(Fakes._o051f6591() - sent_before, 1, "and Seen went to the server once")



func _o79f5ee6a() -> void :
	var layer: CanvasLayer = CanvasLayer.new()

	game.add_child(layer)
	game.interface.reparent(layer, false)


	LessonTargets.register("test:target", target)

	layer.visible = false

	runner.request("two_steps")

	await wait_process_frames(2)

	assert_true(runner._oc8782003(), "waiting while the interface is hidden")
	assert_eq(runner.step_seconds, 0.0, "its clock stands still")
	assert_false(runner.caption.visible, "and its caption is put away")

	layer.visible = true

	await wait_process_frames(2)

	assert_false(runner._oc8782003(), "not once it is back")
	assert_true(runner.caption.visible, "and the caption shows")



func _oe333d9ef() -> void :
	var transition: Transition = (load("res://scenes/transition.tscn") as PackedScene).instantiate() as Transition

	game.add_child(transition)
	game.transition = transition

	transition.start(true, true, true, 1)
	runner.request("two_steps")

	await wait_process_frames(2)

	assert_true(runner._oc8782003(), "waiting while the screen is dark")
	assert_eq(runner.step_seconds, 0.0, "its clock stands still")
	assert_false(runner.caption.visible, "and its caption is put away")

	transition.start(false, true)

	await wait_process_frames(2)

	assert_false(runner._oc8782003(), "not once the destination fades in")
	assert_true(runner.caption.visible, "and the caption shows")


func _od4c166a4() -> void :
	var chatbox: Chatbox = (load("res://scenes/gui/elements/chatbox.tscn") as PackedScene).instantiate() as Chatbox

	game.interface.add_child(chatbox)

	assert_false(chatbox.chat_log_scroll in LessonTargets._ob1312bb4(), "not while the log is down")

	chatbox.chat_log_scroll.show()

	assert_true(chatbox.chat_log_scroll in LessonTargets._ob1312bb4(), "kept clear while it shows")




func _o4a19c20e() -> void :
	game.interface.open["npc_dialogue"] = true

	runner.request("two_steps")

	await wait_process_frames(2)

	assert_eq(runner.lesson_id, "two_steps", "the lesson is waiting")
	assert_false(runner.caption.visible, "its caption stays away while the dialogue is up")
	assert_false(target.has_meta(ControlFlash._ob99b4f47), "and nothing pulses")
	assert_eq(runner.step_seconds, 0.0, "its clock stands still")

	StateHub.lessons.report("test:first")
	await wait_process_frames(1)

	assert_eq(runner.step_index, 1, "a step done during the dialogue still counts")
	assert_false(runner.caption.visible, "the next caption waits too")

	game.interface.open["npc_dialogue"] = false
	await wait_process_frames(1)

	assert_true(runner.caption.visible, "once the dialogue closes the caption shows")
	assert_true(target.has_meta(ControlFlash._ob99b4f47), "and its target pulses")

	for key in LessonRunner._ofd6f2a20:
		game.interface.open[key] = true

		assert_true(runner._oc8782003(), "it waits behind %s" % key)

		game.interface.open[key] = false


func _o82c1f30f() -> void :
	game.interface.open["inventory"] = true

	LessonBook.lessons["negated"] = {
		"steps": [
			{"target": "test:target", "caption": "lessons:EQUIP", "until": "interface:inventory"}, 
			{"target": "test:target", "caption": "lessons:EQUIP", "until": "!interface:inventory"}
		]
	}

	runner.request("negated")

	assert_eq(runner.step_index, 1, "an open bag passes the step that asks for it")

	game.interface.open["inventory"] = false
	await wait_process_frames(1)

	assert_eq(runner.lesson_id, "", "closing it ends the step waiting for it to close")



func _oc0366c26() -> void :
	var picked: Array[bool] = [false]
	var button: Button = Button.new()

	button.position = Vector2(500, 300)
	button.size = Vector2(60, 24)

	game.interface.add_child(button)
	game.interface.open["crafting"] = true

	LessonTargets.register(Crafting._odcee2bc9, target)
	LessonTargets.register(Crafting._ofd5a529b, button)
	LessonTargets._o28395965(Crafting._o329942e7, func() -> bool: return picked[0])
	LessonTargets._o28395965(Crafting._od90f0e15, func() -> bool: return true)

	runner.request("craft")

	await wait_process_frames(1)

	assert_eq(runner.step_index, 0, "picking the recipe comes first")
	assert_true(target.has_meta(ControlFlash._ob99b4f47), "the recipe pulses")

	picked[0] = true
	await wait_process_frames(1)

	assert_eq(runner.step_index, 2, "once picked, with one craft enough, the craft button is next")
	assert_true(button.has_meta(ControlFlash._ob99b4f47), "the craft button pulses")
	assert_false(target.has_meta(ControlFlash._ob99b4f47), "and the recipe stops")

	StateHub.lessons.report(Crafting._o5677aa18)
	await wait_process_frames(1)

	assert_eq(runner.lesson_id, "", "crafting ends the guide")

	runner.replay(["craft"])
	picked[0] = false
	game.interface.open["crafting"] = false
	await wait_process_frames(1)

	assert_eq(runner.lesson_id, "", "closing the window ends it too")

	LessonTargets.states.erase(Crafting._o329942e7)
	LessonTargets.states.erase(Crafting._od90f0e15)


func _o781ba8b9() -> void :
	runner.request("two_steps")
	runner.caption.skip_button.pressed.emit()
	runner.caption.skip_button.pressed.emit()

	assert_eq(runner.lesson_id, "", "Skip ends it")
	assert_true(StateHub.lessons._obc2be6f8("two_steps"), "for good")
	assert_eq(Fakes._o051f6591() - sent_before, 1, "Seen went once")

	runner.request("two_steps")

	assert_eq(runner.lesson_id, "", "and it does not come back")



func _o2268bd9b() -> void :
	var previous: InputDeviceManager.Device = InputDeviceManager.device

	InputDeviceManager.device = InputDeviceManager.Device.PAD

	runner.request("two_steps")

	var caption: LessonCaption = runner.caption

	assert_true(caption._o5a63fb6a.visible and caption._o5a63fb6a.get_child_count() == 1, "the skip cap shows on a pad")
	assert_eq(caption.skip_button.focus_mode, Control.FOCUS_NONE, "and Skip takes no focus from play")

	caption._input(_o9ec95a79(true))

	assert_false(runner._o444254dc(true), "the press is a hold, not the map")

	caption._process(LessonCaption._oc3fc6705 * 0.5)

	assert_almost_eq(caption._o84486849.anchor_right, 0.5, 0.01, "the hold fills under Skip")

	caption._input(_o9ec95a79(false))

	assert_true(runner._o444254dc(false), "a short press opens the map on release")
	assert_false(runner._o444254dc(false), "once")
	assert_eq(runner.lesson_id, "two_steps", "and skips nothing")
	assert_eq(caption._o84486849.anchor_right, 0.0, "the bar empties")

	caption._input(_o9ec95a79(true))
	caption._process(LessonCaption._oc3fc6705)

	assert_eq(runner.lesson_id, "", "a full hold skips")
	assert_true(StateHub.lessons._obc2be6f8("two_steps"), "for good")

	caption._input(_o9ec95a79(false))

	assert_false(runner._o444254dc(false), "and its release opens nothing")

	InputDeviceManager.device = InputDeviceManager.Device.KEYBOARD_MOUSE

	var touch: bool = Platform._o8fc0f70e

	Platform._o8fc0f70e = true

	caption._o43030e4e(tr("lessons:DASH"), [], null)

	assert_false(caption._o5a63fb6a.visible, "a touch screen shows no pad cap and taps Skip")

	Platform._o8fc0f70e = touch
	InputDeviceManager.device = previous




func _o9ec95a79(pressed: bool) -> InputEventJoypadButton:
	var bound: InputEvent = Utils._o851bd088(LessonCaption._o976c7f0c, Utils._odf874678)
	var event: InputEventJoypadButton = InputEventJoypadButton.new()

	assert_true(bound is InputEventJoypadButton, "the map has a pad button")

	event.button_index = (bound as InputEventJoypadButton).button_index if bound is InputEventJoypadButton else JOY_BUTTON_BACK
	event.pressed = pressed

	return event


func _o7be00ac2() -> void :
	StateHub.lessons._o6a65d5af("two_steps")

	var sent: int = Fakes._o051f6591()

	runner.replay(["two_steps"])

	assert_eq(runner.lesson_id, "two_steps", "a seen lesson replays")

	runner.skip()

	assert_eq(Fakes._o051f6591(), sent, "and sends nothing when it ends")


func _odb8c231b() -> void :
	target.visible = false

	runner.request("two_steps")
	StateHub.lessons.report("test:first")
	await wait_process_frames(1)

	runner.step_seconds = 31.0
	await wait_process_frames(1)

	assert_eq(runner.lesson_id, "", "the lesson ran out")
	assert_false(StateHub.lessons._obc2be6f8("two_steps"), "but nothing was shown, so it may come again")


func _oc77b093a() -> void :
	var stick: Button = Button.new()

	stick.position = Vector2(40, 300)
	stick.size = Vector2(60, 60)

	game.interface.add_child(stick)

	LessonTargets.register("test:target" + LessonRunner._o0d6c9b87, stick)

	var touch: bool = Platform._o8fc0f70e

	Platform._o8fc0f70e = true

	runner.request("two_steps")

	assert_true(stick.has_meta(ControlFlash._ob99b4f47), "the stand-in pulses")
	assert_false(target.has_meta(ControlFlash._ob99b4f47), "not the desktop control")
	assert_false(runner.caption.get_rect().intersects(stick.get_rect()), "the caption stands clear of the stick")

	Platform._o8fc0f70e = touch


func _o9077540b() -> void :
	var screen: Rect2 = Rect2(0, 0, 800, 450)

	runner.caption._o43030e4e(tr("lessons:FULL_BAG"), ["hotbar_1"], null)

	for corner in [Rect2(780, 430, 20, 20), Rect2(0, 0, 20, 20), Rect2(760, 0, 40, 40), Rect2(0, 410, 40, 40)]:
		runner.caption._o3d076ba4(corner, screen)

		var placed: Rect2 = runner.caption.get_rect()

		assert_true(screen.encloses(placed), "on screen beside %s" % corner)
		assert_false(placed.intersects(corner), "and off the target at %s" % corner)



func _oed301d27() -> void :
	runner.caption._o43030e4e(tr("lessons:HOTBAR"), [], null)

	for screen in [Rect2(0, 0, 533, 300), Rect2(0, 0, 650, 300), Rect2(0, 0, 800, 450)]:
		var hud: Rect2 = Rect2(10, screen.end.y - 60, 360, 60)
		var slot: Rect2 = Rect2(30, screen.end.y - 30, 25, 25)
		var stick: Rect2 = Rect2(30, screen.end.y - 120, 60, 55)

		runner.caption._o3d076ba4(slot, screen, [hud, stick])

		var placed: Rect2 = runner.caption.get_rect()

		assert_true(screen.encloses(placed), "on screen at %s" % screen.size)
		assert_false(placed.intersects(hud), "off the bars and the hotbar at %s" % screen.size)
		assert_false(placed.intersects(stick), "off the stick at %s" % screen.size)




func _o1dd03320() -> void :
	var screen: Rect2 = Rect2(0, 0, 800, 450)
	var hud: Rect2 = Rect2(75, 372, 470, 78)
	var slot: Rect2 = Rect2(130, 410, 32, 32)
	var tracker: Rect2 = Rect2(0, 228, 205, 140)

	runner.caption._o43030e4e(tr("lessons:COOLDOWN"), [], null)
	runner.caption._o3d076ba4(slot, screen, [hud, tracker])

	var placed: Rect2 = runner.caption.get_rect()

	assert_false(placed.intersects(tracker), "off the tracker and its collapse button")
	assert_false(placed.intersects(hud), "off the hotbar")
	assert_almost_eq(placed.end.y, hud.position.y - LessonCaption._o22a9cd52, 0.5, "on the row just above the hotbar")
	assert_almost_eq(placed.position.x, tracker.end.x + LessonCaption._o22a9cd52, 0.5, "just past the tracker")



func _o968cea59() -> void :
	var drop: Node2D = Node2D.new()

	game.add_child(drop)

	LessonTargets.register("world:loot", drop)
	LessonBook.lessons["loot_test"] = {"steps": [{"target": "world:loot", "caption": "lessons:LOOT_PICKUP", "until": "loot_picked"}]}

	runner.request("loot_test")
	runner.request("two_steps")

	assert_eq(runner.lesson_id, "loot_test", "the pick-up plays first")

	drop.visible = false
	await wait_process_frames(2)

	assert_eq(runner.lesson_id, "loot_test", "a hidden drop is not gone")
	assert_false(runner.caption.visible, "though it has no caption while hidden")

	LessonTargets.release("world:loot", drop)
	await wait_process_frames(2)

	assert_eq(runner.lesson_id, "two_steps", "its drop gone, the next lesson plays")
	assert_false(StateHub.lessons._obc2be6f8("loot_test"), "and the pick-up may come again at the next drop")

	drop.free()


func _oec2c7db0() -> void :
	var hidden: Button = Button.new()

	hidden.visible = false
	game.interface.add_child(hidden)

	LessonTargets.register("test:hidden", hidden)
	LessonBook.lessons["hidden_test"] = {"steps": [{"target": "test:hidden", "caption": "lessons:DASH", "until": "test:never"}]}

	runner.request("hidden_test")
	await wait_process_frames(2)

	assert_eq(runner.lesson_id, "hidden_test", "with nothing waiting, it keeps its place")

	runner.request("two_steps")
	runner.hidden_seconds = LessonRunner._o86cd1079
	await wait_process_frames(2)

	assert_eq(runner.lesson_id, "two_steps", "one that can show goes first")
	assert_true(runner._o6bcd1128("hidden_test"), "the hidden one waits its turn again")



func _o76fd3afc() -> void :
	var drop: Node2D = Node2D.new()

	drop.position = Vector2(5000, 5000)
	game.add_child(drop)

	LessonTargets.register("world:loot", drop)
	LessonBook.lessons["loot_test"] = {"steps": [{"target": "world:loot", "caption": "lessons:LOOT_PICKUP", "until": "loot_picked"}]}

	runner.request("loot_test")
	await wait_process_frames(2)

	assert_eq(runner.lesson_id, "loot_test", "the pick-up plays")
	assert_false(runner.caption.visible, "with no caption pointing off the screen")

	runner.request("two_steps")
	runner.hidden_seconds = LessonRunner._o86cd1079
	await wait_process_frames(2)

	assert_eq(runner.lesson_id, "two_steps", "the next lesson does not wait behind it")

	drop.free()



func _o3ea4d206() -> void :
	var drop: Node2D = Node2D.new()

	drop.position = Vector2(300, 220)
	game.add_child(drop)

	LessonTargets.register("world:loot", drop)
	LessonBook.lessons["loot_test"] = {"steps": [{"target": "world:loot", "caption": "lessons:LOOT_PICKUP", "until": "loot_picked"}]}
	LessonBook.lessons["moment_test"] = TWO_STEPS

	runner.request("loot_test")
	await wait_process_frames(2)

	assert_true(runner.caption.visible, "the pick-up is on screen")

	runner.request("two_steps", true)

	assert_eq(runner.lesson_id, "two_steps", "the stage's lesson takes the screen at once")
	assert_true(runner._off727ee6("loot_test"), "the pick-up waits behind it")

	runner.skip()

	assert_eq(runner.lesson_id, "loot_test", "and comes back after")

	runner._od77086b0("moment_test")
	runner.request("moment_test", true)

	assert_eq(runner.lesson_id, "loot_test", "a stage's lesson waiting for its moment takes nothing yet")

	runner._o4ca0729a("moment_test")

	assert_eq(runner.lesson_id, "moment_test", "its moment gives it the screen")
	assert_true(runner._off727ee6("loot_test"), "the pick-up waits again")

	drop.free()



func _o93cf804c() -> void :
	runner._od77086b0("two_steps")
	runner.request("two_steps")

	assert_eq(runner.lesson_id, "", "not before its moment")
	assert_true(runner._o6bcd1128("two_steps"), "but asked for")

	runner._o4ca0729a("two_steps")

	assert_eq(runner.lesson_id, "two_steps", "its moment plays it")

	runner.skip()
	runner.moments["two_steps"] = false
	runner.replay(["two_steps"])

	assert_eq(runner.lesson_id, "two_steps", "a replay plays at once")



func _o314fb095() -> void :
	var screen: Rect2 = Rect2(0, 0, 800, 450)
	var rod: Rect2 = Rect2(720, 380, 60, 60)
	var hud: Rect2 = Rect2(220, 388, 370, 62)
	var actions: Rect2 = Rect2(600, 330, 200, 120)
	var sidebar: Rect2 = Rect2(760, 120, 40, 260)

	runner.caption._o43030e4e(tr("lessons:BOAT_FISH"), [], null)
	runner.caption.custom_minimum_size = Vector2(184, 138)
	runner.caption._o3d076ba4(rod, screen, [hud, actions, sidebar])

	var placed: Rect2 = runner.caption.get_rect()

	assert_true(screen.encloses(placed), "on screen")

	for block in [rod, hud, actions, sidebar]:
		assert_false(placed.intersects(block), "clear of %s" % block)

	runner.caption.custom_minimum_size = Vector2.ZERO



func _o73dd1912() -> void :
	var screen: Rect2 = Rect2(0, 0, 800, 450)
	var rod: Rect2 = Rect2(758, 408, 36, 36)
	var actions: Rect2 = Rect2(638, 408, 156, 36)
	var hud: Rect2 = Rect2(215.5, 388, 369, 66)
	var sidebar: Rect2 = Rect2(740.5, 116.5, 58.5, 205.5)
	var top: Rect2 = Rect2(548, 0, 252, 34)

	runner.caption._o43030e4e(tr("lessons:BOAT_FISH"), [], null)
	runner.caption.custom_minimum_size = Vector2(184, 138)
	runner.caption._o3d076ba4(rod, screen, [actions, hud, sidebar, top])

	var placed: Rect2 = runner.caption.get_rect()

	for block in [rod, actions, hud, sidebar, top]:
		assert_false(placed.intersects(block), "clear of %s" % block)

	assert_lt(placed.get_center().distance_to(rod.get_center()), 250.0, "by the rod, not across the screen")

	runner.caption.custom_minimum_size = Vector2.ZERO



func _o17386d47() -> void :
	var screen: Rect2 = Rect2(0, 0, 800, 450)
	var use: Rect2 = Rect2(416, 290, 24, 24)
	var card: Rect2 = Rect2(350, 95, 188, 227)
	var bag: Rect2 = Rect2(542.5, 107, 192, 205)
	var hud: Rect2 = Rect2(215.5, 388, 369, 66)
	var sidebar: Rect2 = Rect2(740.5, 116.5, 58.5, 205.5)

	runner.caption._o43030e4e(tr("lessons:KNIFE"), [], null)
	runner.caption._o3d076ba4(use, screen, [card, bag, hud, sidebar])

	var placed: Rect2 = runner.caption.get_rect()

	for block in [card, bag, hud, sidebar]:
		assert_false(placed.intersects(block), "clear of %s" % block)

	assert_true(placed.position.y < use.end.y and placed.end.y > use.position.y, "level with the Use button")
	assert_lt(absf(placed.get_center().y - use.get_center().y), placed.size.y, "at its height")



func _o2a8ed49c() -> void :
	var list: Control = Control.new()
	var needed: Array[bool] = [true]

	list.size = Vector2(186, 207)
	game.interface.add_child(list)

	LessonTargets._o7ff80223(list, func() -> bool: return needed[0])

	assert_true(list in LessonTargets._ob1312bb4(), "kept clear while needed")

	needed[0] = false

	assert_false(list in LessonTargets._ob1312bb4(), "not once it is not")

	game.interface.remove_child(list)

	assert_false(LessonTargets.keep_clear_while.has(list), "and let go with it")

	list.free()



func _o006d0898() -> void :
	var row: HBoxContainer = HBoxContainer.new()

	row.position = Vector2(300, 300)
	game.interface.add_child(row)

	for index in 2:
		var button: TextureButton = TextureButton.new()

		button.custom_minimum_size = Vector2(24, 24)
		row.add_child(button)

	LessonTargets.register("test:row", row)
	LessonBook.lessons["row_test"] = {"steps": [{"target": "test:row", "caption": "lessons:CRAFT_COUNT", "until": "test:never"}]}

	runner.request("row_test")

	var buttons: Array = row.get_children().filter( func(child: Node) -> bool: return child is BaseButton)

	assert_true(ControlFlash._o54bb6f04(row) != null, "the row has the arrow")

	for button in buttons:
		assert_true(button.has_meta(ControlFlash._ob99b4f47), "each button pulses")

	runner.skip()

	for button in buttons:
		assert_false(button.has_meta(ControlFlash._ob99b4f47), "and stops with the step")



func _o6d40708f() -> void :
	var screen: Rect2 = Rect2(0, 0, 800, 450)
	var header: Rect2 = Rect2(0, 0, 800, 60)

	runner.caption._o43030e4e(tr("lessons:CRAFT_PICK"), [], null)

	for list in [Rect2(150, 70, 280, 330), Rect2(450, 70, 330, 330)]:
		var row: Rect2 = Rect2(list.position.x, 190, list.size.x, 58)

		runner.caption._o3d076ba4(row, screen, [list, header])

		var placed: Rect2 = runner.caption.get_rect()

		assert_false(placed.intersects(list), "clear of the list %s" % list)
		assert_false(placed.intersects(header), "clear of the header beside %s" % list)
		assert_true(placed.end.y > row.position.y and placed.position.y < row.end.y, "level with the row beside %s" % list)



func _o15c117d5() -> void :
	var spot: Node2D = Node2D.new()

	spot.position = Vector2(300, 220)
	game.add_child(spot)

	LessonTargets.register("world:test", spot)
	LessonBook.lessons["world_step"] = {"steps": [{"target": "world:test", "caption": "lessons:LOOT_PICKUP", "until": "test:never"}]}

	runner.request("world_step")

	for offset in [Vector2(0, -16), Vector2(0, -32), Vector2(0, 16), Vector2(-16, 0), Vector2(16, 0)]:
		game.player.global_position = spot.position + offset

		runner._o6f72f947()

		var body: Rect2 = runner._o1c181249(Rect2(game.player.global_position + Player._o39b2399a.position, Player._o39b2399a.size))

		assert_true(runner.caption.visible, "shown with the player at %s" % offset)
		assert_false(runner.caption.get_rect().intersects(body), "clear of the player at %s" % offset)



func _o8b244aba() -> void :
	var spot: Node2D = Node2D.new()
	var prompt: Label = Label.new()

	spot.position = Vector2(300, 220)
	prompt.text = "Interact"
	prompt.position = Vector2(-30, -30)

	game.add_child(spot)
	spot.add_child(prompt)
	spot.set_meta(Player._o6a37ab69, prompt)

	LessonTargets.register("world:test", spot)

	var rect: Rect2 = runner._o719aabd1("world:test")

	assert_true(rect.encloses(runner._o1c181249(prompt.get_global_rect())), "the prompt is inside the target")


func _of81b826e() -> void :
	runner.caption._o43030e4e(tr("lessons:FIRST_DEATH"), [], null)

	assert_eq(runner.caption.text_label.autowrap_mode, TextServer.AUTOWRAP_WORD_SMART, "the first death wraps")
	assert_true(runner.caption.text_label.get_line_count() > 1, "onto more than one line")

	runner.caption._o43030e4e(tr("lessons:DASH"), [], null)

	assert_eq(runner.caption.text_label.autowrap_mode, TextServer.AUTOWRAP_OFF, "Dash stays one line")
	assert_eq(runner.caption.text_label.custom_minimum_size.x, 0.0, "at its own width")



func _ocf23fbc6() -> void :
	assert_eq(runner.layout_direction, Control.LAYOUT_DIRECTION_LTR, "the runner is left to right")
	assert_eq(runner.caption.layout_direction, Control.LAYOUT_DIRECTION_LOCALE, "the caption follows the language")

	var layer: Control = runner.get_parent() as Control

	layer.layout_direction = Control.LAYOUT_DIRECTION_RTL

	runner.caption._o43030e4e(tr("lessons:DASH"), [], null)
	runner.caption._o3d076ba4(Rect2(100, 400, 25, 25), Rect2(0, 0, 800, 450))

	var room: Rect2 = layer.get_global_rect()

	assert_true(room.encloses(runner.caption.get_global_rect()), "the caption stays on the layer")
	assert_eq(runner.get_global_rect().position, room.position, "at the layer's left, not mirrored to its right")

	layer.layout_direction = Control.LAYOUT_DIRECTION_INHERITED


func _occ6d3de5() -> void :
	var block: Control = Control.new()

	game.interface.add_child(block)

	LessonTargets._o7ff80223(block)

	assert_true(block in LessonTargets._ob1312bb4(), "a block on screen counts")

	block.visible = false

	assert_false(block in LessonTargets._ob1312bb4(), "a hidden one does not")

	game.interface.remove_child(block)

	assert_false(block in LessonTargets.keep_clear, "one off the tree is let go")

	block.free()


func _o6ed0bbb4() -> void :
	var spot: Node2D = Node2D.new()

	spot.position = Vector2(100, 100)
	game.add_child(spot)

	LessonTargets.register("world:test", spot)

	var rect: Variant = runner._o719aabd1("world:test")

	assert_not_null(rect, "a world node has a place on screen")
	assert_true((rect as Rect2).has_point(Vector2(100, 100)), "around where it is drawn")
	assert_eq(runner._o719aabd1(""), Rect2(), "no target is an empty rect")
	assert_null(runner._o719aabd1("world:nothing"), "an unknown world target is not on screen")
