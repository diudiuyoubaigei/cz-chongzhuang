class_name HousingElement

extends HousingBuildElement













@onready var elements: HBoxContainer = $"Elements"


@onready var name_label: Label = $"Elements/Name"


@onready var level_label: Label = $"Elements/Level"


@onready var experience_label: Label = $"Elements/Experience"


@onready var item_icon: TextureRect = $"Elements/Frame/Icon"


@onready var favourite_mark: TextureRect = $"Elements/Favourite"


@onready var lock_mark: TextureRect = $"Elements/Lock"






func _ready() -> void :
	follow_content(elements)








func update(_0: String, _1: String, _2: int, _3: int, _4: Array = []) -> void :
	set_piece(_0, _2, _3, _4)

	name_label.text = _1
	level_label.text = tr("LEVEL_SHORT_VALUE") % [level]
	experience_label.text = tr("EXPERIENCE_SHORT_VALUE") % [experience] if experience > 0 else ""

	set_icon(Resources._ob2d73ee5(key))




func set_icon(_5: Texture2D) -> void :
	if _5:
		item_icon.texture = _5
		item_icon.show()
	else:
		item_icon.hide()




func _o7bf6b2bd(_6: String) -> void :
	name_label.text = _6




func _od4125e56(_7: bool) -> void :
	favourite_mark.visible = _7




func _od1ec13ac(_8: bool) -> void :
	lock_mark.visible = _8
