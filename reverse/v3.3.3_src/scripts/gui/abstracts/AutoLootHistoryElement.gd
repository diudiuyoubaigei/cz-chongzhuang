class_name AutoLootHistoryElement

extends PanelContainer









@onready var bed: NinePatchRect = $"Row/Bed"
@onready var item_icon: TextureRect = $"Row/Bed/Icon"


@onready var name_label: Label = $"Row/Info/Top/Name"
@onready var count_label: Label = $"Row/Info/Top/Count"


@onready var _oecc1739f: Label = $"Row/Info/Outcome"


@onready var hover: Tooltip = $"Hover"






const _o4e6a920d: String = "×%s"


const _o272904f6: Color = Color(1, 1, 1, 1)


const _o35f73bd2: Color = Color(1, 0.85, 0.4, 1)


const _ob30a8838: Color = Color(0.8, 0.8, 0.8, 1)









func update(row: Dictionary) -> void :
	var definition: Dictionary = Utils._o18db31c8(row.key)
	var taken: bool = AutoLootState._o968f7d76(row.outcome)

	name_label.text = definition.get("name", row.key)
	count_label.text = _o4e6a920d % Utils._o1d4231fd(row.count)
	_oecc1739f.text = AutoLootText._o4a6af8fc(row.outcome, row.rule_index)

	name_label.add_theme_color_override("font_color", _odd5b8d95(taken))
	_oecc1739f.add_theme_color_override("font_color", _odd5b8d95(taken))
	count_label.add_theme_color_override("font_color", _o926943b3(taken))


	bed.texture = Resources._o2f5f2a1b(int(definition.get("rarity", Enums.ItemRarity.Common)), row.key)
	item_icon.texture = Resources.get_item_icon(row.key, row.count)

	hover.set_text(AutoLootText._of5d95192(row.outcome, row.rule_index, row.mob))




static func _odd5b8d95(taken: bool) -> Color:

	if not taken:
		return _ob30a8838

	return _o272904f6




static func _o926943b3(taken: bool) -> Color:

	if not taken:
		return _ob30a8838

	return _o35f73bd2
