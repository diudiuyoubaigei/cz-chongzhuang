class_name ControlPicker

extends RefCounted














static func _o3838e93d(_0: Node, _1: Vector2) -> Control:
	var _2: CanvasItem = _0 as CanvasItem


	if _2 == null or not _2.visible or _2.top_level:
		return null

	var _3: Control = _0 as Control
	var _4: bool = false


	if _3 != null:
		var _5: Vector2 = _3.get_global_transform_with_canvas().affine_inverse() * _1

		_4 = Rect2(Vector2.ZERO, _3.size).has_point(_5)


	if _3 != null and _3.clip_contents and not _4:
		return null

	for _6 in range(_0.get_child_count() - 1, -1, -1):
		var _7: Control = _o3838e93d(_0.get_child(_6), _1)


		if _7 != null:
			return _7


	if _4 and _3.mouse_filter != Control.MOUSE_FILTER_IGNORE:
		return _3

	return null






static func _ob780c487(_8: Node, _9: Vector2) -> Control:
	for _10 in range(_8.get_child_count() - 1, -1, -1):
		var _11: Control = _o3838e93d(_8.get_child(_10), _9)


		if _11 != null:
			return _11

	return null






static func _ob4edb5ef(_12: Control, _13: Node) -> bool:
	var _14: Node = _12

	while _14 != null:

		if _14 is Control and (_14 as Control).mouse_filter == Control.MOUSE_FILTER_STOP:
			return true


		if _14 == _13:
			return false

		_14 = _14.get_parent()

	return false






static func _o09834644(_15: Control) -> bool:
	var _16: Control = _15

	while _16 != null:

		if _16.mouse_filter == Control.MOUSE_FILTER_STOP:
			return true


		if _16.top_level:
			return false

		_16 = _16.get_parent() as Control

	return false
