class_name HousingRevealLayer

extends Node2D



















var map: Map



var drops: Array = []


var fades: Array = []


var puffs: Array = []


var glints: Array = []



var staged: Dictionary = {}


var stroke_order: Dictionary = {}


var _o38cc8ffe: int = 0



var entered_at: int = - _o60a633ea


static var junction_tiles: Dictionary = {}






const _oc9082f2d: int = 98


const _oa1e935ad: float = 0.2



const _od9069fa8: float = 0.025
const _o5428fbce: float = 0.2


const _od5b56f8f: float = 2.0


const _o4cd843c6: float = 0.6


const _o84cbb8dc: float = 0.22
const _o78cfafc9: float = 0.6


const _o8b99257f: float = 0.35
const _o1e35618d: float = 5.0
const _oe7c13c29: Color = Color(0.86, 0.8, 0.7, 0.7)


const _o30ce45c1: Vector2 = Vector2(8.0, 12.0)


const _o01ddd8ca: Array[Vector2] = [Vector2(-1.0, -0.4), Vector2(1.0, -0.4), Vector2(-0.5, -1.0), Vector2(0.5, -1.0)]


const _o1d5528c2: float = 0.34


const _o9e5d9c6a: Color = Color(1.0, 1.0, 1.0, 1.0)
const _od8a60dc0: Color = Color(0.961, 0.835, 0.212, 1.0)


const _o4910edc8: Vector2 = Vector2(8.0, 3.0)


const _o23943374: int = 4
const _odd43a16b: int = 8


const _o9614f376: int = 1024


const _o60a633ea: int = 3000


const _o140ff3ff: int = 4096


const _o784327e9: int = 0
const _o29a64d02: int = 1
const _o1cb496bb: int = 2
const _o2284328b: int = 3


const _o6b2d9e93: int = 16


const _of53916d7: int = TileSetAtlasSource.TRANSFORM_FLIP_H | TileSetAtlasSource.TRANSFORM_FLIP_V | TileSetAtlasSource.TRANSFORM_TRANSPOSE






func _ready() -> void :
	z_index = _oc9082f2d

	set_process(false)


func _o0712def3() -> void :
	entered_at = Time.get_ticks_msec()

	flush()




func _o0ceb27f8(cells: Array) -> void :
	if stroke_order.size() > _o140ff3ff:
		stroke_order.clear()

	for cell in cells:
		if not stroke_order.has(cell):
			stroke_order[cell] = _o38cc8ffe
			_o38cc8ffe += 1




func take(tiles: Array) -> Array:
	if map == null:
		return tiles


	_o0aba55a5(tiles)

	if not _ob5067cc9(Modules.GameSettings.reduced_effects, get_window().has_focus(), tiles.size(), Time.get_ticks_msec() - entered_at):
		return tiles

	var view: Rect2 = Utils._of268765f(self)
	var rest: Array = []
	var landing: Array = []
	var reshaping: Array = []
	var removed: Array = []
	var junctions: Array = []

	for tile in tiles:
		var cell: Vector2i = Vector2i(int(tile.x), int(tile.y))
		var old: Array = _ob208c765(cell)
		var new: Array = _od25eafa2(tile)
		var change: int = _o4ea3eae8(old, new)


		if change == _o784327e9 or not view.intersects(_o3ff0c32a(cell)):
			rest.append(tile)
			continue

		var first: int = _o67b2ab8f(old, new)

		if change == _o1cb496bb:
			rest.append(tile)
			removed.append({"cell": cell, "layers": get_draws(old, first)})
			continue

		if _o1b51eaf8(old, new, tile, first):
			junctions.append(Vector2(cell * MapParser.tile_size) + _o4910edc8)

		var entry: Dictionary = {"cell": cell, "tile": tile, "layers": get_draws(new, first)}

		if change == _o29a64d02:
			landing.append(entry)
		else:
			reshaping.append(entry)

	if landing.is_empty() and reshaping.is_empty() and removed.is_empty():
		return rest

	stage(landing, reshaping, removed, junctions)

	return rest







func stage(landing: Array, reshaping: Array, removed: Array, junctions: Array) -> void :
	if staged.is_empty():
		staged = {"landing": [], "reshaping": [], "removed": [], "junctions": []}

		_o13cce96b.call_deferred()

	staged.landing.append_array(landing)
	staged.reshaping.append_array(reshaping)
	staged.removed.append_array(removed)
	staged.junctions.append_array(junctions)


func _o13cce96b() -> void :
	if staged.is_empty():
		return

	play(staged.landing, staged.reshaping, staged.removed, staged.junctions)

	staged = {}





func _o0aba55a5(tiles: Array) -> void :
	if drops.is_empty() and staged.is_empty():
		return

	var cells: Dictionary = {}
	var landing: Array = []

	for tile in tiles:
		cells[Vector2i(int(tile.x), int(tile.y))] = true

	var keep: Callable = func(entry: Dictionary) -> bool:
		if not cells.has(entry.cell):
			return true

		landing.append(entry.tile)
		return false

	drops = drops.filter(keep)

	if not staged.is_empty():
		staged.landing = staged.landing.filter(keep)
		staged.reshaping = staged.reshaping.filter(keep)

	land(landing)








func play(landing: Array, reshaping: Array, removed: Array, junctions: Array) -> void :
	var now: float = _oe9db5163()

	_o8c240443(landing)
	_o8c240443(removed)

	for index in landing.size():
		var entry: Dictionary = landing[index]

		entry.starts = now + get_delay(index, landing.size())
		entry.ends = entry.starts + _oa1e935ad
		entry.drops = _od5b56f8f

		drops.append(entry)


	var formed: float = now + get_delay(landing.size() - 1, landing.size()) if not landing.is_empty() else now

	for entry in reshaping:
		entry.starts = formed
		entry.ends = formed + _oa1e935ad
		entry.drops = 0.0

		drops.append(entry)

	for index in removed.size():
		removed[index].starts = now + get_delay(index, removed.size())

		fades.append(removed[index])

	for entry in _o5889d553(removed, _odd43a16b):
		puffs.append({"at": Vector2(entry.cell * MapParser.tile_size) + _o30ce45c1, "starts": entry.starts})

	for point in _o5889d553(junctions, _o23943374):
		glints.append({"at": point, "starts": formed + _oa1e935ad * 0.5})

	set_process(true)
	queue_redraw()


func flush() -> void :
	var landing: Array = []

	for entry in drops + staged.get("landing", []) + staged.get("reshaping", []):
		landing.append(entry.tile)

	drops.clear()
	staged = {}
	fades.clear()
	puffs.clear()
	glints.clear()

	land(landing)

	set_process(false)
	queue_redraw()




func land(tiles: Array) -> void :
	if tiles.is_empty() or map == null:
		return

	map._o00eb1bfd(map._oe59d3185(tiles, true))







static func _ob5067cc9(reduced: bool, focused: bool, count: int, since_entry: int) -> bool:
	return not reduced and focused and count <= _o9614f376 and since_entry >= _o60a633ea





func _o2440669d(rect: Rect2) -> bool:
	if not _ob5067cc9(Modules.GameSettings.reduced_effects, get_window().has_focus(), 1, Time.get_ticks_msec() - entered_at):
		return false

	return Utils._of268765f(self).intersects(rect)






static func get_delay(index: int, count: int) -> float:
	if count <= 1:
		return 0.0

	return index * minf(_od9069fa8, _o5428fbce / float(count - 1))





static func _o4ea3eae8(old: Array, new: Array) -> int:
	var old_count: int = _o3087ffa0(old)
	var new_count: int = _o3087ffa0(new)

	if new_count > old_count:
		return _o29a64d02

	if new_count < old_count:
		return _o1cb496bb

	return _o784327e9 if _o67b2ab8f(old, new) == maxi(old.size(), new.size()) else _o2284328b




static func _o3087ffa0(stack: Array) -> int:
	var count: int = 0

	for entry in stack:
		if entry != null:
			count += 1

	return count





static func _o67b2ab8f(old: Array, new: Array) -> int:
	var depth: int = maxi(old.size(), new.size())

	for index in depth:
		if not _o826a4a3f(old[index] if index < old.size() else null, new[index] if index < new.size() else null):
			return index

	return depth





static func _o826a4a3f(a: Variant, b: Variant) -> bool:
	if typeof(a) == TYPE_NIL or typeof(b) == TYPE_NIL:
		return typeof(a) == typeof(b)

	return a == b





static func _o5889d553(entries: Array, cap: int) -> Array:
	if entries.size() <= cap:
		return entries

	var picked: Array = []

	for index in cap:
		picked.append(entries[index * entries.size() / cap])

	return picked




static func _o94a3d284(mask: int) -> bool:
	var bits: int = 0

	for bit in [Autotile._oe73f7011, Autotile._o96a4514f, Autotile._o2836cacb, Autotile._o7c512845]:
		if mask & bit != 0:
			bits += 1

	if bits >= 3:
		return true

	return bits == 2 and mask != Autotile._oe73f7011 | Autotile._o2836cacb and mask != Autotile._o96a4514f | Autotile._o7c512845




static func _o0c7dfc80(tile_id: int) -> bool:
	if junction_tiles.is_empty():
		for material in Utils._ob58b19fc.values():
			if str(material.get("kind", "")) != Autotile.KIND_WALL:
				continue

			for mask in _o6b2d9e93:
				if _o94a3d284(mask):
					junction_tiles[int(material.tile) + mask] = true

	return junction_tiles.has(tile_id)







func _o1b51eaf8(old: Array, new: Array, tile: Dictionary, first: int) -> bool:
	var ids: Array = tile.data if typeof(tile.data) == TYPE_ARRAY else [tile.data]

	for index in range(first, ids.size()):
		if _o0c7dfc80(int(ids[index])) and not _o826a4a3f(old[index] if index < old.size() else null, new[index]):
			return true

	return false





func _o8c240443(entries: Array) -> void :
	for entry in entries:
		var cell: Vector2i = entry.cell
		var place: int = int(stroke_order.get(cell, stroke_order.get(cell + Vector2i.DOWN, -1)))

		entry.order = place if place != -1 else _o140ff3ff * 2 + cell.x + cell.y

	entries.sort_custom( func(a: Dictionary, b: Dictionary) -> bool: return a.order < b.order)





func _ob208c765(cell: Vector2i) -> Array:
	var stack: Array = []
	var depth: int = 0

	for index in map.get_child_count():
		var layer: TileMapLayer = map.get_child(index) as TileMapLayer
		var source: int = layer.get_cell_source_id(cell) if layer != null else -1

		if source == -1:
			stack.append(null)
			continue

		stack.append([source, layer.get_cell_atlas_coords(cell), layer.get_cell_alternative_tile(cell) & _of53916d7])
		depth = index + 1

	stack.resize(depth)

	return stack




static func _od25eafa2(tile: Dictionary) -> Array:
	var stack: Array = []

	if not "data" in tile:
		return stack

	var ids: Array = tile.data if typeof(tile.data) == TYPE_ARRAY else [tile.data]
	var transforms: Array = tile.get("t", []) if typeof(tile.get("t")) == TYPE_ARRAY else [tile.get("t", 0)]

	for index in ids.size():
		var tile_id: int = int(ids[index])

		stack.append([MapParser._o7e56d481(tile_id), MapParser._o8ed0e4c2(tile_id), _oaf9a63fa(int(transforms[index]) if index < transforms.size() else 0)])

	return stack




static func _oaf9a63fa(transform: int) -> int:
	var bits: int = 0

	if transform >> 2 & 1 != 0:
		bits |= TileSetAtlasSource.TRANSFORM_FLIP_H

	if transform >> 1 & 1 != 0:
		bits |= TileSetAtlasSource.TRANSFORM_FLIP_V

	if transform & 1 != 0:
		bits |= TileSetAtlasSource.TRANSFORM_TRANSPOSE

	return bits






static func get_draws(stack: Array, first: int) -> Array:
	var draws: Array = []

	for index in range(first, stack.size()):
		var entry: Variant = stack[index]

		if entry == null:
			continue

		var atlas: TileSetAtlasSource = MapParser.tile_set.get_source(int(entry[0])) as TileSetAtlasSource

		if atlas == null:
			continue

		draws.append({
			"texture": atlas.texture, 
			"region": atlas.get_tile_texture_region(entry[1]), 
			"flip_h": int(entry[2]) & TileSetAtlasSource.TRANSFORM_FLIP_H != 0, 
			"flip_v": int(entry[2]) & TileSetAtlasSource.TRANSFORM_FLIP_V != 0, 
			"transpose": int(entry[2]) & TileSetAtlasSource.TRANSFORM_TRANSPOSE != 0
		})

	return draws




func _o3ff0c32a(cell: Vector2i) -> Rect2:
	return Rect2(Vector2(cell * MapParser.tile_size), Vector2.ONE * MapParser.tile_size)


func _oe9db5163() -> float:
	return Time.get_ticks_msec() / 1000.0






func _o345a2657(layers: Array, rect: Rect2, tint: Color) -> void :
	for layer in layers:
		var target: Rect2 = rect

		if layer.flip_h:
			target = Rect2(target.position + Vector2(target.size.x, 0.0), Vector2( - target.size.x, target.size.y))

		if layer.flip_v:
			target = Rect2(target.position + Vector2(0.0, target.size.y), Vector2(target.size.x, - target.size.y))

		draw_texture_rect_region(layer.texture, target, layer.region, tint, layer.transpose)





func draw_glint(at: Vector2, large: bool) -> void :
	var reach: int = 2 if large else 1

	for step in range(1, reach + 1):
		for direction in [Vector2.LEFT, Vector2.RIGHT, Vector2.UP, Vector2.DOWN]:
			draw_rect(Rect2(at + direction * step, Vector2.ONE), _o9e5d9c6a)

	draw_rect(Rect2(at, Vector2.ONE), _o9e5d9c6a if large else _od8a60dc0)


func _draw() -> void :
	var now: float = _oe9db5163()
	var size: Vector2 = Vector2.ONE * MapParser.tile_size

	for entry in drops:
		var progress: float = clampf((now - float(entry.starts)) / _oa1e935ad, 0.0, 1.0)
		var rect: Rect2 = Rect2(Vector2(entry.cell * MapParser.tile_size), size)


		if progress > 0.0:
			rect.position += Vector2.UP * float(entry.drops) * pow(1.0 - progress, 2.0)

		_o345a2657(entry.layers, rect, Color(1.0, 1.0, 1.0, lerpf(HousingGhostLayer._o7ce94ec9.a, 1.0, minf(progress / _o4cd843c6, 1.0))))

	for entry in fades:
		var progress: float = clampf((now - float(entry.starts)) / _o84cbb8dc, 0.0, 1.0)
		var scaled: Vector2 = size * lerpf(1.0, _o78cfafc9, progress)
		var centre: Vector2 = Vector2(entry.cell * MapParser.tile_size) + size * 0.5

		_o345a2657(entry.layers, Rect2(centre - scaled * 0.5, scaled), Color(1.0, 1.0, 1.0, 1.0 - progress))

	for puff in puffs:
		var progress: float = (now - float(puff.starts)) / _o8b99257f

		if progress <= 0.0:
			continue

		for mote in _o01ddd8ca:
			draw_rect(Rect2((puff.at + mote * _o1e35618d * progress).floor(), Vector2.ONE), Color(_oe7c13c29, _oe7c13c29.a * (1.0 - progress)))

	for glint in glints:
		var progress: float = (now - float(glint.starts)) / _o1d5528c2

		if progress > 0.0:
			draw_glint(glint.at, progress < 0.5)


func _process(_delta: float) -> void :
	var now: float = _oe9db5163()
	var landed: Array = []
	var still: Array = []

	for entry in drops:
		if now >= float(entry.ends):
			landed.append(entry.tile)
		else:
			still.append(entry)

	drops = still

	land(landed)

	fades = fades.filter( func(entry: Dictionary) -> bool: return now < float(entry.starts) + _o84cbb8dc)
	puffs = puffs.filter( func(puff: Dictionary) -> bool: return now < float(puff.starts) + _o8b99257f)
	glints = glints.filter( func(glint: Dictionary) -> bool: return now < float(glint.starts) + _o1d5528c2)

	if drops.is_empty() and fades.is_empty() and puffs.is_empty() and glints.is_empty():
		set_process(false)

	queue_redraw()
