class_name BoardPickerPopup

extends MenuPopup











@onready var readout: PopupRow = $"Frame/Container/Content/Body/Readout"
@onready var help: PopupRow = $"Frame/Container/Content/Body/Help"


@onready var list: VBoxContainer = $"Frame/Container/Content/Body/Scroll/List"


@onready var buttons: PopupButtons = $"Frame/Container/Content/Body/Buttons"






var board: Array[int] = []


var limit: int = 0


var carried: int = -1


var _od52034c1: PackedScene = preload("res://resources/lists/list_static_ordered_checkbox_element.tscn")










func _of2188791(_0: Array, _1: int, _2: Array) -> void :
	limit = _1
	board = []
	carried = -1

	for _3 in _0:

		if int(_3) < 0 or int(_3) >= _2.size() or int(_3) in board or board.size() >= limit:
			continue

		board.append(int(_3))

	build_rows(_2)
	refresh()
	open()


func _o91722125() -> Array[int]:
	return board.duplicate()


func _o2616622a() -> Control:

	if list.get_child_count() == 0:
		return buttons.decline_button

	return (list.get_child(0) as ListStaticOrderedCheckboxElement).checkmark






func build_rows(_4: Array) -> void :

	if list.get_child_count() == _4.size():
		for _5 in list.get_children():
			var _6: ListStaticOrderedCheckboxElement = _5 as ListStaticOrderedCheckboxElement

			_6.update(_6.key, tr(str(_4[int(_6.key)])))

		return

	for _7 in list.get_children():
		list.remove_child(_7)
		_7.queue_free()

	for _8 in _4.size():
		var _9: ListStaticOrderedCheckboxElement = _od52034c1.instantiate() as ListStaticOrderedCheckboxElement

		_9.size_flags_vertical = Control.SIZE_EXPAND_FILL

		list.add_child(_9)

		_9.update(_8, tr(str(_4[_8])))
		_9.ticked.connect(_o927f213d)
		_9.dropped.connect(_o1c4823ed)
		_9.carry_pressed.connect(_o44f95765)

	UIManager._ocede837d(self)




func refresh() -> void :
	var _10: bool = board.size() >= limit
	var _11: Array[ListStaticOrderedCheckboxElement] = []

	for _12 in list.get_children():
		_11.append(_12 as ListStaticOrderedCheckboxElement)

	_11.sort_custom(_o58ec6571)

	for _13 in _11.size():
		var _14: ListStaticOrderedCheckboxElement = _11[_13]
		var _15: bool = int(_14.key) in board

		list.move_child(_14, _13)

		_14._ob046165a(_15)
		_14.set_draggable(_15)
		_14._o85f865df(int(_14.key) == carried)
		_14._o91c56a7b = carried >= 0


		_14.set_editable(_15 or not _10)

	readout.set_text(tr("PROFILE_BOARD_READOUT") % [board.size(), limit])
	help.set_text(_oef3f7542())
	buttons._o0df99a29( not board.is_empty())






func _o58ec6571(_16: ListStaticOrderedCheckboxElement, _17: ListStaticOrderedCheckboxElement) -> bool:
	var _18: int = board.find(int(_16.key))
	var _19: int = board.find(int(_17.key))


	if _18 >= 0 and _19 >= 0:
		return _18 < _19


	if _18 >= 0 or _19 >= 0:
		return _18 >= 0

	return int(_16.key) < int(_17.key)


func _oef3f7542() -> String:

	if InputDeviceManager._ode4fd6e0():
		return tr("PROFILE_BOARD_PAD_HELP") % InputDeviceManager._oc11e5cab("ui_pick_up")

	return tr("PROFILE_BOARD_DRAG_HELP")





func _o927f213d(_20: Variant, _21: bool) -> void :
	var _22: int = int(_20)


	if _21 and not _22 in board and board.size() < limit:
		board.append(_22)

	elif not _21:
		board.erase(_22)

		if carried == _22:
			carried = -1

	refresh()





func _o1c4823ed(_23: Variant, _24: Variant) -> void :
	move_block(int(_23), board.find(int(_24)))

	refresh()





func _o44f95765(_25: Variant) -> void :
	var _26: int = int(_25)

	var _27: int = -1


	if carried < 0:
		carried = _26 if _26 in board else -1

	elif carried != _26 and _26 in board:
		move_block(carried, board.find(_26))

		_27 = carried
		carried = -1

	else:
		carried = -1

	refresh()


	if _27 >= 0 and UIManager._o505c358b(get_row(_27).checkmark):
		get_row(_27).checkmark.grab_focus()




func get_row(_28: int) -> ListStaticOrderedCheckboxElement:
	for _29 in list.get_children():

		if int((_29 as ListStaticOrderedCheckboxElement).key) == _28:
			return _29

	return null




func _odf257bec() -> bool:

	if carried < 0:
		return false

	carried = -1

	refresh()

	return true





func move_block(_30: int, _31: int) -> void :

	if not _30 in board or _31 < 0 or _31 >= board.size():
		return

	board.erase(_30)
	board.insert(_31, _30)
