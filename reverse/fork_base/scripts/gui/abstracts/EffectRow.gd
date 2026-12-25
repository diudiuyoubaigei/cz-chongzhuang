class_name EffectRow

extends PanelContainer











@onready var icon: TextureRect = $"Margin/Row/Icon"


@onready var name_label: Label = $"Margin/Row/Body/Name"


@onready var description_label: Label = $"Margin/Row/Body/Description"


@onready var tooltip: Tooltip = $"Hover"






var ordinal: int = -1











func populate(_0: int) -> void :
	ordinal = _0

	var _1: String = Modules.Effects.keys()[_0].to_upper()

	icon.texture = Utils._oa1d66526(_0)

	name_label.text = tr("EFFECT_NAME_" + _1)
	description_label.text = tr("EFFECT_DESC_" + _1)

	tooltip.set_text(name_label.text)
