class_name ListStaticElement

extends PanelContainer
























@onready var label: Label = $"Row/Label"








@export var text: String = "":
	set(_0):
		text = _0

		if is_node_ready():
			label.text = _0



var key: Variant = null






func _ready() -> void :
	if text != "":
		label.text = text





func update(_1: Variant, _2: String) -> void :
	key = _1
	text = _2
	label.text = _2
