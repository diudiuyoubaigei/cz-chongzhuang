extends GutTest









var gui: GUI


var saved_fade_duration: float = 0.0
var saved_touch: bool = false
var _o51509420: bool = true






const _oeb08e308 = preload("res://tests/fixtures/ambient_fakes.gd")






func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	_o51509420 = Modules.GameSettings.virtual_joystick


func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch
	Modules.GameSettings.virtual_joystick = _o51509420

	await wait_process_frames(4)




func make_gui(touch: bool) -> void :
	Platform._o8fc0f70e = touch
	Modules.GameSettings.virtual_joystick = true

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	await wait_process_frames(3)



func _of043f0ea() -> void :
	await make_gui(false)

	var overlay: int = gui.darken_overlay.get_index()

	gui.quests.open()

	gui.visible = false
	gui.visible = true

	assert_eq(gui.open_interfaces.count("quests"), 1, "the journal is listed once")
	assert_eq(gui.darken_overlay.get_index(), overlay, "the overlay stayed where it was")

	gui.quests.close()

	assert_false(gui.open_interfaces.has("quests"), "one close takes it off the list")


func _o62529687() -> void :
	await make_gui(true)

	var stick: Control = gui._o26f48c57

	assert_true(stick.is_visible_in_tree(), "the stick is up on touch")

	var inverse: Transform2D = gui.control.get_global_transform().affine_inverse()
	var resting: Rect2 = inverse * gui.hud.frame.get_global_rect()


	gui.hud._of3be4088(resting.position.x - 10.0)

	await wait_process_frames(2)

	var frame: Rect2 = gui.hud.frame.get_global_rect()

	assert_true(frame.position.x < stick.get_global_rect().end.x, "the frame reaches under the stick's column")
	assert_lt(stick.offset_bottom, gui._oa12f85f1, "the stick rises")
	assert_false(stick.get_global_rect().intersects(frame), "and stands clear above it")

	var lifted: float = stick.offset_bottom


	gui.hud._of3be4088( - gui.control.size.x * 0.5)

	await wait_process_frames(2)

	assert_gt(stick.offset_bottom, lifted, "it comes back down once the frame moves away")
	assert_eq(stick.offset_bottom, gui._oa12f85f1, "to where the scene put it")


func _o723ea619() -> void :
	await make_gui(true)

	var tracker: QuestTracker = gui.quest_tracker

	tracker._o4bb1408c(true)

	await wait_process_frames(2)

	var inverse: Transform2D = tracker.frame.get_parent().get_global_transform().affine_inverse()
	var stick: Rect2 = inverse * gui._o26f48c57.get_global_rect()
	var settled: Vector2 = tracker._oc9a09368(stick.position)

	assert_false(Rect2(settled, tracker.frame.size).intersects(stick), "the tracker settles off the stick")
	assert_true(tracker.frame in LessonTargets._ob1312bb4(), "and captions keep off the tracker")



func _o09de3559() -> void :
	await make_gui(false)

	var inventory: Control = LessonTargets._o2b136e48("inventory")

	ControlFlash.apply(inventory)

	var arrow: Node2D = ControlFlash._o54bb6f04(inventory)

	assert_not_null(arrow, "an arrow on a desktop")
	assert_almost_eq(absf(arrow.global_rotation), PI * 0.5, 0.01, "coming in from the side of the column")

	ControlFlash.stop(inventory)

	Platform._o8fc0f70e = true

	ControlFlash.apply(inventory)

	arrow = ControlFlash._o54bb6f04(inventory)

	assert_not_null(arrow, "an arrow on a touch screen too")
	assert_true(inventory.has_meta(ControlFlash._ob99b4f47), "with the pulse")

	var covers: Rect2 = ControlFlash._oe82eeac3(arrow.global_position, Vector2.DOWN.rotated(arrow.global_rotation), arrow.global_scale.y)

	assert_false(covers.intersects(inventory.get_global_rect()), "beside the button, not on it")

	ControlFlash.stop(inventory)


func _od8a1bd5b() -> void :
	await make_gui(false)

	watch_signals(gui)

	gui._of093bd8a("equip:bowoak,arrow")

	assert_signal_emitted_with_parameters(gui, "equip_requested", [["bowoak", "arrow"]])
	assert_null(ControlFlash._o54bb6f04(LessonTargets._o2b136e48("inventory")), "no arrow")



func _oce7f7d88() -> void :
	await make_gui(false)

	var tracker: QuestTracker = gui.quest_tracker

	NetEvents.quest_tracked.emit([])

	assert_eq(tracker.tracked_key, "", "nothing to show before the journal has the tutorial")

	gui.quests._od2f5c703([{"key": "tutorial", "stage": 0, "finished": false}])

	assert_eq(tracker.tracked_key, "tutorial", "its row arriving puts it on the tracker")
	assert_true(tracker._oe76e6a1e(), "as a quest to show")

	NetEvents.quest_tracked.emit([])

	assert_eq(tracker.tracked_key, "tutorial", "an empty list again keeps it")

	gui.quests._o5bd42967({"key": "tutorial", "stage": 9, "finished": true})
	NetEvents.quest_tracked.emit([])

	await wait_seconds(QuestTracker._o03db6d28 + 0.2)

	assert_eq(tracker.tracked_key, "", "once it is finished, nothing stands in for the empty list")




func _of94a797d() -> void :
	await make_gui(false)

	var path_player: CameraPathPlayer = _o225f7b99(QuestStageData.new())
	var transition: Transition = path_player.get_transition()


	transition.start_from_black = true

	path_player._o612f6ec2()

	assert_true(gui.darken_overlay.visible, "the band is covered before anything is revealed")
	assert_eq(gui.darken_overlay.color.a, 1.0, "at full black from the first frame")

	transition.start(false, true)

	await _o47393638(path_player, transition.animation.get_animation(&"transition_to_alpha_fast").length, "reveal")

	path_player.game.free()



func _ocfb46388() -> void :
	await make_gui(false)

	for lift in ["fail-safe", "quests", "teleport"]:
		var stages: QuestStageData = QuestStageData.new()
		var path_player: CameraPathPlayer = _o225f7b99(stages)
		var transition: Transition = path_player.get_transition()
		var seconds: float = Transition._o6afd11f9

		assert_true(path_player._o8280e77b(), "%s: the black is held for the quests" % lift)
		assert_true(gui.darken_overlay.visible, "%s: the band is covered" % lift)
		assert_eq(gui.darken_overlay.color.a, 1.0, "%s: at full black" % lift)


		if lift == "fail-safe":
			path_player._oad1ea379(CameraPathPlayer._o839c4b82 + 1.0)

		elif lift == "quests":
			stages.received = true
			seconds = CameraPathPlayer._of6aefe2d
			path_player._oad1ea379(0.1)

		else:
			transition.start(false)
			seconds = transition.animation.get_animation(&"transition_to_alpha").length

		assert_false(path_player.black_held, "%s: let go" % lift)

		await _o47393638(path_player, seconds, lift)

		path_player.game.free()



func _oe9ac20b3() -> void :
	await make_gui(false)

	var stages: QuestStageData = _oeb08e308._od32b99a6(-1)

	stages.definitions.tutorial.stages[0]["camera"] = {"enter": "gullhaven_arrival"}
	stages.received = true

	_oeb08e308._o5ee0127f(stages, 0)

	var path_player: CameraPathPlayer = _o225f7b99(stages)
	var transition: Transition = path_player.get_transition()
	var raw: Dictionary = Utils.parse_file(_oeb08e308._ob4e76982)

	path_player.paths = CameraPathPlayer._o6d266805(raw)
	path_player.fades = CameraPathPlayer._o933c522a(raw)
	path_player.character = "tester"
	CameraPathPlayer._o492dc419.clear()

	assert_true(path_player._o8280e77b(), "the black is held for the arrival")

	path_player.play("gullhaven_arrival")

	assert_false(gui.darken_overlay.visible, "nothing over the world as the path opens")
	assert_false(gui.visible, "the path holds the HUD")

	await wait_seconds(0.3)

	assert_lt(transition.colour_rect.color.a, 1.0, "the world is already fading in")
	assert_false(gui.darken_overlay.visible, "still nothing over it")
	assert_false(gui.visible, "and the HUD stays held through the path")

	CameraPathPlayer._o492dc419.clear()
	path_player.game.free()



func _o72798d83() -> void :
	await make_gui(false)

	gui._o46f5fd55(true)

	assert_true(gui.darken_overlay.visible, "the band is covered with no panel open")
	assert_eq(gui.darken_overlay.color.a, 1.0, "at full black")

	gui.disclaimer_prompt._ob43a8916()

	assert_true(gui.darken_overlay.visible, "and with a panel open")
	assert_eq(gui.darken_overlay.color.a, 1.0, "still at full black")
	assert_lt(gui.darken_overlay.get_index(), gui.disclaimer_prompt.get_index(), "under the panel")

	var game: GameBase = _oeb08e308._ofd77f1e3(self, Vector2i(1573, 114))
	var path_player: CameraPathPlayer = CameraPathPlayer.new()

	game.set("interface", gui)
	path_player.game = game
	path_player.black_held = true
	path_player.stages = QuestStageData.new()

	game.add_child(path_player)
	path_player.set_process(false)
	path_player._oad1ea379(CameraPathPlayer._o839c4b82 + 1.0)

	assert_true(path_player.black_held, "a setup panel open keeps the wait going")

	gui._o46f5fd55(false)
	gui.disclaimer_prompt.handle_dismiss_pressed()

	assert_false(gui.darken_overlay.visible, "the band shows again")

	game.free()




func _o225f7b99(stages: QuestStageData) -> CameraPathPlayer:
	var game: GameBase = _oeb08e308._ofd77f1e3(self, Vector2i(1573, 114))
	var path_player: CameraPathPlayer = CameraPathPlayer.new()
	var transition: Transition = (load("res://scenes/transition.tscn") as PackedScene).instantiate() as Transition

	game.add_child(transition)
	game.set("transition", transition)
	game.set("interface", gui)
	(game.get("camera") as Camera2D).make_current()


	transition.colour_rect.color = Color(0, 0, 0, 1)
	transition.colour_rect.show()

	path_player.game = game
	path_player.stages = stages

	game.add_child(path_player)
	path_player.set_process(false)

	return path_player







func _o47393638(path_player: CameraPathPlayer, seconds: float, lift: String) -> void :
	var transition: Transition = path_player.get_transition()
	var reveal: float = seconds * CameraPathPlayer._oa1b7d577

	assert_false(gui.darken_overlay.visible, "%s: nothing over the world as the fade starts" % lift)
	assert_false(gui.visible, "%s: the HUD held hidden" % lift)

	await wait_seconds(reveal * 0.6)

	assert_lt(transition.colour_rect.color.a, 1.0, "%s: the world is already fading in" % lift)
	assert_gt(transition.colour_rect.color.a, 0.0, "%s: and not yet clear" % lift)
	assert_false(gui.darken_overlay.visible, "%s: still nothing over it" % lift)
	assert_false(gui.visible, "%s: the HUD still hidden before mid-fade" % lift)

	await wait_seconds(reveal * 0.4 + 0.1)

	assert_true(gui.visible, "%s: the HUD back from mid-fade" % lift)
	assert_false(gui.darken_overlay.visible, "%s: with nothing over it" % lift)
