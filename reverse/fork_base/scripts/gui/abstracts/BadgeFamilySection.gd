class_name BadgeFamilySection

extends VBoxContainer











@onready var name_label: Label = $"Header/Row/Name"
@onready var _o1e611bbf: Label = $"Header/Row/Readout"



@onready var body: PanelContainer = $"Body"
@onready var track: VBoxContainer = $"Body/List/Track"


@onready var status_label: Label = $"Body/List/Status"
@onready var _o30748b0e: HBoxContainer = $"Body/List/Progress"
@onready var progress_bar: TextureProgressBar = $"Body/List/Progress/Bar/Fill"
@onready var progress_label: Label = $"Body/List/Progress/Value"



@onready var _oe8b30ca4: HBoxContainer = $"Body/List/Current"
@onready var _o0fe14c95: TextureProgressBar = $"Body/List/Current/Bar/Fill"
@onready var _oc256059e: Label = $"Body/List/Current/Value"






var family: String = ""


var drawn: Array = []


var _o987c8d45: PackedScene = preload("res://resources/badge_slot_element.tscn")


var slots: Array[BadgeSlotElement] = []






const _o91938436: int = 7


const _o7fc655df: int = 2



const _o2a86d060: Color = Color(0.3, 0.8, 0.3, 1)






signal badge_focused(slot: BadgeSlotElement)








func _o782a84db(_0: int) -> void :

	while slots.size() < _0:
		var _1: BadgeSlotElement = _o987c8d45.instantiate() as BadgeSlotElement

		_1.focus_entered.connect(badge_focused.emit.bind(_1))
		slots.append(_1)


	while slots.size() > _0:
		var _2: BadgeSlotElement = slots.pop_back()

		_2.get_parent().remove_child(_2)
		_2.queue_free()

	_o5b8f79ac()


func _o5b8f79ac() -> void :

	while track.get_child_count() < get_rows():
		track.add_child(_o3b096de7())

	for _3 in slots.size():
		var _4: HBoxContainer = track.get_child(floori(float(_3) / _o91938436)) as HBoxContainer
		var _5: BadgeSlotElement = slots[_3]


		if _5.get_parent() == null:
			_4.add_child(_5)
		elif _5.get_parent() != _4:
			_5.reparent(_4, false)

		_4.move_child(_5, _3 % _o91938436)


	while track.get_child_count() > get_rows():
		var _6: Node = track.get_child(track.get_child_count() - 1)

		track.remove_child(_6)
		_6.queue_free()


func _o3b096de7() -> HBoxContainer:
	var _7: HBoxContainer = HBoxContainer.new()

	_7.name = "Row %d" % (track.get_child_count() + 1)
	_7.alignment = BoxContainer.ALIGNMENT_CENTER
	_7.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_7.add_theme_constant_override("separation", _o7fc655df)

	return _7


func get_rows() -> int:
	return ceili(float(slots.size()) / _o91938436)




func get_row_size(_8: int) -> int:
	return clampi(slots.size() - _8 * _o91938436, 0, _o91938436)







func _o363dda39(_9: int, _10: int) -> BadgeSlotElement:

	if slots.is_empty():
		return null

	var _11: int = clampi(_9, 0, get_rows() - 1)

	return slots[_11 * _o91938436 + clampi(_10, 0, get_row_size(_11) - 1)]





func _o6c0ac228(_12: int) -> float:
	return _12 % _o91938436 - (get_row_size(floori(float(_12) / _o91938436)) - 1) / 2.0




func _o7d26c1c9(_13: int) -> float:
	return _13 - (get_rows() - 1) / 2.0






func _oa0ee77a8(_14: int, _15: float) -> BadgeSlotElement:

	if slots.is_empty():
		return null

	var _16: int = clampi(_14, 0, get_rows() - 1)

	return _o363dda39(_16, ceili(_15 + (get_row_size(_16) - 1) / 2.0 - 0.5))




func _o1654d090(_17: float) -> int:
	return clampi(ceili(_17 + (get_rows() - 1) / 2.0 - 0.5), 0, maxi(get_rows() - 1, 0))


func get_slots() -> Array[BadgeSlotElement]:
	return slots.duplicate()





func set_heading(_18: String, _19: String) -> void :
	name_label.text = _18
	_o1e611bbf.text = _19




func show_line(_20: String) -> void :
	status_label.text = _20
	status_label.visible = not _20.is_empty()
	status_label.self_modulate = Color.WHITE
	_o30748b0e.hide()
	_oe8b30ca4.hide()


func _ob081b655() -> void :
	show_line(tr("COMPLETED"))

	status_label.self_modulate = _o2a86d060







func _o84321117(_21: float, _22: float, _23: String) -> void :
	fill_bar(progress_bar, progress_label, _21, _22, _23)

	_o30748b0e.show()
	status_label.hide()
	_oe8b30ca4.hide()






func _oee443459(_24: float, _25: float, _26: String) -> void :
	fill_bar(_o0fe14c95, _oc256059e, _24, _25, _26)

	_oe8b30ca4.show()









func fill_bar(_27: TextureProgressBar, _28: Label, _29: float, _30: float, _31: String) -> void :
	_27.max_value = maxf(_30, 1.0)
	_27.value = minf(_29, _27.max_value)
	_28.text = _31
	_28.self_modulate = Color.WHITE.lerp(_o2a86d060, _27.value / _27.max_value)
