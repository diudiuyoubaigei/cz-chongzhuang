extends GutTest













var gui: GUI


var chatbox: Chatbox


var saved_fade_duration: float = 0.0






const PARTNER_ID: String = "019f35b5-b76e-7cc8-8bf5-850b2ac8f223"


const PARTNER_NAME: String = "Tester"


const _o2a6b84c4: float = 0.3





func before_all() -> void :

	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration

func _o7594f807() -> void :
	var scene: PackedScene = load("res://scenes/gui/gui.tscn") as PackedScene

	gui = scene.instantiate() as GUI

	_o57cdab87(gui)

	chatbox = gui.chatbox

	Network.send_queue.clear()


func open_conversation() -> void :
	chatbox.display()
	chatbox._oed7a1b48(PARTNER_ID, PARTNER_NAME)
	chatbox.filter_chat_type(Modules.ChatType.PrivateMessage)


func press_enter(text: String) -> void :
	chatbox.input.text = text
	chatbox.input.text_submitted.emit(text)


func _o3d53bf05(text: String) -> void :
	chatbox.input.text = text
	chatbox.handle_submit_button_pressed()






func _oc8f17bb6(submit: Callable, text: String) -> int:
	var before: int = Network.send_queue.size()

	submit.call(text)

	await wait_seconds(_o2a6b84c4)

	return Network.send_queue.size() - before







func _oc18f95c2(submit: Callable, text: String, open: Callable) -> int:
	open.call()

	var control: int = await _oc8f17bb6(submit, "")

	open.call()

	var sent: int = await _oc8f17bb6(submit, text)

	return sent - control


func _o502abc2a() -> void :
	open_conversation()

	assert_eq(chatbox.selected_private_message_username, PARTNER_ID, "the first conversation should be selected")

	var extra: int = await _oc18f95c2(press_enter, "hello from enter", open_conversation)

	assert_eq(extra, 1, "Enter in the whisper tab should send the whisper")


func _oabf97a07() -> void :
	var extra: int = await _oc18f95c2(_o3d53bf05, "hello from the button", open_conversation)

	assert_eq(extra, 1, "the send button should send the whisper")


func _od87cab34() -> void :
	var open_from_friends: Callable = func() -> void : gui._o23762677(PARTNER_NAME)
	var pm: Callable = func(text: String) -> void :
		press_enter("" if text.is_empty() else chatbox.input.text + text)

	var extra: int = await _oc18f95c2(pm, "hello from the friends list", open_from_friends)

	assert_eq(extra, 1, "a /pm line from the friends list should send the whisper")



func _o1416a943() -> void :
	chatbox.display()

	var line: String = "/pm *" + PARTNER_NAME + "* hello"

	chatbox.input.text = line
	chatbox.handle_input_text_changed(line)

	assert_false(chatbox.suggestions.is_open(), "the completion strip should be closed on a /pm message")


func _o0e3f1f60() -> void :
	chatbox.display()
	chatbox.filter_chat_type(Modules.ChatType.PrivateMessage)

	assert_true(chatbox.selected_private_message_username.is_empty(), "no conversation should be picked yet")

	var sent: int = await _oc8f17bb6(press_enter, "hello nobody")

	assert_eq(sent, 0, "a whisper with no conversation should send nothing")
	assert_eq(chatbox.input.text, "hello nobody", "the unsent line should stay in the box")
	assert_true(chatbox.private_message_empty_hint.visible, "the hint should say a conversation is needed")
