extends GutTest








var saved_device: InputDeviceManager.Device = InputDeviceManager.Device.KEYBOARD_MOUSE
var saved_touch: bool = false






func _o7594f807() -> void :
	saved_device = InputDeviceManager.device
	saved_touch = Platform._o8fc0f70e


func _o8d502f94() -> void :
	InputDeviceManager.device = saved_device
	Platform._o8fc0f70e = saved_touch





func use(pad: bool, touch: bool) -> void :
	InputDeviceManager.device = InputDeviceManager.Device.PAD if pad else InputDeviceManager.Device.KEYBOARD_MOUSE
	Platform._o8fc0f70e = touch


func _o46dbc6f8() -> void :
	use(false, false)
	assert_eq(InputGlyphs.get_mode(), InputGlyphs.Mode.KEYBOARD, "keyboard with no touch screen")

	use(false, true)
	assert_eq(InputGlyphs.get_mode(), InputGlyphs.Mode.TOUCH, "touch with no pad")
	assert_true(InputGlyphs._oe3f89ae6(), "is_touch agrees")

	use(true, true)
	assert_eq(InputGlyphs.get_mode(), InputGlyphs.Mode.PAD, "a pad in hand wins over the touch screen")
	assert_true(InputGlyphs._ode4fd6e0(), "is_pad agrees")


func _o8a8ca3fa() -> void :
	use(false, false)

	var slot: Array[Dictionary] = InputGlyphs._o58c5f2e2("hotbar_1")

	assert_eq(slot.size(), 1, "one cap for a slot")
	assert_eq(slot[0].art, InputGlyphs._oa4b78013, "drawn on the blank key")
	assert_eq(slot[0].text, "1", "with the slot number on it")

	var move: Array[Dictionary] = InputGlyphs._o58c5f2e2("move")
	var letters: Array = move.map( func(cap: Dictionary) -> String: return cap.text)

	assert_eq(letters, ["W", "A", "S", "D"], "moving shows the single-letter binds")
	assert_eq(InputGlyphs._o58c5f2e2("sprint")[0].text, "Shift", "a longer key name is written out")


func _oc36ae444() -> void :
	use(true, false)

	var slot: Array[Dictionary] = InputGlyphs._o58c5f2e2("hotbar_1")

	assert_eq(slot.size(), 2, "a slot is a chord of two buttons")
	assert_eq(slot[0].art, "pad_shoulder_left", "the hotbar layer button first")
	assert_eq(slot[1].art, "pad_south", "then slot one, the bottom face button")
	assert_eq(slot[1].text, "", "pad caps carry no brand letter")

	assert_eq(InputGlyphs._o58c5f2e2("move")[0].art, "pad_stick_left", "moving is the left stick")
	assert_eq(InputGlyphs._o58c5f2e2("interact")[0].art, "pad_west", "interact is the left face button")
	assert_eq(InputGlyphs._o58c5f2e2("inventory")[0].art, InputGlyphs._oa4b78013, "an action with no pad bind shows its key")


func _o6eb864aa() -> void :
	use(false, true)

	assert_eq(InputGlyphs._o58c5f2e2("move")[0].art, InputGlyphs._od1589b46, "moving is the joystick")
	assert_eq(InputGlyphs._o58c5f2e2("hotbar_1")[0].art, InputGlyphs._o34ff37b1, "a slot is a tap")


func _o53252239() -> void :
	var arts: Array = [InputGlyphs._oa4b78013, InputGlyphs._o3ad4f79e, InputGlyphs._o34ff37b1, 
		InputGlyphs._o0bf99741, InputGlyphs._od1589b46]

	arts.append_array(InputGlyphs._o0f4759ce.values())
	arts.append_array(InputGlyphs._o9ae6c37f.values())
	arts.append_array(InputGlyphs._od683ec13.values())

	for art in arts:
		for size in [InputGlyphs._o6f800912, InputGlyphs._o779b3f8e]:
			assert_not_null(InputGlyphs._o830abc51(art, size), "%s at %d px is installed" % [art, size])


func _o4c3a36fb() -> void :
	var click: InputEventMouseButton = InputEventMouseButton.new()

	click.button_index = MOUSE_BUTTON_RIGHT

	assert_eq(InputGlyphs._o09833f56(click).art, "mouse_right", "a right click is the right button")
	assert_eq(InputGlyphs._o09833f56(null).art, InputGlyphs._oa4b78013, "nothing bound is a blank key")


func _o4d9a83ea() -> void :
	var press: InputEventAction = InputEventAction.new()

	press.action = "1"
	press.pressed = true

	assert_true(InputGlyphs._o0d9ba4f9("hotbar_1", press), "pressing the slot action is using the slot")
	assert_false(InputGlyphs._o0d9ba4f9("hotbar_2", press), "another slot is not")

	press.pressed = false

	assert_false(InputGlyphs._o0d9ba4f9("hotbar_1", press), "a release is not a use")


func _o2039343b() -> void :
	assert_eq(InputGlyphs._of5273fdc("hotbar_3"), 2, "slots count from one in the key")
	assert_eq(InputGlyphs._of5273fdc("sprint"), -1, "a non-slot key has no slot")
	assert_eq(InputGlyphs.get_actions("fishing"), ["fishing"], "an unknown key is its own action")
