extends GutTest










var saved_stored: Dictionary = {}
var _o1503045f: String = ""
var _o096b9a4f: String = ""
var saved_host: String = ""
var _o319d49c9: int = 0
var _o8493909c: bool = true


var folder: String = ""






const TILESET: int = 3388703812
const VERSION: int = (1 << 32) | 3388703812


const DEFINITION: Dictionary = {box = {x = 120, y = 72, width = 4, height = 4}, waypoints = [{x = 121, y = 73}]}


const _o6466cb3a: String = "res://tests/fixtures/no_such_showcase.json"


const _o6afb4ed0: String = "res://scenes/showcase/showcase.tscn"
const _o7d72db92: String = "res://images/background_2.png"


const _o2be4c9ad: int = 15527


const _oa05c4f88: float = 30.0








func before_all() -> void :
	folder = OS.get_temp_dir().path_join("showcase_missing_data_%d" % OS.get_process_id())
	DirAccess.make_dir_recursive_absolute(folder)


func _o7594f807() -> void :
	saved_stored = ShowcasePack.stored
	_o1503045f = ShowcasePack._o77d2d18f
	_o096b9a4f = ShowcasePack._ocaa6bfbf
	saved_host = Modules.Network.SHOWCASE_HOST
	_o319d49c9 = Modules.Network.SHOWCASE_PORT
	_o8493909c = Log.engine_reporting


	Log.engine_reporting = true
	Modules.Network.SHOWCASE_HOST = "127.0.0.1"
	Modules.Network.SHOWCASE_PORT = _o2be4c9ad
	ShowcasePack.stored = {}
	ship(null, null)


func _o8d502f94() -> void :
	ShowcasePack.stored = saved_stored
	ShowcasePack._o77d2d18f = _o1503045f
	ShowcasePack._ocaa6bfbf = _o096b9a4f
	Modules.Network.SHOWCASE_HOST = saved_host
	Modules.Network.SHOWCASE_PORT = _o319d49c9
	Log.engine_reporting = _o8493909c


func after_all() -> void :
	for file in DirAccess.get_files_at(folder):
		DirAccess.remove_absolute(folder.path_join(file))

	DirAccess.remove_absolute(folder)






func make_pack(version: int) -> Dictionary:
	var regions: Dictionary = {}

	for region_id in ShowcasePack._oc8800961(ShowcasePack._oa8559d32(DEFINITION)):
		regions[str(region_id)] = {c = false, s = 3, d = "AAEC"}

	return {version = version, regions = regions}




func _od77cc239(version: int) -> Dictionary:
	return {ShowcasePack.CACHE_DEFINITION: DEFINITION.duplicate(true), ShowcasePack.CACHE_REGIONS: make_pack(version)}





func ship(definition: Variant, pack: Variant) -> void :
	ShowcasePack._o77d2d18f = write_file("showcase.json", definition)
	ShowcasePack._ocaa6bfbf = write_file("showcase_regions.json", pack)






func write_file(file_name: String, text: Variant) -> String:
	if text == null:
		return _o6466cb3a

	var path: String = folder.path_join(file_name)
	var file: FileAccess = FileAccess.open(path, FileAccess.WRITE)

	file.store_string(text)
	file.close()

	return path




func ship_whole(version: int) -> void :
	ship(JSON.stringify(DEFINITION), JSON.stringify(make_pack(version)))


func _o8b673673() -> int:
	var count: int = 0

	for tracked in get_errors():
		if tracked.is_push_warning() and "[Showcase]" in str(tracked.code) + str(tracked._o26b588bb):
			count += 1

	return count




func _o4f9e616e(cache: Dictionary) -> Node:
	var updater: Node = (load("res://scripts/Updater.gd") as GDScript).new()

	updater.cache_data = cache
	autofree(updater)

	return updater




func _o64eed64a(cache: Dictionary) -> Array:

	var full: Dictionary = {"major_version": "1", "version": "2", "enchantment_definitions": {}}

	full.merge(cache)

	return _o4f9e616e(full)._o26e48588().lacking_short_array


func _od4bf7a4a() -> Dictionary:
	return {ShowcasePack.CACHE_DEFINITION: ShowcasePack._o6174f708(ShowcasePack._o872872c7), ShowcasePack.CACHE_REGIONS: ShowcasePack.read()}




func make_view() -> ShowcaseView:
	var picture: TextureRect = TextureRect.new()

	picture.texture = load(_o7d72db92)
	add_child_autofree(picture)

	var view: ShowcaseView = (load(_o6afb4ed0) as PackedScene).instantiate() as ShowcaseView

	picture.add_child(view)

	await wait_until( func() -> bool: return view.stage in [ShowcaseView.Stage.LIVE, ShowcaseView.Stage.NONE], _oa05c4f88)
	await wait_process_frames(3)

	return view




func _od4040440(view: ShowcaseView) -> void :
	assert_eq(view.stage, ShowcaseView.Stage.NONE, "the bring-up stopped")
	assert_false(view.is_processing(), "and stays stopped")
	assert_null(view.map, "no map")
	assert_null(view.entities, "no entities")
	assert_eq(view.link.state, ShowcaseLink.State.CLOSED, "no link, so no SUBSCRIBE")
	assert_eq((view.get_parent() as TextureRect).texture, load(_o7d72db92), "the login picture")
	assert_eq((view.get_parent() as TextureRect).self_modulate.a, 1.0, "fully shown")
	assert_eq(_o8b673673(), 1, "one warning")




func _o01a25a18() -> void :
	var cache: Dictionary = {"major_version": "1", "version": "2", "enchantment_definitions": {}}
	var handshake: Dictionary = _o4f9e616e(cache)._o26e48588()

	assert_eq(handshake.keys(), ["major_version_string", "version_string", "lacking_short_array"], "in wire order")
	assert_eq(handshake.lacking_short_array, [Opcodes.Update.Showcase])

	var packet: OutgoingPacket = OutgoingPacket.new(Packets.Handshake)

	packet.write_data(handshake)

	assert_eq(packet.buffer, PackedByteArray([Packets.Handshake, 0, 1, 49, 0, 1, 50, 0, 1, 0, Opcodes.Update.Showcase]), "a short count, then a short ordinal")


func _o5eb10c5e() -> void :
	assert_eq(_o64eed64a(_od77cc239(VERSION)), [])


func _o2e6de794() -> void :
	ship_whole(VERSION)

	assert_eq(_o64eed64a({}), [])


func _o3af9718d() -> void :
	var damaged: Dictionary = _od77cc239(VERSION)

	damaged[ShowcasePack.CACHE_REGIONS].regions = {}
	ship("{nope", "[1]")

	assert_eq(_o64eed64a(damaged), [Opcodes.Update.Showcase], "damaged stored, broken JSON shipped")

	ship(JSON.stringify(DEFINITION), null)

	assert_eq(_o64eed64a({ShowcasePack.CACHE_DEFINITION: DEFINITION.duplicate(true)}), [Opcodes.Update.Showcase], "a definition alone on both sides")

	ship(null, JSON.stringify(make_pack(VERSION)))

	assert_eq(_o64eed64a({ShowcasePack.CACHE_REGIONS: make_pack(VERSION)}), [Opcodes.Update.Showcase], "regions alone on both sides")




func _o46ccfa6f() -> void :
	assert_eq(ShowcasePack.choose({}, TILESET), {})
	assert_eq(_o8b673673(), 1)


func _oc08eeda7() -> void :
	assert_eq(ShowcasePack.choose({ShowcasePack.CACHE_DEFINITION: DEFINITION.duplicate(true)}, TILESET), {}, "definition only")
	assert_eq(ShowcasePack.choose({ShowcasePack.CACHE_REGIONS: make_pack(VERSION)}, TILESET), {}, "regions only")
	assert_eq(_o8b673673(), 2, "one each")


func _o94720bb3() -> void :
	ship(JSON.stringify(DEFINITION), null)

	assert_eq(ShowcasePack._o914d051a(), {}, "definition only")

	ship(null, JSON.stringify(make_pack(VERSION)))

	assert_eq(ShowcasePack._o914d051a(), {}, "regions only")
	assert_eq(_o8b673673(), 0, "reading is quiet")


func _o814dba7f() -> void :
	ship("{nope", "[1]")

	assert_eq(ShowcasePack._o914d051a(), {})
	assert_eq(ShowcasePack.read(ShowcasePack._ocaa6bfbf), {})



func _oae919dad() -> void :
	assert_eq(ShowcasePack.choose(_od77cc239(VERSION), TILESET + 1), {}, "nothing shipped")

	ship_whole(VERSION)

	var chosen: Dictionary = ShowcasePack.choose(_od77cc239(VERSION + 1), TILESET)

	assert_eq(chosen.pack.version, VERSION, "the shipped copy")
	assert_eq(_o8b673673(), 2, "one each")


func _ob1073e8c() -> void :
	ship_whole(VERSION)

	var cache: Dictionary = _od77cc239(VERSION)

	cache[ShowcasePack.CACHE_DEFINITION].waypoints.append({x = 122, y = 74})

	assert_eq(ShowcasePack.choose(cache, TILESET).definition.waypoints.size(), 2)
	assert_eq(_o8b673673(), 0)


func _obb01ee59() -> void :
	var cases: Dictionary = {
		"a waypoint without tiles": func(cache: Dictionary) -> void : cache[ShowcasePack.CACHE_DEFINITION].waypoints = [{x = "a"}], 
		"a box with no area": func(cache: Dictionary) -> void : cache[ShowcasePack.CACHE_DEFINITION].box.width = 0, 
		"a box field missing": func(cache: Dictionary) -> void : cache[ShowcasePack.CACHE_DEFINITION].box.erase("y"), 
		"a version that is not a number": func(cache: Dictionary) -> void : cache[ShowcasePack.CACHE_REGIONS].version = {}, 
		"a region without its flag": func(cache: Dictionary) -> void : cache[ShowcasePack.CACHE_REGIONS].regions.values()[0].erase("c"), 
		"a region that is not an object": func(cache: Dictionary) -> void : cache[ShowcasePack.CACHE_REGIONS].regions[cache[ShowcasePack.CACHE_REGIONS].regions.keys()[0]] = 5
	}

	for label in cases:
		var cache: Dictionary = _od77cc239(VERSION)

		cases[label].call(cache)

		assert_false(ShowcasePack._o9cc6b257(cache), label)
		assert_eq(ShowcasePack._o83da8fc8(cache, TILESET), ShowcasePack._od0444911, label)




func _o58fd12a5() -> void :
	var view: ShowcaseView = await make_view()

	_od4040440(view)


func _o9c6b91eb() -> void :
	var cache: Dictionary = _od4bf7a4a()

	cache[ShowcasePack.CACHE_REGIONS].version = int(cache[ShowcasePack.CACHE_REGIONS].version) + 1
	ShowcasePack._oe2d220f0(cache)

	var view: ShowcaseView = await make_view()

	_od4040440(view)


func _oab2ebccb() -> void :
	ship("{nope", "[1]")

	var view: ShowcaseView = await make_view()

	_od4040440(view)


func _o3afbcf41() -> void :
	var cache: Dictionary = _od4bf7a4a()

	ShowcasePack._oe2d220f0(cache)

	var view: ShowcaseView = await make_view()

	assert_eq(view.stage, ShowcaseView.Stage.LIVE, "the town is shown")
	assert_false(view.map._o0abb2599.is_empty(), "drawn from the pushed regions")
	assert_eq(view.definition, cache[ShowcasePack.CACHE_DEFINITION], "on the pushed route")
	assert_ne(view.link.state, ShowcaseLink.State.CLOSED, "the link is open")
	assert_lt(view.picture.self_modulate.a, 1.0, "the picture fading out")
	assert_eq(_o8b673673(), 0, "no showcase warnings")
