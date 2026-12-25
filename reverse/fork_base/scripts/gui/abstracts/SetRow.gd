class_name SetRow

extends PanelContainer











@onready var icon: TextureRect = $"Margin/Row/Icon"


@onready var name_label: Label = $"Margin/Row/Body/Heading/Name"


@onready var _o65ab7e50: Label = $"Margin/Row/Body/Heading/Pieces"


@onready var description_label: Label = $"Margin/Row/Body/Description"


@onready var effects: VBoxContainer = $"Margin/Row/Body/Effects"


@onready var tooltip: Tooltip = $"Hover"






var _o643b5863: PackedScene = preload("res://resources/collection_log/set_effect_row.tscn")


var key: String = ""






const _oc2afe0f4: Color = Color(0.28, 0.28, 0.28, 1)








func populate(_0: Dictionary) -> void :
	key = _0.get("key", "")

	var _1: bool = _0.get("unlocked", false)

	icon.texture = Resources._o091e1dfc(_0.get("icon", ""))
	icon.modulate = Color.WHITE if _1 else _oc2afe0f4


	name_label.text = _0.get("name", key) if _1 else "???"
	description_label.text = _0.get("pieces", "") if _1 else tr("SET_LOCKED")

	_o65ab7e50.text = tr("SET_PIECE_COUNT") % int(_0.get("count", 0))
	_o65ab7e50.visible = _1

	tooltip.set_text(name_label.text)

	_o5dacd4df(_0.get("effects", []) if _1 else [])




func _o5dacd4df(_2: Array) -> void :
	for _3 in effects.get_children():
		_3.queue_free()

	effects.visible = not _2.is_empty()

	for _4 in _2:
		var _5: SetEffectRow = _o643b5863.instantiate() as SetEffectRow

		effects.add_child(_5)

		_5.populate(_4)
