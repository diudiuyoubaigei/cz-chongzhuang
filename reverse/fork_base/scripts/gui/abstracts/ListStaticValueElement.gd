class_name ListStaticValueElement

extends ListStaticElement











@onready var value_label: Label = $"Row/Value"







@export var value: String = "":
	set(_0):
		value = _0

		if is_node_ready():
			value_label.text = _0






func _ready() -> void :
	super._ready()

	if value != "":
		value_label.text = value






func _o3b54b661(_1: Variant, _2: String, _3: String) -> void :
	update(_1, _2)

	set_value(_3)




func set_value(_4: String) -> void :
	value = _4
	value_label.text = _4






func _o46d83e04(_5: Color) -> void :
	value_label.modulate = _5
