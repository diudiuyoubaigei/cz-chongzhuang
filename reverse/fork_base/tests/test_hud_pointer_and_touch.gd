extends GutTest














var gui: GUI
var router: TouchTapRouter


var panel: Panel


var uncovered: Dictionary = {}






func _o7594f807() -> void :
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	await wait_process_frames(4)

	router = gui.get_node("Touch Tap Router") as TouchTapRouter

	panel = Panel.new()
	panel.position = Vector2(300.0, 150.0)
	panel.size = Vector2(120.0, 80.0)
	gui.control.add_child(panel)

	await wait_process_frames(2)


func _o8d502f94() -> void :
	Cursor._od2ff3339()

	for control in uncovered:

		if is_instance_valid(control):
			control.mouse_filter = uncovered[control]

	uncovered.clear()




func _o1eb525d7(control: Control) -> Vector2:
	return control.get_global_transform_with_canvas() * (control.size * 0.5)




func _o92c58127(point: Vector2) -> void :
	var motion: InputEventMouseMotion = InputEventMouseMotion.new()

	motion.position = point
	motion.global_position = point

	get_viewport().push_input(motion, true)

	await wait_process_frames(2)

	var hovered: Control = get_viewport().gui_get_hovered_control()


	if hovered != null and not gui.is_ancestor_of(hovered) and not uncovered.has(hovered):
		uncovered[hovered] = hovered.mouse_filter
		hovered.mouse_filter = Control.MOUSE_FILTER_IGNORE

		await _o92c58127(point)


func _o96473840() -> void :
	var strip: Control = gui.top_buttons
	var transform: Transform2D = strip.get_global_transform_with_canvas()
	var point: Vector2 = transform * Vector2(4.0, strip.size.y * 0.5)
	var picked: Control = ControlPicker._ob780c487(gui, point)

	assert_eq(strip.mouse_filter, Control.MOUSE_FILTER_IGNORE, "the strip itself ignores the mouse")
	assert_true(picked == null or not ControlPicker._ob4edb5ef(picked, gui), 
		"nothing at the strip's empty end stops the click (picked %s)" % [picked])


func _o479404de() -> void :
	await _o92c58127(_o1eb525d7(panel))

	assert_eq(get_viewport().gui_get_hovered_control(), panel, "the mouse is on the panel")
	assert_true(ControlPicker._o09834644(panel), "the panel keeps it")
	assert_false(ControlPicker._o09834644(gui.control), "the open world under the root does not")
	assert_false(ControlPicker._o09834644(null), "nor does nothing at all")


func _o08cd8ca8() -> void :
	var entity_router: EntityInputRouter = EntityInputRouter.new()
	var saved_touch: bool = Platform._o8fc0f70e

	Platform._o8fc0f70e = false

	_o57cdab87(entity_router)

	Cursor._o32cb5c09("sword", "mob-1", "Rat", 5, 5)

	await _o92c58127(_o1eb525d7(panel))

	entity_router.update_hover()

	Platform._o8fc0f70e = saved_touch

	assert_eq(Cursor._ode739e02, "hand", "the attack cursor does not show over the panel")
	assert_true(Cursor.entities_hovered.is_empty(), "nothing in the world stays hovered")


func _o41bf157d() -> void :
	await _o92c58127(_o1eb525d7(panel))

	assert_true(gui._o9ca3c693(), "a wheel over a panel or popup stays with it")


func _od0427fea() -> void :
	var button: TextureButton = gui.zoom_in

	button.show()

	await wait_process_frames(2)

	watch_signals(button)

	var point: Vector2 = _o1eb525d7(button)

	assert_true(router.press(1, point), "the zoom button takes the second finger")
	assert_signal_emitted(button, "button_down", "held down while the finger is on it")

	router.release(1, point)

	assert_signal_emitted(button, "button_up", "let up as the finger lifts")
	assert_signal_emitted(button, "pressed", "and pressed")


func _o964ff099() -> void :
	gui.hud.show()

	await wait_process_frames(2)

	var orb: OrbElement = gui.hud.run_orb

	watch_signals(orb)

	router.press(1, _o1eb525d7(orb))
	router.release(1, _o1eb525d7(orb))

	assert_signal_emitted(orb, "orb_pressed", "the run orb toggles sprint")


func _o4959f632() -> void :
	var button: TextureButton = gui.zoom_in
	var landing: InputEventScreenTouch = InputEventScreenTouch.new()

	button.show()

	await wait_process_frames(2)

	watch_signals(button)

	landing.index = 0
	landing.pressed = true
	landing.position = _o1eb525d7(button)

	router.mouse_finger = -1
	router._input(landing)

	assert_signal_not_emitted(button, "button_down", "the first finger reaches the button as the mouse")

	router.forget_fingers()



func _o89169f07() -> void :
	var button: TextureButton = gui.zoom_in
	var landing: InputEventScreenTouch = InputEventScreenTouch.new()
	var again: InputEventScreenTouch = InputEventScreenTouch.new()

	button.show()

	await wait_process_frames(2)

	watch_signals(button)

	landing.index = 0
	landing.pressed = true
	landing.position = _o1eb525d7(button)
	again.index = 0
	again.pressed = true
	again.long_press = true
	again.position = _o1eb525d7(button)

	router.mouse_finger = -1
	router._input(landing)
	router._input(again)

	assert_signal_not_emitted(button, "button_down", "the resting finger presses nothing more")
	assert_true(router.held.is_empty(), "and holds nothing to lift")

	router.forget_fingers()


func _obc6905a2() -> void :
	panel.queue_free()

	await wait_process_frames(2)

	assert_false(router.press(1, Vector2(360.0, 190.0)), "the ground keeps the second finger")
