class_name SetEffectRow

extends VBoxContainer













@onready var name_label: Label = $"Heading/Name"


@onready var value_label: Label = $"Heading/Value"


@onready var description_label: Label = $"Description"


@onready var _oa873069f: Label = $"Footnote"






var type: String = ""











func populate(_0: Dictionary) -> void :
	type = _0.get("type", "")

	var _1: String = type.to_upper()

	name_label.text = tr("SET_EFFECT_NAME_" + _1)
	description_label.text = tr("SET_EFFECT_DESC_" + _1)

	value_label.text = _0.get("value", "")
	value_label.visible = not value_label.text.is_empty()

	_oa873069f.text = _0.get("footnote", "")
	_oa873069f.visible = not _oa873069f.text.is_empty()
