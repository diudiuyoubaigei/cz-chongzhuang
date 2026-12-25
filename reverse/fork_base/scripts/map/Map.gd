class_name Map

extends Node2D














var width: int = -1
var height: int = -1


var _ob743827b: int = 1






var overhead_cells: Dictionary = {}







var occluder_cells: Dictionary = {}



var water_cells: Dictionary = {}







var blocked_water_cells: Dictionary = {}






var cell_flags: PackedByteArray = PackedByteArray()



var original_collisions: Dictionary = {}




var polygon_solid_cells: Dictionary = {}




var refinable_cells: Dictionary = {}




var resources: Dictionary = {}


var objects: Dictionary = {}


var sounds: Dictionary = {}


var _o09a3eb0b: Dictionary = {}






var pathing_grid: AStarGrid2D = AStarGrid2D.new()


var _oe0ccc9d8: Rect2i = Rect2i()




var subtile_grid: AStarGrid2D = AStarGrid2D.new()
var _o31d124db: PhysicsShapeQueryParameters2D = null



var path_player = null



var _of40643cc: float = 0.0



var stuck_since: float = 0.0
var region_activity_at: float = 0.0


var _o8e7330a4: Vector2 = Vector2.ZERO







var collision_layer: TileMapLayer = null



var emission: EmissionLayer = null


var reveal: HousingRevealLayer = null




var tiles_queue: Array = []




var _o4309ef74: int = 0



var _ofefdfcfe: Array = []



var regions_loaded: Array = []







var _o0abb2599: Dictionary = {}





var _o19d7b1c2: Dictionary = {}



var _o1c2b69af: Dictionary = {}



var _oac8cb5ee: bool = false



var _o766d3de3: Array = []




var _oedea1f9f: Dictionary = {}








var deferred_region_updates: Dictionary = {}



var reloaded_regions: Array[int] = []



var queued_regions: Dictionary = {}




var is_loading_regions: bool = false



var _oe772ecb8: Node2D = null



var last_cache_pass_region: int = -1




var view_region_rect: Rect2i = Rect2i()



var _oeeedee9e: Rect2i = Rect2i()




var _o9d064804: Dictionary = {}




var _o39f3c17b: int = 0




var cursor_names: PackedStringArray = []











static var _of6d3bdc9: int = 1 if Platform._o8fc0f70e else 2






@export var read_only: bool = false



var _oad748301: Dictionary = {}


var _od181c5ee: bool = false


var cache_load_thread: Thread = null
var cache_save_thread: Thread = null
var _o4d0eeb1d: bool = false
var cache_load_result: Dictionary = {}




var _o36c6119e: bool = false









var cache_data: Dictionary = {
	regions = {
		"static" = {}, 
		dynamic = {}
	}, 
	objects = {}, 
	version = 0
}










static var _o950ce08f: bool = false








const _ob44c8684: int = 1
const _oabffb23e: int = 2





const _o4fe4791b: int = 1



const _o9451b9d8: float = 64.0





const _o1ab27437: int = 4


const _oa8f59bf0: int = 4


const _ofb686124: int = 40


const _ob8de76f5: int = 4000


const _o70ec7954: float = 5.0


const _o1ab6ac9d: int = 6


const _oa7e7d874: int = 12




const _o9446d3bf: float = 5.0




const _o94483a4f: float = 0.75



const _o3690c4cd: float = 2.0




const _o790f091d: int = 64



const _o6c615529: int = 128



const _obb1eed7c: int = 63



const _oc64e7d2e: int = 24



const _ode5531b3: int = 2





const _o826f2819: int = 4









const _o6dc346fc: int = 4000



const _o07219674: int = 1000




const _o004d81a7: int = 2



const _o3610b1be: int = 1




const _oacfcc203: Array = []






signal load_regions_begin
signal load_regions_end



signal cache_loaded






func _ready() -> void :

	width = MapParser.width
	height = MapParser.height


	add_layer()


	_o9e454f42()



	cell_flags.resize(width * height)
	cell_flags.fill(_ob44c8684)

	pathing_grid.cell_size = Vector2i(MapParser.tile_size, MapParser.tile_size)

	# The patched engine exposes a traversal cap on `AStarGrid2D`; stock
	# Godot 4.6.1 does not have it, in which case the default (unlimited)
	# is used instead.
	if "max_traversals" in pathing_grid:
		pathing_grid.max_traversals = 1024


	pathing_grid.default_estimate_heuristic = AStarGrid2D.HEURISTIC_MANHATTAN
	pathing_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES




	_oc978a178()






func add_layer(index: int = -1) -> void :
	var layer: TileMapLayer = TileMapLayer.new()

	layer.name = "Layer" + str(get_child_count())
	layer.tile_set = MapParser.tile_set














	layer.y_sort_enabled = false
	layer.navigation_enabled = false

	add_child(layer)


	if index != -1:
		move_child(layer, index)




func _o9e454f42() -> void :
	collision_layer = TileMapLayer.new()
	collision_layer.name = "CollisionMap"
	collision_layer.tile_set = MapParser.tile_set
	collision_layer.navigation_enabled = false
	collision_layer.y_sort_enabled = false
	collision_layer.modulate.a = 0.0

	get_parent().add_child.call_deferred(collision_layer)




func _o4d417154(x: int, y: int, blocking: bool) -> void :
	if not collision_layer or MapParser.collision_stamp_source_id == -1:
		return

	var coord: Vector2i = Vector2i(x, y)

	if blocking:
		collision_layer.set_cell(coord, MapParser.collision_stamp_source_id, MapParser._o4061108d)
	else:
		collision_layer.erase_cell(coord)




func _o975aac7e(timestamp: int) -> void :

	if cache_data.version != timestamp:
		log_region("version mismatch: cached=%d server=%d -- dropping the whole cache, server will resend everything", [cache_data.version, timestamp])
		_oea4be4cd()


		cache_data.version = timestamp
		return

	log_region("version match: %d -- keeping %d retained regions", [timestamp, _o0abb2599.size()])



func _oa7fd49e2(packet: IncomingPacket) -> void :



	is_loading_regions = true

	load_regions_begin.emit()


	var region_id: int = packet.read_short()



	var compression_flag: int = packet.read_byte()

	log_region("packet in: region=%d compressed=%s", [region_id, compression_flag == 1])





	if compression_flag == 1:
		var compressed_buffer_size: int = packet.read_int()
		var uncompressed_buffer_size: int = packet.read_int()
		var compressed_data: PackedByteArray = packet.read_bytes(compressed_buffer_size)

		log_region("region %d queued for decompression: %d bytes -> %d expected", [region_id, compressed_buffer_size, uncompressed_buffer_size])






		if compressed_data.size() != compressed_buffer_size:
			Log.error("region %d payload truncated: got %d of %d bytes -- discarding it so the server resends" % [region_id, compressed_data.size(), compressed_buffer_size], "Map")

			_o0abb2599.erase(region_id)
			_od181c5ee = true

			return

		store_region_blob(region_id, true, compressed_data, uncompressed_buffer_size)
		_o931d803d(region_id, _o029b6d65(packet), _o029b6d65(packet))
		return




	if compression_flag == -1:
		packet.read_short()

		log_region("region %d arrived without static tiles (already delivered)", [region_id])


		var update_dynamic: Array = _o029b6d65(packet)
		var update_housing: Array = _o029b6d65(packet)


		var merge: bool = packet.remaining() >= 1 and packet.read_boolean()



		if _oedea1f9f.has(region_id):
			defer_region_update(region_id, {dynamic = update_dynamic, housing = update_housing, merge = merge})

			log_region("region %d dynamic-only update held behind an in-flight parse", [region_id])

			return

		_o8c40019b(region_id, [], update_dynamic, update_housing, merge)
		return



	log_region("region %d arrived uncompressed", [region_id])

	var chunk_start: int = packet.position
	var static_tiles: Array = _o029b6d65(packet)



	if not static_tiles.is_empty():
		store_region_blob(region_id, false, packet.buffer.slice(chunk_start, packet.position), 0)

	_o8c40019b(region_id, static_tiles, _o029b6d65(packet), _o029b6d65(packet))



func _o029b6d65(packet: IncomingPacket) -> Array:
	var tiles: Array = []
	var count: int = packet.read_short()

	for i in range(count):
		tiles.append(_o56da326f(packet))

	return tiles




func store_region_blob(region_id: int, compressed: bool, data: PackedByteArray, uncompressed_size: int) -> void :
	if data.is_empty():
		return

	_o0abb2599[region_id] = {c = compressed, s = uncompressed_size, d = data}
	_od181c5ee = true















func _o8c40019b(region_id: int, static_tiles: Array, dynamic_tiles: Array, housing_tiles: Array, merge: bool = false) -> void :

	if Platform._o627fa6f2 and not read_only:
		dump_region_tiles(region_id, static_tiles, dynamic_tiles, housing_tiles)

	_oedea1f9f.erase(region_id)


	if not static_tiles.is_empty() and dynamic_tiles.is_empty() and not merge:
		dynamic_tiles = _od488f3da(cache_data.regions.dynamic.get(region_id, []), _o57748446())



	if reveal != null and not (static_tiles.is_empty() and housing_tiles.is_empty()) and not _o5a708846(region_id, static_tiles, dynamic_tiles, housing_tiles):
		reveal.flush()

	var overrides: Array = []
	var base: Dictionary = {tiles = [], cleared = []}


	if not dynamic_tiles.is_empty():
		overrides = _o73880224(cache_data.regions.dynamic.get(region_id, []), dynamic_tiles) if merge else dynamic_tiles
		base = _o91cdebe0(region_id, static_tiles, overrides)





	_o8900e411(region_id, [static_tiles, base.tiles, overrides, housing_tiles])

	var batches: Array = _o0c2e7416(region_id, static_tiles)

	batches.append_array(_o44bcdb98(base))
	batches.append_array(_o80ab45cb(region_id, dynamic_tiles, overrides))
	batches.append_array(_o74df24d1(region_id, _o823b92b8(region_id, static_tiles, dynamic_tiles, housing_tiles)))

	if batches.is_empty():
		return

	_o127c51dc(region_id, batches)












func _o8900e411(region_id: int, chunks: Array) -> void :
	for tiles in chunks:
		for tile in tiles:
			stamp_tile_collision(tile)

	_o19d7b1c2[region_id] = true

	region_activity_at = Time.get_ticks_msec() / 1000.0










func _o931d803d(region_id: int, dynamic_tiles: Array, housing_tiles: Array) -> void :
	var blob: Dictionary = _o0abb2599.get(region_id, {})



	if blob.is_empty():
		Log.error("region %d has no retained payload to rebuild from" % region_id, "Map")
		return



	is_loading_regions = true

	_o39f3c17b += 1
	_oedea1f9f[region_id] = _o39f3c17b

	var slot: Dictionary = {
		region_id = region_id, 
		sequence = _o39f3c17b, 
		dynamic_tiles = dynamic_tiles, 
		housing_tiles = housing_tiles
	}



	var task_id: int = WorkerThreadPool.add_task(
		_o643aaec9.bind(slot, blob, _o57748446(), _o3ae6c90a()), 
		false, "Map region %d parse" % region_id
	)

	_o9d064804[task_id] = slot





static func _o643aaec9(slot: Dictionary, blob: Dictionary, focus: Vector2i, cursors: PackedStringArray) -> void :
	var raw: PackedByteArray = blob.d


	if blob.c:
		raw = raw.decompress(blob.s, FileAccess.COMPRESSION_GZIP)


		if raw.size() != blob.s:
			slot.error = "decompress mismatch: got %d of %d bytes -- region will be missing" % [raw.size(), blob.s]

	slot.static_tiles = _od488f3da(_o26874d98(raw, cursors), focus)
	slot.dynamic_sorted = _od488f3da(slot.dynamic_tiles, focus)
	slot.housing_sorted = _od488f3da(slot.housing_tiles, focus)




func _od49af08a() -> void :
	if _o9d064804.is_empty():
		return





	for task_id in _o9d064804.keys():
		if not WorkerThreadPool.is_task_completed(task_id):
			continue

		WorkerThreadPool.wait_for_task_completion(task_id)

		var slot: Dictionary = _o9d064804[task_id]

		_o9d064804.erase(task_id)
		_o170a631a(slot)

		return



func _o170a631a(slot: Dictionary) -> void :
	var region_id: int = slot.region_id

	if "error" in slot:
		Log.error("region %d %s" % [region_id, slot.error], "Map")




	if _oedea1f9f.get(region_id, -1) != slot.sequence:
		log_region("region %d parse superseded -- dropping the stale result", [region_id])
		return






	if slot.static_tiles.is_empty():
		Log.error("region %d parsed to no static tiles -- discarding its payload so the server resends" % region_id, "Map")

		_o0abb2599.erase(region_id)
		_od181c5ee = true

	log_region("region %d parsed: static=%d dynamic=%d housing=%d tiles", [
		region_id, slot.static_tiles.size(), slot.dynamic_sorted.size(), slot.housing_sorted.size()
	])

	_o8c40019b(region_id, slot.static_tiles, slot.dynamic_sorted, slot.housing_sorted)

	_o2ffb565e(region_id)








func _o2ffb565e(region_id: int) -> void :
	if not deferred_region_updates.has(region_id):
		return

	var updates: Array = deferred_region_updates[region_id]

	deferred_region_updates.erase(region_id)

	log_region("region %d replaying %d held dynamic-only update(s)", [region_id, updates.size()])

	for update in updates:

		if update.get("reset", false):
			reset_dynamic_region(region_id)
			continue

		_o8c40019b(region_id, [], update.dynamic, update.housing, bool(update.get("merge", false)))






func defer_region_update(region_id: int, update: Dictionary) -> void :

	if not deferred_region_updates.has(region_id):
		deferred_region_updates[region_id] = []

	deferred_region_updates[region_id].append(update)




func _oc9fb0d76(region: int) -> void :
	last_cache_pass_region = region

	_oad447f54(region)
	settle_residency(region, _od096428e(_o4f5cde05()))











func settle_residency(region: int, view: Rect2i) -> void :
	view_region_rect = view







	var resident_block: Array[int] = _oc51f470d(region, view_region_rect)

	_o4607ac37(resident_block)

	var rebuilding: Array = []
	var resident: int = 0
	var missing: Array = []

	for id in resident_block:

		if _o2bd36b84(id):
			resident += 1
			continue


		if regions_loaded.has(id) or _oedea1f9f.has(id):
			resident += 1
			continue


		if not _o0abb2599.has(id):
			missing.append(id)
			continue

		_o931d803d(id, cache_data.regions.dynamic.get(id, []), [])
		rebuilding.append(id)

	log_region("cache pass around region %d: %d of %d rebuilding, %d already resident, %d absent %s", [
		region, rebuilding.size(), resident_block.size(), resident, missing.size(), missing
	])






func _o3aae01b5(view: Rect2) -> void :
	var kept: Rect2i = _od096428e(view)


	if kept == _oeeedee9e:
		return

	_oeeedee9e = kept


	if last_cache_pass_region != -1:
		settle_residency(last_cache_pass_region, view_region_rect)




func _o0e347f5d() -> void :

	if last_cache_pass_region == -1:
		return

	var view: Rect2i = _od096428e(_o4f5cde05())


	if view == view_region_rect:
		return

	settle_residency(last_cache_pass_region, view)






func _oc51f470d(region: int, view: Rect2i) -> Array[int]:
	var resident: Array[int] = MapParser._od11d8701(region, _of6d3bdc9)

	_o357a76a6(resident, view)
	_o357a76a6(resident, _oeeedee9e)

	return resident





func _o357a76a6(regions: Array[int], rect: Rect2i) -> void :
	for y in range(rect.position.y, rect.end.y):
		for x in range(rect.position.x, rect.end.x):
			var id: int = x + y * MapParser.side_length


			if not regions.has(id):
				regions.append(id)


func _o4f5cde05() -> Rect2:

	if not is_inside_tree() or get_viewport().get_camera_2d() == null:
		return Rect2()

	return Utils._of268765f(self)





func _od096428e(view: Rect2) -> Rect2i:

	if not view.has_area() or MapParser.side_length <= 0:
		return Rect2i()

	var tiles: Rect2 = Rect2(view.position / MapParser.tile_size, view.size / MapParser.tile_size).grow(_o004d81a7)
	var size: float = float(MapParser.division_size)
	var start: Vector2i = Vector2i(maxi(floori(tiles.position.x / size), 0), maxi(floori(tiles.position.y / size), 0))
	var end: Vector2i = Vector2i(
		mini(ceili(tiles.end.x / size), MapParser.side_length), 
		mini(ceili(tiles.end.y / size), MapParser._oaba2c032))


	if end.x <= start.x or end.y <= start.y:
		return Rect2i()

	return Rect2i(start, end - start)





func _o4607ac37(resident: Array[int]) -> void :
	var released: int = 0

	for id in regions_loaded.duplicate():
		if id in resident or _o1c2b69af.has(id) or queued_regions.has(id):
			continue


		if not _o0abb2599.has(id):
			continue

		regions_loaded.erase(id)
		_o19d7b1c2.erase(id)
		_o766d3de3.append({region_id = id, tiles = _o32196eea(id), index = 0})
		cache_data.regions.static .erase(id)

		released += 1

	if released > 0:
		log_region("released %d region(s) beyond the resident block, %d queued for eviction", [
			released, _o766d3de3.size()
		])




func _o2bd36b84(region_id: int) -> bool:
	for i in _o766d3de3.size():
		if _o766d3de3[i].region_id != region_id:
			continue

		var entry: Dictionary = _o766d3de3[i]

		_o766d3de3.remove_at(i)

		if entry.index > 0:
			return false

		cache_data.regions.static [region_id] = entry.tiles
		regions_loaded.append(region_id)
		_o19d7b1c2[region_id] = true

		return true

	return false



func process_evictions() -> void :
	var start_time: int = Time.get_ticks_usec()



	if not _o766d3de3.is_empty():
		region_activity_at = Time.get_ticks_msec() / 1000.0

	while not _o766d3de3.is_empty():
		var entry: Dictionary = _o766d3de3[0]

		while entry.index < entry.tiles.size():
			var tile: Dictionary = entry.tiles[entry.index]

			clear_cell(int(tile.x), int(tile.y))

			entry.index += 1



			if entry.index % _oc64e7d2e == 0 and Time.get_ticks_usec() - start_time >= _o07219674:
				return

		_o766d3de3.pop_front()

		log_region("evicted region %d, releasing %d cells", [entry.region_id, entry.tiles.size()])



		if Time.get_ticks_usec() - start_time >= _o07219674:
			return






func _o5694b4c5() -> void :
	if not is_loading_regions or not _o6bc34744():
		return

	is_loading_regions = false

	load_regions_end.emit()




func _odf18c70d(data: PackedByteArray) -> Array:
	return _o26874d98(data, _o3ae6c90a())













static func _o26874d98(buffer: PackedByteArray, cursors: PackedStringArray) -> Array:
	var tiles: Array = []
	var size: int = buffer.size()

	if size < 2:
		return tiles

	var count: int = (buffer.decode_u8(0) << 8) | buffer.decode_u8(1)
	var offset: int = 2


	if count & 32768 != 0:
		return tiles

	for i in count:


		if offset + 5 > size:
			break

		var tile: Dictionary = {
			"x": (buffer.decode_u8(offset) << 8) | buffer.decode_u8(offset + 1), 
			"y": (buffer.decode_u8(offset + 2) << 8) | buffer.decode_u8(offset + 3), 
			"data": [], 
			"t": []
		}
		var tile_flag: int = buffer.decode_s8(offset + 4)

		offset += 5


		if tile_flag == -1:
			tiles.append(tile)
			continue


		if tile_flag & _o790f091d != 0:
			tile["nb"] = true


		if tile_flag & _o6c615529 != 0:
			tile["hb"] = true


		tile_flag &= _obb1eed7c

		if tile_flag == 1:
			tile["c"] = true
		elif tile_flag == 2:
			tile["o"] = true
		elif tile_flag > 2:
			tile["o"] = true
			tile["cur"] = cursors[tile_flag - 3]

		var ids_count: int = buffer.decode_u8(offset)

		offset += 1

		if offset + ids_count * 5 > size:
			break


		if ids_count == 1:
			tile.data = _o8e1c2fd6(buffer, offset)
			tile.t = buffer.decode_u8(offset + 4)
			offset += 5
		else:
			for id_index in ids_count:
				tile.data.append(_o8e1c2fd6(buffer, offset))
				tile.t.append(buffer.decode_u8(offset + 4))
				offset += 5

		if offset >= size:
			tiles.append(tile)
			break

		var animation_flag: int = buffer.decode_s8(offset)

		offset += 1

		if animation_flag > 0:
			if offset + animation_flag * 4 > size:
				break

			var animation_ids: Array = []

			for animation_index in animation_flag:
				animation_ids.append(_o8e1c2fd6(buffer, offset))
				offset += 4

			tile["a"] = animation_ids

		tiles.append(tile)

	return tiles


static func _o8e1c2fd6(buffer: PackedByteArray, offset: int) -> int:
	var value: int = (buffer.decode_u8(offset) << 24) | (buffer.decode_u8(offset + 1) << 16)\
	| (buffer.decode_u8(offset + 2) << 8) | buffer.decode_u8(offset + 3)

	if value & 2147483648 != 0:
		value -= 4294967296

	return value



func _o56da326f(packet: IncomingPacket) -> Dictionary:
	var tile: Dictionary = {
		"x": packet.read_short(), 
		"y": packet.read_short(), 
		"data": [], 
		"t": []
	}


	var tile_flag: int = packet.read_byte()


	if tile_flag == -1:
		return tile


	if tile_flag & _o790f091d != 0:
		tile["nb"] = true


	if tile_flag & _o6c615529 != 0:
		tile["hb"] = true


	tile_flag &= _obb1eed7c


	if tile_flag == 1:
		tile["c"] = true
	elif tile_flag == 2:
		tile["o"] = true
	elif tile_flag > 2:
		tile["o"] = true
		tile["cur"] = _o3ae6c90a()[tile_flag - 3]


	var ids_count: int = packet.read_byte()

	if ids_count == 1:
		tile.data = packet.read_int()
		tile.t = packet.read_byte()
	else:
		for i in range(ids_count):
			tile.data.append(packet.read_int())
			tile.t.append(packet.read_byte())


	var animation_flag: int = packet.read_byte()
	var animation_ids: Array = []

	if animation_flag > 0:
		for i in range(animation_flag):
			animation_ids.append(packet.read_int())

		tile["a"] = animation_ids

	return tile




func _ofb5dd228(previous: Array, incoming: Array) -> Dictionary:
	var former: Dictionary = {}

	for tile in previous:
		former[Vector2i(tile.x, tile.y)] = tile

	var changed: Array = []

	for tile in incoming:
		var coordinate: Vector2i = Vector2i(tile.x, tile.y)


		if coordinate in former:
			var same: bool = _of7034d96(former[coordinate], tile)
			former.erase(coordinate)

			if same:
				continue

		changed.append(tile)

	return {changed = changed, removed = former.keys()}


func _of7034d96(a: Dictionary, b: Dictionary) -> bool:



	if _obb70885b(a.get("data")) != _obb70885b(b.get("data")):
		return false

	if _obb70885b(a.get("t")) != _obb70885b(b.get("t")):
		return false

	for key in ["c", "o", "cur", "a", "nb", "hb"]:
		if a.get(key) != b.get(key):
			return false

	return true



func _obb70885b(value: Variant) -> Array:
	if value is Array:
		return value

	return [value] if value != null else []







func _o0c2e7416(region_id: int, static_tiles: Array) -> Array:
	if static_tiles.is_empty():
		return []

	var previous: Array = _o32196eea(region_id)





	var already_rendered: bool = regions_loaded.has(region_id)


	cache_data.regions.static [region_id] = static_tiles


	if not regions_loaded.has(region_id):
		regions_loaded.append(region_id)




	if previous.is_empty() or not already_rendered:
		log_region("region %d applied fresh: %d tiles queued (cached=%s, rendered=%s)", [
			region_id, static_tiles.size(), not previous.is_empty(), already_rendered
		])

		return _oedfe8529(static_tiles)

	var diff: Dictionary = _ofb5dd228(previous, static_tiles)

	log_region("region %d re-streamed: %d changed, %d removed of %d tiles", [
		region_id, diff.changed.size(), diff.removed.size(), static_tiles.size()
	])

	var batches: Array = []


	if not diff.removed.is_empty():
		batches.append({clear_cells = diff.removed})


	if not diff.changed.is_empty():
		batches.append_array(_oedfe8529(diff.changed, false, true))

	return batches








func _o80ab45cb(region_id: int, dynamic_tiles: Array, overrides: Array) -> Array:

	if dynamic_tiles.is_empty():
		return []

	cache_data.regions.dynamic[region_id] = overrides
	_od181c5ee = true

	return _oedfe8529(dynamic_tiles, true)






func _o73880224(held: Array, changed: Array) -> Array:
	var cells: Dictionary = {}

	for tile in held:
		cells[Vector2i(int(tile.x), int(tile.y))] = tile

	for tile in changed:
		cells[Vector2i(int(tile.x), int(tile.y))] = tile

	return cells.values()








func reset_dynamic_region(region_id: int) -> void :

	if _oedea1f9f.has(region_id):
		defer_region_update(region_id, {reset = true})
		return


	if not cache_data.regions.dynamic.has(region_id):
		return

	var base: Dictionary = _o91cdebe0(region_id, [], [])
	var batches: Array = _o44bcdb98(base)

	cache_data.regions.dynamic.erase(region_id)
	_od181c5ee = true

	for tile in base.tiles:
		stamp_tile_collision(tile)


	if batches.is_empty():
		return

	_o127c51dc(region_id, batches)





func _o9de08553(coordinate: Vector2i) -> void :
	reloaded_regions = MapParser._oede3b1a5(MapParser._o13d780bb(coordinate))

	for region_id in reloaded_regions:
		reset_dynamic_region(region_id)





func _o8319f059() -> void :
	var area: Rect2i = BuildController._ob37571df

	for x in range(area.position.x, area.end.x):
		for y in range(area.position.y, area.end.y):
			clear_cell(x, y)


	_o1c2b69af.clear()


func _oeed732a0() -> void :
	for region_id in reloaded_regions:
		reset_dynamic_region(region_id)

	reloaded_regions = []







func _o91cdebe0(region_id: int, static_tiles: Array, overrides: Array) -> Dictionary:
	var uncovered: Dictionary = {}
	var restored: Array = []


	if static_tiles.is_empty() and not regions_loaded.has(region_id):
		return {tiles = restored, cleared = []}

	for tile in cache_data.regions.dynamic.get(region_id, []):
		uncovered[Vector2i(int(tile.x), int(tile.y))] = true

	for tile in overrides:
		uncovered.erase(Vector2i(int(tile.x), int(tile.y)))


	if uncovered.is_empty():
		return {tiles = restored, cleared = []}

	var own: Array = static_tiles if not static_tiles.is_empty() else _o32196eea(region_id)

	for tile in own:

		if uncovered.erase(Vector2i(int(tile.x), int(tile.y))):
			restored.append(tile)

	return {tiles = restored, cleared = uncovered.keys()}





func _o44bcdb98(base: Dictionary) -> Array:
	var batches: Array = []


	if not base.tiles.is_empty():
		batches.append_array(_oedfe8529(base.tiles, false, true))


	if not base.cleared.is_empty():
		batches.append({clear_cells = base.cleared})

	return batches




func _o74df24d1(region_id: int, housing_tiles: Array) -> Array:
	if housing_tiles.is_empty():
		return []

	_o1c2b69af[region_id] = true

	return _oedfe8529(housing_tiles, true)








func _o823b92b8(region_id: int, static_tiles: Array, dynamic_tiles: Array, housing_tiles: Array) -> Array:
	if not _o5a708846(region_id, static_tiles, dynamic_tiles, housing_tiles):
		return housing_tiles

	return reveal.take(housing_tiles)









func _o5a708846(region_id: int, static_tiles: Array, dynamic_tiles: Array, housing_tiles: Array) -> bool:
	if reveal == null or housing_tiles.is_empty() or not _o1c2b69af.has(region_id):
		return false

	return static_tiles.is_empty() and dynamic_tiles.is_empty() and queued_regions.get(region_id, 0) == 0




func _oedfe8529(info: Array, dynamic: bool = false, refresh: bool = false) -> Array:

	if info.size() <= _oc64e7d2e:
		return [_oe59d3185(info, dynamic, refresh)]

	var batches: Array = []


	for i in range(0, info.size(), _oc64e7d2e):
		batches.append(_oe59d3185(info.slice(i, i + _oc64e7d2e), dynamic, refresh))

	return batches



func _oe59d3185(tiles: Array, dynamic: bool = false, refresh: bool = false) -> Dictionary:
	var info: Dictionary = {
		data = tiles
	}


	if dynamic:
		info.dynamic = true


	if refresh:
		info.refresh = true

	return info











func _o127c51dc(region_id: int, batches: Array) -> void :


	is_loading_regions = true

	var priority: int = maxi(_o406bbe6f(region_id), _o5c04295b(region_id))
	var index: int = _o3904a24a(priority)

	for offset in batches.size():
		var batch: Dictionary = batches[offset]

		batch.priority = priority
		batch.region = region_id
		batch.order = _o4309ef74

		_o4309ef74 += 1

		tiles_queue.insert(index + offset, batch)

	queued_regions[region_id] = queued_regions.get(region_id, 0) + batches.size()




func _o5c04295b(region_id: int) -> int:

	if queued_regions.get(region_id, 0) < 1:
		return -1


	for index in range(tiles_queue.size() - 1, -1, -1):
		if tiles_queue[index].get("region", -1) == region_id:
			return tiles_queue[index].priority

	return -1







func _o21be6f53() -> void :
	if tiles_queue.is_empty():
		return

	for batch in tiles_queue:
		batch.priority = _o406bbe6f(batch.region)

	tiles_queue.sort_custom(_oc2519b40)





func _oc2519b40(a: Dictionary, b: Dictionary) -> bool:
	if a.priority != b.priority:
		return a.priority < b.priority

	return a.order < b.order








func is_area_ready(tile: Vector2i) -> bool:
	var region_id: int = MapParser._o13d780bb(tile)

	return regions_loaded.has(region_id) and queued_regions.get(region_id, 0) < 1







func _o2d27632e(view: Rect2) -> bool:
	var tile: float = float(MapParser.tile_size)
	var tiles: Rect2 = Rect2(view.position / tile, view.size / tile)
	var centre: int = MapParser._o13d780bb(Vector2i(tiles.get_center().floor()))

	for region in MapParser._oede3b1a5(centre):
		var area: Rect2i = MapParser._o3bae5b39(region)


		if not tiles.intersects(Rect2(area)):
			continue


		if not is_area_ready(area.position):
			return false

	return true



func _o3904a24a(priority: int) -> int:
	var low: int = 0
	var high: int = tiles_queue.size()

	while low < high:
		@warning_ignore("integer_division")
		var mid: int = (low + high) / 2

		if tiles_queue[mid].priority <= priority:
			low = mid + 1
		else:
			high = mid

	return low


func _oe58683a6(batch: Dictionary) -> void :
	if not "region" in batch:
		return

	var remaining: int = queued_regions.get(batch.region, 0) - 1

	if remaining > 0:
		queued_regions[batch.region] = remaining
	else:
		queued_regions.erase(batch.region)




func _o406bbe6f(region_id: int) -> int:
	var rect: Rect2i = MapParser._o3bae5b39(region_id)
	var focus: Vector2i = _o57748446()

	var dx: int = maxi(maxi(rect.position.x - focus.x, 0), focus.x - (rect.position.x + rect.size.x - 1))
	var dy: int = maxi(maxi(rect.position.y - focus.y, 0), focus.y - (rect.position.y + rect.size.y - 1))

	return dx * dx + dy * dy
















static func _od488f3da(tiles: Array, focus: Vector2i) -> Array:
	if tiles.is_empty():
		return []

	var buckets: Dictionary = {}

	for tile in tiles:
		var tile_x: int = int(tile.x)
		var tile_y: int = int(tile.y)
		var ring: int = maxi(absi(tile_x - focus.x), absi(tile_y - focus.y)) >> _ode5531b3


		var key: int = (ring << 40) | ((tile_y >> _o826f2819) << 20) | (tile_x >> _o826f2819)

		if key in buckets:
			buckets[key].append(tile)
		else:
			buckets[key] = [tile]

	var keys: Array = buckets.keys()

	keys.sort()

	var ordered: Array = []

	for key in keys:
		ordered.append_array(buckets[key])

	return ordered






func _o00eb1bfd(info: Dictionary) -> void :

	if "clear_cells" in info:
		for coordinate in info.clear_cells:
			clear_cell(coordinate.x, coordinate.y)

		return

	for tile in info.data:


		if "dynamic" in info or "refresh" in info:
			clear_tile(tile.x, tile.y, true)

		_of0e8e7b6(tile)




func _of0e8e7b6(tile) -> void :
	if not "data" in tile:
		return



	var non_blocked: bool = "nb" in tile


	_o10a50188(tile)


	if typeof(tile.data) == TYPE_ARRAY:

		var length = len(tile.data)


		for index in length:

			if index > get_child_count() - 1:
				add_layer()


			set_tile(tile.x, tile.y, tile.data[index], index, tile.t[index] if "t" in tile else 0, non_blocked)
	else:

		set_tile(tile.x, tile.y, tile.data, 0, tile.t if "t" in tile else 0, non_blocked)








	stamp_tile_collision(tile)













func stamp_tile_collision(tile) -> void :
	if not "data" in tile:
		return


	var colliding: bool = "c" in tile or "o" in tile


	var non_blocked: bool = "nb" in tile



	var classes: int = 0


	var has_water: bool = false



	var water_blocked: bool = false

	if typeof(tile.data) == TYPE_ARRAY:
		for tile_data in tile.data:
			var tile_classes: int = MapParser._of4f16bcc(tile_data)

			classes |= tile_classes





			if MapParser._o6ea5b087(tile_data):
				has_water = true
			elif tile_classes & MapParser._o170e8c64 != 0:
				water_blocked = true
	else:
		classes = MapParser._of4f16bcc(tile.data)
		has_water = MapParser._o6ea5b087(tile.data)


	var has_collider: bool = classes & MapParser._oa8d5e10d != 0



	var centre_blocked: bool = classes & MapParser._o41c88423 != 0



	var has_partial: bool = classes & MapParser._obb592438 != 0


	var has_physics: bool = classes & MapParser._o170e8c64 != 0




	var path_solid: bool = (colliding or centre_blocked) and not non_blocked

	_o57fd7a55(tile.x, tile.y, path_solid)


	_o2eb318c5(tile.x, tile.y, _o9451b9d8 if has_partial and not path_solid else 1.0)


	var index: int = coord_to_index(tile.x, tile.y)



	if path_solid and centre_blocked and not has_collider:
		polygon_solid_cells[index] = true
	else:
		polygon_solid_cells.erase(index)




	if (centre_blocked or has_partial) and not has_collider and not non_blocked:
		refinable_cells[index] = true
	else:
		refinable_cells.erase(index)




	if "hb" in tile or (has_water and water_blocked):
		blocked_water_cells[index] = true
	else:
		blocked_water_cells.erase(index)








	_o4d417154(tile.x, tile.y, colliding and not has_physics and not non_blocked)





func set_tile(x: int, y: int, tile_id: int, index: int = 0, tile_transform: int = 0, non_blocked: bool = false) -> void :

	var alternate_tile_flip_flag: int = 0



	if tile_transform != 0:

		if tile_transform >> 2 & 1 != 0:
			alternate_tile_flip_flag |= TileSetAtlasSource.TRANSFORM_FLIP_H


		if tile_transform >> 1 & 1 != 0:
			alternate_tile_flip_flag |= TileSetAtlasSource.TRANSFORM_FLIP_V


		if tile_transform & 1 != 0:
			alternate_tile_flip_flag |= TileSetAtlasSource.TRANSFORM_TRANSPOSE



	var tile_class: int = MapParser._of4f16bcc(tile_id)


	if tile_class & MapParser._o1e3a7e01 != 0:
		if not x in sounds:
			sounds[x] = {}

		sounds[x][y] = MapParser.get_sound(tile_id)

	var source_id: int = MapParser._o7e56d481(tile_id)
	var coordinates: Vector2i = MapParser._o8ed0e4c2(tile_id)



	if non_blocked and tile_class & MapParser._o170e8c64 != 0:
		alternate_tile_flip_flag |= MapParser._o3138de52


	get_child(index).set_cell(Vector2i(x, y), source_id, coordinates, alternate_tile_flip_flag)


	if emission != null and tile_class & MapParser._oa866cf40 != 0:
		emission._of70d760a(Vector2i(x, y), tile_id, source_id, coordinates)



	if tile_class & MapParser._o0b2856e7 != 0:
		overhead_cells[Vector2i(x, y)] = true


	if MapParser._o6ea5b087(tile_id):
		water_cells[Vector2i(x, y)] = true



func _o10a50188(tile) -> void :
	var index = coord_to_index(tile.x, tile.y)


	if not "o" in tile:
		objects.erase(index)
		return


	objects[index] = {}


	if "cur" in tile:
		objects[index].cursor = tile.cur
	else:
		objects[index].cursor = "talk"







func _o57fd7a55(x: int, y: int, collision: bool, is_resource = false) -> void :
	var index = coord_to_index(x, y)


	if is_resource:

		if not index in original_collisions:
			original_collisions[index] = (cell_flags[index] & _ob44c8684) != 0


		if collision:
			resources[index] = true
		else:
			resources.erase(index)
			collision = original_collisions[index]



			original_collisions.erase(index)


	if not is_resource and resources.has(index):

		original_collisions[index] = collision
		return

	if collision:
		cell_flags[index] = cell_flags[index] | _ob44c8684
	else:
		cell_flags[index] = cell_flags[index] & ~ _ob44c8684

	if _oe0ccc9d8.has_point(Vector2i(x, y)):
		pathing_grid.set_point_solid(Vector2i(x, y), collision)




	if is_resource and collision:
		abandon_path_through(Vector2i(x, y))










func abandon_path_through(cell: Vector2i) -> void :





	if path_player == null:
		var scene: GameBase = get_tree().current_scene as GameBase

		if scene == null:
			return

		path_player = scene.player

		if path_player == null:
			return

	var controller = path_player.movement_controller

	if controller == null or not controller.has_path():
		return

	if not controller.current_path.has(cell):
		return

	controller.stop()


func _o2eb318c5(x: int, y: int, weight: float) -> void :
	if x < 0 or y < 0 or x >= width or y >= height:
		return

	var index: int = coord_to_index(x, y)

	if is_equal_approx(weight, 1.0):
		cell_flags[index] = cell_flags[index] & ~ _oabffb23e
	else:
		cell_flags[index] = cell_flags[index] | _oabffb23e

	if _oe0ccc9d8.has_point(Vector2i(x, y)):
		pathing_grid.set_point_weight_scale(Vector2i(x, y), weight)





func clear_cell(x: int, y: int) -> void :
	clear_tile(x, y, true)



	var index: int = coord_to_index(x, y)

	cell_flags[index] = cell_flags[index] | _ob44c8684



	resources.erase(index)
	original_collisions.erase(index)

	if _oe0ccc9d8.has_point(Vector2i(x, y)):
		pathing_grid.set_point_solid(Vector2i(x, y), true)

	_o2eb318c5(x, y, 1.0)
	_o4d417154(x, y, false)
	clear_sound(x, y)
	objects.erase(coord_to_index(x, y))
	polygon_solid_cells.erase(coord_to_index(x, y))
	refinable_cells.erase(coord_to_index(x, y))
	blocked_water_cells.erase(coord_to_index(x, y))



func clear_sound(x: int, y: int) -> void :
	if not x in sounds:
		return

	sounds[x].erase(y)

	if sounds[x].is_empty():
		sounds.erase(x)


func clear_tile(x: int, y: int, all_layers: bool = false) -> void :
	var coord: Vector2i = Vector2i(x, y)


	var max_layer: int = get_child_count() if all_layers else mini(_ob743827b + 1, get_child_count())

	for i in range(max_layer):
		get_child(i).erase_cell(coord)

	overhead_cells.erase(coord)
	water_cells.erase(coord)

	if emission != null:
		emission.clear_tile(coord)







func _o262c31dd(cell: Vector2i) -> bool:
	return is_covered(cell) or is_covered(cell + Vector2i.UP) or is_covered(cell + Vector2i.UP * 2)




func is_covered(cell: Vector2i) -> bool:
	return overhead_cells.has(cell) or occluder_cells.has(cell)




func _ofb618d93(cells: Array[Vector2i]) -> void :
	for cell in cells:
		occluder_cells[cell] = occluder_cells.get(cell, 0) + 1




func _ofe4c393e(cells: Array[Vector2i]) -> void :
	for cell in cells:
		var remaining: int = occluder_cells.get(cell, 0) - 1

		if remaining > 0:
			occluder_cells[cell] = remaining
		else:
			occluder_cells.erase(cell)












func _o787554f5(from: Vector2i, to: Vector2i, allow_partial: bool = false) -> Array[Vector2i]:



	from = _ob82c8160(from)
	to = _ob82c8160(to)

	if _oe0ccc9d8.size.x <= 0:
		return []

	var from_solid: bool = pathing_grid.is_point_solid(from)
	var to_solid: bool = pathing_grid.is_point_solid(to)

	if from_solid:
		pathing_grid.set_point_solid(from, false)

	if to_solid:
		pathing_grid.set_point_solid(to, false)

	var path: Array[Vector2i] = pathing_grid.get_id_path(from, to, allow_partial)



	if path.is_empty():
		path = _obbcd0196(from, to, allow_partial)

	if from_solid:
		pathing_grid.set_point_solid(from, true)

	if to_solid:
		pathing_grid.set_point_solid(to, true)

	if to_solid and path.size() > 0 and path[path.size() - 1] == to:
		path.remove_at(path.size() - 1)

	return path






func _obbcd0196(from: Vector2i, to: Vector2i, allow_partial: bool = false) -> Array[Vector2i]:
	pathing_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_AT_LEAST_ONE_WALKABLE

	var path: Array[Vector2i] = pathing_grid.get_id_path(from, to, allow_partial)

	pathing_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES

	for i in range(path.size() - 1):
		if absi(path[i + 1].x - path[i].x) != 1 or absi(path[i + 1].y - path[i].y) != 1:
			continue

		var flank_a: Vector2i = Vector2i(path[i + 1].x, path[i].y)
		var flank_b: Vector2i = Vector2i(path[i].x, path[i + 1].y)


		if is_colliding(flank_a) and is_colliding(flank_b)\
		and not _ob71c98d7(flank_a) and not _ob71c98d7(flank_b):
			return []

	return path






func _o916bb307(from_px: Vector2, to_px: Vector2) -> Array[Vector2]:
	var from_tile: Vector2i = MapParser._o459270e2(Vector2i(from_px))
	var to_tile: Vector2i = MapParser._o459270e2(Vector2i(to_px))


	var min_tile: Vector2i = Vector2i(mini(from_tile.x, to_tile.x), mini(from_tile.y, to_tile.y)) - Vector2i(_oa8f59bf0, _oa8f59bf0)
	var max_tile: Vector2i = Vector2i(maxi(from_tile.x, to_tile.x), maxi(from_tile.y, to_tile.y)) + Vector2i(_oa8f59bf0, _oa8f59bf0)

	max_tile.x = mini(max_tile.x, min_tile.x + _ofb686124 - 1)
	max_tile.y = mini(max_tile.y, min_tile.y + _ofb686124 - 1)

	min_tile.x = maxi(min_tile.x, 0)
	min_tile.y = maxi(min_tile.y, 0)
	max_tile.x = mini(max_tile.x, width - 1)
	max_tile.y = mini(max_tile.y, height - 1)

	if max_tile.x < min_tile.x or max_tile.y < min_tile.y:
		return []

	var subdiv: int = MapParser.tile_size / _o1ab27437
	var tiles_w: int = max_tile.x - min_tile.x + 1
	var tiles_h: int = max_tile.y - min_tile.y + 1
	var sub_w: int = tiles_w * subdiv
	var sub_h: int = tiles_h * subdiv
	var base_tl: Vector2 = Vector2(min_tile * MapParser.tile_size)

	_o5b0bf586()

	subtile_grid.region = Rect2i(0, 0, sub_w, sub_h)
	subtile_grid.cell_size = Vector2i(_o1ab27437, _o1ab27437)
	subtile_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_AT_LEAST_ONE_WALKABLE
	subtile_grid.default_estimate_heuristic = AStarGrid2D.HEURISTIC_OCTILE
	subtile_grid.default_compute_heuristic = AStarGrid2D.HEURISTIC_OCTILE
	subtile_grid.update()
	subtile_grid.fill_solid_region(Rect2i(0, 0, sub_w, sub_h), false)


	var tile_class: PackedInt32Array = []
	tile_class.resize(tiles_w * tiles_h)

	for ty in tiles_h:
		for tx in tiles_w:
			var cell: Vector2i = Vector2i(min_tile.x + tx, min_tile.y + ty)

			if refinable_cells.has(coord_to_index(cell.x, cell.y)):
				tile_class[ty * tiles_w + tx] = 2
			elif is_colliding(cell):
				tile_class[ty * tiles_w + tx] = 1
			else:
				tile_class[ty * tiles_w + tx] = 0

	var space: PhysicsDirectSpaceState2D = get_world_2d().direct_space_state
	var probes: int = 0

	for ty in tiles_h:
		for tx in tiles_w:
			var klass: int = tile_class[ty * tiles_w + tx]



			if klass == 1:
				fill_subtile_block(tx, ty, subdiv)
				continue

			if klass == 0 and not _o96627c6a(tile_class, tx, ty, tiles_w, tiles_h):
				continue

			for ly in subdiv:
				for lx in subdiv:
					var sx: int = tx * subdiv + lx
					var sy: int = ty * subdiv + ly

					_o31d124db.transform = Transform2D(0.0, base_tl + Vector2((sx + 0.5) * _o1ab27437, (sy + 0.5) * _o1ab27437))

					if not space.intersect_shape(_o31d124db, 1).is_empty():
						subtile_grid.set_point_solid(Vector2i(sx, sy), true)

			probes += subdiv * subdiv

			if probes > _ob8de76f5:
				return []

	var from_sub: Vector2i = _o7f72c75f(from_px, base_tl, sub_w, sub_h)
	var to_sub: Vector2i = _o7f72c75f(to_px, base_tl, sub_w, sub_h)

	if from_sub.x < 0 or to_sub.x < 0:
		return []


	var from_solid: bool = subtile_grid.is_point_solid(from_sub)
	subtile_grid.set_point_solid(from_sub, false)


	if subtile_grid.is_point_solid(to_sub):
		to_sub = _o80cf9554(to_sub, sub_w, sub_h, subdiv)

	var sub_path: Array[Vector2i] = []

	if to_sub.x >= 0:
		sub_path = subtile_grid.get_id_path(from_sub, to_sub)

	if from_solid:
		subtile_grid.set_point_solid(from_sub, true)

	if sub_path.size() < 2:
		return []


	var waypoints: Array[Vector2] = []

	for point in sub_path:
		var world: Vector2 = base_tl + Vector2((point.x + 0.5) * _o1ab27437, (point.y + 0.5) * _o1ab27437)

		if waypoints.size() >= 2 and absf((waypoints[-1] - waypoints[-2]).cross(world - waypoints[-1])) < 0.01:
			waypoints[-1] = world
		else:
			waypoints.append(world)

	return waypoints



func _o5b0bf586() -> void :
	if _o31d124db != null:
		return

	var circle: CircleShape2D = CircleShape2D.new()
	circle.radius = _o70ec7954

	_o31d124db = PhysicsShapeQueryParameters2D.new()
	_o31d124db.shape = circle
	_o31d124db.collision_mask = 1
	_o31d124db.collide_with_bodies = true
	_o31d124db.collide_with_areas = false


func fill_subtile_block(tile_x: int, tile_y: int, subdiv: int) -> void :
	for ly in subdiv:
		for lx in subdiv:
			subtile_grid.set_point_solid(Vector2i(tile_x * subdiv + lx, tile_y * subdiv + ly), true)



func _o96627c6a(tile_class: PackedInt32Array, tx: int, ty: int, tiles_w: int, tiles_h: int) -> bool:
	for ny in range(maxi(ty - 1, 0), mini(ty + 2, tiles_h)):
		for nx in range(maxi(tx - 1, 0), mini(tx + 2, tiles_w)):
			if tile_class[ny * tiles_w + nx] != 0:
				return true

	return false


func _o7f72c75f(px: Vector2, base_tl: Vector2, sub_w: int, sub_h: int) -> Vector2i:
	var sx: int = floori((px.x - base_tl.x) / _o1ab27437)
	var sy: int = floori((px.y - base_tl.y) / _o1ab27437)

	if sx < 0 or sy < 0 or sx >= sub_w or sy >= sub_h:
		return Vector2i(-1, -1)

	return Vector2i(sx, sy)



func _o80cf9554(origin: Vector2i, sub_w: int, sub_h: int, subdiv: int) -> Vector2i:
	for ring in range(1, subdiv * 2 + 1):
		for offset_y in range( - ring, ring + 1):
			for offset_x in range( - ring, ring + 1):
				if maxi(absi(offset_x), absi(offset_y)) != ring:
					continue

				var candidate: Vector2i = origin + Vector2i(offset_x, offset_y)

				if candidate.x < 0 or candidate.y < 0 or candidate.x >= sub_w or candidate.y >= sub_h:
					continue

				if not subtile_grid.is_point_solid(candidate):
					return candidate

	return Vector2i(-1, -1)






func _oad447f54(region: int) -> void :
	var radius: int = _of6d3bdc9 + _o4fe4791b
	var centre: Rect2i = MapParser._o3bae5b39(region)
	var span: int = (radius * 2 + 1) * MapParser.division_size

	var wanted: Rect2i = Rect2i(
		centre.position - Vector2i.ONE * (radius * MapParser.division_size), 
		Vector2i(span, span)).intersection(Rect2i(0, 0, width, height))

	if wanted == _oe0ccc9d8 or wanted.size.x <= 0 or wanted.size.y <= 0:
		return




	var block: int = _of6d3bdc9 * MapParser.division_size
	var residency: Rect2i = Rect2i(
		centre.position - Vector2i.ONE * block, 
		Vector2i.ONE * ((_of6d3bdc9 * 2 + 1) * MapParser.division_size)
	).intersection(Rect2i(0, 0, width, height))

	if _oe0ccc9d8.encloses(residency):
		return

	log_region("pathing window -> %s (%d cells, was %s)", 
		[wanted, wanted.size.x * wanted.size.y, _oe0ccc9d8])

	_oe0ccc9d8 = wanted

	pathing_grid.region = wanted
	pathing_grid.update()



	pathing_grid.fill_solid_region(wanted, true)

	var end: Vector2i = wanted.end

	for y in range(wanted.position.y, end.y):
		var row: int = y * width

		for x in range(wanted.position.x, end.x):
			var flags: int = cell_flags[row + x]

			if (flags & _ob44c8684) == 0:
				pathing_grid.set_point_solid(Vector2i(x, y), false)

			if (flags & _oabffb23e) != 0:
				pathing_grid.set_point_weight_scale(Vector2i(x, y), _o9451b9d8)



func _ob82c8160(coordinate: Vector2i) -> Vector2i:
	if _oe0ccc9d8.size.x <= 0:
		return coordinate

	return Vector2i(
		clampi(coordinate.x, _oe0ccc9d8.position.x, _oe0ccc9d8.end.x - 1), 
		clampi(coordinate.y, _oe0ccc9d8.position.y, _oe0ccc9d8.end.y - 1))



func _oe9764e1a(from_grid: Vector2i, radius: int) -> Vector2i:
	if not is_colliding(from_grid):
		return from_grid

	for ring in range(1, radius + 1):
		var nearest: Vector2i = from_grid
		var nearest_distance: float = INF

		for offset_y in range( - ring, ring + 1):
			for offset_x in range( - ring, ring + 1):

				if maxi(absi(offset_x), absi(offset_y)) != ring:
					continue

				var candidate: Vector2i = from_grid + Vector2i(offset_x, offset_y)

				if _o79947f6d(candidate) or is_colliding(candidate):
					continue


				var candidate_distance: float = Vector2(from_grid).distance_to(Vector2(candidate))

				if candidate_distance < nearest_distance:
					nearest_distance = candidate_distance
					nearest = candidate

		if nearest != from_grid:
			return nearest

	return from_grid




func _o59cb70a0() -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null or game.player == null or game.player.dead or game.player.queue_teleport:
		return

	var player = game.player
	var controller = player.movement_controller

	if controller == null or not controller.main_player or controller.dashing or StateHub.vehicle._oc2444c2a():
		return
















	for region in MapParser._oede3b1a5(MapParser._o13d780bb(player.grid_position)):
		if not _o19d7b1c2.has(region):
			return

	if not is_colliding(player.grid_position):
		stuck_since = 0.0
		return




	if not _occb911b0(player.global_position):
		stuck_since = 0.0
		return





	if not controller.is_moving() and not controller.has_path():
		stuck_since = 0.0
		return

	var stuck_now: float = Time.get_ticks_msec() / 1000.0


	if stuck_since == 0.0:
		stuck_since = stuck_now
		_o8e7330a4 = player.position


	if player.position.distance_to(_o8e7330a4) > _o3690c4cd:
		stuck_since = 0.0
		return


	if stuck_now - stuck_since < _o94483a4f or stuck_now - region_activity_at < _o94483a4f:
		return




	if _ob71c98d7(player.grid_position):
		return

	var open_tile: Vector2i = _oe9764e1a(player.grid_position, _oa7e7d874)

	if open_tile == player.grid_position:
		return

	var now: float = Time.get_ticks_msec() / 1000.0



	if now - _of40643cc < _o9446d3bf:
		return

	_of40643cc = now

	Log.warning("relocating the player out of streamed-in collision at %s -> %s" % [player.grid_position, open_tile], "Map")


	controller.stop_gracefully()
	player.set_grid_position(open_tile)
	controller.send_position_immediately()





func _oc978a178() -> void :


	if Modules.GameSettings.reset_cache:

		if not read_only:
			Modules.GameSettings.reset_cache = false
			Storage.save(Modules.GameSettings, true)



			Storage.save({format = _o3610b1be, version = 0, blobs = {}, dynamic = {}}, false, "map.kd")



		_o4d0eeb1d = true
		cache_loaded.emit()
		return


	cache_load_thread = Thread.new()
	cache_load_thread.start(_of680e700)





func _of680e700() -> Dictionary:
	var loaded: Dictionary = Storage.load(false, "map.kd")



	if not loaded or loaded.get("format", 0) != _o3610b1be:
		return {}

	var result: Dictionary = {
		format = _o3610b1be, 
		version = int(loaded.get("version", 0)), 
		blobs = _o3834af92(loaded.get("blobs", {})), 
		dynamic = _o55bbce17(loaded.get("dynamic", {}))
	}



	for region_tiles in result.dynamic.values():
		normalize_tile_numbers(region_tiles)

	return result



func on_cache_load_complete() -> void :
	if cache_load_thread:
		cache_load_result = cache_load_thread.wait_to_finish()
		cache_load_thread = null



	if _o36c6119e:
		log_region("disk cache abandoned -- advertising nothing, the server streams everything")
		cache_load_result = {}
		_o4d0eeb1d = true
		return



	if not cache_load_result:
		log_region("no usable disk cache found -- advertising nothing, the server streams everything")
		cache_load_result = {}
		_o4d0eeb1d = true
		cache_loaded.emit()
		return


	cache_data.version = cache_load_result.version
	_o0abb2599 = cache_load_result.blobs
	cache_data.regions.dynamic = cache_load_result.dynamic
	cache_load_result = {}




	if read_only and Modules.GameSettings.region_cache_user != Modules.USERNAME:
		cache_data.regions.dynamic = {}



	_ofefdfcfe = _o0abb2599.keys()

	log_region("disk cache ready: advertising %d regions to the server", [_ofefdfcfe.size()])




	if last_cache_pass_region != -1:
		log_region("disk cache landed after the pass for region %d -- replaying it", [last_cache_pass_region])
		_oc9fb0d76(last_cache_pass_region)

	_o4d0eeb1d = true
	cache_loaded.emit()






func _o07a4511a(username: String) -> void :

	if read_only or Modules.GameSettings.region_cache_user == username:
		return

	for region_id in cache_data.regions.dynamic.keys():
		reset_dynamic_region(region_id)

	Modules.GameSettings.region_cache_user = username
	Storage.save(Modules.GameSettings, true)


func _o040e114b() -> void :

	if read_only:
		return


	if not _od181c5ee:
		return


	if cache_save_thread and cache_save_thread.is_alive():
		return


	if cache_save_thread:
		cache_save_thread.wait_to_finish()
		cache_save_thread = null


	_od181c5ee = false








	var data_to_save: Dictionary = {
		format = _o3610b1be, 
		version = cache_data.get("version", 0), 
		blobs = _o0abb2599.duplicate(), 
		dynamic = cache_data.regions.dynamic.duplicate()
	}





	if Modules.GameSettings.region_cache_user != Modules.USERNAME:
		Modules.GameSettings.region_cache_user = Modules.USERNAME
		Storage.save(Modules.GameSettings, true)


	cache_save_thread = Thread.new()
	cache_save_thread.start(_of08e53ab.bind(data_to_save))

	if Modules._o84ccface:
		Log.debug("Started async map cache save", "Map")


func _of08e53ab(data: Dictionary) -> void :




	Storage.save(data, false, "map.kd")






func _o3834af92(encoded: Dictionary) -> Dictionary:
	var blobs: Dictionary = {}

	for key in encoded:

		if not _oad748301.is_empty() and int(key) not in _oad748301:
			continue

		var blob = encoded[key]


		if typeof(blob) != TYPE_DICTIONARY or not "d" in blob:
			continue

		var data: PackedByteArray = blob.d if blob.d is PackedByteArray else Marshalls.base64_to_raw(blob.d)

		if data.is_empty():
			continue

		blobs[int(key)] = {c = bool(blob.c), s = int(blob.s), d = data}

	return blobs


func _o55bbce17(regions_dict: Dictionary) -> Dictionary:
	var normalized: Dictionary = {}

	for key in regions_dict:

		if regions_dict[key] is Array:
			normalized[int(key)] = regions_dict[key]

	return normalized





func normalize_tile_numbers(tiles: Array) -> void :
	for tile in tiles:
		if not "data" in tile:
			continue

		tile.x = int(tile.x)
		tile.y = int(tile.y)

		if tile.data is Array:
			for i in tile.data.size():
				tile.data[i] = int(tile.data[i])
		else:
			tile.data = int(tile.data)

		if tile.get("t") is Array:
			for i in tile.t.size():
				tile.t[i] = int(tile.t[i])
		elif "t" in tile:
			tile.t = int(tile.t)

		if "a" in tile:
			for i in tile.a.size():
				tile.a[i] = int(tile.a[i])


func _oea4be4cd() -> void :
	cache_data = {
		regions = {
			"static" = {}, 
			dynamic = {}
		}, 
		objects = {}, 
		version = 0
	}

	_o0abb2599.clear()
	_o1c2b69af.clear()



	_oedea1f9f.clear()


	deferred_region_updates.clear()


	_ofefdfcfe = []





func _o9178e737() -> void :



	tiles_queue.clear()
	queued_regions.clear()
	_oedea1f9f.clear()
	deferred_region_updates.clear()


	_o766d3de3.clear()



	var version = cache_data.version

	_oea4be4cd()
	cache_data.version = version

	regions_loaded.clear()
	_o19d7b1c2.clear()


	for child in get_children():
		if child is TileMapLayer:
			child.clear()

	if collision_layer:
		collision_layer.clear()


	cell_flags.fill(_ob44c8684)

	if _oe0ccc9d8.size.x > 0:
		pathing_grid.fill_solid_region(_oe0ccc9d8, true)


	polygon_solid_cells.clear()
	refinable_cells.clear()
	blocked_water_cells.clear()
	original_collisions.clear()
	resources.clear()
	objects.clear()
	sounds.clear()
	overhead_cells.clear()
	water_cells.clear()


	_od181c5ee = true
	_o040e114b()










func log_region(message: String, arguments: Array = _oacfcc203) -> void :
	if not _o950ce08f:
		return

	Log.debug(message if arguments.is_empty() else message % arguments, "Map")


func _o22e55b27() -> void :
	Log.info("state: resident=%d retained=%d advertised=%d parsed_static=%d dynamic=%d housing_pinned=%d" % [
		regions_loaded.size(), _o0abb2599.size(), _ofefdfcfe.size(), cache_data.regions.static .size(), 
		cache_data.regions.dynamic.size(), _o1c2b69af.size()
	], "Map")
	Log.info("queues: tiles=%d parsing=%d pending=%d evicting=%d" % [
		tiles_queue.size(), _o9d064804.size(), _oedea1f9f.size(), _o766d3de3.size()
	], "Map")
	Log.info("resident ids: %s" % [regions_loaded], "Map")
	Log.info("advertised ids: %s" % [_ofefdfcfe], "Map")



func dump_region_tiles(region_id: int, static_tiles: Array, dynamic_tiles: Array, housing_tiles: Array) -> void :

	if static_tiles.is_empty() and dynamic_tiles.is_empty() and housing_tiles.is_empty():
		return

	DirAccess.make_dir_recursive_absolute("user://region_dumps")

	var path: String = "user://region_dumps/region_%d.json" % region_id
	var file: FileAccess = FileAccess.open(path, FileAccess.WRITE)

	if file == null:
		Log.error("region dump failed for %d: %s" % [region_id, error_string(FileAccess.get_open_error())], "Map")

		return

	file.store_string(JSON.stringify({"region": region_id, "static": static_tiles, "dynamic": dynamic_tiles, "housing": housing_tiles}))
	file.close()

	Log.info("region %d dumped to %s" % [region_id, ProjectSettings.globalize_path(path)], "Map")




func _oebb7fd3b(coordinate: Vector2i) -> String:
	var tiles: Array = _o32196eea(MapParser._o13d780bb(coordinate))

	for tile in tiles:
		if tile.x != coordinate.x or tile.y != coordinate.y:
			continue

		var flags: PackedStringArray = []

		for key in ["c", "o", "cur", "nb"]:
			if key in tile:
				flags.append(key)

		var ids: Array = tile.data if typeof(tile.data) == TYPE_ARRAY else [tile.data]
		var parts: PackedStringArray = []

		for id in ids:
			var marks: String = ""

			if MapParser._o10d3721f(id):
				marks += "C"
			if MapParser._o07a706ef(id):
				marks += "P"
			if MapParser._o05bcfe56(id):
				marks += "R"

			parts.append(str(id) + ("[" + marks + "]" if marks != "" else ""))

		var index: int = coord_to_index(coordinate.x, coordinate.y)

		return "flags=[%s] ids=[%s] rendered=%s in_resources=%s original=%s" % [
			",".join(flags), ", ".join(parts), has_tile(coordinate), 
			resources.has(index), original_collisions.get(index, "-")
		]

	return "no cached tile entry"







func _o243b6984(coordinate: Vector2i) -> Rect2i:
	var bounds: Rect2i = Rect2i(coordinate, Vector2i.ONE)

	for cell in _oac38a07e(coordinate):
		bounds = bounds.expand(cell)

	return bounds


func _oac38a07e(coordinate: Vector2i) -> Array[Vector2i]:
	var cells: Array[Vector2i] = [coordinate]
	var visited: Dictionary = {coordinate: true}
	var next: int = 0

	while next < cells.size():
		var cell: Vector2i = cells[next]

		next += 1

		for offset in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
			var neighbour: Vector2i = cell + offset


			if neighbour in visited or not coord_to_index(neighbour.x, neighbour.y) in objects:
				continue

			visited[neighbour] = true
			cells.append(neighbour)

	return cells








func _o5a184bed(coordinate: Vector2i, from: Vector2i) -> Vector2i:
	var cells: Array[Vector2i] = _oac38a07e(coordinate)
	var best: Vector2i = _o2bfe8d69(cells, from, is_colliding)
	var best_length: int = 0


	for cell in _o5f830cb1(cells, from, is_colliding):
		var length: int = _o787554f5(from, cell).size()

		if length > 0 and (best_length == 0 or length < best_length):
			best = cell
			best_length = length

	return best






static func _o5f830cb1(cells: Array[Vector2i], from: Vector2i, is_solid: Callable) -> Array[Vector2i]:
	var edges: Array[Vector2i] = []

	for cell in cells:
		if is_solid.call(cell) and _odbbc5243(cell, is_solid):
			edges.append(cell)

	edges.sort_custom( func(a: Vector2i, b: Vector2i) -> bool: return _o97ec090a(a, b, from))

	return edges.slice(0, _o1ab6ac9d)








static func _o2bfe8d69(cells: Array[Vector2i], from: Vector2i, is_solid: Callable) -> Vector2i:
	var best_edge: Vector2i = Vector2i.MAX
	var best_solid: Vector2i = Vector2i.MAX
	var best_any: Vector2i = Vector2i.MAX

	for cell in cells:
		if best_any == Vector2i.MAX or _o97ec090a(cell, best_any, from):
			best_any = cell

		if not is_solid.call(cell):
			continue

		if best_solid == Vector2i.MAX or _o97ec090a(cell, best_solid, from):
			best_solid = cell

		if _odbbc5243(cell, is_solid) and (best_edge == Vector2i.MAX or _o97ec090a(cell, best_edge, from)):
			best_edge = cell

	if best_edge != Vector2i.MAX:
		return best_edge

	return best_solid if best_solid != Vector2i.MAX else best_any


static func _o97ec090a(cell: Vector2i, other: Vector2i, from: Vector2i) -> bool:
	return (cell - from).length_squared() < (other - from).length_squared()


static func _odbbc5243(cell: Vector2i, is_solid: Callable) -> bool:
	for offset in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
		if not is_solid.call(cell + offset):
			return true

	return false




func get_object(coordinate: Vector2i) -> Variant:
	var index = coord_to_index(coordinate.x, coordinate.y)


	if not index in objects:
		return null

	return objects.get(index)



func get_sound_effect(coordinate: Vector2i) -> String:
	if coordinate.x in sounds and coordinate.y in sounds[coordinate.x]:
		return sounds[coordinate.x][coordinate.y]

	return "dirt"



func _o3ae6c90a() -> PackedStringArray:
	if cursor_names.is_empty():
		for key in Modules.Cursor.keys():
			cursor_names.append(key.to_lower())

	return cursor_names



func _o32196eea(region_id: int) -> Array:
	return cache_data.regions.static .get(region_id, [])



func _o57748446() -> Vector2i:
	if _oe772ecb8:
		return _oe772ecb8.grid_position

	if last_cache_pass_region != -1:
		return MapParser._o3bae5b39(last_cache_pass_region).get_center()

	return Vector2i.ZERO


func coord_to_index(x: int, y: int) -> int:
	return int(y * width + x)



func is_colliding(coordinate: Vector2i) -> bool:








	if _o79947f6d(coordinate):
		return true

	return (cell_flags[coord_to_index(coordinate.x, coordinate.y)] & _ob44c8684) != 0


func _ob71c98d7(coordinate: Vector2i) -> bool:
	return polygon_solid_cells.has(coord_to_index(coordinate.x, coordinate.y))




func _occb911b0(point: Vector2) -> bool:
	var space: PhysicsDirectSpaceState2D = get_world_2d().direct_space_state
	var query: PhysicsPointQueryParameters2D = PhysicsPointQueryParameters2D.new()
	query.position = point
	query.collision_mask = 1
	query.collide_with_bodies = true
	query.collide_with_areas = false

	return not space.intersect_point(query, 1).is_empty()








func _o1ceaed19(from: Vector2, to: Vector2) -> bool:
	var length: float = from.distance_to(to)


	if length < 2.0:
		return false

	var steps: int = ceili(length)


	for sample in range(1, steps):
		if _occb911b0(from.lerp(to, float(sample) / steps)):
			return true

	return false




func is_water(cell: Vector2i) -> bool:
	return water_cells.has(cell)


















func _oe87c0190(coordinate: Vector2i) -> bool:
	return water_cells.has(coordinate)\
	and is_colliding(coordinate)\
	and not blocked_water_cells.has(coord_to_index(coordinate.x, coordinate.y))















func _o42639c80(coordinate: Vector2i) -> bool:
	return water_cells.has(coordinate) and not blocked_water_cells.has(coord_to_index(coordinate.x, coordinate.y))


func _o79947f6d(coordinate: Vector2i) -> bool:
	return coordinate.x < 0 or coordinate.y < 0 or coordinate.x >= width or coordinate.y >= height


func has_tile(coordinate: Vector2i) -> bool:
	for child in get_children():
		if child is TileMapLayer and child.get_cell_source_id(coordinate) != -1:
			return true

	return false




func _o6bc34744() -> bool:
	return _o9d064804.is_empty() and _oedea1f9f.is_empty() and tiles_queue.is_empty()



func _o8b5631f4() -> bool:
	return _o9d064804.is_empty() and _oedea1f9f.is_empty()\
	and tiles_queue.is_empty() and _o766d3de3.is_empty()





func _exit_tree() -> void :
	if cache_load_thread:
		cache_load_thread.wait_to_finish()
		cache_load_thread = null
	if cache_save_thread:
		cache_save_thread.wait_to_finish()
		cache_save_thread = null

	for task_id in _o9d064804:
		WorkerThreadPool.wait_for_task_completion(task_id)

	_o9d064804.clear()




func _process(_delta: float) -> void :

	if cache_load_thread and not cache_load_thread.is_alive():
		on_cache_load_complete()


	_o0e347f5d()


	_od49af08a()


	if tiles_queue.size() == 0:
		process_evictions()



		_o59cb70a0()
		_o5694b4c5()
		return

	var start_time: int = Time.get_ticks_usec()



	while tiles_queue.size() > 0:
		var batch: Dictionary = tiles_queue.pop_front()

		_oe58683a6(batch)
		_o00eb1bfd(batch)


		if Time.get_ticks_usec() - start_time >= _o6dc346fc:
			break


	_o59cb70a0()

	_o5694b4c5()
