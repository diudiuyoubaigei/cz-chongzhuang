extends GutTest





















var dialogue: DialogueChoice


var saved_fade_duration: float = 0.0






const SOURCE_INSTANCE: String = "npc-instance"


const _o482b3f98: int = 0
const _o7aa184a6: int = 1





func before_all() -> void :

	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration

func _o7594f807() -> void :
	var _0: PackedScene = load("res://scenes/gui/elements/dialogue_choice.tscn") as PackedScene
	dialogue = _0.instantiate() as DialogueChoice


	add_child_autofree(dialogue)

func _o8d502f94() -> void :

	dialogue.close(false)





func _oc91167c4(_1: Array = ["CHOICE_ONE", "CHOICE_TWO"]) -> void :
	dialogue._o84622311(_o4616dc23("node-one", _1), null)



	await get_tree().process_frame






func _o4616dc23(_2: String, _3: Array = []) -> Dictionary:
	return {
		"opcode": Opcodes.Dialogue.Open, 
		"source": SOURCE_INSTANCE, 
		"speaker": "Coder", 
		"text": "A line to read.", 
		"node_id": _2, 
		"choices": _3
	}





func _oe4d94122(_4: bool) -> InputEventMouseButton:
	var _5: InputEventMouseButton = _o7013fe76(_4)

	_5.device = InputEvent.DEVICE_ID_EMULATION

	return _5





func _o7013fe76(_6: bool) -> InputEventMouseButton:
	var _7: InputEventMouseButton = InputEventMouseButton.new()

	_7.button_index = MOUSE_BUTTON_LEFT
	_7.pressed = _6
	_7.position = _o27bc30b4()

	return _7






func _oad00f0bf(_8: bool, _9: int = _o482b3f98) -> InputEventScreenTouch:
	return _obb44b3e5(_8, _9, _o27bc30b4(), false)








func _obb44b3e5(_10: bool, _11: int, _12: Vector2, _13: bool) -> InputEventScreenTouch:
	var _14: InputEventScreenTouch = InputEventScreenTouch.new()

	_14.index = _11
	_14.pressed = _10
	_14.canceled = _13
	_14.position = _12

	return _14


func _o27bc30b4() -> Vector2:
	return dialogue.chatbox.size / 2.0


func _o9c3a527d() -> Vector2:
	return dialogue.chatbox.size + Vector2(20.0, 20.0)




func _o96e8ef6f() -> bool:
	if not dialogue.options_container.visible:
		return false

	for _15 in dialogue.options_container.get_children():
		if _15.visible:
			return true

	return false



func _o50a737cb() -> void :
	await _oc91167c4()

	watch_signals(dialogue)

	assert_gt(dialogue.chatbox.size.x, 0.0, "the box should have resolved a rect to be tapped in")


	dialogue.handle_chatbox_gui_input(_oe4d94122(true))

	assert_false(_o96e8ef6f(), "the emulated click must not raise the choices")



	dialogue.handle_chatbox_gui_input(_oad00f0bf(true))

	assert_false(_o96e8ef6f(), "the choices must stay down while the finger is")

	dialogue.handle_chatbox_gui_input(_oe4d94122(false))

	assert_false(_o96e8ef6f(), "and through the click emulated for the lift")

	dialogue.handle_chatbox_gui_input(_oad00f0bf(false))

	assert_true(_o96e8ef6f(), "the lift is what raises them")
	assert_false(dialogue._o337927ec, "and spends the line it advanced from")
	assert_true(dialogue.pending_choices.is_empty(), "which leaves nothing else pending")


	assert_signal_not_emitted(dialogue, "option_selected", "a tap to continue must not also pick a choice")
	assert_true(dialogue.pending_action.is_empty(), "so there is no choice queued to send")
	assert_false(dialogue._o2fdaed54, "and the panel is not waiting to send one")



func _o3d9a68dc() -> void :
	await _oc91167c4()

	dialogue.handle_chatbox_gui_input(_oad00f0bf(true))
	dialogue.handle_chatbox_gui_input(_oad00f0bf(false))

	assert_true(_o96e8ef6f(), "the first tap raised the choices")

	dialogue.handle_chatbox_gui_input(_oad00f0bf(true))
	dialogue.handle_chatbox_gui_input(_oad00f0bf(false))

	assert_true(_o96e8ef6f(), "a second tap leaves them up")
	assert_true(dialogue.pending_action.is_empty(), "and picks none of them")
	assert_false(dialogue._o2fdaed54, "so nothing is queued to send")



func _o37ba06b5() -> void :
	await _oc91167c4()

	dialogue.handle_chatbox_gui_input(_o7013fe76(true))

	assert_true(_o96e8ef6f(), "a mouse press should raise the choices on the press")
	assert_false(dialogue._o337927ec, "and advance the line with it")


func _o1bb6b490() -> void :
	await _oc91167c4()

	dialogue.handle_chatbox_gui_input(_oad00f0bf(true))
	dialogue.handle_chatbox_gui_input(_obb44b3e5(false, _o482b3f98, _o9c3a527d(), false))

	assert_false(_o96e8ef6f(), "a lift off the box is not a tap on it")
	assert_true(dialogue._o337927ec, "so the line is still waiting to be read")

	dialogue.handle_chatbox_gui_input(_oad00f0bf(true))
	dialogue.handle_chatbox_gui_input(_obb44b3e5(false, _o482b3f98, _o27bc30b4(), true))

	assert_false(_o96e8ef6f(), "and neither is a touch the system cancelled")
	assert_true(dialogue._o337927ec, "which leaves the line where it was")



func _ofde24785() -> void :
	await _oc91167c4()

	dialogue.handle_chatbox_gui_input(_oad00f0bf(true, _o482b3f98))
	dialogue.handle_chatbox_gui_input(_oad00f0bf(true, _o7aa184a6))

	dialogue.handle_chatbox_gui_input(_oad00f0bf(false, _o482b3f98))

	assert_false(_o96e8ef6f(), "the finger that lost the tap cannot advance it")

	dialogue.handle_chatbox_gui_input(_oad00f0bf(false, _o7aa184a6))

	assert_true(_o96e8ef6f(), "the one that owns it advances the line once")



func _o79a4b2ed() -> void :
	await _oc91167c4()

	dialogue.handle_chatbox_gui_input(_oad00f0bf(true))


	dialogue.handle_continue_pressed()

	assert_true(_o96e8ef6f(), "the keybind advance raises the choices")
	assert_eq(dialogue.continue_touch_index, -1, "and takes the tap still being held with it")

	dialogue.handle_chatbox_gui_input(_oad00f0bf(false))

	assert_true(dialogue.pending_action.is_empty(), "so the lift picks nothing off the screen it raised")
	assert_false(dialogue._o2fdaed54, "and queues nothing to send")



func _ob97dac82() -> void :
	await _oc91167c4()

	dialogue.handle_chatbox_gui_input(_oad00f0bf(true))

	dialogue._oe638f84c(_o4616dc23("node-two", ["CHOICE_THREE"]))

	dialogue.handle_chatbox_gui_input(_oad00f0bf(false))

	assert_false(_o96e8ef6f(), "the lift must not advance a line it never pressed")
	assert_true(dialogue._o337927ec, "so the new line is still waiting to be read")
