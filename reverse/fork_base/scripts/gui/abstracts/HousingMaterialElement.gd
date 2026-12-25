class_name HousingMaterialElement

extends HousingBuildElement












@onready var elements: VBoxContainer = $"Elements"


@onready var item_icon: TextureRect = $"Elements/Frame/Icon"


@onready var name_label: Label = $"Elements/Name"


@onready var level_label: Label = $"Elements/Level"


@onready var favourite_mark: TextureRect = $"Elements/Frame/Favourite"


@onready var lock_mark: TextureRect = $"Elements/Frame/Lock"






func _ready() -> void :
	follow_content(elements)








func update(_0: String, _1: String, _2: int, _3: int, _4: Array = []) -> void :
	set_piece(_0, _2, _3, _4)

	name_label.text = _1
	level_label.text = tr("LEVEL_SHORT_VALUE") % [level]

	set_icon(Resources._ob2d73ee5(key))




func set_icon(_5: Texture2D) -> void :
	item_icon.texture = _5
	item_icon.visible = _5 != null




func _od4125e56(_6: bool) -> void :
	favourite_mark.visible = _6




func _od1ec13ac(_7: bool) -> void :
	lock_mark.visible = _7
