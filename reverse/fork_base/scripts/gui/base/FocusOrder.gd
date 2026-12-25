class_name FocusOrder

extends RefCounted















const _o80eee1ab: float = 12.0









static func _o8278cea3(_0: Control, _1: Control) -> bool:
	return _o8c49fbfe(_0.get_global_rect().position, _1.get_global_rect().position)





static func _o8c49fbfe(_2: Vector2, _3: Vector2) -> bool:
	if absf(_2.y - _3.y) <= _o80eee1ab:
		return _2.x < _3.x

	return _2.y < _3.y





static func sorted(_4: Array[Control]) -> Array[Control]:
	_4.sort_custom(_o8278cea3)

	return _4
