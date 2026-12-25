extends GutTest













var dialogue: DialogueChoice


var saved_fade_duration: float = 0.0





const _o649cd1fe: Array = ["One", "Two", "Three", "Four", "Five", "Six"]
const _o274fc183: Array = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12"]





func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration

func _o7594f807() -> void :
	dialogue = (load("res://scenes/gui/elements/dialogue_choice.tscn") as PackedScene).instantiate() as DialogueChoice

	add_child_autofree(dialogue)

func _o8d502f94() -> void :
	UIManager.revert_focus(dialogue)

	dialogue.close(false)


func offer(options: Array) -> void :
	dialogue._o70f0b167(options)
	dialogue._o7f7d39a2()

	await wait_process_frames(2)


func walk_down() -> Array[Control]:
	var landed: Array[Control] = [_ofc071846()[0] as Control]

	for step in _ofc071846().size() + 2:
		var next: Control = landed[-1].find_valid_focus_neighbor(SIDE_BOTTOM)

		if next == null or next == landed[-1] or next in landed:
			break

		landed.append(next)

	return landed


func _ofc071846() -> Array[Button]:
	var shown: Array[Button] = []

	for child in dialogue.options_container.get_children():
		if (child as Button).visible:
			shown.append(child as Button)

	return shown

func _o32821571() -> void :
	dialogue._o70f0b167(_o649cd1fe)
	dialogue._o7f7d39a2()

	var shown: Array[Button] = _ofc071846()

	assert_eq(shown.size(), _o649cd1fe.size())
	assert_eq(shown[5].text, "Six")

func _of11e9b70() -> void :
	watch_signals(dialogue)

	dialogue._o70f0b167(_o649cd1fe)
	dialogue._o7f7d39a2()

	_ofc071846()[4].pressed.emit()

	assert_signal_emitted_with_parameters(dialogue, "option_selected", [4, "Five"])

func _o97712ae5() -> void :
	var top: float = dialogue.chatbox.offset_top
	var sprite_y: float = dialogue.speaker_sprite.position.y

	dialogue._o70f0b167(_o649cd1fe)

	assert_lt(dialogue.chatbox.offset_top, top, "the box grew upwards")
	assert_almost_eq(top - dialogue.chatbox.offset_top, sprite_y - dialogue.speaker_sprite.position.y, 0.01, "the portrait rose with it")

	dialogue._o70f0b167(["One", "Two"])

	assert_eq(dialogue.chatbox.offset_top, top, "four or fewer fit the scene box")

	dialogue._o70f0b167(_o649cd1fe)
	dialogue._o7f7d39a2()
	dialogue._o09b0a47f()

	assert_eq(dialogue.chatbox.offset_top, top, "hiding the choices puts the box back")

func _o79030266() -> void :
	var top: float = dialogue.chatbox.offset_top

	dialogue._o70f0b167(["One", "Two", "Three", "Four"])

	assert_eq(dialogue.chatbox.offset_top, top)
	assert_eq(dialogue.options_container.get_child_count(), 4)

func _ofe34a9ca() -> void :
	dialogue.show()

	await offer(_o649cd1fe)

	var box: Rect2 = dialogue.chatbox.get_global_rect()
	var last: Rect2 = _ofc071846()[5].get_global_rect()

	assert_true(box.encloses(last), "the sixth row is inside the box: %s in %s" % [last, box])


func _o842d4739() -> void :
	dialogue.show()

	await offer(_o274fc183)

	var top: float = dialogue.chatbox.get_global_rect().position.y - dialogue.get_global_rect().position.y

	assert_gte(top, dialogue.size.y * DialogueChoice._oe242ad79 - 1.0, "the box stops under the speaker room")
	assert_lt(dialogue._o243f7cdc.size.y, dialogue.options_container.size.y, "and the rest scroll")
	assert_true(dialogue.chatbox.get_global_rect().encloses(dialogue._o243f7cdc.get_global_rect()), "inside the box")



func _oa9cf1a7b() -> void :
	dialogue.show()

	await offer(["One", "Two", "Three", "Four"])

	UIManager.prepare_focus(dialogue)

	await offer(_o649cd1fe)


	UIManager._o084d80fa(dialogue)

	assert_eq(walk_down(), _ofc071846() as Array[Control], "down through all six")

	await offer(["One", "Two"])

	UIManager._o084d80fa(dialogue)

	assert_eq(walk_down().size(), 2, "a short line stops at its last choice")

	await offer(_o274fc183)

	UIManager._o084d80fa(dialogue)

	assert_eq(walk_down(), _ofc071846() as Array[Control], "and a longer one reaches its twelfth")

	UIManager.revert_focus(dialogue)

	for button in dialogue.options_container.get_children():
		assert_eq((button as Control).focus_mode, Control.FOCUS_NONE, "%s is back as the scene authors it" % button.name)


func _o84db1aa3() -> void :
	dialogue.open()
	dialogue.opened_msec -= NPCChatDialogue._o853674ba
	dialogue._o09b0a47f()

	assert_true(dialogue._oc613d661(), "a line on its own advances")

	await offer(_o649cd1fe)

	assert_false(dialogue._oc613d661(), "with choices up the press is theirs")




func _o462ae033() -> void :
	var saved_screens: Dictionary = UIManager.screens
	var saved_stack: Array[String] = UIManager.layer_stack
	var saved_device: int = InputDeviceManager.device
	var root: Control = Control.new()

	UIManager.screens = {}
	UIManager.layer_stack = []
	InputDeviceManager.device = InputDeviceManager.Device.PAD

	add_child_autofree(root)
	dialogue.reparent(root)

	UIManager._oda698b77(root)
	UIManager.register("dialogue", dialogue)

	dialogue.open()
	dialogue._o09b0a47f()

	UIManager.begin_focus_session("dialogue")

	await wait_process_frames(3)

	var landed: Array = []

	for options in [_o649cd1fe, ["One", "Two"], _o649cd1fe]:
		await offer(options)
		await wait_process_frames(2)

		var owner_control: Control = dialogue.get_viewport().gui_get_focus_owner()

		landed.append(owner_control != null and owner_control in _ofc071846())


		dialogue._o09b0a47f()

		await wait_process_frames(3)

	UIManager.end_focus_session()
	UIManager._oda698b77(null)
	UIManager.screens = saved_screens
	UIManager.layer_stack = saved_stack
	InputDeviceManager.device = saved_device

	assert_eq(landed, [true, true, true], "focus is on a choice each time they come up")
