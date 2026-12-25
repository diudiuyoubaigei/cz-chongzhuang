class_name LeaderboardElement

extends Button




@onready var name_label: Label = $"Container/Name"


@onready var value_label: Label = $"Container/Value"


func update(_0: String, _1: int) -> void :
	name_label.text = _0
	value_label.text = Utils._odaa9ab7d(_1)


func set_colour(_2: String) -> void :
	name_label.add_theme_color_override("font_color", Color(_2))
