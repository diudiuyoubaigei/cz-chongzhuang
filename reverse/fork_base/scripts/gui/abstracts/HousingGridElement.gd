class_name HousingGridElement

extends HousingBuildElement











@onready var tooltip: Tooltip = $"Container"


@onready var item_icon: TextureRect = $"Container/Icon"


@onready var favourite_mark: TextureRect = $"Favourite"


@onready var lock_mark: TextureRect = $"Lock"












func update(_0: String, _1: String, _2: int, _3: int, _4: Array = []) -> void :
	set_piece(_0, _2, _3, _4)

	tooltip.set_text(_1)

	set_icon(Resources._ob2d73ee5(key))




func set_icon(_5: Texture2D) -> void :
	if _5:
		item_icon.texture = _5
		item_icon.show()
	else:
		item_icon.hide()




func _od4125e56(_6: bool) -> void :
	favourite_mark.visible = _6




func _od1ec13ac(_7: bool) -> void :
	lock_mark.visible = _7




func _oe2c1e68d(_8: String) -> void :
	tooltip.set_text(_8)
