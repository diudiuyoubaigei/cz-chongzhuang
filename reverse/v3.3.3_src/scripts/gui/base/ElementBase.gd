class_name ElementBase

extends Button






























@export var name_label_path: NodePath = ^"Container/Name"



var key: String = ""


var display_name: String = ""


var name_label: Label







func _ready() -> void :
	resolve_name_label()





func resolve_name_label() -> void :
	if name_label_path.is_empty():
		return

	name_label = get_node_or_null(name_label_path) as Label










func populate(_0: Dictionary) -> void :
	if "key" in _0:
		key = _0.key

	if "name" in _0:
		set_display_name(_0.name)


func set_display_name(_1: String) -> void :
	display_name = _1

	if name_label:
		name_label.text = _1
