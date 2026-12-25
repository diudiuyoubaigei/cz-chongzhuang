class_name LessonTargets

extends RefCounted










static var targets: Dictionary = {}


static var states: Dictionary = {}



static var keep_clear: Array[Control] = []



static var keep_clear_while: Dictionary = {}



static var aliases: Dictionary = {}




static var captions: Dictionary = {}






const _o4f58f8a3: String = "world:"









static func register(_0: String, _1: CanvasItem) -> void :
	targets[_0] = _1

	var _2: Callable = release.bind(_0, _1)

	if not _1.tree_exiting.is_connected(_2):
		_1.tree_exiting.connect(_2)






static func _o5c9c3ca2(_3: String, _4: String, _5: String = "") -> void :
	aliases[_3] = _4

	if _5.is_empty():
		captions.erase(_3)
	else:
		captions[_3] = _5




static func _o9763d3b7(_6: String) -> String:
	return str(captions.get(_6, ""))




static func resolve(_7: String) -> String:
	return str(aliases.get(_7, _7))





static func release(_8: String, _9: CanvasItem) -> void :
	if targets.get(_8) == _9:
		targets.erase(_8)





static func _o7ff80223(_10: Control, _11: Callable = Callable()) -> void :
	if _11.is_valid():
		keep_clear_while[_10] = _11

	if _10 in keep_clear:
		return

	keep_clear.append(_10)

	_10.tree_exiting.connect(_o89e7e1f3.bind(_10), CONNECT_ONE_SHOT)




static func _o89e7e1f3(_12: Control) -> void :
	keep_clear.erase(_12)
	keep_clear_while.erase(_12)


static func _ob1312bb4() -> Array[Control]:
	var _13: Array[Control] = []

	for _14 in keep_clear:

		if not is_instance_valid(_14) or not _14.is_visible_in_tree():
			continue

		var _15: Callable = keep_clear_while.get(_14, Callable())


		if _15.is_valid() and not _15.call():
			continue

		_13.append(_14)

	return _13





static func _o28395965(_16: String, _17: Callable) -> void :
	states[_16] = _17




static func get_state(_18: String) -> Callable:
	var _19: Variant = states.get(_18)

	if _19 is Callable and (_19 as Callable).is_valid():
		return _19

	return Callable()




static func _o2b136e48(_20: String) -> Control:
	var _21: Variant = targets.get(resolve(_20))


	if not is_instance_valid(_21) or not _21 is Control:
		return null

	var _22: Control = _21 as Control

	return _22 if _22.is_visible_in_tree() else null





static func _oe9bbf86a(_23: String) -> Node2D:
	var _24: Variant = targets.get(resolve(_23))

	if not is_instance_valid(_24) or not _24 is Node2D:
		return null

	return _24 as Node2D if (_24 as Node2D).is_visible_in_tree() else null





static func _oc80e9e40(_25: String) -> bool:
	var _26: Variant = targets.get(_25)

	return is_instance_valid(_26) and (_26 as Node).is_inside_tree()




static func _o4f171a1a(_27: String) -> Vector2i:
	var _28: PackedStringArray = _27.trim_prefix(_o4f58f8a3).split(",")

	if _28.size() != 2 or not _28[0].is_valid_int() or not _28[1].is_valid_int():
		return Vector2i(-1, -1)

	return Vector2i(int(_28[0]), int(_28[1]))




static func _oa4d3556d(_29: String) -> bool:
	return _29.begins_with(_o4f58f8a3)


static func clear() -> void :
	targets.clear()
	states.clear()
	aliases.clear()
	captions.clear()
	keep_clear.clear()
	keep_clear_while.clear()
