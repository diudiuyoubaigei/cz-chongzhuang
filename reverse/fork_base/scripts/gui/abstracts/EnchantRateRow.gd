class_name EnchantRateRow

extends HBoxContainer









@onready var name_label: Label = $"Name"


@onready var value_label: Label = $"Value"









func populate(_0: String, _1: String) -> void :
	name_label.text = _0
	value_label.text = _1
