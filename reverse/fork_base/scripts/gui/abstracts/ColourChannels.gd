class_name ColourChannels

extends VBoxContainer




















@onready var sliders: Array[HSlider] = [
	$"Red/Row/Slider", 
	$"Green/Row/Slider", 
	$"Blue/Row/Slider"
]
@onready var values: Array[Label] = [
	$"Red/Row/Value", 
	$"Green/Row/Value", 
	$"Blue/Row/Value"
]




@onready var intensity_row: PanelContainer = $"Intensity"
@onready var _o65ca913d: HSlider = $"Intensity/Row/Slider"
@onready var _o80d536a9: Label = $"Intensity/Row/Value"



@onready var hex_field: LineEdit = $"Hex/Row/Input"







var colour: Color = Color.WHITE






signal colour_changed(colour: Color)






func _ready() -> void :
	for _0 in sliders:
		_0.value_changed.connect(_ofc1b0e67)

	_o65ca913d.value_changed.connect(_oc87b40f5)

	hex_field.text_changed.connect(_o4ce98a85)
	hex_field.text_submitted.connect(_o59f07438)








func _o286b5a06(_1: bool, _2: int = 0) -> void :
	intensity_row.visible = _1
	_o65ca913d.min_value = _2






func set_colour(_3: Color, _4: bool = true) -> void :
	colour = _3


	if not intensity_row.visible:
		colour.a = 1.0

	var _5: Array[int] = [colour.r8, colour.g8, colour.b8]

	for _6 in range(sliders.size()):


		sliders[_6].set_value_no_signal(_5[_6])
		values[_6].text = str(_5[_6])

	if _4:
		hex_field.text = "#" + colour.to_html(false)

	_o65ca913d.set_value_no_signal(colour.a8)



	_o80d536a9.text = str(int(_o65ca913d.value))









func apply_hex(_7: String) -> bool:
	var _8: String = _7.strip_edges().lstrip("#")

	if _8.length() != 3 and _8.length() != 6:
		return false


	if not Color.html_is_valid(_8):
		return false


	var _9: float = colour.a

	colour = Color.from_string(_8, colour)
	colour.a = _9

	return true





func _ofc1b0e67(_10: float) -> void :
	set_colour(Color8(
		int(sliders[0].value), 
		int(sliders[1].value), 
		int(sliders[2].value), 
		colour.a8
	))

	colour_changed.emit(colour)




func _oc87b40f5(_11: float) -> void :
	var _12: Color = colour

	_12.a = _11 / 255.0

	set_colour(_12)

	colour_changed.emit(colour)






func _o4ce98a85(_13: String) -> void :
	if not apply_hex(_13):
		return


	set_colour(colour, false)

	colour_changed.emit(colour)





func _o59f07438(_14: String) -> void :
	apply_hex(_14)

	set_colour(colour)

	colour_changed.emit(colour)
