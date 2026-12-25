class_name ColosseumRepairRow

extends Button









@onready var item_icon: TextureRect = $"Elements/Slot/Icon"
@onready var broken_tint: ColorRect = $"Elements/Slot/Broken Tint"


@onready var name_label: Label = $"Elements/Details/Name"


@onready var bar: TextureProgressBar = $"Elements/Details/Condition/Bar/Fill"
@onready var _o25fadf9e: Label = $"Elements/Details/Condition/Percent"


@onready var _oa0b16d1e: Label = $"Elements/Broken"






var _o0201fd37: ShaderMaterial = preload("res://shaders/greyscale.tres")


var _od82497d3: Texture2D = preload("res://images/interface/progress_bar_long.png")
var _o244f2678: Texture2D = preload("res://images/interface/misc/yellow_bar_long.png")
var _of8d690d7: Texture2D = preload("res://images/interface/misc/red_bar_long.png")









func set_piece(piece: Dictionary, is_selected: bool) -> void :
	var percent: float = piece.durability / ColosseumRepair._o06ea5e2c
	var broken: bool = piece.durability <= 0

	item_icon.texture = Resources.get_item_icon(piece.key)
	item_icon.material = _o0201fd37 if broken else null
	broken_tint.visible = broken

	name_label.text = Utils._o18db31c8(piece.key).get("name", piece.key)

	bar.value = percent
	_o25fadf9e.text = "%.1f%%" % percent
	_oa0b16d1e.visible = broken


	if percent <= EquipmentDisplay._o9ae43890:
		bar.texture_progress = _of8d690d7
	elif percent <= EquipmentDisplay._ob17fb443:
		bar.texture_progress = _o244f2678
	else:
		bar.texture_progress = _od82497d3

	set_pressed_no_signal(is_selected)
