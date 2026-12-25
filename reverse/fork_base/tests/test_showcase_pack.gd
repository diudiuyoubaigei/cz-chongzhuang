extends GutTest









var map: Map






const VERSION: int = (1 << 32) | 3388703812


const TILESET: int = 3388703812








func _o7594f807() -> void :
	map = Map.new()


func _o8d502f94() -> void :
	map.free()




func _o4ad5fddb() -> Rect2i:
	var box: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(ShowcasePack._o872872c7)).box

	return Rect2i(int(box.x), int(box.y), int(box.width), int(box.height))




func bytes(seed_byte: int) -> PackedByteArray:
	return PackedByteArray([seed_byte, seed_byte + 1, seed_byte + 2])





func pack(version: int, regions: Dictionary) -> Dictionary:
	var encoded: Dictionary = {}

	for region_id in regions:
		encoded[str(region_id)] = {c = false, s = 3, d = Marshalls.raw_to_base64(bytes(regions[region_id]))}

	return {version = version, regions = encoded}




func cache(version: int) -> void :
	map.cache_data.version = version
	map._o0abb2599 = {1: {c = false, s = 3, d = bytes(90)}}
	map.cache_data.regions.dynamic = {1: [{"x": 1, "y": 1, "data": 5}]}




func _o478ee0f7() -> void :
	assert_eq(ShowcasePack.read("res://data/no_such_pack.json"), {})


func _o2b0a0d24() -> void :
	var pack: Dictionary = {"fixtures": [
		{"kind": "resource", "key": "bloodwood", "x": 10.0, "y": 12.0, "variety": 3.0}, 
		{"kind": "mob", "key": "rat", "x": 1, "y": 1}, 
		{"kind": "resource", "key": "bloodwood", "x": 1, "y": 1, "variety": "big"}, 
		{"kind": "npc", "key": "sorcerer"}, 
		"tree", 
		{"kind": "npc", "key": "sorcerer", "x": 14, "y": 12}
	]}

	assert_eq_deep(ShowcasePack._o252d0905(pack), [
		{"kind": "resource", "key": "bloodwood", "x": 10, "y": 12, "variety": 3}, 
		{"kind": "npc", "key": "sorcerer", "x": 14, "y": 12, "variety": 0}
	])


func _oedb4aa7e() -> void :
	assert_eq(ShowcasePack._o252d0905({"version": 1, "regions": {}}).size(), 0, "absent")
	assert_eq(ShowcasePack._o252d0905({"fixtures": {}}).size(), 0, "not a list")


func _oddf2271d() -> void :
	var shipped: Dictionary = ShowcasePack.read()
	var ids: Array = []

	for key in shipped.regions:
		ids.append(int(key))

	ids.sort()

	var expected: Array = ShowcasePack._oc8800961(_o4ad5fddb()).keys()

	expected.sort()

	_ob5883b54(shipped.version, TYPE_INT, "the version is an int")
	assert_eq(ids, expected, "one region per region the box touches")




func _obd356ff7() -> void :
	assert_true(ShowcasePack.is_tileset_match(VERSION, TILESET), "same tileset, any revision")
	assert_false(ShowcasePack.is_tileset_match(VERSION, TILESET + 1), "another tileset")
	assert_true(ShowcasePack.is_tileset_match(VERSION, TILESET - (1 << 32)), "the tileset reads its version signed")


func _o3223424a() -> void :
	ShowcasePack.fill(map, pack(VERSION, {2: 20}), TILESET + 1)

	assert_eq(map._o0abb2599.keys(), [2])




func _ofc1e7396() -> void :
	cache(VERSION)

	ShowcasePack.fill(map, pack(VERSION, {1: 10, 2: 20}), TILESET)

	assert_eq(map._o0abb2599[1].d, bytes(90), "the cached region keeps its own bytes")
	assert_eq(map._o0abb2599[2].d, bytes(20), "the pack decodes into the missing one")
	assert_eq(map.cache_data.regions.dynamic.size(), 1, "the dynamic tiles stay")


func _oae9c6bf2() -> void :
	cache(VERSION + 1)

	ShowcasePack.fill(map, pack(VERSION, {2: 20, 3: 30}), TILESET)

	var ids: Array = map._o0abb2599.keys()

	ids.sort()

	assert_eq(ids, [2, 3], "only the pack regions")
	assert_eq(map._o0abb2599[3], {c = false, s = 3, d = bytes(30)}, "decoded into the map blob shape")
	assert_eq(map.cache_data.regions.dynamic, {}, "the cached dynamic tiles go")
	assert_eq(map.cache_data.version, VERSION, "the map takes the pack version")


func _o3fc1e58d() -> void :
	map._oad748301 = {2: true}

	ShowcasePack.fill(map, pack(VERSION, {2: 20, 3: 30}), TILESET)

	assert_eq(map._o0abb2599.keys(), [2])


func _o21a0c8a1() -> void :
	ShowcasePack.fill(map, {}, TILESET)

	assert_eq(map._o0abb2599, {})


func _oceb41012() -> void :
	var shipped: Dictionary = ShowcasePack.read()

	ShowcasePack.fill(map, shipped, int(shipped.version) & ShowcasePack._of14cca1a)

	var region_id: int = int(shipped.regions.keys()[0])

	map._o931d803d(region_id, [], [])

	assert_true(map._oedea1f9f.has(region_id), "the region is on its way to a worker")

	for task_id in map._o9d064804:
		WorkerThreadPool.wait_for_task_completion(task_id)

		var slot: Dictionary = map._o9d064804[task_id]

		assert_false("error" in slot, "it decompresses whole")
		assert_gt(slot.static_tiles.size(), 0, "it parses to tiles")

	map._o9d064804.clear()
