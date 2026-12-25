class_name ItemAmountInput

extends Control






















@export var field_path: NodePath = ^"Amount"


@export var slider_path: NodePath = ^"Slider"


@export var minimum: int = 1


@export var maximum: int = 10000


var field: LineEdit


var slider: HSlider



var _o543e3a0b: String = "1"


var syncing: bool = false






signal amount_changed(amount: int)






func _ready() -> void :
	field = get_node_or_null(field_path) as LineEdit
	slider = get_node_or_null(slider_path) as HSlider

	if field:
		field.text_changed.connect(_od6858fb1)

	if slider:
		slider.min_value = minimum
		slider.max_value = maximum
		slider.value_changed.connect(_ob194be7f)

	set_amount(minimum)






func _ob3ba77c6() -> void :
	var _0: Control = (slider as Control) if slider else (field as Control)

	if not _0:
		return

	_0.focus_mode = Control.FOCUS_ALL
	_0.grab_focus.call_deferred()





func _oa1252523(_1: int) -> void :
	maximum = maxi(minimum, _1)

	if slider:
		slider.max_value = maximum

	set_amount(get_amount())




func set_amount(_2: int) -> void :
	var _3: int = clampi(_2, minimum, maximum)

	syncing = true

	_o543e3a0b = str(_3)

	if field:
		field.text = _o543e3a0b
		field.caret_column = _o543e3a0b.length()

	if slider:
		slider.value = _3

	syncing = false

	amount_changed.emit(_3)



func get_amount() -> int:
	if not field:
		return minimum

	var _4: String = Utils._ob31cb750(field.text)

	if not _4.is_valid_int():
		return minimum

	return clampi(int(_4), minimum, maximum)





func _od6858fb1(_5: String) -> void :
	if syncing:
		return

	var _6: bool = Modules.INPUT_REGEX.search(_5) != null\
	and not Utils._of03a8fa4(_5, _o543e3a0b)\
	and not _5.ends_with("k.")\
	and not _5.ends_with("m.")

	if not _6:

		field.text = _o543e3a0b
		field.caret_column = _o543e3a0b.length()
		return

	_o543e3a0b = _5


	if slider:
		syncing = true
		slider.value = get_amount()
		syncing = false

	amount_changed.emit(get_amount())


func _ob194be7f(_7: float) -> void :
	if syncing:
		return

	var _8: int = maxi(minimum, int(_7))

	syncing = true
	_o543e3a0b = str(_8)

	if field:
		field.text = _o543e3a0b
		field.caret_column = _o543e3a0b.length()

	syncing = false

	amount_changed.emit(_8)
