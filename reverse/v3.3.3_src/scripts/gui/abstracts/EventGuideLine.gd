class_name EventGuideLine

extends PanelContainer










@onready var slot: NinePatchRect = $"Content/Slot"
@onready var icon: TextureRect = $"Content/Slot/Icon"


@onready var title_label: Label = $"Content/Lines/Title"
@onready var text_label: Label = $"Content/Lines/Text"


@onready var value_label: Label = $"Content/Value"











func set_line(_0: Texture2D, _1: String, _2: String = "", _3: String = "") -> void :
	icon.texture = _0
	slot.visible = _0 != null

	set_title(_1)
	set_text(_2)
	set_value(_3)




func set_title(_4: String) -> void :
	title_label.text = _4
	title_label.visible = not _4.is_empty()




func set_text(_5: String) -> void :
	text_label.text = _5
	text_label.visible = not _5.is_empty()




func set_value(_6: String) -> void :
	value_label.text = _6
	value_label.visible = not _6.is_empty()




func _o9e7a97a0(_7: String) -> void :
	slot.texture = Resources._o2f5f2a1b(int(Utils._o18db31c8(_7).get("rarity", Modules.ItemRarity.Common)), _7)




func _o628f9d2c(_8: int) -> void :
	slot.texture = Resources._o2f5f2a1b(_8)




func _o05a2b518(_9: Color) -> void :
	title_label.add_theme_color_override("font_color", _9)




func _o8c97aba5(_10: Color) -> void :
	value_label.add_theme_color_override("font_color", _10)
