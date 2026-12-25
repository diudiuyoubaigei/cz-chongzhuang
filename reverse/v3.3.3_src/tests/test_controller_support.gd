extends GutTest















var _o7a46ad18: Array[String] = []


var saved_keybinds: Dictionary = {}
var _o2b70b4d2: int = 0
var _od3428607: Dictionary = {}







func _o7594f807() -> void :
	saved_keybinds = Modules.GameSettings.keybinds.duplicate(true)
	_o2b70b4d2 = int(Modules.GameSettings.keybinds_version)
	_od3428607 = Utils.keybind_overrides.duplicate(true)

func _o8d502f94() -> void :
	for action in _o7a46ad18:
		if InputMap.has_action(action):
			InputMap.erase_action(action)

		Utils._o35d44486.erase(action)

	_o7a46ad18.clear()

	Modules.GameSettings.keybinds = saved_keybinds
	Modules.GameSettings.keybinds_version = _o2b70b4d2
	Utils.keybind_overrides = _od3428607


func make_action(action: String, events: Array) -> void :
	if InputMap.has_action(action):
		InputMap.erase_action(action)

	InputMap.add_action(action)

	for event in events:
		InputMap.action_add_event(action, event)

	Utils._o35d44486[action] = events.duplicate()

	_o7a46ad18.append(action)


func _oeb205792(physical: Key, shift: bool = false) -> InputEventKey:
	var event: InputEventKey = InputEventKey.new()
	event.physical_keycode = physical
	event.shift_pressed = shift

	return event


func _o23f64cd0(button: JoyButton) -> InputEventJoypadButton:
	var event: InputEventJoypadButton = InputEventJoypadButton.new()
	event.button_index = button
	event.pressed = true

	return event


func _oc7f94712(button: MouseButton) -> InputEventMouseButton:
	var event: InputEventMouseButton = InputEventMouseButton.new()
	event.button_index = button

	return event



func _odd7cc4b7() -> void :
	var original: InputEventKey = _oeb205792(KEY_E, true)
	original.ctrl_pressed = true

	var restored: InputEvent = Utils._o76bdc61f(Utils._o75bff6f6(original))

	assert_true(restored is InputEventKey, "a key entry rebuilds as a key event")
	assert_eq(restored.physical_keycode, KEY_E, "physical code survives")
	assert_true(restored.shift_pressed, "shift survives")
	assert_true(restored.ctrl_pressed, "ctrl survives")
	assert_true(Utils._o1b74e5dd(original, restored), "the round trip matches structurally")

func _oee269601() -> void :
	var original: InputEventMouseButton = InputEventMouseButton.new()
	original.button_index = MOUSE_BUTTON_MIDDLE

	var restored: InputEvent = Utils._o76bdc61f(Utils._o75bff6f6(original))

	assert_true(restored is InputEventMouseButton, "a mouse entry rebuilds as a mouse event")
	assert_eq(restored.button_index, MOUSE_BUTTON_MIDDLE, "button index survives")

func _o8ceabd78() -> void :
	var restored: InputEvent = Utils._o76bdc61f(Utils._o75bff6f6(_o23f64cd0(JOY_BUTTON_X)))

	assert_true(restored is InputEventJoypadButton, "a joy entry rebuilds as a joypad button")
	assert_eq(restored.button_index, JOY_BUTTON_X, "button index survives")

func _o4ec7c1ab() -> void :
	var original: InputEventJoypadMotion = InputEventJoypadMotion.new()
	original.axis = JOY_AXIS_RIGHT_Y
	original.axis_value = -1.0

	var restored: InputEvent = Utils._o76bdc61f(Utils._o75bff6f6(original))

	assert_eq(restored.axis, JOY_AXIS_RIGHT_Y, "axis survives")
	assert_eq(restored.axis_value, -1.0, "polarity survives")

	var opposite: InputEventJoypadMotion = InputEventJoypadMotion.new()
	opposite.axis = JOY_AXIS_RIGHT_Y
	opposite.axis_value = 1.0

	assert_false(Utils._o1b74e5dd(original, opposite), "aiming up is not aiming down")

func _of49628fc() -> void :
	assert_eq(Utils._oe0b60fda(_oeb205792(KEY_E)), Utils.FAMILY_KBM, "a key is keyboard family")
	assert_eq(Utils._oe0b60fda(_o23f64cd0(JOY_BUTTON_A)), Utils._odf874678, "a button is pad family")



func _o320b93fe() -> void :
	make_action("test_interact", [_oeb205792(KEY_E), _o23f64cd0(JOY_BUTTON_X)])

	Utils._o34b2a807("test_interact", Utils.FAMILY_KBM, [_oeb205792(KEY_F)])

	var keys: Array[InputEvent] = Utils._o85c9fb21("test_interact", Utils.FAMILY_KBM)
	var pads: Array[InputEvent] = Utils._o85c9fb21("test_interact", Utils._odf874678)

	assert_eq(keys.size(), 1, "the keyboard family holds exactly the new bind")
	assert_eq(keys[0].physical_keycode, KEY_F, "the new key landed")
	assert_eq(pads.size(), 1, "D-1: the pad bind survives a keyboard rebind")
	assert_eq(pads[0].button_index, JOY_BUTTON_X, "and it is still the same button")

func _o9eb17b39() -> void :
	make_action("test_interact", [_oeb205792(KEY_E), _o23f64cd0(JOY_BUTTON_X)])

	Utils._o34b2a807("test_interact", Utils._odf874678, [_o23f64cd0(JOY_BUTTON_Y)])

	var keys: Array[InputEvent] = Utils._o85c9fb21("test_interact", Utils.FAMILY_KBM)
	var pads: Array[InputEvent] = Utils._o85c9fb21("test_interact", Utils._odf874678)

	assert_eq(keys.size(), 1, "the keyboard bind survives a pad rebind")
	assert_eq(keys[0].physical_keycode, KEY_E, "and it is still the same key")
	assert_eq(pads[0].button_index, JOY_BUTTON_Y, "the new button landed")

func _o7e66e934() -> void :
	make_action("test_hotbar", [_oeb205792(KEY_1), _oeb205792(KEY_KP_1), _o23f64cd0(JOY_BUTTON_A)])

	Utils._o34b2a807("test_hotbar", Utils._odf874678, [_o23f64cd0(JOY_BUTTON_B)])

	assert_eq(Utils._o85c9fb21("test_hotbar", Utils.FAMILY_KBM).size(), 2, 
		"the numpad alternate is not collateral damage")

func _o392504a9() -> void :
	make_action("test_mount", [_oeb205792(KEY_F), _o23f64cd0(JOY_BUTTON_A)])

	Utils._o34b2a807("test_mount", Utils._odf874678, [])

	assert_eq(Utils._o85c9fb21("test_mount", Utils._odf874678).size(), 0, "the pad family is cleared")
	assert_eq(Utils._o85c9fb21("test_mount", Utils.FAMILY_KBM).size(), 1, "the keyboard family is not")

func _oeb460b90() -> void :
	make_action("test_reset", [_oeb205792(KEY_E), _o23f64cd0(JOY_BUTTON_X)])

	Utils._o34b2a807("test_reset", Utils.FAMILY_KBM, [_oeb205792(KEY_F)])
	Utils._o484184ea("test_reset")

	var keys: Array[InputEvent] = Utils._o85c9fb21("test_reset", Utils.FAMILY_KBM)

	assert_eq(keys[0].physical_keycode, KEY_E, "the shipped key is back")
	assert_eq(Utils._o85c9fb21("test_reset", Utils._odf874678).size(), 1, 
		"and so is the shipped button, which no text lookup could have rebuilt")






func _o4ee3d24a() -> void :
	Utils._o13d199ae()

	for slot in range(1, 10):
		var action: String = str(slot)
		var events: Array[InputEvent] = Utils._o85c9fb21(action, Utils.FAMILY_KBM)

		assert_gt(events.size(), 0, "action \"%s\" still has a keyboard binding" % action)

func _o1c474837() -> void :
	Utils._o13d199ae()

	var lost: Array[String] = []

	for action in Utils._o35d44486:
		var shipped: Array = Utils._o35d44486[action].filter( func(event): return event != null)

		if shipped.is_empty() or not InputMap.has_action(action):
			continue

		if InputMap.action_get_events(action).is_empty():
			lost.append(action)

	assert_eq(lost, [] as Array[String], "no shipped action is left unbound by a rebuild")




func _o5637d88c() -> void :
	Modules.GameSettings.keybinds = {
		"1": "1", "2": "2", "3": "3", 
		"inventory": "I", 
		"interact": "E"
	}
	Modules.GameSettings.keybinds_version = 0

	Utils._o4653ba36()

	for slot in range(1, 10):
		assert_gt(Utils._o85c9fb21(str(slot), Utils.FAMILY_KBM).size(), 0, 
			"hotbar action \"%d\" is still bound after migrating a v1 save" % slot)

	assert_gt(Utils._o85c9fb21("inventory", Utils.FAMILY_KBM).size(), 0, "inventory survives")
	assert_gt(Utils._o85c9fb21("interact", Utils.FAMILY_KBM).size(), 0, "interact survives")



func _o2eb0b003() -> void :


	make_action("test_alpha", [_oeb205792(KEY_F24)])

	assert_eq(Utils._o4f071e77(_oeb205792(KEY_F24)), "test_alpha", "the bound action is found")
	assert_eq(Utils._o4f071e77(_oeb205792(KEY_F24, true)), "", 
		"D-9: the same key with shift held is a different event, not a collision")



func _oab560926() -> void :
	make_action("test_legacy", [_oeb205792(KEY_E), _o23f64cd0(JOY_BUTTON_X)])

	Modules.GameSettings.keybinds = {"test_legacy": "F"}
	Modules.GameSettings.keybinds_version = 0

	Utils._o4653ba36()

	assert_eq(int(Modules.GameSettings.keybinds_version), Utils._o3baaab1c, "the bag is stamped v2")
	assert_true("test_legacy" in Modules.GameSettings.keybinds, "the action carried over")
	assert_true(Utils.FAMILY_KEYS[Utils.FAMILY_KBM] in Modules.GameSettings.keybinds["test_legacy"], 
		"the migrated bind lands in the keyboard family")
	assert_eq(Modules.GameSettings.keybinds_legacy.get("test_legacy", ""), "F", 
		"the v1 bag is retained for one release so a rollback keeps the binds")
	assert_eq(Utils._o85c9fb21("test_legacy", Utils._odf874678).size(), 1, 
		"an untouched family still falls back to the shipped pad bind")



func _o7e075273() -> void :
	make_action("test_mode", [_oeb205792(KEY_E), _o23f64cd0(JOY_BUTTON_X)])

	var previous: int = int(Modules.GameSettings.disable_controller)

	Utils._o488c0653(Modules.ControllerMode.Disabled)

	assert_eq(Utils._o85c9fb21("test_mode", Utils._odf874678).size(), 0, "pad events are gone")
	assert_eq(Utils._o85c9fb21("test_mode", Utils.FAMILY_KBM).size(), 1, "keyboard events remain")

	Utils._o488c0653(Modules.ControllerMode.Off)

	assert_eq(Utils._o85c9fb21("test_mode", Utils._odf874678).size(), 1, 
		"D-10: re-enabling re-derives the pad bind rather than restoring a strip cache")

	Utils._o488c0653(previous)

func _ocb6da8e8() -> void :
	make_action("test_dual", [_oeb205792(KEY_E), _o23f64cd0(JOY_BUTTON_X)])
	make_action("test_key_only", [_oeb205792(KEY_F23)])

	var previous: int = int(Modules.GameSettings.disable_controller)

	Utils._o488c0653(Modules.ControllerMode.Exclusive)

	assert_eq(Utils._o85c9fb21("test_dual", Utils.FAMILY_KBM).size(), 0, 
		"the keyboard loses an action the pad already covers")
	assert_eq(Utils._o85c9fb21("test_key_only", Utils.FAMILY_KBM).size(), 1, 
		"but never one it would otherwise leave unreachable")

	Utils._o488c0653(previous)




func _o38a092dc(action: String) -> int:
	var event: InputEvent = Utils._o851bd088(action, Utils._odf874678)

	return event.button_index if event is InputEventJoypadButton else -1


func _o28a083ba(previous: int) -> void :
	Modules.GameSettings.confirm_layout = previous

	Utils._o13d199ae()

func _odd03df41() -> void :
	var previous: int = int(Modules.GameSettings.confirm_layout)

	Modules.GameSettings.confirm_layout = InputDeviceManager.CONFIRM_LAYOUT_SWAPPED

	Utils._o13d199ae()

	assert_eq(_o38a092dc("ui_accept"), JOY_BUTTON_B, "confirming moves to the east button")
	assert_eq(_o38a092dc("attack"), JOY_BUTTON_B, "and attack follows it, since they share a button")
	assert_eq(_o38a092dc("ui_cancel"), JOY_BUTTON_A, "cancelling moves to the south button")
	assert_eq(_o38a092dc("close"), JOY_BUTTON_A, "and close follows it for the same reason")

	_o28a083ba(previous)

	assert_eq(_o38a092dc("ui_accept"), JOY_BUTTON_A, "standard puts confirming back on the south button")
	assert_eq(_o38a092dc("ui_cancel"), JOY_BUTTON_B, "and cancelling back on the east one")

func _o091feb88() -> void :
	var previous: int = int(Modules.GameSettings.confirm_layout)

	Modules.GameSettings.confirm_layout = InputDeviceManager.CONFIRM_LAYOUT_SWAPPED

	Utils._o13d199ae()

	assert_eq(_o38a092dc("interact"), JOY_BUTTON_X, "X is where Nintendo keeps it, so it does not move")
	assert_eq(_o38a092dc("cycle_target"), JOY_BUTTON_Y, "and neither does Y")

	_o28a083ba(previous)


func _o6e6f1852() -> void :
	var previous_layout: int = int(Modules.GameSettings.confirm_layout)
	var previous_style: int = int(Modules.GameSettings.glyph_style)

	Modules.GameSettings.confirm_layout = InputDeviceManager._o56bb386d
	Modules.GameSettings.glyph_style = InputDeviceManager.PadFamily.NINTENDO + 1

	assert_true(InputDeviceManager._obd80120e(), "a Nintendo pad off Steam Input mirrors the cluster")

	Modules.GameSettings.glyph_style = InputDeviceManager.PadFamily.XBOX + 1

	assert_false(InputDeviceManager._obd80120e(), "every other family keeps the positional layout")

	Modules.GameSettings.confirm_layout = InputDeviceManager.CONFIRM_LAYOUT_STANDARD

	assert_false(InputDeviceManager._obd80120e(), "Standard overrides the guess outright")

	Modules.GameSettings.glyph_style = previous_style

	_o28a083ba(previous_layout)



func _o3e0c5c9e() -> void :
	var chords: HotbarChords = HotbarChords.new()

	assert_eq(chords._o66e85d24(), HotbarChords.Layer.NONE, "no modifier means no layer")

	assert_eq(HotbarChords._o3579f04e.size(), 9, "one button reaches each of the nine slots")
	assert_eq(HotbarChords._oda350fca.size(), HotbarChords._o3579f04e.size(), 
		"every chord position has a utility entry")

func _oe61730c7() -> void :
	var seen: Dictionary = {}

	for index in 9:
		var label: String = HotbarChords._o4b357b85(index)

		assert_ne(label, "", "slot %d has a pad label" % index)
		assert_false(label.begins_with("+"), "slot %d is not a multi-button chord" % index)
		assert_false(label in seen, "slot %d has its own button, not a shared one" % index)

		seen[label] = true



func _oe031aa9d() -> void :
	assert_eq(InputDeviceManager._o017b3c97("Sony DualSense Wireless Controller"), 
		InputDeviceManager.PadFamily.PLAYSTATION, "a DualSense is a PlayStation pad")
	assert_eq(InputDeviceManager._o017b3c97("Nintendo Switch Pro Controller"), 
		InputDeviceManager.PadFamily.NINTENDO, "a Switch Pro is a Nintendo pad")
	assert_eq(InputDeviceManager._o017b3c97("Xbox Series X Controller"), 
		InputDeviceManager.PadFamily.XBOX, "an Xbox pad is an Xbox pad")
	assert_eq(InputDeviceManager._o017b3c97("Steam Deck Controller"), 
		InputDeviceManager.PadFamily.STEAM_DECK, "a Deck is its own family")
	assert_eq(InputDeviceManager._o017b3c97("Generic USB Gamepad"), 
		InputDeviceManager.PadFamily.GENERIC, "an unknown pad falls back to generic")

func _o2a3c510e() -> void :
	var previous: int = int(Modules.GameSettings.glyph_style)


	Modules.GameSettings.glyph_style = InputDeviceManager.PadFamily.PLAYSTATION + 1

	assert_eq(InputDeviceManager._o3f4be85d(JOY_BUTTON_A), "Cross", "south is Cross on PlayStation")

	Modules.GameSettings.glyph_style = InputDeviceManager.PadFamily.NINTENDO + 1

	assert_eq(InputDeviceManager._o3f4be85d(JOY_BUTTON_A), "B", "Nintendo swaps the south face button")

	Modules.GameSettings.glyph_style = previous

func _o6884d893() -> void :
	assert_eq(InputDeviceManager._o3f4be85d(JOY_BUTTON_DPAD_UP), "D-Pad Up", "the D-pad reads the same everywhere")
	assert_eq(InputDeviceManager._of47ba2ae(JOY_BUTTON_DPAD_UP), "^", "and has a compact form for corners")



func _o6c5076a8() -> void :
	Utils._ob770816e()

	var kept: Array = Utils.uncontested_movement_events.get("up", [])
	var aim_events: Array = InputMap.action_get_events("aim_up")

	for event in kept:
		for aim in aim_events:
			assert_false(Utils._o1b74e5dd(event, aim), 
				"D-7: an event the aim also claims never drives movement while targeting")



func _of8cd9c01() -> void :
	var close: Button = Button.new()
	close.name = "Close Button"

	assert_true(UIManager._od7f97152(close), 
		"a Close button is furniture, so the seed passes over it")

	close.free()

func _obc5c5bc3() -> void :
	var header: Control = Control.new()
	header.name = "Header"

	var button: Button = Button.new()
	button.name = "Some Header Action"

	header.add_child(button)

	assert_true(UIManager._od7f97152(button), 
		"anything under a Header is furniture, without naming it individually")

	header.free()

func _o1bc26c0b() -> void :
	var panel: Control = Control.new()
	var button: Button = Button.new()
	var icon: TextureRect = TextureRect.new()

	button.focus_mode = Control.FOCUS_NONE


	icon.focus_mode = Control.FOCUS_ALL

	add_child_autofree(panel)
	panel.add_child(button)
	button.add_child(icon)

	UIManager.prepare_focus(panel)

	assert_eq(button.focus_mode, Control.FOCUS_ALL, "the button is the landing spot")
	assert_eq(icon.focus_mode, Control.FOCUS_NONE, "the icon over it stops being one")

	UIManager.revert_focus(panel)

	assert_eq(icon.focus_mode, Control.FOCUS_ALL, "and the scene gets its own value back (K6)")

func _obd99d3f3() -> void :
	var button: Button = Button.new()
	button.name = "Accept"

	assert_false(UIManager._od7f97152(button), "ordinary content is a valid seed")

	button.free()

func _o7dc70339() -> void :
	var button: Button = Button.new()
	var style: StyleBoxFlat = StyleBoxFlat.new()

	button.add_theme_stylebox_override("normal", style)
	button.add_theme_stylebox_override("hover", style)
	button.add_theme_stylebox_override("pressed", style)

	assert_true(UIManager._of7773aee(button), 
		"a Button that never changes appearance is a panel, not a control")

	button.add_theme_stylebox_override("hover", StyleBoxFlat.new())

	assert_false(UIManager._of7773aee(button), 
		"one that reacts to hover is a real button")

	button.free()



func _o301303df() -> void :
	var menu: Menu = Menu.new()

	for overlay_name in ["Roommate Remove Confirm", "Confirm Leave", "Visitor Action Popup", "Amount", 
			"Result Amount", "Input Menu", "Action Menu", "Bug Reports Prompt"]:
		assert_true(menu._oced3b29d(overlay_name), "\"%s\" reads as an overlay" % overlay_name)

	for structure_name in ["Frame", "Container", "Scroll", "List", "Close Button"]:
		assert_false(menu._oced3b29d(structure_name), "\"%s\" is structure, not an overlay" % structure_name)

	menu.free()



func _o1dc1f752() -> void :
	ItemCarry.lift(Modules.ContainerType.Inventory, 4, null)

	assert_eq(ItemCarry.source(), 4, "item containers are addressed by slot index")

	ItemCarry.clear()

func _o35d9486c() -> void :
	ItemCarry.lift(Modules.ContainerType.Ability, 0, null, "fireball")

	assert_eq(ItemCarry.source(), "fireball", 
		"abilities are assigned to the hotbar by name, so the carry hands back the key")

	ItemCarry.clear()

	assert_eq(ItemCarry.source(), ItemCarry.NONE, "clearing drops the key with the index")



func _od32aca37() -> void :
	var container: ContainerNode = ContainerNode.new()
	var wrapper: Control = Control.new()
	var slot: Control = Control.new()

	add_child_autofree(container)
	container.add_child(wrapper)
	wrapper.add_child(slot)

	assert_eq(UIManager._o6994405e(slot), container, 
		"a slot resolves to its container however deeply it is nested")

func _obcfef532() -> void :
	var slot: Control = Control.new()

	add_child_autofree(slot)

	assert_null(UIManager._o6994405e(slot), "a slot with no container owns no verbs")



func _o598ac9cf() -> Menu:
	var panel: Menu = Menu.new()
	var rail: VBoxContainer = VBoxContainer.new()
	var content: VBoxContainer = VBoxContainer.new()

	rail.name = "Sections"

	panel.add_child(rail)
	panel.add_child(content)

	for index in 2:
		var tab: Button = Button.new()
		tab.toggle_mode = true
		rail.add_child(tab)

	content.add_child(Button.new())

	add_child_autofree(panel)

	return panel

func _oefce859c() -> void :
	var panel: Menu = _o598ac9cf()

	panel.discover_tab_rail()
	panel.get_child(1).get_child(0).grab_focus()



	assert_false(panel._o86ccef5c(), 
		"Escape still closes the panel for a keyboard or mouse player")

func _o9aec6189() -> void :
	var panel: Menu = _o598ac9cf()
	var rail: Control = panel.get_child(0)
	var content: Control = panel.get_child(1)


	rail.position = Vector2.ZERO
	rail.size = Vector2(80, 200)
	content.position = Vector2(90, 0)
	content.size = Vector2(200, 200)

	await wait_physics_frames(2)

	panel.discover_tab_rail()
	panel._oe7678e16()

	var tab: Button = rail.get_child(0)

	assert_false(tab.get_focus_neighbor(SIDE_RIGHT).is_empty(), 
		"stepping out of a column rail is deliberate rather than a spatial guess")

	assert_true(content.is_ancestor_of(tab.get_node(tab.get_focus_neighbor(SIDE_RIGHT))), 
		"and it lands inside the section the rail opens")

func _oa09bbe44() -> void :
	var panel: Menu = _o598ac9cf()
	var rail: Control = panel.get_child(0)
	var content: Control = panel.get_child(1)


	rail.position = Vector2(200, 0)
	rail.size = Vector2(80, 200)
	content.position = Vector2.ZERO
	content.size = Vector2(180, 200)

	await wait_physics_frames(2)

	panel.discover_tab_rail()
	panel._oe7678e16()

	var tab: Button = rail.get_child(0)

	assert_true(tab.get_focus_neighbor(SIDE_RIGHT).is_empty(), 
		"nothing is invented on the side that holds no section")
	assert_true(content.is_ancestor_of(tab.get_node(tab.get_focus_neighbor(SIDE_LEFT))), 
		"the crossing goes whichever way the section actually lies")


func _oa32b2fc1() -> Menu:
	var panel: Menu = Menu.new()
	var header: HBoxContainer = HBoxContainer.new()
	var close_button: Button = Button.new()
	var rail: HBoxContainer = HBoxContainer.new()
	var content: VBoxContainer = VBoxContainer.new()

	header.name = "Header"
	close_button.name = "Close Button"
	rail.name = "Tabs"

	panel.add_child(header)
	header.add_child(close_button)
	panel.add_child(rail)
	panel.add_child(content)

	for index in 2:
		var tab: Button = Button.new()
		tab.toggle_mode = true
		rail.add_child(tab)

	content.add_child(Button.new())

	add_child_autofree(panel)

	header.position = Vector2.ZERO
	header.size = Vector2(300, 24)
	rail.position = Vector2(0, 30)
	rail.size = Vector2(300, 24)
	content.position = Vector2(0, 60)
	content.size = Vector2(300, 200)

	return panel

func _obaaba01b() -> void :
	var panel: Menu = _oa32b2fc1()
	var close_button: Button = panel.get_node("Header/Close Button")
	var rail: Control = panel.get_node("Tabs")
	var content: Control = panel.get_child(2)
	var first_tab: Button = rail.get_child(0)
	var second_tab: Button = rail.get_child(1)

	first_tab.button_pressed = true

	await wait_physics_frames(2)

	panel.discover_tab_rail()

	assert_eq(close_button.get_node(close_button.get_focus_neighbor(SIDE_BOTTOM)), first_tab, 
		"down from the frame lands on the open section of a row rail")
	assert_eq(second_tab.get_node(second_tab.get_focus_neighbor(SIDE_TOP)), close_button, 
		"up from a row rail lands on the frame")
	assert_true(content.is_ancestor_of(first_tab.get_node(first_tab.get_focus_neighbor(SIDE_BOTTOM))), 
		"and the rail still steps down into the section")

func _oc58313a6() -> void :
	var menu: Menu = Menu.new()
	var rail: Rect2 = Rect2(200, 0, 80, 200)

	assert_true(menu._o94d68e74(Rect2(0, 0, 180, 200), rail, SIDE_LEFT), "content left of the rail is on its left")
	assert_false(menu._o94d68e74(Rect2(0, 0, 180, 200), rail, SIDE_RIGHT), "and not on its right")
	assert_false(menu._o94d68e74(Rect2(150, 0, 100, 50), rail, SIDE_LEFT), 
		"anything overlapping the rail is on neither side")

	menu.free()

func _o9a1349fa() -> void :
	var menu: Menu = Menu.new()
	var dialog: Control = Control.new()
	var row: HBoxContainer = HBoxContainer.new()
	var field: LineEdit = LineEdit.new()
	var button: Button = Button.new()

	dialog.name = "Delete Confirm"
	dialog.hide()
	row.name = "Confirm Layout"
	field.name = "Confirmation"
	field.hide()
	button.name = "Confirm Button"
	button.hide()

	for node in [dialog, row, field, button]:
		menu.add_child(node)

	assert_true(menu._of4c5bc6f(dialog), "a hidden box named like a dialog is one")
	assert_false(menu._of4c5bc6f(row), "a settings row that is visible at rest is not")
	assert_false(menu._of4c5bc6f(field), "a text field is never a dialog, whatever it is called")
	assert_false(menu._of4c5bc6f(button), "nor is a button")

	menu.free()

func _of2427c6f() -> void :
	var menu: Menu = Menu.new()
	var shaped: Control = Control.new()
	var frame: Control = Control.new()
	var pane: Control = Control.new()

	shaped.name = "Purchase Slots"
	shaped.hide()
	frame.name = "Frame"
	pane.name = "Offers"
	pane.hide()

	menu.add_child(shaped)
	shaped.add_child(frame)
	frame.add_child(pane)

	assert_true(menu._of4c5bc6f(shaped), "the shape every dialog in the scenes shares is enough")
	assert_false(menu._of4c5bc6f(pane), "a hidden pane deeper in the tree is not")

	menu.free()



func _oc2112aa3() -> void :
	var scene: PackedScene = load("res://resources/slot_element.tscn")
	var slot: SlotElement = scene.instantiate() as SlotElement

	add_child_autofree(slot)


	slot.rarity = Modules.ItemRarity.Common
	slot.update_slot_textures()
	slot.texture_focused = slot.texture_hover

	var common: Texture2D = slot.texture_focused


	slot.rarity = Modules.ItemRarity.Rare
	slot.update_slot_textures()

	assert_ne(slot.texture_focused, common, 
		"the focus overlay stops painting the Common border over a rarity slot")
	assert_eq(slot.texture_focused, slot.texture_hover, 
		"and matches whatever rarity the slot now holds")

func _o56a7b98f() -> void :
	var scene: PackedScene = load("res://resources/slot_element.tscn")
	var slot: SlotElement = scene.instantiate() as SlotElement

	add_child_autofree(slot)

	slot.rarity = Modules.ItemRarity.Rare
	slot.update_slot_textures()

	assert_null(slot.texture_focused, 
		"a slot nobody mirrored gains no focus overlay of its own")



func _o72e34ed2() -> void :


	ItemCarry.lift(Modules.ContainerType.Ability, ItemCarry.NONE, null, "fireball")

	assert_true(ItemCarry.is_active(), 
		"a keyed lift registers, so a second one is refused and the hotbar can be reached")

	ItemCarry.clear()

	assert_false(ItemCarry.is_active(), "and clearing releases it")



func _oc2e368a7() -> void :
	make_action("test_mount", [_oeb205792(KEY_F)])

	assert_eq(Utils._o03a2f013("test_mount"), "F", "the hint is the bound key")

func _o91be23f7() -> void :
	make_action("test_mount", [_oc7f94712(MOUSE_BUTTON_RIGHT)])

	assert_eq(Utils._o03a2f013("test_mount"), "RMB", "a mouse bind is abbreviated")

func _oa73e1025() -> void :
	make_action("test_mount", [])

	assert_eq(Utils._o03a2f013("test_mount"), "", "an unbound action has no hint")
	assert_eq(Utils._o03a2f013("not_an_action"), "", "an unknown action has no hint")



func _o4cf1916d() -> void :
	make_action("test_mount", [_oeb205792(KEY_F)])

	Utils._o34b2a807("test_mount", Utils.FAMILY_KBM, [_oeb205792(KEY_G)])

	assert_eq(Utils._o03a2f013("test_mount"), "G", "the hint follows the rebind")



func _o5be7710e() -> void :
	make_action("test_mount", [_oeb205792(KEY_F)])

	assert_eq(Utils._o03a2f013("test_mount"), "F", "the key bind answers for both devices")





func _o2f82ebe9() -> void :
	var chords: HotbarChords = HotbarChords.new()



	await get_tree().process_frame

	chords.press_utility_action(JOY_BUTTON_DPAD_UP, "zoom_in")

	assert_true(Input.is_action_pressed("zoom_in"), "the chord holds the action down")
	assert_true(Input.is_action_just_pressed("zoom_in"), "and the frame reports the press")


	chords._of626be4c()

	assert_false(Input.is_action_pressed("zoom_in"), "lifting the chord button releases the action")
	assert_true(chords._o9f206f95.is_empty(), "and nothing is left held")

func _oe035acea() -> void :
	var chords: HotbarChords = HotbarChords.new()

	chords.press_utility_action(JOY_BUTTON_A, "heal")
	chords._o2e7dc503()

	await get_tree().process_frame

	chords.press_utility_action(JOY_BUTTON_A, "heal")

	assert_true(Input.is_action_just_pressed("heal"), "a second press is a fresh press, not a pinned one")

	chords._o2e7dc503()

func _oa952ad21() -> void :
	var chords: HotbarChords = HotbarChords.new()

	chords.latched_layer = HotbarChords.Layer.UTILITY
	chords._o76784a49 = HotbarChords.Layer.UTILITY
	chords.press_utility_action(JOY_BUTTON_DPAD_DOWN, "zoom_out")

	chords.reset()

	assert_eq(chords.latched_layer, HotbarChords.Layer.NONE, "a session or a blocking panel drops the latch")
	assert_false(chords.is_active(), "and the layer")
	assert_false(Input.is_action_pressed("zoom_out"), "and lets go of the held action")




func _o5bb3b0f2() -> void :
	var previous: InputDeviceManager.Device = InputDeviceManager.device
	var first: InputEventJoypadMotion = InputEventJoypadMotion.new()

	first.axis = JOY_AXIS_TRIGGER_RIGHT
	first.axis_value = 0.6

	var second: InputEventJoypadMotion = first.duplicate()
	second.axis_value = 1.0

	var release: InputEventJoypadMotion = first.duplicate()
	release.axis_value = 0.0

	Input.parse_input_event(first)
	Input.flush_buffered_events()

	assert_true(InputDeviceManager._o2944b363(first, "ui_page_down"), 
		"the sample that crosses the deadzone is the press")

	Input.parse_input_event(second)
	Input.flush_buffered_events()

	assert_false(InputDeviceManager._o2944b363(second, "ui_page_down"), 
		"a later sample of the same squeeze is not")

	Input.parse_input_event(release)
	Input.flush_buffered_events()

	InputDeviceManager.device = previous





func _o5315f454() -> void :
	var previous: int = Modules.GameSettings.confirm_layout
	var events: Array[InputEvent] = [_o23f64cd0(JOY_BUTTON_A)]

	Modules.GameSettings.confirm_layout = InputDeviceManager.CONFIRM_LAYOUT_SWAPPED
	Utils.keybind_overrides["attack"] = {Utils.FAMILY_KEYS[Utils._odf874678]: []}

	var swapped: Array[InputEvent] = Utils._o92420032("attack", events)

	assert_eq(swapped[0].button_index, JOY_BUTTON_B, "an override is mirrored the same as a shipped bind")

	_o28a083ba(previous)



func _o2e3fb956() -> void :
	ItemCarry.lift(Modules.ContainerType.Inventory, 2, null)

	ItemCarry.cancel()

	assert_false(ItemCarry.is_active(), "a carry with no container left to clear still ends")
