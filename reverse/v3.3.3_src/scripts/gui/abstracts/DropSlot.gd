class_name DropSlot

extends VBoxContainer













@onready var bed: NinePatchRect = $"Bed"


@onready var tooltip: Tooltip = $"Bed"


@onready var icon: TextureRect = $"Bed/Icon"


@onready var count_label: Label = $"Bed/Count"


@onready var _od61b0b7d: Label = $"Odds"






var key: String = ""






const _oc2afe0f4: Color = Color(0.28, 0.28, 0.28, 1)






signal pressed(item_key: String)






func _ready() -> void :
	bed.gui_input.connect(_o83775157)




func _o83775157(_0: InputEvent) -> void :
	var _1: InputEventMouseButton = _0 as InputEventMouseButton

	if _1 == null or not _1.pressed or _1.button_index != MOUSE_BUTTON_LEFT:
		return

	pressed.emit(key)




func populate(_2: Dictionary) -> void :
	key = _2.key

	var _3: int = _2.get("count", 0)
	var _4: Dictionary = Utils._o18db31c8(key)

	bed.texture = Resources._o2f5f2a1b(int(_4.get("rarity", Modules.ItemRarity.Common)), key)

	_ob203b144(_4.get("name", key))

	icon.texture = Resources.get_item_icon(key)
	icon.modulate = Color.WHITE if _3 > 0 else _oc2afe0f4

	count_label.text = str(_3) if _3 > 0 else ""


	var _5: String = _2.get("odds", "")
	var _6: String = _2.get("comp", "")

	_od61b0b7d.text = _5 if _6.is_empty() else "%s\n%s" % [_5, _6]
	_od61b0b7d.visible = not _od61b0b7d.text.is_empty()








func _ob203b144(_7: String) -> void :
	tooltip.set_text(_7)
