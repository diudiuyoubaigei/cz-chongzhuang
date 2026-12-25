class_name HousingPlacementContext

extends RefCounted













var tiles: Dictionary = {}



var decorations: Array = []


var spawn: Vector2i = Vector2i.ZERO



var occupied: Array[Vector2i] = []


var level: int = 1


var unlocked_recipes: Array = []


var inventory: ContainerNode = null



var _o01fa6895: bool = false






const _o932ed823: int = 3






func _od8f0ac73() -> void :
	tiles.clear()





func add_piece(_0: Dictionary, _1: Rect2i) -> void :
	var _2: int = int(_0.layer)

	for _3 in range(_1.position.x, _1.end.x):
		for _4 in range(_1.position.y, _1.end.y):
			tiles[Vector3i(_3, _4, _2)] = _0





func remove_piece(_5: Dictionary, _6: Rect2i) -> void :
	var _7: int = int(_5.layer)

	for _8 in range(_6.position.x, _6.end.x):
		for _9 in range(_6.position.y, _6.end.y):
			var _10: Vector3i = Vector3i(_8, _9, _7)

			if tiles.get(_10) == _5:
				tiles.erase(_10)





func _oc757ac48(_11: Vector2i, _12: int) -> Dictionary:
	return tiles.get(Vector3i(_11.x, _11.y, _12), {})




func _ob5bbb9ff(_13: Vector2i) -> Array[Dictionary]:
	var _14: Array[Dictionary] = []

	for _15 in _o932ed823:
		var _16: Dictionary = _oc757ac48(_13, _15)

		if not _16.is_empty():
			_14.append(_16)

	return _14
