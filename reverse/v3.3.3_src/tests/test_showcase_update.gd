extends GutTest








const TILESET: int = 3388703812
const VERSION: int = (1 << 32) | 3388703812


const DEFINITION: Dictionary = {box = {x = 120, y = 72, width = 4, height = 4}, waypoints = [{x = 121, y = 73}]}











func _ob9e0f595(definition: Variant, regions: Variant) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Update)

	for text in [definition, regions]:
		if text == null:
			outgoing.write_int(-1)
			continue

		var bytes: PackedByteArray = text.to_utf8_buffer()

		outgoing.write_int(bytes.size())
		outgoing.buffer.append_array(bytes)

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)

	return packet




func make_pack(version: int) -> Dictionary:
	var regions: Dictionary = {}

	for region_id in ShowcasePack._oc8800961(Rect2i(120, 72, 4, 4)):
		regions[str(region_id)] = {c = false, s = 3, d = "AAEC"}

	return {version = version, regions = regions}




func _od77cc239(version: int) -> Dictionary:
	return {"showcase_definition": DEFINITION.duplicate(true), "showcase_regions": make_pack(version)}




func _oacfc0d91() -> void :
	var cache: Dictionary = {}

	ShowcasePack._ofa736899(_ob9e0f595(JSON.stringify(DEFINITION), JSON.stringify(make_pack(VERSION))), cache)

	assert_eq(cache.showcase_definition.waypoints.size(), 1)
	assert_true(cache.showcase_regions.has("regions"))


func _o0ac718b0() -> void :
	var cache: Dictionary = {"showcase_definition": {"old": true}}

	ShowcasePack._ofa736899(_ob9e0f595(null, JSON.stringify(make_pack(VERSION))), cache)

	assert_true(cache.showcase_definition.old, "the definition stays")
	assert_true(cache.showcase_regions.has("regions"), "the regions were read past the -1")

	ShowcasePack._ofa736899(_ob9e0f595(null, null), cache)

	assert_eq(cache.keys().size(), 2, "nothing was added or dropped")


func _o31e33b58() -> void :
	var cache: Dictionary = {"showcase_definition": {"old": true}}

	ShowcasePack._ofa736899(_ob9e0f595("{nope", "[1]"), cache)

	assert_true(cache.showcase_definition.old)
	assert_false(cache.has("showcase_regions"))




func _o2a223cbf() -> void :
	var chosen: Dictionary = ShowcasePack._o6f71c758(_od77cc239(VERSION), TILESET)

	assert_eq(chosen.pack.version, VERSION)
	assert_eq(chosen.definition.waypoints.size(), 1)


func _o42a54803() -> void :
	assert_eq(ShowcasePack._o6f71c758({}, TILESET), {})


func _o52b8d93b() -> void :
	assert_eq(ShowcasePack._o6f71c758(_od77cc239(VERSION), TILESET + 1), {})


func _o1b07a267() -> void :
	var cache: Dictionary = _od77cc239(VERSION)

	cache.showcase_regions.regions = {}

	assert_eq(ShowcasePack._o6f71c758(cache, TILESET), {}, "no regions")

	cache = _od77cc239(VERSION)
	cache.showcase_definition.waypoints = []

	assert_eq(ShowcasePack._o6f71c758(cache, TILESET), {}, "no route")


func _o24c56af9() -> void :
	var before: Dictionary = ShowcasePack.stored

	ShowcasePack._oe2d220f0(_od77cc239(VERSION))

	assert_false(ShowcasePack._o6f71c758(ShowcasePack.stored, TILESET).is_empty())

	ShowcasePack.stored = before
