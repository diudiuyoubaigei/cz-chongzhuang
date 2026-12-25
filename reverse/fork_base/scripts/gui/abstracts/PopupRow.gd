class_name PopupRow

extends PanelContainer














@onready var label: Label = $"Label"






@export var text: String = "":
	set(value):
		text = value

		if is_node_ready():
			apply_text()



@export var align_left: bool = false:
	set(value):
		align_left = value

		if is_node_ready():
			apply_alignment()



@export var fine_print: bool = false:
	set(value):
		fine_print = value

		if is_node_ready():
			apply_size()






const _o73295b4b: StringName = TextConstants._o42b64c5a
const _o6da5e967: StringName = TextConstants._o3f3d556e






func _ready() -> void :
	apply_text()
	apply_size()
	apply_alignment()


func apply_text() -> void :
	label.text = text



func apply_size() -> void :
	label.theme_type_variation = _o6da5e967 if fine_print else _o73295b4b


func apply_alignment() -> void :
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT if align_left else HORIZONTAL_ALIGNMENT_CENTER




func set_text(value: String) -> void :
	text = value
