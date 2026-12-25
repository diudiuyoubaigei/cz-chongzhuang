class_name QuickDivinitySlot

extends TextureButton









@onready var icon: TextureRect = $"Icon"


@onready var tooltip: TextureButton = $"Tooltip"






signal divinity_dropped(key: String)






func _can_drop_data(_0: Vector2, _1: Variant) -> bool:
	if not _1 is Dictionary:
		return false

	return "from_container" in _1 and _1.from_container == Modules.ContainerType.Divinity


func _drop_data(_2: Vector2, _3: Variant) -> void :
	divinity_dropped.emit(_3.from)
