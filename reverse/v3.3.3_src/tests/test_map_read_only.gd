extends GutTest












var map: Map


var storage_script: Script


var _o6df88838: bool = false
var _of576e9f6: String = ""
var _o9fad003a: String = ""
var _oae4559cc: bool = false






const _of1b5ab5e: String = "someone else"


const _o266130c9: int = 0
const _o8ee7950a: String = "user://region_dumps/region_0.json"








func _o7594f807() -> void :
	storage_script = Storage.get_script()
	Storage.set_script(RecordingStorage)

	_o6df88838 = Modules.GameSettings.reset_cache
	_of576e9f6 = Modules.GameSettings.region_cache_user
	_o9fad003a = Modules.USERNAME
	_oae4559cc = Platform._o627fa6f2

	Modules.GameSettings.reset_cache = false

	map = Map.new()


func _o8d502f94() -> void :
	if map.cache_load_thread:
		map.cache_load_thread.wait_to_finish()

	if map.cache_save_thread:
		map.cache_save_thread.wait_to_finish()

	map.free()

	Storage.set_script(storage_script)

	Modules.GameSettings.reset_cache = _o6df88838
	Modules.GameSettings.region_cache_user = _of576e9f6
	Modules.USERNAME = _o9fad003a
	Platform._o627fa6f2 = _oae4559cc






func blob(seed_byte: int) -> Dictionary:
	return {c = false, s = 3, d = PackedByteArray([seed_byte, seed_byte + 1, seed_byte + 2])}


func cache_file() -> Dictionary:
	return {
		format = Map._o3610b1be, 
		version = 7, 
		blobs = {1: blob(10), 2: blob(20), 3: blob(30), 4: blob(40)}, 
		dynamic = {1: [{"x": 1, "y": 1, "data": 5}]}
	}


func load_cache() -> void :
	Storage.set("cache", cache_file())

	map._oc978a178()
	map.on_cache_load_complete()


func _ob14e38c1() -> Array:
	return Storage.get("saves")




func _oa580cf44() -> void :
	map._od181c5ee = true
	map._o040e114b()
	map.cache_save_thread.wait_to_finish()
	map.cache_save_thread = null

	assert_has(_ob14e38c1(), "map.kd", "the cache file is written")


func _oc05656c4() -> void :
	Modules.GameSettings.reset_cache = true
	map.read_only = true

	map._oc978a178()

	assert_eq(_ob14e38c1(), [], "nothing is written")
	assert_true(Modules.GameSettings.reset_cache, "the reset is still pending")
	assert_true(map._o4d0eeb1d, "the load still reports done")
	assert_null(map.cache_load_thread, "and reads nothing meanwhile")


func _od7689eee() -> void :
	Modules.GameSettings.region_cache_user = _of1b5ab5e
	Modules.USERNAME = ""
	map.read_only = true

	load_cache()

	assert_eq(_ob14e38c1(), [], "nothing is written")
	assert_eq(Modules.GameSettings.region_cache_user, _of1b5ab5e, "the owner stays as it was")
	assert_eq(map.cache_data.regions.dynamic, {}, "their dynamic tiles are dropped")
	assert_eq(map._o0abb2599.size(), 4, "the static payloads still load")


func _o25278d23() -> void :
	map.read_only = true
	map._od181c5ee = true

	map._o040e114b()
	map._o9178e737()

	assert_null(map.cache_save_thread, "no save thread starts")
	assert_eq(_ob14e38c1(), [], "nothing is written")


func _oc6b5d4e0() -> void :
	var existed: bool = FileAccess.file_exists(_o8ee7950a)
	var modified: int = FileAccess.get_modified_time(_o8ee7950a) if existed else 0

	Platform._o627fa6f2 = true
	map.read_only = true
	map.width = MapParser.width
	map.height = MapParser.height
	map.cell_flags.resize(map.width * map.height)
	map.cell_flags.fill(Map._ob44c8684)
	map.add_layer()

	map._o8c40019b(_o266130c9, [{"x": 1, "y": 1, "data": 1, "t": 0}], [], [])

	var exists: bool = FileAccess.file_exists(_o8ee7950a)


	if exists and not existed:
		DirAccess.remove_absolute(_o8ee7950a)

	assert_eq(exists, existed, "no dump file appears")
	assert_eq(FileAccess.get_modified_time(_o8ee7950a) if exists else 0, modified, "none is rewritten")




func _oc814b24f() -> void :
	Modules.GameSettings.region_cache_user = _of1b5ab5e
	Modules.USERNAME = ""

	load_cache()

	assert_eq(map.cache_data.regions.dynamic.size(), 1, "the held tiles wait for the welcome")
	assert_eq(_ob14e38c1(), [], "no owner is stamped before the welcome")


func _o563d580e() -> void :
	Modules.GameSettings.region_cache_user = _of1b5ab5e

	load_cache()
	map._o07a4511a(_of1b5ab5e)

	assert_eq(map.cache_data.regions.dynamic.size(), 1, "the owner keeps its tiles")
	assert_eq(_ob14e38c1(), [], "nothing is written")


func _o08f2455f() -> void :
	Modules.GameSettings.region_cache_user = _of1b5ab5e

	load_cache()
	map._o07a4511a("newcomer")

	assert_eq(map.cache_data.regions.dynamic, {}, "the other character's tiles are dropped")
	assert_eq(Modules.GameSettings.region_cache_user, "newcomer", "the newcomer owns the cache")
	assert_has(_ob14e38c1(), "settings.kd", "the owner is stamped")


func _oc9d86137() -> void :
	Modules.GameSettings.region_cache_user = _of1b5ab5e
	Modules.USERNAME = _of1b5ab5e
	map.read_only = true

	load_cache()
	map._o07a4511a("newcomer")

	assert_eq(map.cache_data.regions.dynamic.size(), 1, "the held tiles stay")
	assert_eq(Modules.GameSettings.region_cache_user, _of1b5ab5e, "the owner stays as it was")
	assert_eq(_ob14e38c1(), [], "nothing is written")




func _o05c4fa8a() -> void :
	map.read_only = true
	map._oad748301 = {1: true, 3: true}

	load_cache()

	var decoded: Array = map._o0abb2599.keys()

	decoded.sort()

	assert_eq(decoded, [1, 3], "regions 2 and 4 are skipped")
	assert_eq(map._o0abb2599[3].d, blob(30).d, "a kept region keeps its own bytes")
	assert_eq(map._ofefdfcfe.size(), 2, "only the kept regions are advertised")


func _o6e6f8c6e() -> void :
	map._oad748301 = {2: true}

	var encoded: Dictionary = {
		"1": {c = false, s = 3, d = Marshalls.raw_to_base64(blob(10).d)}, 
		"2": {c = false, s = 3, d = Marshalls.raw_to_base64(blob(20).d)}
	}

	assert_eq(map._o3834af92(encoded).keys(), [2])


func _oa19733e4() -> void :
	load_cache()

	assert_eq(map._o0abb2599.size(), 4)






class RecordingStorage extends Node2D:

	var saves: Array = []


	var cache: Dictionary = {}






	func save(data: Dictionary, encrypted: bool = false, file = "settings.kd") -> void :
		saves.append(file)





	func load(encrypted: bool = false, file = "settings.kd") -> Dictionary:
		return cache if file == "map.kd" else {}




	func _o2c674de5(file: String) -> String:
		return file
