class_name HousingTilesetSection

extends VBoxContainer










@onready var separator: HSeparator = $"Separator"


@onready var header: Label = $"Header/Label"


@onready var flow: HFlowContainer = $"Flow"








func _oc6173260(_0: String) -> void :
	header.text = _0
