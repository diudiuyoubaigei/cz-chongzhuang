class_name GuildChronicleElement

extends PanelContainer










@onready var line_label: Label = $"Body/Line"


@onready var _oa47cd043: Label = $"Body/When"








func update(_0: Dictionary) -> void :
	line_label.text = StateHub.guild._ob6865afe(_0)

	_oa47cd043.text = Utils._o62585026(_0.get("created_at", 0))
