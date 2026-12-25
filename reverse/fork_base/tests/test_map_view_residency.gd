extends GutTest









var map: Map


var home: int
var far: int






func _o7594f807() -> void :
	map = Map.new()
	home = MapParser._o13d780bb(Vector2i(MapParser.division_size * 8, MapParser.division_size * 4))
	far = home - 3


func _o8d502f94() -> void :
	for task_id in map._o9d064804:
		WorkerThreadPool.wait_for_task_completion(task_id)

	map._o9d064804.clear()
	map.free()


func get_view(centre: Vector2, tiles: Vector2) -> Rect2:
	return Rect2((centre - tiles / 2.0) * MapParser.tile_size, tiles * MapParser.tile_size)


func _o667a24f6() -> Dictionary:
	var data: PackedByteArray = PackedByteArray()

	data.resize(2)
	data.encode_s16(0, 0)

	return {c = false, s = 0, d = data}


func _o58a17d97() -> void :
	var size: int = MapParser.division_size
	var origin: Vector2i = MapParser._o6155686d(home) * size


	var inside: Rect2i = map._od096428e(get_view(Vector2(origin) + Vector2(size, size) / 2.0, Vector2(37, 9)))

	assert_eq(inside, Rect2i(MapParser._o6155686d(home) - Vector2i(1, 0), Vector2i(3, 1)), "a view wider than a region spans its neighbours")


	var edge: Rect2i = map._od096428e(get_view(Vector2(origin) + Vector2(18.5 + 1.0, size / 2.0), Vector2(37, 17)))

	assert_eq(edge.position.x, MapParser._o6155686d(home).x - 1, "the margin reaches a region before it shows")
	assert_eq(map._od096428e(Rect2()), Rect2i(), "no camera, no view")


func _oa5ebee0b() -> void :
	var block: Array[int] = MapParser._od11d8701(home, Map._of6d3bdc9)
	var view: Rect2i = Rect2i(MapParser._o6155686d(far), Vector2i(2, 1))
	var resident: Array[int] = map._oc51f470d(home, view)

	for id in block:
		assert_has(resident, id, "the block round the player stays")

	assert_has(resident, far, "the region in view is resident")
	assert_has(resident, far + 1, "and its neighbour in view")
	assert_eq(resident.size(), block.size() + (2 if Map._of6d3bdc9 == 1 else 1), "a region in both is counted once")
	assert_eq(map._oc51f470d(home, Rect2i()).size(), block.size(), "no view, the block alone")


func _o6afb3074() -> void :
	var view: Rect2i = Rect2i(MapParser._o6155686d(far), Vector2i.ONE)

	map._o0abb2599[far] = _o667a24f6()
	map.last_cache_pass_region = home

	map.settle_residency(home, Rect2i())

	assert_false(map._oedea1f9f.has(far), "out of view and off the block, it waits")

	map.settle_residency(home, view)

	assert_true(map._oedea1f9f.has(far), "in view, it is rebuilt from the payload it holds")
	assert_eq(map.view_region_rect, view, "the pass remembers the view it settled")


	map._oedea1f9f.erase(far)
	map.regions_loaded.append(far)
	map.settle_residency(home, Rect2i())

	assert_false(map.regions_loaded.has(far), "out of view again, it is released")
	assert_eq(map._o766d3de3.back().region_id, far, "and queued for eviction")



func _o9c2141da() -> void :
	var size: int = MapParser.division_size
	var centre: Vector2 = Vector2(MapParser._o6155686d(far) * size) + Vector2(size, size) / 2.0

	map._o0abb2599[far] = _o667a24f6()
	map.last_cache_pass_region = home

	map._o3aae01b5(get_view(centre, Vector2(8, 8)))

	assert_eq(map._oeeedee9e, Rect2i(MapParser._o6155686d(far), Vector2i.ONE), "the view's region is kept")
	assert_true(map._oedea1f9f.has(far), "and rebuilt at once from the payload it holds")


	map._oedea1f9f.erase(far)
	map.regions_loaded.append(far)
	map.settle_residency(home, Rect2i())

	assert_true(map.regions_loaded.has(far), "kept, it is not released with the screen elsewhere")
	assert_has(map._oc51f470d(home, Rect2i()), far, "it counts as resident")

	map._o3aae01b5(Rect2())

	assert_false(map.regions_loaded.has(far), "let go, it is released")
