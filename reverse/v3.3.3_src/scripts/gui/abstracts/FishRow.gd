class_name FishRow

extends PanelContainer










@onready var icon: TextureRect = $"Margin/Row/Icon"


@onready var name_label: Label = $"Margin/Row/Body/Heading/Name"


@onready var count_label: Label = $"Margin/Row/Body/Heading/Count"


@onready var _oeb4c6140: Label = $"Margin/Row/Body/Water"



@onready var description_label: Label = $"Margin/Row/Body/Description"


@onready var _o1f9e6eb2: Label = $"Margin/Row/Body/Record"


@onready var _od56ad022: Label = $"Margin/Row/Body/Hint"


@onready var tooltip: Tooltip = $"Hover"






var key: String = ""






const _oc2afe0f4: Color = Color(0.28, 0.28, 0.28, 1)


const _o96f2e42c: int = 0
const _o58ec1efd: int = 1
const _oba80eddd: int = 2
const _oc38672da: int = 3









func populate(_0: Dictionary) -> void :
	key = _0.get("key", "")

	var _1: int = int(_0.get("stage", _o96f2e42c))
	var _2: bool = _1 > _o96f2e42c

	icon.texture = Resources._o091e1dfc(key)
	icon.modulate = Color.WHITE if _2 else _oc2afe0f4


	name_label.text = _0.get("name", key) if _2 else tr("ITEMS_UNKNOWN")

	count_label.text = tr("FISH_CAUGHT_COUNT") % int(_0.get("catches", 0))
	count_label.visible = _2

	_oeb4c6140.text = _o082cc0c5(_0, _1)
	_oeb4c6140.add_theme_color_override("font_color", _0.get("water_colour", Color.WHITE))


	description_label.text = _0.get("description", "") if _2 else tr("FISH_LOCKED")
	description_label.visible = not _2 or not String(_0.get("description", "")).is_empty()

	_o1f9e6eb2.text = _0.get("record", "")
	_o1f9e6eb2.visible = _2 and not _o1f9e6eb2.text.is_empty()

	_od56ad022.text = _0.get("hint", "")
	_od56ad022.visible = _2 and not _od56ad022.text.is_empty()

	tooltip.set_text(name_label.text)






func _o082cc0c5(_3: Dictionary, _4: int) -> String:
	var _5: String = _3.get("water", "")
	var _6: String = _3.get("rarity", "")

	if _4 < _oba80eddd or _6.is_empty():
		return _5

	return "%s  ·  %s" % [_5, _6]
