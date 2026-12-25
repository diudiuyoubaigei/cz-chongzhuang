extends GutTest














var gui: GUI


var saved_fade_duration: float = 0.0
var saved_device: InputDeviceManager.Device = InputDeviceManager.Device.KEYBOARD_MOUSE






const LAPSED: String = "misc:MEMBERSHIP_LAPSED"
const _o14def8c0: String = "misc:MEMBERSHIP_LAPSED_PETS;names=Rex, Mia"


const PLAYER_ID: String = "019f35b5-b76e-7cc8-8bf5-850b2ac8f223"
const PLAYER_NAME: String = "Thessaly"








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_device = InputDeviceManager.device
	InputDeviceManager.device = InputDeviceManager.Device.KEYBOARD_MOUSE

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI
	_o57cdab87(gui)


func _o8d502f94() -> void :
	UIManager.end_focus_session()
	InputDeviceManager.device = saved_device

	await wait_process_frames(4)





func _o0e4edba5(message: String) -> Dictionary:
	return {
		"chat_type": Modules.ChatType.Game, 
		"source": "SERVER", 
		"message": message, 
		"colour": "white", 
		"target": ""
	}


func _oef88bcd8() -> ChatElement:
	return gui.chatbox.chat_log.get_child(gui.chatbox.chat_log.get_child_count() - 1) as ChatElement




func _od7687d4f() -> void :
	watch_signals(gui.chatbox)

	for message in [LAPSED, _o14def8c0]:
		gui.chatbox._o469bd163(_o0e4edba5(message))

		var line: ChatElement = _oef88bcd8()

		assert_true(line._o7b988008, "the notice is marked as a store link")
		assert_string_contains(line._od5964a6f(), "[url href=" + ChatElement._o304fdf68)

		line.message_label.meta_clicked.emit(ChatElement._o304fdf68)

	assert_signal_emit_count(gui.chatbox, "store_requested", 2, "each press asks for the store")


func _o1f7df620() -> void :
	gui.chatbox._o469bd163(_o0e4edba5(_o14def8c0))

	var line: ChatElement = _oef88bcd8()

	assert_string_contains(line._od5964a6f(), "Rex, Mia")
	assert_false(line._od5964a6f().contains("MEMBERSHIP_LAPSED"), "the key itself never shows")


func _o818e46e0() -> void :
	watch_signals(gui.chatbox)

	gui.chatbox._o469bd163({
		"chat_type": Modules.ChatType.Game, 
		"source": PLAYER_NAME, 
		"username": PLAYER_ID, 
		"message": LAPSED, 
		"colour": "#ffffff"
	})

	var typed: ChatElement = _oef88bcd8()

	assert_false(typed._o7b988008, "a player line is never a store link")
	assert_false(typed._od5964a6f().contains("[url href=" + ChatElement._o304fdf68), "nor drawn as one")

	typed.message_label.meta_clicked.emit(ChatElement._o304fdf68)

	gui.chatbox._o469bd163(_o0e4edba5("misc:WELCOME_BACK;name=Kaetram"))

	assert_false(_oef88bcd8()._o7b988008, "another notice is no link")
	assert_signal_not_emitted(gui.chatbox, "store_requested")




func _o6ae26c26() -> void :
	InputDeviceManager.device = InputDeviceManager.Device.PAD

	gui.chatbox._o469bd163(_o0e4edba5(LAPSED))

	var line: ChatElement = _oef88bcd8()

	line._o149bc04b(true)

	assert_eq(line.focus_mode, Control.FOCUS_ALL, "a pad can land on the notice")

	watch_signals(gui.chatbox)

	gui.chatbox._o631ce9f3(line)

	assert_signal_emitted(gui.chatbox, "store_requested")




func _of5f95406() -> void :
	var connected: bool = false

	for connection in gui.chatbox.store_requested.get_connections():

		if connection.callable.get_method() == "toggle":
			connected = true

	assert_true(connected, "the chat ask reaches the GUI toggle")
