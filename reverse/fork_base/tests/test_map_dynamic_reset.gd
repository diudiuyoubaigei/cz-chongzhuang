extends GutTest










var map: Map


var plain_id: int = -1






const REGION: int = 0


const FLOOR: Rect2i = Rect2i(2, 2, 6, 4)


const _oaf4c6169: int = 4


const _o03f666f5: Vector2i = Vector2i(7, 5)


const _oadb64f48: int = 2








func _o7594f807() -> void :
	map = Map.new()
	map.width = MapParser.width
	map.height = MapParser.height
	map.cell_flags.resize(map.width * map.height)
	map.cell_flags.fill(Map._ob44c8684)

	for index in _oadb64f48:
		map.add_layer()

	plain_id = _obeb9ad6e()


func _o8d502f94() -> void :
	map.free()




func _obeb9ad6e() -> int:
	for id in range(1, MapParser.tile_class.size()):

		if MapParser._of4f16bcc(id) == 0:
			return id

	return -1




func _oe0084e2b(after: int) -> int:
	for id in range(after + 1, MapParser.tile_class.size()):

		if MapParser._of4f16bcc(id) == 0 and MapParser._o8ed0e4c2(id) != MapParser._o8ed0e4c2(after):
			return id

	return -1





func tile(cell: Vector2i, colliding: bool = false) -> Dictionary:
	var info: Dictionary = {"x": cell.x, "y": cell.y, "data": plain_id, "t": 0}


	if colliding:
		info["c"] = true

	return info


func _ofe133fb2() -> Array[Vector2i]:
	var cells: Array[Vector2i] = []

	for y in range(FLOOR.position.y, FLOOR.end.y):
		for x in range(FLOOR.position.x, FLOOR.end.x):
			cells.append(Vector2i(x, y))

	return cells


func static_tiles() -> Array:
	var tiles: Array = []

	for cell in _ofe133fb2():

		if cell == _o03f666f5:
			continue

		tiles.append(tile(cell))

	return tiles


func _oae6491e6() -> Array:
	var tiles: Array = []

	for cell in _ofe133fb2():
		tiles.append(tile(cell, cell.x == _oaf4c6169 or cell == _o03f666f5))

	return tiles


func drain() -> void :
	while not map.tiles_queue.is_empty():
		var batch: Dictionary = map.tiles_queue.pop_front()

		map._oe58683a6(batch)
		map._o00eb1bfd(batch)


func land_lava() -> void :
	map._o8c40019b(REGION, static_tiles(), [], [])
	drain()

	map._o8c40019b(REGION, [], _oae6491e6(), [])
	drain()

	assert_true(map.is_colliding(Vector2i(_oaf4c6169, FLOOR.position.y)), "the lava wall collides")
	assert_eq(map.get_child(0).get_cell_source_id(_o03f666f5), MapParser._o7e56d481(plain_id), "the lava covers the empty cell")




func _oce1c3786(context: String) -> void :
	for cell in _ofe133fb2():
		var empty: bool = cell == _o03f666f5

		assert_eq(map.is_colliding(cell), empty, "%s: %s collides as the map says" % [context, cell])
		assert_eq(map.get_child(0).get_cell_source_id(cell), -1 if empty else MapParser._o7e56d481(plain_id), "%s: %s draws the map" % [context, cell])




func _o96d437ab() -> void :
	assert_gt(plain_id, 0, "no plain tile id in the tileset")


func _oc7d839f3() -> void :
	land_lava()

	map.reset_dynamic_region(REGION)
	drain()

	_oce1c3786("after the reset")
	assert_false(map.cache_data.regions.dynamic.has(REGION), "the reset forgets the held lava")


	map._o8c40019b(REGION, [], static_tiles(), [])
	drain()

	_oce1c3786("after the grass")


func _o7cac6408() -> void :
	land_lava()

	var kept: Array = []

	for info in static_tiles():

		if info.x != _oaf4c6169:
			kept.append(info)

	map._o8c40019b(REGION, [], kept, [])
	drain()

	_oce1c3786("after the narrower chunk")


func _o4ea65e6e() -> void :
	land_lava()


	map._o57fd7a55(_oaf4c6169, FLOOR.position.y, false)

	map._o8c40019b(REGION, [], [tile(FLOOR.position)], [], true)
	drain()

	assert_true(map.is_colliding(Vector2i(_oaf4c6169, FLOOR.position.y)), "the held wall is stamped again")


func _o9e3ae180() -> void :
	land_lava()

	map._oedea1f9f[REGION] = 1
	map.reset_dynamic_region(REGION)

	assert_true(map.cache_data.regions.dynamic.has(REGION), "the held lava stays until the parse lands")
	assert_eq(map.deferred_region_updates[REGION].size(), 1, "the reset is held behind the parse")

	map._oedea1f9f.erase(REGION)
	map._o2ffb565e(REGION)
	drain()

	_oce1c3786("after the held reset")




func _o9f774efe() -> void :
	var bridge_id: int = _oe0084e2b(plain_id)
	var own: Array = []
	var layout: Array = []

	for cell in _ofe133fb2():
		own.append({"x": cell.x, "y": cell.y, "data": [plain_id, plain_id], "t": [0, 0]})
		layout.append({"x": cell.x, "y": cell.y, "data": bridge_id, "t": 0})


	map.last_cache_pass_region = REGION + 3
	map._o8c40019b(REGION, own, [], [])


	map.last_cache_pass_region = REGION
	map._o8c40019b(REGION, [], layout, [])
	drain()

	for cell in _ofe133fb2():
		assert_eq(map.get_child(0).get_cell_atlas_coords(cell), MapParser._o8ed0e4c2(bridge_id), "%s shows the layout" % cell)
		assert_eq(map.get_child(1).get_cell_source_id(cell), -1, "%s keeps none of the map's own second layer" % cell)




func _o1890f25d(bridge_id: int) -> Array:
	var own: Array = []
	var layout: Array = []

	for cell in _ofe133fb2():
		own.append({"x": cell.x, "y": cell.y, "data": [plain_id, plain_id], "t": [0, 0]})
		layout.append({"x": cell.x, "y": cell.y, "data": bridge_id, "t": 0})

	map._o8c40019b(REGION, own, [], [])
	drain()

	map._o8c40019b(REGION, [], layout, [])
	drain()

	return own




func _oa7d9e0a9(bridge_id: int, context: String) -> void :
	for cell in _ofe133fb2():
		assert_eq(map.get_child(0).get_cell_atlas_coords(cell), MapParser._o8ed0e4c2(bridge_id), "%s: %s shows the bridge" % [context, cell])
		assert_eq(map.get_child(1).get_cell_source_id(cell), -1, "%s: %s keeps none of the map's own second layer" % [context, cell])




func _oaaac3b26() -> void :
	var bridge_id: int = _oe0084e2b(plain_id)
	var own: Array = _o1890f25d(bridge_id)


	map.regions_loaded.erase(REGION)
	map.cache_data.regions.static .erase(REGION)

	map._o8c40019b(REGION, own, [], [])
	drain()

	_oa7d9e0a9(bridge_id, "after the static resend")
	assert_eq(map.cache_data.regions.dynamic[REGION].size(), _ofe133fb2().size(), "the bridge is still held")



func _o5b3bfba9() -> void :
	var bridge_id: int = _oe0084e2b(plain_id)
	var changed_id: int = _oe0084e2b(bridge_id)
	var reloaded: Array = []

	_o1890f25d(bridge_id)


	for cell in _ofe133fb2():
		reloaded.append({"x": cell.x, "y": cell.y, "data": [changed_id, changed_id], "t": [0, 0]})

	map._o8c40019b(REGION, reloaded, [], [])
	drain()

	_oa7d9e0a9(bridge_id, "after the refresh")


func _o81e46178() -> void :
	map.last_cache_pass_region = REGION + 3
	map._o8c40019b(REGION, static_tiles(), [], [])

	map.last_cache_pass_region = REGION + 1
	map._o127c51dc(REGION + 1, [map._oe59d3185([tile(Vector2i(MapParser.division_size + 1, 1))])])

	assert_eq(map.tiles_queue[0].region, REGION + 1, "the nearer region goes first")


func _of1bfb620() -> void :
	land_lava()

	map._o9de08553(FLOOR.position)
	drain()

	assert_true(REGION in map.reloaded_regions, "the landing block is remembered")
	_oce1c3786("after the landing")

	map._o8c40019b(REGION, [], _oae6491e6(), [])
	drain()

	map._oeed732a0()
	drain()

	_oce1c3786("after leaving")
	assert_true(map.reloaded_regions.is_empty(), "leaving forgets the floor")
