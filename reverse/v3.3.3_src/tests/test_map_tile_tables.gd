extends GutTest

















const _of77d9ab0: int = 400









func _o827606f2() -> void :
	assert_gt(MapParser._of4f16bcc(14), 0, "tile 14 is the collision stamp and must classify as colliding")
	assert_gt(MapParser.tile_class.size(), 0, "tile_class is empty; the tileset metadata did not load")
	assert_eq(MapParser._od181541e.size(), MapParser.tile_class.size(), "the two tables must cover the same ids")
	assert_eq(MapParser.tile_atlas.size(), MapParser.tile_class.size(), "the atlas table must cover the same ids")





func _o101351e1() -> void :
	MapParser._o114c7a5b()

	var _0: int = MapParser.tile_set.get_source_count()

	assert_gt(_0, 0, "the tileset carries no atlas sources")

	var _1: int = 0

	for _2 in _0:
		var _3: Vector2i = MapParser._o30a065ee(_2).get_atlas_grid_size()

		assert_gt(_3.x * _3.y, 0, "source %d states an empty grid" % _2)

		_1 += _3.x * _3.y

	assert_eq(_1, MapParser.tile_atlas.size(), "the sources must cover the whole id space")


func _o228e58df() -> void :
	var _4: int = 0

	for _5 in MapParser.tile_atlas.size():
		if _4 >= _of77d9ab0:
			break

		var _6: TileSetAtlasSource = MapParser.tile_set.get_source(MapParser._o7e56d481(_5))

		if _6 == null:
			continue

		var _7: Vector2i = MapParser._o8ed0e4c2(_5)

		if not _6.has_tile(_7):
			continue

		assert_eq(_6.get_tile_at_coords(_7), _7, 
			"tile %d resolved to %s, which is not its own cell" % [_5, _7])

		_4 += 1

	assert_gt(_4, 0, "no declared tile resolved; the tileset and the tables disagree entirely")






func _oc99ee382() -> void :
	var _8: int = 0
	var _9: Array = []

	for _10 in MapParser.tile_class.size():
		if _8 >= _of77d9ab0:
			break

		if not MapParser.has_collision(_10):
			continue

		var _11: TileSetAtlasSource = MapParser.tile_set.get_source(MapParser._o7e56d481(_10))
		var _12: Vector2i = MapParser._o8ed0e4c2(_10)

		if _11 == null or not _11.has_tile(_12):
			continue

		var _13: TileData = _11.get_tile_data(_12, 0)

		if _13 == null or _13.get_collision_polygons_count(0) == 0:
			_9.append(_10)

		_8 += 1

	assert_eq(_9, [], "ids classified as colliding with no baked polygon: %s" % [_9.slice(0, 10)])
	assert_gt(_8, 0, "no colliding id was sampled")


func _o4efc3baa() -> void :
	var _14: int = 0
	var _15: Array = []
	var _16: Array = []

	for _17 in MapParser.tile_class.size():
		if _14 >= _of77d9ab0:
			break

		if not MapParser.has_collision(_17):
			continue

		var _18: TileSetAtlasSource = MapParser.tile_set.get_source(MapParser._o7e56d481(_17))
		var _19: Vector2i = MapParser._o8ed0e4c2(_17)

		if _18 == null or not _18.has_tile(_19):
			continue

		if not _18.has_alternative_tile(_19, MapParser._o3138de52):
			_15.append(_17)
			_14 += 1
			continue

		var _20: TileData = _18.get_tile_data(_19, MapParser._o3138de52)

		if _20 != null and _20.get_collision_polygons_count(0) > 0:
			_16.append(_17)

		_14 += 1

	assert_eq(_15, [], "colliding ids with no physics-less twin: %s" % [_15.slice(0, 10)])
	assert_eq(_16, [], "physics-less twins that still carry collision: %s" % [_16.slice(0, 10)])


func _o29c15584() -> void :
	var _21: int = 0
	var _22: Array = []

	for _23 in MapParser.tile_class.size():
		if _21 >= _of77d9ab0:
			break

		if not MapParser._o475ca6f3(_23):
			continue

		var _24: TileSetAtlasSource = MapParser.tile_set.get_source(MapParser._o7e56d481(_23))
		var _25: Vector2i = MapParser._o8ed0e4c2(_23)

		if _24 == null or not _24.has_tile(_25):
			continue

		var _26: TileData = _24.get_tile_data(_25, 0)

		if _26 != null and _26.z_index < MapParser._of20ac658:
			_22.append(_23)

		_21 += 1

	assert_eq(_22, [], "ids classified overhead whose baked z-index sits below the character: %s" % [_22.slice(0, 10)])


func _ocdd4aa7e() -> void :
	var _27: Array = []

	for _28 in MapParser._od181541e.size():
		var _29: bool = MapParser._of4f16bcc(_28) & MapParser._o1e3a7e01 != 0

		if _29 != (MapParser.get_sound(_28) != ""):
			_27.append(_28)

			if _27.size() > 10:
				break

	assert_eq(_27, [], "ids whose sound bit and sound name disagree: %s" % [_27])





func _oaebae40f() -> void :
	assert_ne(MapParser.collision_stamp_source_id, -1, "no collision stamp was loaded")

	var _30: TileSetAtlasSource = MapParser.tile_set.get_source(MapParser.collision_stamp_source_id)

	assert_not_null(_30, "the collision stamp names a source the tileset does not have")
	assert_true(_30.has_tile(MapParser._o4061108d), "the collision stamp cell is not declared")

	var _31: TileData = _30.get_tile_data(MapParser._o4061108d, 0)

	assert_not_null(_31, "the collision stamp cell has no tile data")
	assert_gt(_31.get_collision_polygons_count(0), 0, "the collision stamp cell carries no collider")


func _o6cf1fa31() -> void :
	assert_gt(MapParser.tile_set.get_physics_layers_count(), 0, "the baked tileset declares no physics layer")





func _oa75ee48c() -> void :
	var _32: Array = []
	var _33: int = 0

	for _34 in MapParser.tile_set.get_source_count():
		var _35: TileSetAtlasSource = MapParser._o30a065ee(_34)

		if _35 == null:
			continue

		var _36: Vector2i = _35.get_atlas_grid_size()

		for _37 in _35.get_tiles_count():
			var _38: Vector2i = _35.get_tile_id(_37)
			var _39: TileData = _35.get_tile_data(_38, 0)

			if _39 == null:
				continue



			var _40: int = _33 + _38.y * _36.x + _38.x

			if _39.get_collision_polygons_count(0) > 0 and not MapParser.has_collision(_40):
				_32.append(_40)

			if _39.z_index >= MapParser._of20ac658 and not MapParser._o475ca6f3(_40):
				_32.append(_40)

			if _32.size() > 10:
				break

		_33 += _36.x * _36.y

	assert_eq(_32, [], "declared cells whose baked data the class byte does not reflect: %s" % [_32])







func _o2cb7a30a() -> void :
	var _41: PackedStringArray = [
		"res://scripts/map/MapParser.gd", 
		"res://scripts/map/Map.gd", 
		"res://scripts/map/EmissionLayer.gd", 
		"res://scripts/tests/LightingTest.gd", 
		"res://scripts/tests/MapBench.gd", 
	]

	for _42 in _41:
		assert_not_null(load(_42), "%s failed to compile" % _42)









func _ob83757f9() -> void :
	var _43: TileSet = MapParser.tile_set

	assert_false(MapParser._oe19bfd12.is_empty(), "MapParser declares no required map properties")

	for _44 in MapParser._oe19bfd12:
		assert_true(MapParser._o83107556(_43.get(_44)), "the tileset property \"%s\" is empty" % _44)

	assert_true(_43.map_tile_class is PackedByteArray, "map_tile_class must survive as a PackedByteArray")
	assert_true(_43.map_tile_sound is PackedByteArray, "map_tile_sound must survive as a PackedByteArray")
	assert_true(_43.map_collision_stamp is Vector3i, "map_collision_stamp must survive as a Vector3i")

	assert_gt(MapParser.width, 0, "the map has no width")
	assert_gt(MapParser.height, 0, "the map has no height")
	assert_gt(MapParser.division_size, 0, "the map has no division size")
	assert_eq(MapParser.side_length * MapParser.division_size, MapParser.width, "region columns must tile the map width")
	assert_eq(MapParser._oaba2c032 * MapParser.division_size, MapParser.height, "region rows must tile the map height")
	assert_eq(MapParser.tile_size, _43.tile_size.x, "tile size must come from the tileset itself")







func _o1b4ce365() -> void :

	MapParser._o114c7a5b()

	assert_true(MapParser._o68773a74(MapParser._oa6a797aa), "no id classifies as water; every cast and hull test refuses")

	var _45: Array = []
	var _46: int = 0

	for _47 in MapParser.tile_class.size():
		if not MapParser._o6ea5b087(_47):
			continue

		if _47 >= MapParser.tile_atlas.size():
			_45.append(_47)
			continue

		if _oebcdef7e(_47):
			_46 += 1

	assert_eq(_45, [], "water ids that resolve to no tile: %s" % [_45.slice(0, 10)])
	assert_gt(_46, 0, "no water id names a cell the tileset declares")





func _o05e3a2ad() -> void :
	MapParser._o114c7a5b()

	assert_false(MapParser.emissive_tiles_by_id.is_empty(), "the tileset carries no emissive ids; nothing will glow")

	var _48: Array = []
	var _49: int = 0

	for _50 in MapParser.emissive_tiles_by_id:
		if MapParser._ob7c7680c(_50).is_empty() or _50 >= MapParser.tile_atlas.size():
			_48.append(_50)
			continue

		if _oebcdef7e(_50):
			_49 += 1

	assert_eq(_48, [], "emissive ids that resolve to no tile: %s" % [_48.slice(0, 10)])
	assert_gt(_49, 0, "no emissive id names a cell the tileset declares")








func _oebcdef7e(_51: int) -> bool:
	var _52: TileSetAtlasSource = MapParser.tile_set.get_source(MapParser._o7e56d481(_51))

	if _52 == null:
		return false

	return _52.has_tile(MapParser._o8ed0e4c2(_51))
