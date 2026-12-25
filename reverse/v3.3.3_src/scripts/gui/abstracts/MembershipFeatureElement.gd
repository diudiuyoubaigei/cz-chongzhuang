class_name MembershipFeatureElement

extends PanelContainer











@onready var name_label: Label = $"Row/Name"


@onready var cells: Array[CenterContainer] = [$"Row/Tier 1", $"Row/Tier 2", $"Row/Tier 3"]






const _o4a2263e3: Texture2D = preload("res://images/interface/checkmarks/checkmark_yes.png")
const _o08e2dd57: Texture2D = preload("res://images/interface/checkmarks/checkmark_no.png")


const _oac57aba4: Color = Color(1, 1, 0, 1)









func update(_0: String, _1: Array) -> void :
	name_label.text = _0

	for _2 in cells.size():
		var _3: TextureRect = cells[_2].get_node("Tick")
		var _4: Label = cells[_2].get_node("Value")
		var _5: Variant = _1[_2]


		_3.visible = _5 is bool
		_4.visible = not (_5 is bool)

		if _5 is bool:
			_3.texture = _o4a2263e3 if _5 else _o08e2dd57
		else:
			_4.text = str(_5)




func _ocea7d837(_6: int) -> void :
	for _7 in cells.size():
		var _8: Label = cells[_7].get_node("Value")


		if _7 == _6:
			_8.add_theme_color_override("font_color", _oac57aba4)
		else:
			_8.remove_theme_color_override("font_color")
