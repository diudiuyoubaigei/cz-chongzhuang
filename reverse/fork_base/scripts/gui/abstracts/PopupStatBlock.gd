class_name PopupStatBlock

extends PanelContainer













@onready var list: VBoxContainer = $"List"


@onready var caption_label: Label = $"List/Caption"






@export var caption: String = "":
	set(_0):
		caption = _0

		if is_node_ready():
			apply_caption()






const _o09b6d1f7: PackedScene = preload("res://resources/popups/popup_stat_line.tscn")






func _ready() -> void :
	apply_caption()


func apply_caption() -> void :
	caption_label.text = caption







func populate(_1: Array) -> void :
	for _2 in list.get_children():
		if _2 == caption_label:
			continue

		list.remove_child(_2)
		_2.queue_free()

	for _3 in _1:
		var _4: PopupStatLine = _o09b6d1f7.instantiate() as PopupStatLine

		list.add_child(_4)

		_4.update(_3[0], _3[1])
