class_name EnchantRow

extends PanelContainer











@onready var icon: TextureRect = $"Margin/Row/Icon"


@onready var name_label: Label = $"Margin/Row/Body/Heading/Name"


@onready var best_label: Label = $"Margin/Row/Body/Heading/Best"


@onready var description_label: Label = $"Margin/Row/Body/Description"


@onready var _od6f28335: VBoxContainer = $"Margin/Row/Body/Rates"


@onready var tooltip: Tooltip = $"Hover"






var _o9f1adee8: PackedScene = preload("res://resources/collection_log/enchant_rate_row.tscn")


var ordinal: int = -1






const _oc2afe0f4: Color = Color(0.28, 0.28, 0.28, 1)


const _oebacfd69: Color = Color(1, 1, 0, 1)
const _od07ed3af: Color = Color(0.55, 0.55, 0.55, 1)


const _o27d23c5d: int = 16








func populate(data: Dictionary) -> void :
	ordinal = int(data.ordinal)

	var discovered: bool = data.get("discovered", false)
	var best: int = int(data.get("best", 0))

	icon.texture = EnchantData.get_icon(ordinal, best if EnchantData._od7313965(ordinal) else 1)


	if icon.texture and icon.texture.get_width() >= _o27d23c5d:
		icon.stretch_mode = TextureRect.STRETCH_KEEP_CENTERED
	else:
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.modulate = Color.WHITE if discovered else _oc2afe0f4

	name_label.text = EnchantData.get_display_name(ordinal)
	name_label.add_theme_color_override("font_color", Color(EnchantData._o57111ce7(ordinal)))

	description_label.text = EnchantData._o2ef65e3a(ordinal)


	if not discovered:
		best_label.text = tr("ENCHANT_NOT_ROLLED")
	elif EnchantData._o10021b4d(ordinal):
		best_label.text = tr("ENCHANT_BEST_LEVEL").format({"level": EnchantData._o8927ffcb(best)}, "{{_}}")
	else:
		best_label.text = tr("ENCHANT_ROLLED")

	best_label.add_theme_color_override("font_color", _oebacfd69 if discovered else _od07ed3af)

	tooltip.set_text(name_label.text)

	_o30182f9e([[tr("ENCHANT_LABEL_FITS"), EnchantData._o6bd8a32f(ordinal)]])




func _o30182f9e(lines: Array) -> void :
	for child in _od6f28335.get_children():
		child.queue_free()

	_od6f28335.visible = not lines.is_empty()

	for line in lines:
		var row: EnchantRateRow = _o9f1adee8.instantiate() as EnchantRateRow

		_od6f28335.add_child(row)

		row.populate(line[0], line[1])
