extends GutTest









var map: Map








func _o7594f807() -> void :
	map = Map.new()


func _o8d502f94() -> void :
	map.free()








func tile(_0: int, _1: int, _2: int) -> Dictionary:
	return {"x": _0, "y": _1, "data": [_2], "t": []}





func _o2a129c13(_3: int, _4: int) -> int:
	for _5 in map.cache_data.regions.dynamic.get(1, []):
		if int(_5.x) == _3 and int(_5.y) == _4:
			return int(_5.data[0])

	return -1





func land(_6: Array, _7: bool = false) -> Array:
	var _8: Array = map._o73880224(map.cache_data.regions.dynamic.get(1, []), _6) if _7 else _6

	return map._o80ab45cb(1, _6, _8)




func _o37ebac0c() -> void :
	land([tile(0, 0, 10), tile(1, 0, 11)])
	land([tile(1, 0, 21), tile(2, 0, 22)], true)

	assert_eq(map.cache_data.regions.dynamic[1].size(), 3, "three cells held")
	assert_eq(_o2a129c13(0, 0), 10, "an unchanged cell is kept")
	assert_eq(_o2a129c13(1, 0), 21, "a changed cell takes the delta")
	assert_eq(_o2a129c13(2, 0), 22, "a new cell is added")


func _o2fa64060() -> void :
	land([tile(0, 0, 10), tile(1, 0, 11)])
	land([tile(1, 0, 21)])

	assert_eq(map.cache_data.regions.dynamic[1].size(), 1, "only the new chunk is held")
	assert_eq(_o2a129c13(0, 0), -1, "the old cell is gone")


func _o92e08641() -> void :
	land([tile(0, 0, 10), tile(1, 0, 11)])

	var _9: Array = land([tile(1, 0, 21)], true)
	var _10: int = 0

	for _11 in _9:
		_10 += _11.data.size()

	assert_eq(_10, 1, "one cell drawn")
