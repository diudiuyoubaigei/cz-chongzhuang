class_name StatRow

extends HBoxContainer














@onready var name_label: Label = $"Name"


@onready var value_label: Label = $"Value"






var key: String = ""








func populate(_0: Dictionary) -> void :
	key = _0.get("key", "")

	name_label.text = _0.name
	value_label.text = str(_0.value)
