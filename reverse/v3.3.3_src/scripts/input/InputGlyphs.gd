class_name InputGlyphs

extends RefCounted










enum Mode{KEYBOARD, PAD, TOUCH}


const _o54974994: String = "res://images/interface/keycaps/%s_%d.png"


const _o6f800912: int = 16
const _o779b3f8e: int = 24


const _oa4b78013: String = "key"
const _o3ad4f79e: String = "key_pressed"


const _oe8ef7de7: String = "hotbar_"


const _ofedab5c3: String = "move"



const _od2de1a51: String = ":hold"


const _obe6ea97d: Dictionary = {
	"move": ["up", "left", "down", "right"], 
	"sprint": ["sprint"], 
	"interact": ["interact"], 
	"attack": ["attack"], 
	"inventory": ["inventory"], 
	"magic": ["magic"]
}


const _o0f4759ce: Dictionary = {
	JOY_BUTTON_A: "pad_south", 
	JOY_BUTTON_B: "pad_east", 
	JOY_BUTTON_X: "pad_west", 
	JOY_BUTTON_Y: "pad_north", 
	JOY_BUTTON_DPAD_UP: "pad_dpad", 
	JOY_BUTTON_DPAD_RIGHT: "pad_dpad", 
	JOY_BUTTON_DPAD_DOWN: "pad_dpad", 
	JOY_BUTTON_DPAD_LEFT: "pad_dpad", 
	JOY_BUTTON_LEFT_SHOULDER: "pad_shoulder_left", 
	JOY_BUTTON_RIGHT_SHOULDER: "pad_shoulder_right", 
	JOY_BUTTON_LEFT_STICK: "pad_stick_left", 
	JOY_BUTTON_RIGHT_STICK: "pad_stick_right"
}


const _o9ae6c37f: Dictionary = {
	JOY_AXIS_LEFT_X: "pad_stick_left", 
	JOY_AXIS_LEFT_Y: "pad_stick_left", 
	JOY_AXIS_RIGHT_X: "pad_stick_right", 
	JOY_AXIS_RIGHT_Y: "pad_stick_right", 
	JOY_AXIS_TRIGGER_LEFT: "pad_trigger_left", 
	JOY_AXIS_TRIGGER_RIGHT: "pad_trigger_right"
}


const _od683ec13: Dictionary = {
	MOUSE_BUTTON_LEFT: "mouse_left", 
	MOUSE_BUTTON_RIGHT: "mouse_right", 
	MOUSE_BUTTON_MIDDLE: "mouse_wheel", 
	MOUSE_BUTTON_WHEEL_UP: "mouse_wheel", 
	MOUSE_BUTTON_WHEEL_DOWN: "mouse_wheel"
}


const _o34ff37b1: String = "touch_tap"
const _o0bf99741: String = "touch_hold"
const _od1589b46: String = "touch_joystick"


const _o1696299b: String = "pad_stick_left"


const _o4c9865db: String = "hotbar_page_1"






static func get_mode() -> Mode:
	if InputDeviceManager._ode4fd6e0():
		return Mode.PAD

	if Platform._o8fc0f70e:
		return Mode.TOUCH

	return Mode.KEYBOARD


static func _oe3f89ae6() -> bool:
	return get_mode() == Mode.TOUCH


static func _ode4fd6e0() -> bool:
	return get_mode() == Mode.PAD




static func _of5273fdc(key: String) -> int:
	if not key.begins_with(_oe8ef7de7):
		return -1

	var number: String = key.substr(_oe8ef7de7.length())

	return int(number) - 1 if number.is_valid_int() else -1





static func get_actions(key: String) -> Array[String]:
	var actions: Array[String] = []

	key = key.trim_suffix(_od2de1a51)

	var slot: int = _of5273fdc(key)

	if slot >= 0:
		actions.append(str(slot + 1))
	elif _obe6ea97d.has(key):
		actions.assign(_obe6ea97d[key])
	else:
		actions.append(key)

	return actions





static func _o58c5f2e2(key: String) -> Array[Dictionary]:
	var held: bool = key.ends_with(_od2de1a51)
	var caps: Array[Dictionary] = []

	key = key.trim_suffix(_od2de1a51)

	match get_mode():
		Mode.TOUCH:
			if held:
				return [cap(_o0bf99741)]

			return [cap(_od1589b46 if key == _ofedab5c3 else _o34ff37b1)]

		Mode.PAD:
			caps = _od30f40c8(key)
		_:
			caps = _o89d2a5e6(key)


	if held:
		for each in caps:
			each["hold"] = true

	return caps





static func _od30f40c8(key: String) -> Array[Dictionary]:
	var caps: Array[Dictionary] = []

	if key == _ofedab5c3:
		caps.append(cap(_o1696299b))

		return caps

	var slot: int = _of5273fdc(key)


	if slot >= 0 and slot < HotbarChords._o3579f04e.size():
		caps.append(_o09833f56(Utils._o851bd088(_o4c9865db, Utils._odf874678)))
		caps.append(cap(_o0f4759ce.get(HotbarChords._o3579f04e[slot], _oa4b78013)))

		return caps

	for action in get_actions(key):
		var event: InputEvent = Utils._o851bd088(action, Utils._odf874678)


		if event == null:
			event = Utils._o851bd088(action, Utils.FAMILY_KBM)

		if event != null:
			caps.append(_o09833f56(event))

	return caps




static func _o89d2a5e6(key: String) -> Array[Dictionary]:
	var caps: Array[Dictionary] = []

	for action in get_actions(key):
		var event: InputEvent = _oc9757782(action)

		if event != null:
			caps.append(_o09833f56(event))

	return caps





static func _oc9757782(action: String) -> InputEvent:
	var events: Array[InputEvent] = Utils._o85c9fb21(action, Utils.FAMILY_KBM)

	for event in events:
		if Utils._o5bffa03a(event).length() == 1:
			return event

	return events[0] if not events.is_empty() else null




static func _o09833f56(event: InputEvent) -> Dictionary:
	if event is InputEventMouseButton:
		return cap(_od683ec13.get(event.button_index, _od683ec13[MOUSE_BUTTON_LEFT]))

	if event is InputEventJoypadButton:
		return cap(_o0f4759ce.get(event.button_index, _oa4b78013), "" if _o0f4759ce.has(event.button_index) else InputDeviceManager._odf712823(event))

	if event is InputEventJoypadMotion:
		return cap(_o9ae6c37f.get(event.axis, _oa4b78013), "" if _o9ae6c37f.has(event.axis) else InputDeviceManager._odf712823(event))


	return cap(_oa4b78013, Utils._o5bffa03a(event) if event != null else "")





static func cap(art: String, text: String = "") -> Dictionary:
	return {"art": art, "text": text}





static func _o830abc51(art: String, size: int = _o779b3f8e) -> Texture2D:
	var path: String = _o54974994 % [art, size]

	return load(path) as Texture2D if ResourceLoader.exists(path) else null





static func _o0d9ba4f9(key: String, event: InputEvent) -> bool:
	if not event.is_pressed() or event.is_echo():
		return false

	for action in get_actions(key):
		if InputMap.has_action(action) and event.is_action(action):
			return true

	return false
