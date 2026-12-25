extends GutTest














var buttons: ActionButtons






func _o7594f807() -> void :
	var gui: GUI = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	buttons = gui.action_buttons
	buttons._o37796f4e(null)
	buttons._o87d1b70b(true)


func _odbf9053f() -> Area2D:
	var zone: Area2D = autofree(Area2D.new())

	zone.set_meta("zone_id", "stove")

	return zone


func _of7a1251e(path: String) -> Entity:
	return autofree((load(path) as PackedScene).instantiate()) as Entity


func _o085ce815() -> void :
	assert_eq(buttons._o876ad94c, ActionButtons._oedea90b6, "the rod has the button")
	assert_true(buttons._oa0d4f61e(), "and a press casts")


func _o5ec67db7() -> void :
	buttons._o37796f4e(_odbf9053f())

	assert_eq(buttons._o876ad94c, ActionButtons._o49e6bef6, "the stove has the button")
	assert_false(buttons._oa0d4f61e(), "and a press uses it")


func _o8fbfbe16() -> void :
	buttons._o37796f4e(_of7a1251e("res://scenes/entities/npc.tscn"))

	assert_eq(buttons._o876ad94c, ActionButtons._o49e6bef6, "the NPC has the button")


func _oee935b49() -> void :
	buttons._o37796f4e(_odbf9053f())
	buttons._o37796f4e(null)

	assert_eq(buttons._o876ad94c, ActionButtons._oedea90b6, "the rod has it again")


func _obad7da45() -> void :
	buttons._o87d1b70b(true, true)
	buttons._o37796f4e(_odbf9053f())

	assert_eq(buttons._o876ad94c, ActionButtons._oedea90b6, "the line keeps the button")


func _oab2d2b84() -> void :
	buttons._o37796f4e(_of7a1251e("res://scenes/entities/boat.tscn"))

	assert_eq(buttons._o876ad94c, ActionButtons._o49e6bef6, "the hull has the button")
	assert_false(buttons._oa0d4f61e(), "and a press boards it or takes its helm")


func _oa76c3439() -> void :
	var door: Area2D = _odbf9053f()

	door.set_meta("zone_type", FreeMovementController._o15f87026)
	buttons._o37796f4e(door)

	assert_eq(buttons._o876ad94c, ActionButtons._o49e6bef6, "the door has the button")


func _o0036a23e() -> void :
	buttons._o87d1b70b(false)
	buttons._o37796f4e(_odbf9053f())

	assert_eq(buttons._o876ad94c, ActionButtons._o49e6bef6)


func _odb57296b() -> void :
	for target in ActionButtons._od864386d:
		var touch_target: String = target + LessonRunner._o0d6c9b87

		assert_eq(LessonTargets.resolve(touch_target), touch_target, "the cluster for " + target)
		assert_eq(LessonTargets._o9763d3b7(touch_target), "", "saying the step's own words")


func _o8ba3e793() -> void :
	buttons._o37796f4e(_odbf9053f())

	for target in ActionButtons._od864386d:
		var touch_target: String = target + LessonRunner._o0d6c9b87

		assert_eq(LessonTargets.resolve(touch_target), FishingCast._ofae2f71b, "the water for " + target)
		assert_eq(LessonTargets._o9763d3b7(touch_target), ActionButtons._o60aa2892, "tap the water")

	buttons._o37796f4e(null)

	assert_eq(LessonTargets.resolve("fishing" + LessonRunner._o0d6c9b87), "fishing" + LessonRunner._o0d6c9b87, "back on the rod")


func _o16fd3b06() -> void :
	buttons.desktop.visible = false
	buttons._oae9e9573()

	assert_eq(LessonTargets.resolve("boat:fish"), FishingCast._ofae2f71b, "the water on a pad")

	buttons.desktop.visible = true
	buttons._oae9e9573()

	assert_eq(LessonTargets.resolve("boat:fish"), "boat:fish", "the button on a pointer")
