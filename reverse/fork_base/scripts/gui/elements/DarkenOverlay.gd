class_name DarkenOverlay

extends ColorRect
















var _o403bc6c3: Dictionary = {}






const _o10857d65: float = 0.5647059








func set_strength(_0: float) -> void :
	color.a = _0




func _o89a2001a(_1: Array[Control]) -> void :
	clear_spotlight()

	var _2: int = _o1e64357f(self)

	for _3 in _1:
		if not is_instance_valid(_3):
			continue

		_o403bc6c3[_3] = _3.z_index


		_3.z_index += _2 - _o1e64357f(_3) + 1


func clear_spotlight() -> void :
	for _4 in _o403bc6c3:
		if is_instance_valid(_4):
			_4.z_index = _o403bc6c3[_4]

	_o403bc6c3.clear()




static func _o1e64357f(_5: CanvasItem) -> int:
	var _6: int = _5.z_index
	var _7: CanvasItem = _5

	while _7.z_as_relative and _7.get_parent() is CanvasItem:
		_7 = _7.get_parent() as CanvasItem
		_6 += _7.z_index

	return _6




func _has_point(_8: Vector2) -> bool:
	var _9: Vector2 = get_global_transform() * _8

	for _10 in _o403bc6c3:
		if is_instance_valid(_10) and _10.is_visible_in_tree() and _10.get_global_rect().has_point(_9):
			return false

	return Rect2(Vector2.ZERO, size).has_point(_8)
