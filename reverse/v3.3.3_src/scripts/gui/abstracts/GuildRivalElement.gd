class_name GuildRivalElement

extends PanelContainer










@onready var opponent_label: Label = $"Container/Opponent"


@onready var _oba53bc82: Label = $"Container/Events"








func update(_0: Dictionary) -> void :
	opponent_label.text = Utils._o8a5fe642(_0.get("identifier", ""))
	_oba53bc82.text = Utils._odaa9ab7d(_0.get("events", 0))
