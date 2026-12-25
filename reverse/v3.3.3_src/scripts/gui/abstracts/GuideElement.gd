class_name GuideElement

extends Control








@onready var icon: TextureRect = $"Container/Frame/Icon"


@onready var name_label: Label = $"Container/Name"


@onready var level_label: Label = $"Container/Level"






const _obcdc172c: String = "item"
const _ode61b147: String = "divinity"
const _o5b6c1177: String = "spell"


const _o3db80849: int = 5
const _o3df3f468: int = 3






func update(_0: String, _1: String, _2: int, _3: String = _obcdc172c, _4: String = "", _5: int = -1) -> void :
	icon.position.x = _o3db80849

	if _3 == _obcdc172c:
		icon.texture = Resources.get_item_icon(_0)
	elif _3 == _ode61b147:
		var _6: Modules.Effects = Utils._o71fb74ae(_0)

		icon.position.x = _o3df3f468

		if _6 in Resources._ocd899892:
			icon.texture = Resources._ocd899892[_6].normal
	elif _3 == _o5b6c1177:
		icon.texture = Resources._o51070885(_0)


	name_label.text = _1

	if _4 == "":
		level_label.text = tr("LEVEL_VALUE") % [_2]
	else:
		level_label.text = tr("GUIDE_LEVEL_SECOND") % [_2, _4, _5]





func _od899e758(_7: String) -> void :
	level_label.add_theme_color_override("font_color", Color(_7))
