class_name AutoLootChip

extends PanelContainer









@onready var label: Label = $"Label"









func update(_0: String, _1: Color) -> void :
	label.text = _0
	label.add_theme_color_override("font_color", _1)
