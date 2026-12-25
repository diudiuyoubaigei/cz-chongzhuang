extends GutTest
















var viewport: SubViewport


var gui: GUI


var hud: HousingHUD



var presses: Array[bool] = []


var saved_touch: bool = false
var _od34b0cc7: bool = false






const _o2ecfcdc0: float = 60.0


const _o633a990c: int = 6





func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	_od34b0cc7 = Finger.pressed_by_finger
	presses.clear()

func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch
	Finger.pressed_by_finger = _od34b0cc7




func _o0c7c4caf(touch_screen: bool) -> void :
	Platform._o8fc0f70e = touch_screen

	viewport = SubViewport.new()
	viewport.size = Vector2i(1280, 720)

	add_child_autofree(viewport)

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	viewport.add_child(gui)

	hud = gui.housing_hud

	hud._o1abd56e3("Someone", true, false)
	hud.set_build_mode(true)

	for frame in 4:
		await get_tree().process_frame

	while hud.is_building:
		await get_tree().process_frame

	await get_tree().process_frame


func _o6a7e29fc() -> bool:
	var bar: VScrollBar = hud.scroll_container.get_v_scroll_bar()

	return bar.max_value - bar.page > _o2ecfcdc0 * 3.0



func _o9a452adb() -> Vector2:
	var area: Rect2 = hud.scroll_container.get_global_rect()

	for entry in hud.elements_list.find_children("*", "BaseButton", true, false):
		var middle: Vector2 = (entry as Control).get_global_rect().get_center()

		if area.has_point(middle):
			(entry as BaseButton).pressed.connect( func() -> void : presses.append(hud.catalog_scrolling))

			return middle

	return Vector2(-1, -1)




func send(event: InputEvent) -> void :
	Finger.note(event)
	viewport.push_input(event, true)

	await get_tree().process_frame






func button(pressed: bool, at: Vector2, copied: bool) -> InputEventMouseButton:
	var event: InputEventMouseButton = InputEventMouseButton.new()

	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = pressed
	event.button_mask = MOUSE_BUTTON_MASK_LEFT if pressed else 0
	event.position = at
	event.global_position = at
	event.device = InputEvent.DEVICE_ID_EMULATION if copied else 0

	return event






func motion(at: Vector2, step: Vector2, copied: bool) -> InputEventMouseMotion:
	var event: InputEventMouseMotion = InputEventMouseMotion.new()

	event.button_mask = MOUSE_BUTTON_MASK_LEFT
	event.relative = step
	event.position = at
	event.global_position = at
	event.device = InputEvent.DEVICE_ID_EMULATION if copied else 0

	return event






func touch(pressed: bool, at: Vector2, copied: bool) -> InputEventScreenTouch:
	var event: InputEventScreenTouch = InputEventScreenTouch.new()

	event.index = 0
	event.pressed = pressed
	event.position = at
	event.device = InputEvent.DEVICE_ID_EMULATION if copied else 0

	return event






func drag(at: Vector2, step: Vector2, copied: bool) -> InputEventScreenDrag:
	var event: InputEventScreenDrag = InputEventScreenDrag.new()

	event.index = 0
	event.relative = step
	event.position = at
	event.device = InputEvent.DEVICE_ID_EMULATION if copied else 0

	return event





func _o7e173abf(at: Vector2, distance: float) -> void :
	var step: Vector2 = Vector2(0, - distance / _o633a990c)

	await send(button(true, at, true))
	await send(touch(true, at, false))

	for i in (_o633a990c if distance > 0.0 else 0):
		at += step

		await send(motion(at, step, true))
		await send(drag(at, step, false))

	await send(button(false, at, true))
	await send(touch(false, at, false))





func _o78767f75(at: Vector2, distance: float) -> void :
	var step: Vector2 = Vector2(0, - distance / _o633a990c)

	await send(touch(true, at, true))
	await send(button(true, at, false))

	for i in (_o633a990c if distance > 0.0 else 0):
		at += step

		await send(drag(at, step, true))
		await send(motion(at, step, false))

	await send(touch(false, at, true))
	await send(button(false, at, false))


func _o33973ae7() -> void :
	for frame in 30:
		await get_tree().process_frame




func _of085e643() -> void :
	Platform._o8fc0f70e = false

	assert_true(Finger._o7ee905de(touch(true, Vector2.ZERO, false)), "a touch is a finger")
	assert_true(Finger._o7ee905de(button(true, Vector2.ZERO, true)), "and so is its mouse copy")
	assert_false(Finger._o7ee905de(button(true, Vector2.ZERO, false)), "a mouse button is a mouse")
	assert_false(Finger._o7ee905de(touch(true, Vector2.ZERO, true)), "and so is its touch copy")

	var wheel: InputEventMouseButton = InputEventMouseButton.new()

	wheel.button_index = MOUSE_BUTTON_WHEEL_DOWN
	wheel.pressed = true

	assert_false(Finger._o7ee905de(wheel), "the wheel is a mouse")

	Finger.note(button(true, Vector2.ZERO, true))
	Finger.note(touch(true, Vector2.ZERO, false))

	assert_true(Finger._o11ffa47b(), "a finger press is remembered as one")

	Finger.note(touch(true, Vector2.ZERO, true))
	Finger.note(button(true, Vector2.ZERO, false))

	assert_false(Finger._o11ffa47b(), "and a mouse press as a mouse")

	Platform._o8fc0f70e = true

	assert_true(Finger._o11ffa47b(), "a phone has only fingers")




func _of213ca9d() -> void :
	await _o0c7c4caf(false)

	if not _o6a7e29fc():
		pending("the fixture catalog is too short to scroll")
		return

	var at: Vector2 = _o9a452adb()
	var wheel: InputEventMouseButton = InputEventMouseButton.new()

	wheel.button_index = MOUSE_BUTTON_WHEEL_DOWN
	wheel.pressed = true
	wheel.factor = 1.0
	wheel.position = at
	wheel.global_position = at

	hud.scroll_container.scroll_vertical = int(_o2ecfcdc0)

	await send(wheel)

	assert_gt(hud.scroll_container.scroll_vertical, int(_o2ecfcdc0), "down shows lower rows")

	var before: int = hud.scroll_container.scroll_vertical

	wheel.button_index = MOUSE_BUTTON_WHEEL_UP

	await send(wheel)

	assert_lt(hud.scroll_container.scroll_vertical, before, "and up comes back")



func _o65e598ea() -> void :
	await _o0c7c4caf(false)

	if not _o6a7e29fc():
		pending("the fixture catalog is too short to scroll")
		return

	var at: Vector2 = _o9a452adb()
	var pan: InputEventPanGesture = InputEventPanGesture.new()

	pan.position = at
	pan.delta = Vector2(0, 4)

	await send(button(false, at, false))

	hud.scroll_container.scroll_vertical = int(_o2ecfcdc0)

	for i in 5:
		await send(pan)

	assert_gt(hud.scroll_container.scroll_vertical, int(_o2ecfcdc0), "a delta down shows lower rows")


func _o564a1645() -> void :
	await _o0c7c4caf(true)

	if not _o6a7e29fc():
		pending("the fixture catalog is too short to scroll")
		return

	hud.scroll_container.scroll_vertical = int(_o2ecfcdc0)

	await _o7e173abf(_o9a452adb(), _o2ecfcdc0)
	await _o33973ae7()

	assert_gt(hud.scroll_container.scroll_vertical, int(_o2ecfcdc0), "pulling up shows lower rows")
	assert_false(presses.has(false), "and the lift is no tap")



func _o9205ded1() -> void :
	await _o0c7c4caf(false)

	if not _o6a7e29fc():
		pending("the fixture catalog is too short to scroll")
		return

	hud.scroll_container.scroll_vertical = int(_o2ecfcdc0)

	await _o7e173abf(_o9a452adb(), _o2ecfcdc0)
	await _o33973ae7()

	assert_gt(hud.scroll_container.scroll_vertical, int(_o2ecfcdc0), "pulling up shows lower rows")
	assert_false(presses.has(false), "and the lift is no tap")


func _o4b02b07b() -> void :
	await _o0c7c4caf(false)

	if not _o6a7e29fc():
		pending("the fixture catalog is too short to scroll")
		return

	hud.scroll_container.scroll_vertical = int(_o2ecfcdc0)

	await _o78767f75(_o9a452adb(), _o2ecfcdc0)
	await _o33973ae7()

	assert_gt(hud.scroll_container.scroll_vertical, int(_o2ecfcdc0), "pulling up shows lower rows, as under a finger")
	assert_false(presses.has(false), "and the release is no click")

	hud._oa003b617()
	presses.clear()

	await _o78767f75(_o9a452adb(), 0.0)

	assert_eq(presses, [false] as Array[bool], "a click is still a click")





func _oe1077759() -> void :
	Platform._o8fc0f70e = false

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	var bag: Inventory = gui.inventory

	bag._obb391281([])
	bag.set_slot({"index": 0, "key": "stick", "count": 5, "tab": 0, "locked": false, "durability": -1, "enchantments": {}})

	var slot: SlotElement = bag.grid.get_child(0) as SlotElement
	var finger: InputEventMouseButton = button(true, Vector2.ZERO, true)

	Finger.note(finger)
	bag._od28dffb2(finger, slot)

	assert_ne(bag.scroll.mouse_filter, Control.MOUSE_FILTER_IGNORE, "a finger leaves the list to scroll")
	assert_false(slot.hold_timer.is_stopped(), "and starts the hold")
	assert_null(slot._get_drag_data(Vector2.ZERO), "so a swipe lifts nothing before the hold")

	slot.hold_timer.stop()
	bag.hold_timer.stop()
	bag.apply_mouse_filter(Control.MOUSE_FILTER_PASS)

	var mouse: InputEventMouseButton = button(true, Vector2.ZERO, false)

	Finger.note(mouse)
	bag._od28dffb2(mouse, slot)

	assert_eq(bag.scroll.mouse_filter, Control.MOUSE_FILTER_IGNORE, "a mouse holds the list still")
	assert_false(Finger._o11ffa47b(), "and lifts the item at once, with no hold to wait for")
