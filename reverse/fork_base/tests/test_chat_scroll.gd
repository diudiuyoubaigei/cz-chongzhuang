extends GutTest
















var gui: GUI


var chatbox: Chatbox


var saved_fade_duration: float = 0.0






const _o3da4f991: int = 60


const _ob18ac3ec: int = 3



const _oc6a293e2: int = 10



const _oc21288b5: float = 3.0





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


func feed_message(chat_type: int, text: String) -> void :
	chatbox._o469bd163({
		"source": "Tester", 
		"message": text, 
		"colour": "#FFFFFF", 
		"chat_type": chat_type, 
	})


func _o7b0ac738() -> void :
	chatbox.display()

	for i in range(_o3da4f991):
		feed_message(Modules.ChatType.Global, "global message %d padding padding padding" % i)

	for i in range(_ob18ac3ec):
		feed_message(Modules.ChatType.Game, "game message %d" % i)

	chatbox.filter_chat_type(Modules.ChatType.Global)

	await wait_process_frames(_oc6a293e2)


func _o3166df13(scroll_value: int) -> void :
	chatbox.chat_log_scroll.scroll_vertical = scroll_value
	chatbox.chat_log_scroll.handle_reader_moved()




func _of52dbb1c() -> void :
	await _o7b0ac738()

	var scroll: ChatLogScroll = chatbox.chat_log_scroll
	var global_bottom: int = scroll._o54857fec()


	assert_gt(global_bottom, 0, "global log should be taller than the viewport")

	var reading_spot: int = global_bottom / 4

	_o3166df13(reading_spot)

	assert_false(scroll.stick_to_bottom, "reading above the bottom should unstick the log")

	chatbox.filter_chat_type(Modules.ChatType.Game)

	await wait_process_frames(_oc6a293e2)


	assert_true(scroll.stick_to_bottom, "a first visit should pin the tab to its newest message")
	assert_eq(scroll.scroll_vertical, scroll._o54857fec(), "the view should sit exactly on the bottom of the game tab")

	chatbox.filter_chat_type(Modules.ChatType.Global)

	await wait_process_frames(_oc6a293e2)


	assert_false(scroll.stick_to_bottom, "returning to a spot above the bottom should stay unstuck")
	assert_almost_eq(float(scroll.scroll_vertical), float(reading_spot), _oc21288b5, "returning to global should restore the reading spot")


func _o2fe81a7c() -> void :
	await _o7b0ac738()

	var scroll: ChatLogScroll = chatbox.chat_log_scroll

	_o3166df13(scroll._o54857fec() / 4)

	assert_false(scroll.stick_to_bottom, "reading above the bottom should unstick the log")


	chatbox.hide_with_timer()
	chatbox.display()

	await wait_process_frames(_oc6a293e2)

	assert_true(scroll.stick_to_bottom, "reopening should pin the tab to its newest message")
	assert_eq(scroll.scroll_vertical, scroll._o54857fec(), "reopening should read from the bottom of the log")
