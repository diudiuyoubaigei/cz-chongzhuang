extends GutTest









var game: GameBase
var runner: LessonRunner
var triggers: LessonTriggers


var building: bool = false


var sent_before: int = 0






const Fakes = preload("res://tests/fixtures/lesson_fakes.gd")


const _o5783394c: GDScript = preload("res://scripts/teaching/LessonReplayList.gd")






func _o7594f807() -> void :
	Fakes._o4d703307()

	sent_before = Fakes._o051f6591()
	building = false

	game = Fakes._ofd77f1e3(self)
	runner = game.interface.lesson_runner

	triggers = LessonTriggers.new()

	game.add_child(triggers)

	triggers.initialize(game, runner)
	triggers.set_process(false)

	LessonTargets.register("build", add_button(Vector2(600, 40)))
	LessonTargets.register("build:undo", add_button(Vector2(600, 80)))
	LessonTargets._o28395965("interface:build", func() -> bool: return building)


func _o8d502f94() -> void :
	game.free()

	LessonTargets.states.erase("interface:build")

	Network.send_queue.resize(sent_before)

	Fakes._o8cf4fe4a()



func _o908fb44c() -> void :
	game.interface.house_entered.emit(true)

	assert_eq(runner.lesson_id, "house", "the owner walking in starts the house lesson")
	assert_true(LessonTargets._o2b136e48("build").has_meta(ControlFlash._ob99b4f47), "Build pulses")
	assert_eq(runner.caption.text_label.text, tr("lessons:HOUSE_BUILD"), "with its line")

	building = true
	await wait_process_frames(1)

	var ghost: GhostWall = triggers.ghost_wall

	assert_eq(runner.step_index, 1, "build mode moves it to the trace")
	assert_true(ghost.visible, "the ghost wall is up")
	assert_eq(ghost.tiles.size(), GhostWall._o387b74f2, "a whole wall of tiles")
	assert_eq(ghost.get_child_count(), GhostWall._o387b74f2, "each drawn")
	assert_eq(game.build_controller.armed, GhostWall._oaff6cd4c, "oak already picked, so drawing builds it")
	assert_eq(LessonTargets._oe9bbf86a(GhostWall.TARGET), ghost, "the caption points at the wall")
	assert_eq(runner.caption.text_label.text, tr("lessons:HOUSE_TRACE"), "and says to trace it")

	StateHub.lessons.report("housing:placed")
	await wait_process_frames(1)

	assert_eq(runner.step_index, 2, "a placement moves it on")
	assert_false(ghost.visible, "the ghost goes")
	assert_true(LessonTargets._o2b136e48("build:undo").has_meta(ControlFlash._ob99b4f47), "Undo pulses")

	StateHub.lessons.report("housing:undo")
	await wait_process_frames(1)

	assert_eq(runner.lesson_id, "", "the lesson is over")
	assert_true(StateHub.lessons._obc2be6f8("house"), "seen")
	assert_eq(Fakes._o051f6591() - sent_before, 1, "Seen went once")


func _o88bf8b20() -> void :
	game.interface.house_entered.emit(true)

	building = true
	await wait_process_frames(1)

	var ghost: GhostWall = triggers.ghost_wall

	assert_true(ghost.visible, "the ghost wall is up")

	building = false
	game.interface.housing.build_mode_changed.emit(false)

	assert_false(ghost.visible, "build mode closed, the ghost goes")
	assert_eq(ghost.tiles.size(), 0, "with its tiles")
	assert_null(LessonTargets._oe9bbf86a(GhostWall.TARGET), "and nothing is pointed at")



func _o551e553d() -> void :
	game.interface.house_entered.emit(true)
	runner.skip()
	game.interface.house_entered.emit(true)

	assert_eq(runner.lesson_id, "", "skipped, it does not come back on the next visit")

	Fakes._o4d703307()

	game.interface.house_entered.emit(true)
	runner._od3424b7f()
	game.interface.house_entered.emit(true)

	assert_eq(runner.lesson_id, "house", "left on its first step, it comes back")

	building = true
	await wait_process_frames(1)

	StateHub.lessons.report("housing:placed")
	await wait_process_frames(1)

	runner._od3424b7f()
	game.interface.house_entered.emit(true)

	assert_eq(runner.lesson_id, "", "left from its last step, it stays away")
	assert_true(StateHub.lessons._obc2be6f8("house"), "counted as seen")

	Fakes._o4d703307()

	var saved: bool = Modules.GameSettings.show_house_guide

	Modules.GameSettings.show_house_guide = false

	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": []})
	game.interface.house_entered.emit(true)

	assert_eq(runner.lesson_id, "", "the old setting turned off keeps it from the first visit")

	Modules.GameSettings.show_house_guide = saved


func _o1227ef5a() -> void :
	for x in range(-10, 11):
		for y in range(-10, 11):
			game.build_controller.refused.append(Fakes._o20f40944 + Vector2i(x, y))

	assert_false(triggers.ghost_wall._oe9a4d5e8(game.build_controller, Fakes._o20f40944), "no wall goes up")
	assert_null(LessonTargets._oe9bbf86a(GhostWall.TARGET), "and nothing is pointed at")


func _o56508ab6() -> void :
	var hull: Node2D = Node2D.new()

	hull.position = Vector2(200, 200)
	game.entities.add_child(hull)
	game.entities.entities["hull"] = hull

	NetEvents.vehicle_received.emit({"opcode": Opcodes.Vehicle.Boarded, "instance": "hull"})

	assert_eq(runner.lesson_id, "boat_sail", "boarding plays sailing")
	assert_true(runner.caption.visible, "beside the hull")
	assert_true(runner.caption._o6e5fd1bb.visible, "with the sailing strip")
	assert_true(runner.caption._oe4b19c9d.visible, "and the move caps")

	StateHub.lessons.report("boat:sailed")
	await wait_process_frames(1)

	assert_eq(runner.lesson_id, "", "under way, the lesson is done")


func _o17fc9172() -> void :
	var stick: Button = add_button(Vector2(40, 330))

	LessonTargets.register("boat:sail" + LessonRunner._o0d6c9b87, stick)

	var touch: bool = Platform._o8fc0f70e

	Platform._o8fc0f70e = true

	runner.replay(["boat_sail"])

	assert_true(stick.has_meta(ControlFlash._ob99b4f47), "the stick pulses")
	var arrow: Node2D = ControlFlash._o54bb6f04(stick)

	assert_not_null(arrow, "with an arrow")

	var covers: Rect2 = ControlFlash._oe82eeac3(arrow.global_position, Vector2.DOWN.rotated(arrow.global_rotation), arrow.global_scale.y)

	assert_false(covers.intersects(stick.get_global_rect()), "clear of the stick")

	Platform._o8fc0f70e = touch



func _o9e0f03dd() -> void :
	LessonBook.lessons["first_death"] = LessonBook._o4baf6903("first_death").merged({"enabled": false}, true)

	var list: LessonReplayList = _o9d6c9c73()
	var names: Array = list.get_children().filter( func(child: Node) -> bool: return child is HBoxContainer).map( func(row: Node) -> String: return row.name)

	assert_eq(names.slice(0, 3), ["dash", "cooldown", "dodge"], "in the order they are taught")
	assert_false(names.has("workbench_unspent"), "a repeat is left out")
	assert_false(names.has("first_death"), "a lesson switched off has no row")
	assert_false(list.empty_label.visible, "no empty line")

	var row: HBoxContainer = list.get_node("house") as HBoxContainer

	assert_true(row.custom_minimum_size.y >= list.empty_label.custom_minimum_size.y, "rows keep the panel row height")
	assert_eq((row.get_child(1) as Label).theme_type_variation, TextConstants._o42b64c5a, "the line wears the Row role")
	assert_eq((row.get_child(2) as Button).theme_type_variation, TextConstants._o39b2399a, "and Replay the outlined Body role")

	StateHub.lessons._o6a65d5af("house")

	(row.get_child(2) as Button).pressed.emit()

	assert_eq(runner.lesson_id, "house", "Replay plays it")
	assert_true(runner.replaying, "as a replay")

	LessonBook.use({})
	list.build_rows()

	assert_true(list.empty_label.visible, "with no lessons the list says so")

	list.free()



func _o6262ee45() -> void :
	var holder: Node2D = load("res://tests/test_grant_moment.gd").PlayerHolder.new()
	var gui: GUI = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	add_child(holder)
	holder.add_child(gui)

	assert_eq(LessonTargets.targets.get("hotbar:1"), gui.hotbar.grid.get_child(0), "slot 1 is hotbar:1")
	assert_eq(LessonTargets.targets.get("inventory"), gui.sidebar.buttons.get_node("Inventory"), "the bag button")
	assert_eq(LessonTargets.targets.get("run"), gui.hud.run_orb, "the run orb")
	assert_eq(LessonTargets.targets.get("world_map"), gui.sidebar.buttons.get_node("World Map"), "the world map button")
	assert_eq(LessonTargets.targets.get("build"), gui.housing_hud.expand_button, "the build button")
	assert_eq(LessonTargets.targets.get("boat:fish"), gui.action_buttons._o20911341, "the rod button")
	assert_not_null(gui.lesson_runner, "the runner is on the interface layer")

	gui._of093bd8a("inventory")

	assert_true(gui.sidebar.buttons.get_node("Inventory").has_meta(ControlFlash._ob99b4f47), "a quest flash finds it there")

	gui.housing_hud.guide_button.pressed.emit()

	assert_eq(gui.lesson_runner.lesson_id, "house", "the house Guide button replays the house lesson")

	holder.free()




func add_button(where: Vector2) -> Button:
	var button: Button = Button.new()

	button.position = where
	button.size = Vector2(30, 30)

	game.interface.add_child(button)

	return button


func _o9d6c9c73() -> LessonReplayList:
	var list: VBoxContainer = VBoxContainer.new()
	var empty: Label = Label.new()

	empty.name = "Empty"
	empty.custom_minimum_size = Vector2(0, 24)
	list.add_child(empty)
	list.set_script(_o5783394c)

	(list as LessonReplayList).runner = runner

	add_child(list)

	return list as LessonReplayList
