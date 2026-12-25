extends GutTest













var gui: GUI


var bank: Bank


var columns: int = 0


var saved_fade_duration: float = 0.0
var _o76f9b332: float = 0.0
var saved_device: InputDeviceManager.Device = InputDeviceManager.Device.KEYBOARD_MOUSE






const ITEM_KEY: String = "daggerlight"


const _o28a03bf4: int = 24


const _oc3109cb2: int = 13







func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	_o76f9b332 = Modules.GameSettings.tooltip_duration


	Modules.GameSettings.fade_duration = 0.0
	Modules.GameSettings.tooltip_duration = 0.05

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration
	Modules.GameSettings.tooltip_duration = _o76f9b332

func _o7594f807() -> void :
	saved_device = InputDeviceManager.device

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	bank = UIManager._ocbc7a7da("bank") as Bank
	columns = bank.grid.columns

	InputDeviceManager.device = InputDeviceManager.Device.PAD


	bank.load((_o28a03bf4 + _oc3109cb2) * 2, 4)
	bank.display()
	bank._obb391281(_o58bbc91a())

	await _of6fd8505()

func _o8d502f94() -> void :
	UIManager.end_focus_session()

	InputDeviceManager.device = saved_device




func _o58bbc91a() -> Array:
	var slots: Array = []

	for index in _o28a03bf4 + _oc3109cb2:
		slots.append({"index": index, "key": ITEM_KEY, "count": 1, "tab": 0 if index < _o28a03bf4 else 1})

	return slots


func _oc2ac233b() -> bool:
	return not bank._o9b3a8c5d and not bank._o4d9480b1


func _of6fd8505() -> void :
	await wait_until(_oc2ac233b, 5.0, "the bank finishes its render pass")
	await wait_process_frames(2)


func _o7cfb7663(index: int) -> void :
	var slot: SlotElement = bank._o3e194868(index)

	assert_not_null(slot, "index %d has a node on screen" % index)

	if slot == null:
		return

	slot.grab_focus()

	await wait_process_frames(1)
	await _ofdc15fc8()


func _ofdc15fc8() -> void :
	var owner_control: Control = get_viewport().gui_get_focus_owner()

	if not owner_control is SlotElement:
		return

	var tooltip: Tooltip = owner_control.slot_container


	if tooltip.built and not tooltip.tooltip_node.visible and not tooltip.timer.is_stopped():
		await wait_for_signal(tooltip.timer.timeout, 2.0, "the tooltip delay elapses")

	await wait_process_frames(2)





func _oeca5eeff(button: JoyButton) -> void :
	var press: InputEventJoypadButton = InputEventJoypadButton.new()
	press.button_index = button
	press.pressed = true

	get_viewport().push_input(press)

	var release: InputEventJoypadButton = InputEventJoypadButton.new()
	release.button_index = button
	release.pressed = false

	get_viewport().push_input(release)

	await wait_process_frames(1)


func _o22997671(button: JoyButton, index: int, message: String) -> void :
	await _oeca5eeff(button)
	await _ofdc15fc8()

	var owner_control: Control = get_viewport().gui_get_focus_owner()
	var expected: SlotElement = bank._o3e194868(index)

	assert_eq(owner_control, expected, message)


	if owner_control is SlotElement and owner_control == expected:
		assert_true(owner_control.slot_container.tooltip_node.visible, "the tooltip is up on index %d" % index)


func _o2ac81073(index: int) -> void :
	await _o7cfb7663(index)

	await _o22997671(JOY_BUTTON_DPAD_RIGHT, index + 1, "right lands one column over")
	await _o22997671(JOY_BUTTON_DPAD_DOWN, index + 1 + columns, "down lands one row under")
	await _o22997671(JOY_BUTTON_DPAD_LEFT, index + columns, "left lands one column back")
	await _o22997671(JOY_BUTTON_DPAD_UP, index, "up lands back where the walk began")




func _o9d2cedee() -> void :
	await _o7cfb7663(0)

	var tooltip: Tooltip = bank._o3e194868(0).slot_container

	assert_true(tooltip.tooltip_node.visible, "the focused slot shows its tooltip on a pad")

	await _o2ac81073(0)


func _ocfdf5b57() -> void :
	bank._obb391281(_o58bbc91a())

	await _of6fd8505()
	await _o2ac81073(0)


func _o94b2d460() -> void :
	bank._o9fce6255(1)

	await _of6fd8505()
	await _o7cfb7663(_o28a03bf4)


	await _o22997671(JOY_BUTTON_DPAD_RIGHT, _o28a03bf4 + 1, "first step right")
	await _o22997671(JOY_BUTTON_DPAD_RIGHT, _o28a03bf4 + 2, "second step right")
	await _o22997671(JOY_BUTTON_DPAD_RIGHT, _o28a03bf4 + 3, "third step right")


	await _o22997671(JOY_BUTTON_DPAD_DOWN, _o28a03bf4 + _oc3109cb2 - 1, "down lands at the end of the partial row under")


func _o44ceb309() -> void :
	await _o7cfb7663(4)

	bank.set_slot({"index": 5})
	bank.shift_slot(5, _o28a03bf4 + _oc3109cb2 - 1)

	await _of6fd8505()
	await _o7cfb7663(4)

	await _o22997671(JOY_BUTTON_DPAD_RIGHT, 5, "right lands on the item that shifted in")
	await _o22997671(JOY_BUTTON_DPAD_DOWN, 5 + columns, "down lands one row under")
	await _o22997671(JOY_BUTTON_DPAD_UP, 5, "up lands back on the row above")
