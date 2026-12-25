class_name EventGuideTier

extends PanelContainer









@onready var badge: NinePatchRect = $"Content/Top/Badge"
@onready var number_label: Label = $"Content/Top/Badge/Number"


@onready var name_label: Label = $"Content/Top/Name"
@onready var state_label: Label = $"Content/Top/State"


@onready var lines: VBoxContainer = $"Content/Lines"


@onready var _o9f910371: VBoxContainer = $"Content/Store"
@onready var icons: HFlowContainer = $"Content/Store/Icons"


@onready var _o80e607cf: Label = $"Line Template"






var _of7ceda7c: PackedScene = preload("res://resources/event_guide/event_guide_icon.tscn")






enum State{DONE, NOW, LOCKED}


const _obf698323: Array[Color] = [Color(1, 0.85, 0.4, 1), Color(0.45, 0.95, 0.45, 1), Color(0.8, 0.8, 0.8, 1)]


const _o669f3ccd: Array[int] = [Enums.ItemRarity.Christmas, Enums.ItemRarity.Legendary, Enums.ItemRarity.Common]













func set_tier(_0: int, _1: String, _2: int, _3: String, _4: Array[String], _5: Array) -> void :
	number_label.text = str(_0)
	badge.texture = Resources._o2f5f2a1b(_o669f3ccd[_2])

	name_label.text = _1
	name_label.add_theme_color_override("font_color", _obf698323[_2])

	state_label.text = _3
	state_label.add_theme_color_override("font_color", _obf698323[_2])

	_o82e4458c(_4)
	_o5e20b638(_5)




func _o82e4458c(_6: Array[String]) -> void :
	for _7 in lines.get_children():
		lines.remove_child(_7)
		_7.queue_free()

	for _8 in _6:
		var _9: Label = _o80e607cf.duplicate() as Label

		_9.visible = true
		_9.text = _8

		lines.add_child(_9)

	lines.visible = not _6.is_empty()




func _o5e20b638(_10: Array) -> void :
	for _11 in icons.get_children():
		icons.remove_child(_11)
		_11.queue_free()

	for _12 in _10:
		var _13: Tooltip = _of7ceda7c.instantiate() as Tooltip
		var _14: Dictionary = Utils._o18db31c8(str(_12))

		icons.add_child(_13)

		_13.text = str(_14.get("name", _12))
		_13.get_node("Slot").texture = Resources._o2f5f2a1b(int(_14.get("rarity", Modules.ItemRarity.Common)), str(_12))
		_13.get_node("Slot/Icon").texture = Resources.get_item_icon(str(_12))

	_o9f910371.visible = not _10.is_empty()
