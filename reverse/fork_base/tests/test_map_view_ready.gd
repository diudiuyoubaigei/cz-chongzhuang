extends GutTest









var map: Map






func _o7594f807() -> void :
	map = Map.new()


func _o8d502f94() -> void :
	map.free()


func _o77e20ca9() -> void :
	var _0: int = MapParser.division_size
	var _1: Vector2i = Vector2i(_0 * 8, _0 * 7)
	var _2: Rect2 = Rect2(Vector2(_1 - Vector2i(10, 6)) * MapParser.tile_size, Vector2(30, 17) * MapParser.tile_size)
	var _3: Vector2i = _1 + Vector2i(4, 2)
	var _4: Array[int] = []

	for _5 in [Vector2i(-1, -1), Vector2i(0, -1), Vector2i(-1, 0), Vector2i(0, 0)]:
		_4.append(MapParser._o13d780bb(_1 + _5 * _0))

	map.regions_loaded.append(MapParser._o13d780bb(_3))

	assert_true(map.is_area_ready(_3), "the ground under the player is drawn")
	assert_false(map._o2d27632e(_2), "but three regions in view are not")

	map.regions_loaded.append_array(_4)
	map.queued_regions[_4[0]] = 1

	assert_false(map._o2d27632e(_2), "one still in the fill queue holds it")

	map.queued_regions.erase(_4[0])

	assert_true(map._o2d27632e(_2), "every region in view drawn")


func _o26f8c0ba() -> void :
	var _6: int = MapParser.division_size
	var _7: Vector2i = Vector2i(_6 * 8, _6 * 7) + Vector2i(_6 / 2, _6 / 2)
	var _8: Rect2 = Rect2(Vector2(_7 - Vector2i(_6 * 3, _6 * 3)) * MapParser.tile_size, Vector2(_6 * 6, _6 * 6) * MapParser.tile_size)

	map.regions_loaded.append_array(MapParser._oede3b1a5(MapParser._o13d780bb(_7)))

	assert_eq(map.regions_loaded.size(), 9, "the 3x3 block is drawn")
	assert_true(map._o2d27632e(_8), "the ring past it is never streamed, so it holds nothing up")


func _ob99766e4() -> void :
	var _9: Rect2 = Rect2(Vector2(-10, -6) * MapParser.tile_size, Vector2(20, 12) * MapParser.tile_size)

	assert_false(map._o2d27632e(_9), "the corner region is not drawn")

	map.regions_loaded.append(0)

	assert_true(map._o2d27632e(_9), "nothing past the edge to wait for")
