class_name RecentRow

extends PanelContainer









@onready var portrait: TextureRect = $"Row/Portrait"


@onready var name_label: Label = $"Row/Name"


@onready var time_label: Label = $"Row/Time"








func populate(_0: Dictionary) -> void :
	portrait.texture = Resources._of790dd8f(_0.key)
	name_label.text = _0.name
	time_label.text = _0. when 
