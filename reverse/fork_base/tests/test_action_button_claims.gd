extends GutTest













var gui: GUI


var astern_presses: int = 0






const _o4767753f: float = 2.0


const _o975a583f: int = 0






func _o7594f807() -> void :
	var scene: PackedScene = load("res://scenes/gui/gui.tscn") as PackedScene

	gui = scene.instantiate() as GUI

	_o57cdab87(gui)

	gui.action_buttons.touch.visible = true
	gui.action_buttons._o6c1f298a(true, false)
	gui.action_buttons.astern_pressed.connect(handle_astern_pressed)

	astern_presses = 0

	await wait_process_frames(2)


func handle_astern_pressed() -> void :
	astern_presses += 1


func _o474fceb7() -> Rect2:
	var button: TouchScreenButton = gui.action_buttons.astern_touch
	var transform: Transform2D = button.get_global_transform_with_canvas()

	return Rect2(transform.origin, button.texture_normal.get_size() * transform.get_scale())


func _o1f346937(control: Control) -> Rect2:
	var transform: Transform2D = control.get_global_transform_with_canvas()

	return Rect2(transform.origin, control.size * transform.get_scale())


func tap(point: Vector2) -> void :
	for pressed in [true, false]:
		var touch: InputEventScreenTouch = InputEventScreenTouch.new()

		touch.index = _o975a583f
		touch.position = point
		touch.pressed = pressed

		gui.get_viewport().push_input(touch, true)


func _of3608efc() -> void :
	var gear: Rect2 = _o474fceb7()
	var column: Rect2 = _o1f346937(gui.sidebar.container)
	var shared: Rect2 = gear.intersection(column)

	gut.p("gear %s, sidebar cluster %s, shared %s" % [gear, column, shared])

	assert_true(shared.has_area(), "the gear should sit partly under the sidebar at the shipped layout")


	if not shared.has_area():
		return

	var point: Vector2 = shared.get_center()

	assert_true(gui.action_buttons._oaab638d5(point), "the sidebar should claim a tap it is drawn over")

	tap(point)

	assert_eq(astern_presses, 0, "a tap on the sidebar should not flip the gear")


func _o430cd2a2() -> void :
	var gear: Rect2 = _o474fceb7()
	var point: Vector2 = Vector2(gear.get_center().x, gear.end.y - _o4767753f)

	assert_false(gui.action_buttons._oaab638d5(point), "nothing should be drawn over the gear bottom")

	tap(point)

	assert_eq(astern_presses, 1, "a tap on the gear should flip it once")


func _o8dac90cd() -> void :
	for button in gui.action_buttons._od1d9dd48():
		var transform: Transform2D = button.get_global_transform_with_canvas()
		var centre: Vector2 = transform * (button.texture_normal.get_size() * 0.5)


		if button == gui.action_buttons.astern_touch:
			continue

		assert_false(gui.action_buttons._oaab638d5(centre), "%s should be clear" % button.name)
