class_name AmountPopup

extends MenuPopup


















@onready var input_field: LineEdit = $"Frame/Container/Content/Body/Amount"






var input_slider: HSlider


var old_text: String = "1"






func _ready() -> void :
	super._ready()

	input_slider = body.get_node_or_null(^"Slider") as HSlider



	if not input_field.text_changed.is_connected(_od6858fb1):
		input_field.text_changed.connect(_od6858fb1)

	if not input_field.text_submitted.is_connected(handle_text_submitted):
		input_field.text_submitted.connect(handle_text_submitted)

	if input_slider and not input_slider.value_changed.is_connected(_ob194be7f):
		input_slider.value_changed.connect(_ob194be7f)


func open() -> void :
	old_text = "1"
	input_field.text = "1"

	super.open()





func _of684e766(_0: int, _1: int = 1) -> void :
	if input_slider == null:
		return

	input_slider.max_value = _0
	input_slider.value = _1



	input_field.text = str(maxi(int(input_slider.value), 1))
	old_text = input_field.text



func _ob3ba77c6() -> void :
	var _2: Control = (input_slider as Control) if input_slider else (input_field as Control)

	_2.focus_mode = Control.FOCUS_ALL
	_2.grab_focus.call_deferred()





func _od6858fb1(_3: String) -> void :
	if Modules.INPUT_REGEX.search(_3) and not Utils._of03a8fa4(_3, old_text)\
	and not _3.ends_with("k.") and not _3.ends_with("m."):
		old_text = str(_3)


		if input_slider:
			input_slider.set_value_no_signal(mini(int(Utils._ob31cb750(_3)), int(input_slider.max_value)))

		return

	input_field.text = old_text
	input_field.caret_column = old_text.length()




func handle_text_submitted(_4: String) -> void :
	handle_accepted()




func _ob194be7f(_5: float) -> void :

	if _5 < 1:
		_5 = 1

	input_field.text = str(int(_5))
	old_text = input_field.text
