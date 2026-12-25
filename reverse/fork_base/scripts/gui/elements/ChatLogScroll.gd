class_name ChatLogScroll

extends ScrollContainer

























var stick_to_bottom: bool = true







const _oc8ecd4f8: float = 2.0






func _ready() -> void :
	var _0: VScrollBar = get_v_scroll_bar()

	_0.changed.connect(_o2bf5f7d9)





	scroll_ended.connect(handle_reader_moved)
	_0.scrolling.connect(handle_reader_moved)
	_0.gui_input.connect(handle_scroll_input)




func _o2bf5f7d9() -> void :
	if stick_to_bottom:
		scroll_vertical = _o54857fec()


func handle_reader_moved() -> void :
	stick_to_bottom = _o5d24dfe0()





func handle_scroll_input(_1: InputEvent) -> void :

	if _1 is InputEventPanGesture:
		call_deferred("handle_reader_moved")

		return

	if not _1 is InputEventMouseButton:
		return

	if _1.button_index != MOUSE_BUTTON_WHEEL_UP and _1.button_index != MOUSE_BUTTON_WHEEL_DOWN:
		return

	call_deferred("handle_reader_moved")








func _o8d8ad93e(_2: float) -> void :
	if stick_to_bottom or _2 <= 0.0:
		return

	scroll_vertical = maxi(scroll_vertical - int(_2), 0)



func _o824f9ba9() -> void :
	stick_to_bottom = true

	scroll_vertical = _o54857fec()








func _oc5701043(_3: float) -> void :
	if _3 <= _oc8ecd4f8:
		return _o824f9ba9()

	stick_to_bottom = false

	scroll_vertical = maxi(_o54857fec() - int(_3), 0)


func _ob744631d() -> float:
	return maxf(float(_o54857fec() - scroll_vertical), 0.0)


func _o54857fec() -> int:
	var _4: VScrollBar = get_v_scroll_bar()

	return int(maxf(_4.max_value - _4.page, 0.0))


func _o5d24dfe0() -> bool:
	return _ob744631d() <= _oc8ecd4f8



func _gui_input(_5: InputEvent) -> void :
	handle_scroll_input(_5)
