class_name DropRow

extends PanelContainer















@onready var bed: NinePatchRect = $"Margin/Row/Bed"


@onready var icon: TextureRect = $"Margin/Row/Bed/Icon"


@onready var name_label: Label = $"Margin/Row/Body/Name"


@onready var _oaccf15f4: Label = $"Margin/Row/Body/Comp"


@onready var _od61b0b7d: Label = $"Margin/Row/Figures/Odds"


@onready var count_label: Label = $"Margin/Row/Figures/Count"


@onready var tooltip: Tooltip = $"Hover"






var key: String = ""






const _oc2afe0f4: Color = Color(0.28, 0.28, 0.28, 1)










func populate(_0: Dictionary) -> void :
	key = _0.key

	var _1: int = _0.get("count", 0)
	var _2: Dictionary = Utils._o18db31c8(key)
	var _3: String = _2.get("name", key)

	bed.texture = Resources._o2f5f2a1b(int(_2.get("rarity", Modules.ItemRarity.Common)), key)

	icon.texture = Resources.get_item_icon(key)
	icon.modulate = Color.WHITE if _1 > 0 else _oc2afe0f4

	var _4: String = _0.get("comp", "")

	name_label.text = _3

	_o43edbdc3(_od61b0b7d, _0.get("odds", ""))
	_o43edbdc3(_oaccf15f4, _4)
	_o43edbdc3(count_label, tr("BESTIARY_DROP_OBTAINED") % _1 if _1 > 0 else "")

	tooltip.set_text(_oa57b8be3(_3, not _4.is_empty()))










func _oa57b8be3(_5: String, _6: bool) -> String:
	if not _6:
		return _5

	return "%s\n%s" % [_5, tr("BESTIARY_COMP_TOOLTIP")]







func _o43edbdc3(_7: Label, _8: String) -> void :
	_7.text = _8
	_7.visible = not _8.is_empty()
