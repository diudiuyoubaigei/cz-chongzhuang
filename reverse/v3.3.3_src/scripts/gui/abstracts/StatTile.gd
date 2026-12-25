class_name StatTile

extends PanelContainer









@onready var value_label: Label = $"Content/Value"


@onready var caption_label: Label = $"Content/Caption"










func update(_0: String, _1: String, _2: Color = Color.TRANSPARENT) -> void :
	value_label.text = _0
	caption_label.text = tr(_1)

	if _2.a > 0.0:
		value_label.add_theme_color_override("font_color", _2)
	else:
		value_label.remove_theme_color_override("font_color")
