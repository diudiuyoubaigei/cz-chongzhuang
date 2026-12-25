class_name ColosseumRepair

extends Menu













@onready var list: VBoxContainer = $"Frame/Container/Content/Panels/List Pane/Scroll/List"
@onready var empty_label: Label = $"Frame/Container/Content/Panels/List Pane/Empty"


@onready var detail: VBoxContainer = $"Frame/Container/Content/Panels/Detail Pane/Detail"


@onready var name_label: Label = $"Frame/Container/Content/Panels/Detail Pane/Detail/Name"
@onready var price_label: Label = $"Frame/Container/Content/Panels/Detail Pane/Detail/Price"


@onready var slider: HSlider = $"Frame/Container/Content/Panels/Detail Pane/Detail/Picker/Slider"
@onready var _o18a64337: Button = $"Frame/Container/Content/Panels/Detail Pane/Detail/Picker/Minus"
@onready var _o9c84fa2f: Button = $"Frame/Container/Content/Panels/Detail Pane/Detail/Picker/Plus"
@onready var _o95738b91: Button = $"Frame/Container/Content/Panels/Detail Pane/Detail/Picker/Max"
@onready var amount_label: Label = $"Frame/Container/Content/Panels/Detail Pane/Detail/Amount"


@onready var _o5e86cf87: Label = $"Frame/Container/Content/Panels/Detail Pane/Detail/Preview"
@onready var _oc464a1a6: Label = $"Frame/Container/Content/Panels/Detail Pane/Detail/Cost"


@onready var _oec9aed58: Button = $"Frame/Container/Content/Panels/Detail Pane/Detail/Repair"


@onready var _oef662697: Label = $"Frame/Container/Content/Footer/Elements/Balance"






var tokens: int = 0


var pieces: Array[Dictionary] = []


var selected: int = -1


var row_scene: PackedScene = preload("res://resources/colosseum/repair_row.tscn")






const _o06ea5e2c: float = 100.0


const _of216e487: float = 100.0


const _o19cdec0f: Color = Color(1, 0.38, 0.38, 1)
const _ob837d9cc: Color = Color(1, 1, 1, 1)






func _ready() -> void :
	slider.value_changed.connect(_ob194be7f)
	_o18a64337.pressed.connect(_o249016dd.bind(-1))
	_o9c84fa2f.pressed.connect(_o249016dd.bind(1))
	_o95738b91.pressed.connect(_o3936c990)
	_oec9aed58.pressed.connect(_o49e770b9)

	draw()





func handle_list(_0: int, _1: Array[Dictionary]) -> void :
	var _2: Dictionary = pieces[selected] if selected >= 0 and selected < pieces.size() else {}

	tokens = _0
	pieces = _1
	selected = find_piece(_2) if not _2.is_empty() else -1


	if selected < 0 and not pieces.is_empty():
		selected = 0

	draw()




func find_piece(_3: Dictionary) -> int:
	for _4 in pieces.size():

		if pieces[_4].source == _3.source and pieces[_4].index == _3.index:
			return _4

	return -1


func draw() -> void :
	for _5 in list.get_children():
		list.remove_child(_5)
		_5.queue_free()

	for _6 in pieces.size():
		var _7: ColosseumRepairRow = row_scene.instantiate() as ColosseumRepairRow

		list.add_child(_7)
		_7.set_piece(pieces[_6], _6 == selected)
		_7.pressed.connect(select.bind(_6))

	empty_label.visible = pieces.is_empty()
	detail.visible = selected >= 0
	_oef662697.text = tr("COLOSSEUM_REPAIR_BALANCE").replace("{{tokens}}", Utils._odaa9ab7d(tokens))


	if selected < 0:
		return

	var _8: Dictionary = pieces[selected]

	name_label.text = Utils._o18db31c8(_8.key).get("name", _8.key)
	price_label.text = tr("COLOSSEUM_REPAIR_PRICE").replace("{{price}}", str(_8.price))

	slider.min_value = 1
	slider.max_value = max(1, _8.full)


	slider.set_value_no_signal(clampi(tokens, 1, max(1, _8.full)))

	draw_amount()




func select(_9: int) -> void :
	selected = _9

	draw()


func draw_amount() -> void :
	var _10: Dictionary = pieces[selected]
	var _11: int = int(slider.value)

	amount_label.text = Utils._odaa9ab7d(_11)
	_o5e86cf87.text = _o8f45e801(_10, _11)
	_oc464a1a6.text = tr("COLOSSEUM_REPAIR_COST").replace("{{cost}}", Utils._odaa9ab7d(_11))
	_oc464a1a6.add_theme_color_override("font_color", _o19cdec0f if _11 > tokens else _ob837d9cc)

	_o18a64337.disabled = _11 <= 1
	_o9c84fa2f.disabled = _11 >= _10.full
	_o95738b91.disabled = _11 >= _10.full
	_oec9aed58.disabled = _11 > tokens or _11 < 1






func _o8f45e801(_12: Dictionary, _13: int) -> String:

	if _13 >= _12.full:
		return tr("COLOSSEUM_REPAIR_FULL")

	var _14: float = _oebaae2d1(_12, _13)
	var _15: float = _12.durability / _o06ea5e2c + _14

	return tr("COLOSSEUM_REPAIR_PREVIEW").replace("{{restored}}", "%.1f" % _14).replace("{{after}}", "%.1f" % _15)






static func _oebaae2d1(_16: Dictionary, _17: int) -> float:
	var _18: float = _of216e487 - _16.durability / _o06ea5e2c

	return minf(_18, float(_17) / maxi(1, _16.price))




func _ob194be7f(_19: float) -> void :
	draw_amount()




func _o249016dd(_20: int) -> void :
	slider.value = clampf(slider.value + _20, slider.min_value, slider.max_value)


func _o3936c990() -> void :
	slider.value = slider.max_value


func _o49e770b9() -> void :

	if selected < 0 or selected >= pieces.size():
		return

	var _21: Dictionary = pieces[selected]

	Network.send(Packets.Repair, Opcodes.Repair.Repair, {
		"source_unsigned_byte" = _21.source, 
		"index_short" = _21.index, 
		"tokens_int" = int(slider.value)
	})
