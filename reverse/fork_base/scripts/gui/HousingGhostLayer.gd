class_name HousingGhostLayer

extends Node2D














var _oe521e059: Callable


var _od8758623: Callable



var _od6249543: Callable


var kit_stroke: Array = []



var kit_tiles: Array[Dictionary] = []


var _o78f1e3c5: bool = false


var ops: Array = []


var box: Array = []


var _o3fccd38e: PackedVector2Array = PackedVector2Array()


var box_since: int = 0


var flashes: Array[Rect2i] = []


var _o7925d043: int = 0


var flash_label: Label






const _o7ce94ec9: Color = Color(1.0, 1.0, 1.0, 0.55)


const _oca91d062: Color = Color(1.0, 0.3, 0.3, 0.4)


const _o5c3c766b: Color = Color(1.0, 1.0, 1.0, 0.6)


const _o11fe3d69: Color = Color(1.0, 1.0, 1.0, 0.1)


const _oc67aa0d7: int = 150


const _o0eebabb7: int = 4096


const _o36b3c544: Color = Color(1.0, 0.2, 0.2, 0.65)


const _o60299b15: int = 1600


const _oc4bc9b27: int = 99



const _o81bf8d15: int = 1000






func _ready() -> void :
	z_index = _oc4bc9b27

	flash_label = BuildController._o34cfae8f()

	add_child(flash_label)

	set_process(false)




func refresh(waiting: Array) -> void :
	ops = waiting

	_oc9614cf3()
	queue_redraw()




func set_kit_stroke(cells: Array) -> void :

	if cells == kit_stroke:
		return

	kit_stroke = cells

	_oc9614cf3()
	queue_redraw()



func _oc9614cf3() -> void :
	var cells: Dictionary = {}

	kit_tiles.clear()

	if not _od6249543.is_valid():
		return

	for changed in _o1bf735af():
		for cell in Autotile._o9c964d45(changed):
			cells[cell] = true

	_o78f1e3c5 = cells.size() > _o81bf8d15


	if _o78f1e3c5:
		return

	for cell in cells:
		for contribution in Autotile.resolve(_od6249543, cell, Utils._ob58b19fc).contributions:
			kit_tiles.append({"cell": cell, "tile": Autotile.get_tile_id(contribution, Utils._ob58b19fc)})


func _o1bf735af() -> Array[Vector2i]:
	var changes: Array[Vector2i] = []

	changes.assign(kit_stroke)

	for op in ops:
		if not _o93ceb1dd(op):
			continue

		changes.append(_oe8818134(op).position)


		if int(op.op) == Enums.HousingBatchOp.Move:
			changes.append(HousingBuildTools.footprint(op.piece, _oe521e059).position)

	return changes




func _o93ceb1dd(op: Dictionary) -> bool:
	var keys: Array = [str(op.get("key", "")), str(op.get("piece", {}).get("key", ""))]

	for key in keys:
		if not HousingBuildTools._o0164c0e4(Utils.piece_definitions.get(key, {})).is_empty():
			return true

	return false




func _ocf0b3394(footprints: Array) -> void :
	if box.is_empty() and not footprints.is_empty() and not Modules.GameSettings.reduced_effects:
		box_since = Time.get_ticks_msec()

		set_process(true)

	box = footprints
	_o3fccd38e = get_outline(footprints)

	queue_redraw()





func get_outline(footprints: Array) -> PackedVector2Array:
	var edges: PackedVector2Array = PackedVector2Array()
	var cells: Dictionary = {}

	for footprint in footprints:
		for x in range(footprint.position.x, footprint.end.x):
			for y in range(footprint.position.y, footprint.end.y):
				cells[Vector2i(x, y)] = true


		if cells.size() > _o0eebabb7:
			return _o8586a594(footprints)

	var size: float = float(MapParser.tile_size)

	for cell in cells:
		var corner: Vector2 = Vector2(cell) * size

		if not cells.has(cell + Vector2i.UP):
			edges.append_array([corner, corner + Vector2(size, 0.0)])

		if not cells.has(cell + Vector2i.DOWN):
			edges.append_array([corner + Vector2(0.0, size), corner + Vector2(size, size)])

		if not cells.has(cell + Vector2i.LEFT):
			edges.append_array([corner, corner + Vector2(0.0, size)])

		if not cells.has(cell + Vector2i.RIGHT):
			edges.append_array([corner + Vector2(size, 0.0), corner + Vector2(size, size)])

	return edges




func _o8586a594(footprints: Array) -> PackedVector2Array:
	var edges: PackedVector2Array = PackedVector2Array()

	for footprint in footprints:
		var rect: Rect2 = _o7be8e1d8(footprint)

		edges.append_array([rect.position, Vector2(rect.end.x, rect.position.y), Vector2(rect.end.x, rect.position.y), rect.end])
		edges.append_array([rect.end, Vector2(rect.position.x, rect.end.y), Vector2(rect.position.x, rect.end.y), rect.position])

	return edges


func _o0c8795b3() -> float:
	return clampf(float(Time.get_ticks_msec() - box_since) / float(_oc67aa0d7), 0.0, 1.0)




func flash(refused: Array) -> void :
	if refused.is_empty():
		return

	flashes.clear()

	for entry in refused:
		flashes.append(_oe8818134(entry.op))

	_o7925d043 = Time.get_ticks_msec() + _o60299b15

	flash_label.text = Utils._o21becd7d(str(refused[0].reason))
	flash_label.reset_size()
	flash_label.visible = true

	_oa5ad86fd()
	set_process(true)
	queue_redraw()




func _oe8818134(op: Dictionary) -> Rect2i:
	var lands: bool = int(op.op) == Enums.HousingBatchOp.Add or int(op.op) == Enums.HousingBatchOp.Move

	return HousingBuildTools.footprint(op if lands else op.piece, _oe521e059)




func _o7be8e1d8(footprint: Rect2i) -> Rect2:
	return Rect2(Vector2(footprint.position * MapParser.tile_size), Vector2(footprint.size * MapParser.tile_size))


func _oa5ad86fd() -> void :
	if flashes.is_empty():
		return

	var rect: Rect2 = _o7be8e1d8(flashes[0])

	BuildController._o541bd98d(flash_label, Vector2(rect.get_center().x, rect.end.y))





func draw_kit_tile(cell: Vector2i, tile: int) -> void :
	var atlas: TileSetAtlasSource = MapParser.tile_set.get_source(MapParser._o7e56d481(tile)) as TileSetAtlasSource

	if atlas == null:
		return

	draw_texture_rect_region(atlas.texture, _o7be8e1d8(Rect2i(cell, Vector2i.ONE)), atlas.get_tile_texture_region(MapParser._o8ed0e4c2(tile)), _o7ce94ec9)






func draw_ghost_piece(key: String, footprint: Rect2i, flipped: bool) -> void :
	var texture: Texture2D = _od8758623.call(key)
	var rect: Rect2 = _o7be8e1d8(footprint)

	if texture == null:
		draw_rect(rect, _o7ce94ec9, false, -1.0)
		return

	if flipped:
		rect = Rect2(rect.position + Vector2(rect.size.x, 0.0), Vector2( - rect.size.x, rect.size.y))

	draw_texture_rect(texture, rect, false, _o7ce94ec9)


func _draw() -> void :
	for op in ops:
		if int(op.op) == Enums.HousingBatchOp.Remove:
			draw_rect(_o7be8e1d8(_oe8818134(op)), _oca91d062)


		elif _o78f1e3c5 or not _o93ceb1dd(op):
			draw_ghost_piece(str(op.key), _oe8818134(op), bool(op.flipped))

	var fade: float = _o0c8795b3()

	for footprint in box:
		draw_rect(_o7be8e1d8(footprint), Color(_o11fe3d69, _o11fe3d69.a * fade))

	for entry in kit_tiles:
		draw_kit_tile(entry.cell, entry.tile)

	if not _o3fccd38e.is_empty():
		draw_multiline(_o3fccd38e, Color(_o5c3c766b, _o5c3c766b.a * fade), -1.0)

	var left: float = clampf(float(_o7925d043 - Time.get_ticks_msec()) / float(_o60299b15), 0.0, 1.0)

	for footprint in flashes:
		draw_rect(_o7be8e1d8(footprint), Color(_o36b3c544, _o36b3c544.a * left))


func _process(_delta: float) -> void :
	if Time.get_ticks_msec() >= _o7925d043:
		flashes.clear()
		flash_label.visible = false

		if _o0c8795b3() >= 1.0:
			set_process(false)
	else:
		flash_label.modulate.a = clampf(float(_o7925d043 - Time.get_ticks_msec()) / float(_o60299b15) * 2.0, 0.0, 1.0)
		_oa5ad86fd()

	queue_redraw()
