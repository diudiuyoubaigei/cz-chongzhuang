class_name TabButton

extends Button




var index: int = 0


var _oae67849f: bool = false


signal drop_data(index: int, from_container: Modules.ContainerType, from_index: int)


func _can_drop_data(_0: Vector2, _1: Variant) -> bool:
	if not _1 is Dictionary or not "from_container" in _1:
		return false

	return _1.from_container == Modules.ContainerType.Bank or _1.from_container == Modules.ContainerType.Inventory


func _drop_data(_2: Vector2, _3: Variant) -> void :
	drop_data.emit(index, _3.from_container, _3.from)
