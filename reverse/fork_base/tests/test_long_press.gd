extends GutTest















var control: Control


var holds: Array[Vector2] = []


var saved_touch_screen: bool = false






const _o53a3dddf: Vector2 = Vector2(100, 50)
const _o2a5694ad: Vector2 = Vector2(8, 6)


const _o17505527: int = 128


const _o6bc68b9e: String = "res://resources/party_member_element.tscn"
const _o8b4bbce3: String = "res://resources/friend_request_element.tscn"
const _o1a8c4c9b: String = "res://resources/chat/chat_player_element.tscn"








func _o7594f807() -> void :
	saved_touch_screen = Platform._o8fc0f70e

	control = Control.new()
	control.position = _o53a3dddf
	control.size = Vector2(64, 24)

	add_child_autofree(control)

	holds.clear()


func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch_screen




func _o9c0eb669(position: Vector2) -> void :
	holds.append(position)




func _o45088bd2(position: Vector2) -> void :
	holds.append_array([position, position])





func click(pressed: bool) -> InputEventMouseButton:
	var event: InputEventMouseButton = InputEventMouseButton.new()

	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = pressed
	event.position = _o53a3dddf + _o2a5694ad
	event.global_position = _o53a3dddf + _o2a5694ad

	return event






func _o1e3d032a(own: CanvasLayer) -> Array[CanvasLayer]:
	var hidden: Array[CanvasLayer] = []

	for node in get_tree().root.find_children("*", "CanvasLayer", true, false):
		var layer: CanvasLayer = node as CanvasLayer


		if layer == own or not layer.visible:
			continue

		layer.visible = false
		hidden.append(layer)

	return hidden





func touch(pressed: bool, position: Vector2 = _o2a5694ad) -> InputEventScreenTouch:
	var event: InputEventScreenTouch = InputEventScreenTouch.new()

	event.pressed = pressed
	event.position = position

	return event




func _of9384c8c() -> void :
	var press: LongPress = LongPress.watch(control, _o9c0eb669)

	assert_same(LongPress.watch(control, _o45088bd2), press, "the same watcher")
	assert_eq(control.get_child_count(), 1, "the only one")
	assert_eq(press.wait_time, LongPress._oe2e58488, "on the shared hold")

	control.gui_input.emit(touch(true))
	press.timeout.emit()

	assert_eq(holds.size(), 2, "taking the new callable")




func _o5201b161() -> void :
	var press: LongPress = LongPress.watch(control, _o9c0eb669)

	control.gui_input.emit(touch(true))

	assert_false(press.is_stopped(), "the clock runs while the finger rests")

	await wait_until( func() -> bool: return not holds.is_empty(), LongPress._oe2e58488 * 4.0, "the hold is raised")

	assert_eq(holds, [_o53a3dddf + _o2a5694ad] as Array[Vector2], "where the touch landed")



func _of04f20ab() -> void :
	var press: LongPress = LongPress.watch(control, _o9c0eb669)
	var drift: InputEventScreenDrag = InputEventScreenDrag.new()

	control.gui_input.emit(touch(true))
	control.gui_input.emit(touch(false))

	assert_true(press.is_stopped(), "a lift stops the clock")

	control.gui_input.emit(touch(true))

	drift.position = _o2a5694ad + Vector2(LongPress._o3be843b7 - 1.0, 0)
	control.gui_input.emit(drift)

	assert_false(press.is_stopped(), "a drift inside the threshold keeps it running")

	drift.position = _o2a5694ad + Vector2(0, LongPress._o3be843b7 + 1.0)
	control.gui_input.emit(drift)

	assert_true(press.is_stopped(), "a drag past it stops the clock")
	assert_true(holds.is_empty(), "and nothing is raised")



func _ocd906829() -> void :
	var press: LongPress = LongPress.watch(control, _o9c0eb669)
	var again: InputEventScreenTouch = touch(true)

	again.long_press = true

	control.gui_input.emit(touch(true))
	press.stop()
	press.timeout.emit()
	control.gui_input.emit(again)

	assert_true(press.held, "the hold stands")
	assert_true(press.is_stopped(), "and its clock does not run again")
	assert_eq(holds.size(), 1, "raised once")


func _o55e84820() -> void :
	var press: LongPress = LongPress.watch(control, _o9c0eb669)
	var button: InputEventMouseButton = InputEventMouseButton.new()

	button.button_index = MOUSE_BUTTON_LEFT
	button.pressed = true
	button.position = _o2a5694ad
	button.global_position = _o53a3dddf + _o2a5694ad

	Platform._o8fc0f70e = false
	control.gui_input.emit(button)

	assert_true(press.is_stopped(), "a held mouse button is no touch")

	Platform._o8fc0f70e = true
	control.gui_input.emit(button)

	assert_false(press.is_stopped(), "the press a touch is emulated as starts the clock")

	press.timeout.emit()

	assert_eq(holds, [_o53a3dddf + _o2a5694ad] as Array[Vector2], "and raises the hold where it landed")




func _oaec336ce() -> void :
	var layer: CanvasLayer = CanvasLayer.new()
	var button: Button = Button.new()

	layer.layer = _o17505527
	button.position = _o53a3dddf
	button.size = Vector2(64, 24)

	add_child_autofree(layer)
	layer.add_child(button)

	var press: LongPress = LongPress.watch(button, _o9c0eb669)
	var hidden: Array[CanvasLayer] = _o1e3d032a(layer)

	Platform._o8fc0f70e = true
	watch_signals(button)

	button.get_viewport().push_input(click(true), true)
	button.get_viewport().push_input(click(false), true)

	assert_signal_emit_count(button, "pressed", 1, "a lift before the hold is a tap")

	button.get_viewport().push_input(click(true), true)
	press.timeout.emit()
	button.get_viewport().push_input(click(false), true)

	for other in hidden:
		other.visible = true

	assert_eq(holds.size(), 1, "the hold is raised")
	assert_signal_emit_count(button, "pressed", 1, "and the lift that ends it is no tap")
	assert_ne(button.get_draw_mode(), BaseButton.DRAW_PRESSED, "nor is the button left drawn pressed")




func _o95dba90a() -> void :
	var member: PartyMemberElement = (load(_o6bc68b9e) as PackedScene).instantiate() as PartyMemberElement
	var request: FriendRequestElement = (load(_o8b4bbce3) as PackedScene).instantiate() as FriendRequestElement
	var contact: ChatPlayerElement = (load(_o1a8c4c9b) as PackedScene).instantiate() as ChatPlayerElement

	add_child_autofree(member)
	add_child_autofree(request)
	add_child_autofree(contact)

	watch_signals(member)
	watch_signals(request)
	watch_signals(contact)

	for row in [member, request, contact]:
		var press: LongPress = (row as Node).get_node(NodePath(LongPress._o5ee3c7d4)) as LongPress

		(row as Control).gui_input.emit(touch(true))
		press.timeout.emit()

	assert_signal_emitted(member, "context_requested", "the party member asks for its menu")
	assert_signal_emitted(request, "context_requested", "so does the friend request")
	assert_eq(get_signal_parameters(contact, "context_requested"), [contact], "and the whisper contact")
