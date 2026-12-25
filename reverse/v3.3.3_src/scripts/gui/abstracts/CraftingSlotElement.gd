class_name CraftingSlotElement

extends Button








@onready var item_icon: TextureRect = $"Elements/Frame/Icon"


@onready var name_label: Label = $"Elements/Name"


@onready var amount_label: Label = $"Elements/Amount"


@onready var disabled_rect: ColorRect = $"Disabled"






var key: String = ""


var level: int = 1


var category: String = ""


var amount: int = 1






func update(_0: String, _1: bool = false) -> void :
	key = _0

	if not _1:
		item_icon.texture = Resources.get_item_icon(key, amount)
	elif key.is_valid_int():
		item_icon.texture = Resources._o85e94027[int(key)]


func set_item_name(_2: String) -> void :
	name_label.text = _2


func set_amount(_3: int) -> void :
	amount_label.text = "x" + str(_3)
	amount = _3
	item_icon.texture = Resources.get_item_icon(key, amount)


func _o4bd221c7(_4: bool = false) -> void :
	disabled_rect.visible = _4
