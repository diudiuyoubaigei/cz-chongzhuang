class_name LongPress

extends Timer














var on_hold: Callable


var _o55c5c829: Vector2


var _odc09f3c9: Vector2


var held: bool = false






const _oe2e58488: float = 0.45


const _o3be843b7: float = 10.0


const _o5ee3c7d4: StringName = &"LongPress"












static func watch(control: Control, callback: Callable) -> LongPress:
	var press: LongPress = control.get_node_or_null(NodePath(_o5ee3c7d4)) as LongPress


	if press != null:
		press.on_hold = callback

		return press

	press = LongPress.new()
	press.name = _o5ee3c7d4
	press.on_hold = callback
	press.one_shot = true
	press.wait_time = _oe2e58488

	control.add_child(press)
	control.gui_input.connect(press.handle_input.bind(control))
	press.timeout.connect(press.handle_timeout)

	return press






static func _obc653593(control: Control) -> bool:

	if not Finger._o11ffa47b():
		return true

	var press: LongPress = control.get_node_or_null(NodePath(_o5ee3c7d4)) as LongPress

	return press != null and press.held






func handle_input(event: InputEvent, control: Control) -> void :

	if event is InputEventScreenTouch and Finger._o7ee905de(event):
		var touch: InputEventScreenTouch = event as InputEventScreenTouch



		if touch.pressed and touch.long_press:
			return

		_o4b86e30c(touch.pressed, touch.position, control.get_global_transform() * touch.position, control)


	elif event is InputEventMouseButton and Finger._o7ee905de(event)\
	and (event as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
		var button: InputEventMouseButton = event as InputEventMouseButton

		_o4b86e30c(button.pressed, button.position, button.global_position, control)

	elif event is InputEventScreenDrag or event is InputEventMouseMotion:
		var moved: Vector2 = (event as InputEventScreenDrag).position if event is InputEventScreenDrag\
		else (event as InputEventMouseMotion).position


		if not is_stopped() and moved.distance_to(_o55c5c829) > _o3be843b7:
			stop()







func _o4b86e30c(pressed: bool, local: Vector2, at: Vector2, control: Control) -> void :


	if not pressed and held:
		control.accept_event()

		return


	if not pressed:
		stop()

		return

	held = false
	_o55c5c829 = local
	_odc09f3c9 = at

	start()


func handle_timeout() -> void :
	var button: BaseButton = get_parent() as BaseButton

	held = true



	if button != null and not button.disabled:
		button.disabled = true
		button.disabled = false


	if on_hold.is_valid():
		on_hold.call(_odc09f3c9)
