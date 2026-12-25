class_name TouchTapRouter

extends Node












var layer: Node


var mouse_finger: int = -1


var held: Dictionary = {}


var _od8644cac: Dictionary = {}








func _init(interface_layer: Node = null) -> void :
	layer = interface_layer
	name = "Touch Tap Router"






func press(index: int, point: Vector2) -> bool:
	var target: Control = _o98983dbb(point)


	if target == null:
		return false

	held[index] = target

	var button: BaseButton = target as BaseButton


	if button != null:
		if not button.disabled:
			button.button_down.emit()


			if button.action_mode == BaseButton.ACTION_MODE_BUTTON_PRESS:
				click(button)

		return true

	_oa277f45b(target, point, true)

	return true







func release(index: int, point: Vector2, canceled: bool = false) -> bool:

	if not held.has(index):
		return false

	var target: Variant = held[index]

	held.erase(index)


	if not is_instance_valid(target):
		return true

	var button: BaseButton = target as BaseButton


	if button != null:
		if not button.disabled:
			button.button_up.emit()

			var local: Vector2 = button.get_global_transform_with_canvas().affine_inverse() * point
			var inside: bool = Rect2(Vector2.ZERO, button.size).has_point(local)


			if not canceled and inside and button.action_mode == BaseButton.ACTION_MODE_BUTTON_RELEASE:
				click(button)

		return true

	_oa277f45b(target, point, false)

	return true




func click(button: BaseButton) -> void :

	if button.toggle_mode:
		var group: ButtonGroup = button.button_group
		var locked: bool = group != null and button.button_pressed and not group.allow_unpress

		if not locked:
			button.button_pressed = not button.button_pressed

	button.pressed.emit()






func _oa277f45b(target: Control, point: Vector2, pressed: bool) -> void :
	var event: InputEventMouseButton = InputEventMouseButton.new()

	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = pressed
	event.button_mask = MOUSE_BUTTON_MASK_LEFT if pressed else 0
	event.global_position = point
	event.position = target.get_global_transform_with_canvas().affine_inverse() * point

	target.gui_input.emit(event)


	if _o6656e2b4(target):
		target.call("_gui_input", event)






func _o98983dbb(point: Vector2) -> Control:

	if layer == null:
		return null

	var link: Control = ControlPicker._ob780c487(layer, point)

	while link != null:

		if link is BaseButton:
			return link


		if _o6656e2b4(link) or not link.gui_input.get_connections().is_empty():
			return link


		if link.mouse_filter == Control.MOUSE_FILTER_STOP or link.top_level:
			return null

		link = link.get_parent() as Control

	return null




func _o6656e2b4(control: Control) -> bool:
	var script: Script = control.get_script() as Script


	if script == null:
		return false


	if not _od8644cac.has(script):
		var found: bool = false

		for method in script.get_script_method_list():
			found = found or method.name == "_gui_input"

		_od8644cac[script] = found

	return _od8644cac[script]


func forget_fingers() -> void :
	mouse_finger = -1
	held.clear()


func _input(event: InputEvent) -> void :
	var touch: InputEventScreenTouch = event as InputEventScreenTouch


	if touch == null or not Input.is_emulating_mouse_from_touch():
		return

	var index: int = touch.get_index()



	if touch.pressed and (index == mouse_finger or held.has(index)):
		return


	if touch.pressed and mouse_finger == -1:
		mouse_finger = index
		return


	if not touch.pressed and index == mouse_finger:
		mouse_finger = -1
		return

	var taken: bool = press(index, touch.position) if touch.pressed else release(index, touch.position, touch.canceled)


	if taken:
		get_viewport().set_input_as_handled()


func _notification(what: int) -> void :

	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_APPLICATION_PAUSED:
		forget_fingers()
