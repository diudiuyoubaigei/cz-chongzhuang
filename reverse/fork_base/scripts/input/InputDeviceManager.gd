extends Node













var device: Device = Device.KEYBOARD_MOUSE


var _o59635098: PadFamily = PadFamily.GENERIC


var active_pad: int = -1


var _o93c3386c: bool = false



var _od1f36d7b: bool = true


var _o09771674: Dictionary = {}


var _ocb4e149e: Dictionary = {}


var _o2cb56b6c: Vector2 = Vector2.ZERO


var _o7faf40e4: Dictionary = {}






enum Device{KEYBOARD_MOUSE, PAD}



enum PadFamily{GENERIC, XBOX, PLAYSTATION, NINTENDO, STEAM_DECK, STEAM_CONTROLLER}


const _o3b7f8972: int = 1356
const _oa23b1c14: int = 1406
const _o8442b943: int = 1118
const _o75bf20a5: int = 10462



const _ofef066da: float = 0.5


const _ob6761434: float = 8.0


const _o42d8343e: String = "res://images/interface/glyphs/%s.png"


const _o8e1aa439: Vector2 = Vector2(16, 16)
const _obda03368: int = 8


const _o5e1b69ff: Dictionary = {
	JOY_BUTTON_A: 0, 
	JOY_BUTTON_B: 1, 
	JOY_BUTTON_X: 2, 
	JOY_BUTTON_Y: 3, 
	JOY_BUTTON_LEFT_SHOULDER: 4, 
	JOY_BUTTON_RIGHT_SHOULDER: 5, 
	JOY_BUTTON_BACK: 6, 
	JOY_BUTTON_START: 7, 
	JOY_BUTTON_LEFT_STICK: 8, 
	JOY_BUTTON_RIGHT_STICK: 9, 
	JOY_BUTTON_DPAD_UP: 10, 
	JOY_BUTTON_DPAD_DOWN: 11, 
	JOY_BUTTON_DPAD_LEFT: 12, 
	JOY_BUTTON_DPAD_RIGHT: 13, 
	JOY_BUTTON_GUIDE: 14
}


const _od21b70ca: Dictionary = {
	JOY_AXIS_LEFT_X: 16, 
	JOY_AXIS_LEFT_Y: 16, 
	JOY_AXIS_RIGHT_X: 17, 
	JOY_AXIS_RIGHT_Y: 17, 
	JOY_AXIS_TRIGGER_LEFT: 18, 
	JOY_AXIS_TRIGGER_RIGHT: 19
}


const _ofae4e3d7: Dictionary = {
	JOY_BUTTON_A: "A", 
	JOY_BUTTON_B: "B", 
	JOY_BUTTON_X: "X", 
	JOY_BUTTON_Y: "Y", 
	JOY_BUTTON_LEFT_SHOULDER: "LB", 
	JOY_BUTTON_RIGHT_SHOULDER: "RB", 
	JOY_BUTTON_BACK: "Back", 
	JOY_BUTTON_START: "Start", 
	JOY_BUTTON_LEFT_STICK: "L3", 
	JOY_BUTTON_RIGHT_STICK: "R3", 
	JOY_BUTTON_GUIDE: "Guide"
}


const _oa48acc34: Dictionary = {
	JOY_BUTTON_A: "Cross", 
	JOY_BUTTON_B: "Circle", 
	JOY_BUTTON_X: "Square", 
	JOY_BUTTON_Y: "Triangle", 
	JOY_BUTTON_LEFT_SHOULDER: "L1", 
	JOY_BUTTON_RIGHT_SHOULDER: "R1", 
	JOY_BUTTON_BACK: "Create", 
	JOY_BUTTON_START: "Options", 
	JOY_BUTTON_LEFT_STICK: "L3", 
	JOY_BUTTON_RIGHT_STICK: "R3", 
	JOY_BUTTON_GUIDE: "PS"
}


const _o6f7620f3: Dictionary = {
	JOY_BUTTON_A: "B", 
	JOY_BUTTON_B: "A", 
	JOY_BUTTON_X: "Y", 
	JOY_BUTTON_Y: "X", 
	JOY_BUTTON_LEFT_SHOULDER: "L", 
	JOY_BUTTON_RIGHT_SHOULDER: "R", 
	JOY_BUTTON_BACK: "Minus", 
	JOY_BUTTON_START: "Plus", 
	JOY_BUTTON_LEFT_STICK: "L3", 
	JOY_BUTTON_RIGHT_STICK: "R3", 
	JOY_BUTTON_GUIDE: "Home"
}


const _o165788b7: Dictionary = {
	JOY_BUTTON_DPAD_UP: "D-Pad Up", 
	JOY_BUTTON_DPAD_DOWN: "D-Pad Down", 
	JOY_BUTTON_DPAD_LEFT: "D-Pad Left", 
	JOY_BUTTON_DPAD_RIGHT: "D-Pad Right"
}


const _o7cfb2a0e: Dictionary = {
	JOY_BUTTON_DPAD_UP: "^", 
	JOY_BUTTON_DPAD_DOWN: "v", 
	JOY_BUTTON_DPAD_LEFT: "<", 
	JOY_BUTTON_DPAD_RIGHT: ">"
}



const _oa802c32e: Dictionary = {
	PadFamily.PLAYSTATION: ["L", "R"], 
	PadFamily.NINTENDO: ["L", "R"]
}

const _of8e241cb: Dictionary = {
	JOY_AXIS_LEFT_X: ["Left Stick Left", "Left Stick Right"], 
	JOY_AXIS_LEFT_Y: ["Left Stick Up", "Left Stick Down"], 
	JOY_AXIS_RIGHT_X: ["Right Stick Left", "Right Stick Right"], 
	JOY_AXIS_RIGHT_Y: ["Right Stick Up", "Right Stick Down"], 
	JOY_AXIS_TRIGGER_LEFT: ["LT", "LT"], 
	JOY_AXIS_TRIGGER_RIGHT: ["RT", "RT"]
}


const _off9ad4fe: Dictionary = {
	PadFamily.PLAYSTATION: ["L2", "R2"], 
	PadFamily.NINTENDO: ["ZL", "ZR"]
}



const _o56bb386d: int = 0
const CONFIRM_LAYOUT_STANDARD: int = 1
const CONFIRM_LAYOUT_SWAPPED: int = 2






signal device_changed(new_device: Device)


signal pad_family_changed(family: PadFamily)


signal pad_connected(device_index: int, pad_name: String)


signal pad_disconnected(device_index: int)










func _ready() -> void :
	process_mode = Node.PROCESS_MODE_ALWAYS

	Input.joy_connection_changed.connect(_o7225f5dd)
	pad_family_changed.connect(_o07b32074)

	_o934fa113()
	_oef08e63f()







func _o934fa113() -> void :
	OmniaCompat.set_ignore_joypad_on_unfocused_application(true)

	var _0: String = "user://gamecontrollerdb.txt"

	if not FileAccess.file_exists(_0):
		return

	var _1: FileAccess = FileAccess.open(_0, FileAccess.READ)

	if not _1:
		return

	while not _1.eof_reached():
		var _2: String = _1.get_line().strip_edges()

		if _2.is_empty() or _2.begins_with("#"):
			continue

		Input.add_joy_mapping(_2, true)

	_1.close()




func handle_mouse_motion(_3: InputEventMouseMotion) -> void :
	if _o2cb56b6c.distance_to(_3.global_position) >= _ob6761434:
		set_device(Device.KEYBOARD_MOUSE)

	_o2cb56b6c = _3.global_position


func _o3b483040() -> bool:
	var _4: Control = get_viewport().gui_get_focus_owner()

	return _4 is LineEdit or _4 is TextEdit


func set_device(_5: Device) -> void :
	if device == _5:
		return


	if _5 == Device.PAD and _o21dd070c():
		return

	device = _5

	device_changed.emit(device)


func _o21dd070c() -> bool:
	return Modules.GameSettings.disable_controller == Modules.ControllerMode.Disabled


func _ode4fd6e0() -> bool:
	return device == Device.PAD


func _o11f06cdc() -> bool:
	return active_pad != -1




func _oef08e63f() -> void :
	var _6: Array[int] = Input.get_connected_joypads()

	if _6.is_empty():
		active_pad = -1
		_o93c3386c = false
		_od1f36d7b = true

		_o4b8bb26d(PadFamily.GENERIC)

		return

	active_pad = _6[0]

	_o4b8bb26d(_oc579db2e(active_pad))





func _oc579db2e(_7: int) -> PadFamily:
	var _8: Dictionary = get_joy_info(_7)

	_o93c3386c = int(_8.get("steam_input_index", -1)) >= 0
	_od1f36d7b = bool(_8.get("mapping_handled", true))

	var _9: int = int(_8.get("vendor_id", 0))


	if _9 == _o75bf20a5:
		if OS.get_name() == "Linux" and _o93c3386c:
			return PadFamily.STEAM_DECK

		return PadFamily.STEAM_CONTROLLER

	if _9 == _o3b7f8972:
		return PadFamily.PLAYSTATION

	if _9 == _oa23b1c14:
		return PadFamily.NINTENDO

	if _9 == _o8442b943:
		return PadFamily.XBOX

	return _o017b3c97(str(_8.get("raw_name", Input.get_joy_name(_7))))


func _o017b3c97(_10: String) -> PadFamily:
	var _11: String = _10.to_lower()

	if _11.contains("dualsense") or _11.contains("dualshock") or _11.contains("playstation") or _11.contains("ps5") or _11.contains("ps4"):
		return PadFamily.PLAYSTATION

	if _11.contains("nintendo") or _11.contains("switch") or _11.contains("joy-con"):
		return PadFamily.NINTENDO

	if _11.contains("steam deck"):
		return PadFamily.STEAM_DECK

	if _11.contains("steam"):
		return PadFamily.STEAM_CONTROLLER

	if _11.contains("xbox") or _11.contains("xinput"):
		return PadFamily.XBOX

	return PadFamily.GENERIC


func get_joy_info(_12: int) -> Dictionary:
	if not Input.has_method("get_joy_info"):
		return {}

	var _13: Variant = Input.get_joy_info(_12)

	return _13 if _13 is Dictionary else {}


func _o4b8bb26d(_14: PadFamily) -> void :
	if _o59635098 == _14:
		return

	_o59635098 = _14

	_ocb4e149e.clear()

	pad_family_changed.emit(_o59635098)


func _o716db1a0() -> PadFamily:
	var _15: int = int(Modules.GameSettings.glyph_style)


	if _15 > 0:
		return (_15 - 1) as PadFamily

	return _o59635098









func _obd80120e() -> bool:
	var _16: int = int(Modules.GameSettings.confirm_layout)

	if _16 != _o56bb386d:
		return _16 == CONFIRM_LAYOUT_SWAPPED


	return _o716db1a0() == PadFamily.NINTENDO and not _o93c3386c


func _o07b32074(_17: PadFamily) -> void :
	Utils._o13d199ae()




func _o7225f5dd(_18: int, _19: bool) -> void :
	var _20: String = Input.get_joy_name(_18)

	_oef08e63f()

	if _19:
		pad_connected.emit(_18, _20)
	else:
		pad_disconnected.emit(_18)


		if not _o11f06cdc():
			set_device(Device.KEYBOARD_MOUSE)

	_o7c57571a(_19, _20)


func _o7c57571a(_21: bool, _22: String) -> void :
	var _23: Node = get_node_or_null(^"/root/World/Game/GUI")

	if not _23 or not _23.has_method("handle_volatile_banner"):
		return

	var _24: String = tr("CONTROLLER_CONNECTED") if _21 else tr("CONTROLLER_DISCONNECTED")

	_23.handle_volatile_banner(_24 % _22, "#8bd9a0" if _21 else "#e0655f", 3)







func _oc3146ab3(_25: String, _26: int = -1) -> Texture2D:
	var _27: InputEvent = Utils._o851bd088(_25, Utils._odf874678)

	if not _27:
		return null

	return _o1237dedb(_27, _26)


func _o1237dedb(_28: InputEvent, _29: int = -1) -> Texture2D:
	var _30: PadFamily = _o716db1a0() if _29 < 0 else _29 as PadFamily
	var _31: int = _o438166f9(_28)

	if _31 < 0:
		return null

	var _32: String = "%d:%d" % [_30, _31]

	if _32 in _ocb4e149e:
		return _ocb4e149e[_32]

	var _33: Texture2D = _o5a0da31f(_30)

	if not _33:
		return null

	var _34: AtlasTexture = AtlasTexture.new()
	_34.atlas = _33
	_34.region = Rect2(
		Vector2(_31 % _obda03368, _31 / _obda03368) * _o8e1aa439, 
		_o8e1aa439
	)

	_ocb4e149e[_32] = _34

	return _34


func _o438166f9(_35: InputEvent) -> int:
	if _35 is InputEventJoypadButton:
		return _o5e1b69ff.get(_35.button_index, -1)

	if _35 is InputEventJoypadMotion:
		return _od21b70ca.get(_35.axis, -1)

	return -1


func _o5a0da31f(_36: PadFamily) -> Texture2D:
	if _36 in _o09771674:
		return _o09771674[_36]

	var _37: String = _o42d8343e % _ob5c6ebf8(_36)
	var _38: Texture2D = load(_37) as Texture2D if ResourceLoader.exists(_37) else null

	_o09771674[_36] = _38

	return _38


func _ob5c6ebf8(_39: PadFamily) -> String:
	match _39:
		PadFamily.XBOX:
			return "xbox"
		PadFamily.PLAYSTATION:
			return "playstation"
		PadFamily.NINTENDO:
			return "nintendo"
		PadFamily.STEAM_DECK:
			return "steam_deck"
		PadFamily.STEAM_CONTROLLER:
			return "steam_controller"
		_:
			return "generic"







func _oc11e5cab(_40: String) -> String:
	var _41: int = Utils._odf874678 if _ode4fd6e0() else Utils.FAMILY_KBM
	var _42: InputEvent = Utils._o851bd088(_40, _41)


	if not _42 and _ode4fd6e0():
		_42 = Utils._o851bd088(_40, Utils.FAMILY_KBM)

	if not _42:
		return ""

	return _odf712823(_42)


func _odf712823(_43: InputEvent) -> String:
	if _43 is InputEventJoypadButton:
		return _o3f4be85d(_43.button_index)

	if _43 is InputEventJoypadMotion:
		return _od3a03728(_43.axis, _43.axis_value)

	return Utils._o5bffa03a(_43)


func _o3f4be85d(_44: int) -> String:
	if _44 in _o165788b7:
		return _o165788b7[_44]

	var _45: PadFamily = _o716db1a0()
	var _46: Dictionary = _ofae4e3d7

	if _45 == PadFamily.PLAYSTATION:
		_46 = _oa48acc34
	elif _45 == PadFamily.NINTENDO:
		_46 = _o6f7620f3

	return _46.get(_44, "Button %d" % _44)


func _of47ba2ae(_47: int) -> String:
	if _47 in _o7cfb2a0e:
		return _o7cfb2a0e[_47]

	return _o3f4be85d(_47)


func _od3a03728(_48: int, _49: float) -> String:
	if _48 == JOY_AXIS_TRIGGER_LEFT or _48 == JOY_AXIS_TRIGGER_RIGHT:
		var _50: Array = _off9ad4fe.get(_o716db1a0(), ["LT", "RT"])

		return _50[0] if _48 == JOY_AXIS_TRIGGER_LEFT else _50[1]

	if not _48 in _of8e241cb:
		return "Axis %d" % _48

	return _of8e241cb[_48][1 if _49 > 0.0 else 0]




func _o92c0c4db(_51: bool) -> String:
	var _52: Array = _oa802c32e.get(_o716db1a0(), ["LS", "RS"])

	return _52[1] if _51 else _52[0]






func _of552260a() -> Vector2:
	return Vector2(
		Input.get_action_strength("aim_right") - Input.get_action_strength("aim_left"), 
		Input.get_action_strength("aim_down") - Input.get_action_strength("aim_up")
	)








func _ob91db638(_53: bool = true) -> Vector2:
	if not _o11f06cdc():
		return Vector2.ZERO

	var _54: int = JOY_AXIS_RIGHT_X if _53 else JOY_AXIS_LEFT_X
	var _55: int = JOY_AXIS_RIGHT_Y if _53 else JOY_AXIS_LEFT_Y

	return Vector2(Input.get_joy_axis(active_pad, _54), Input.get_joy_axis(active_pad, _55))





func _o316e6abe() -> Vector2:
	return _of552260a().limit_length(1.0)











func _o2944b363(_56: InputEvent, _57: String) -> bool:
	if not _56.is_action_pressed(_57) or not Input.is_action_just_pressed(_57):
		return false

	var _58: int = Engine.get_process_frames()

	if _o7faf40e4.get(_57, -1) == _58:
		return false

	_o7faf40e4[_57] = _58

	return true








func _o5108e181(_59: float, _60: float, _61: float) -> void :
	if not _o11f06cdc() or _o21dd070c():
		return

	var _62: float = Modules.GameSettings.vibration_strength / 100.0

	if _62 <= 0.0:
		return

	Input.start_joy_vibration(active_pad, _59 * _62, _60 * _62, _61)


func _o86b276d7() -> void :
	if _o11f06cdc():
		Input.stop_joy_vibration(active_pad)








func _input(_63: InputEvent) -> void :
	Finger.note(_63)

	if _63 is InputEventJoypadButton:
		if _63.pressed:
			set_device(Device.PAD)

		return

	if _63 is InputEventJoypadMotion:
		if absf(_63.axis_value) >= _ofef066da:
			set_device(Device.PAD)

		return

	if _63 is InputEventMouseButton:
		set_device(Device.KEYBOARD_MOUSE)

		return



	if _63 is InputEventKey:
		if not _o3b483040():
			set_device(Device.KEYBOARD_MOUSE)

		return

	if _63 is InputEventMouseMotion:
		handle_mouse_motion(_63)
