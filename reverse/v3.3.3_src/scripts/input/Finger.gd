class_name Finger
















static var pressed_by_finger: bool = false









static func _o7ee905de(event: InputEvent) -> bool:
	if Platform._o8fc0f70e:
		return true

	var copied: bool = event.device == InputEvent.DEVICE_ID_EMULATION

	if event is InputEventScreenTouch or event is InputEventScreenDrag:
		return not copied

	if event is InputEventMouseButton or event is InputEventMouseMotion:
		return copied

	return false




static func _o11ffa47b() -> bool:
	return Platform._o8fc0f70e or pressed_by_finger





static func note(event: InputEvent) -> void :
	var button: InputEventMouseButton = event as InputEventMouseButton

	if button != null and button.pressed and button.button_index == MOUSE_BUTTON_LEFT:
		pressed_by_finger = _o7ee905de(event)
	elif event is InputEventScreenTouch and (event as InputEventScreenTouch).pressed:
		pressed_by_finger = _o7ee905de(event)
