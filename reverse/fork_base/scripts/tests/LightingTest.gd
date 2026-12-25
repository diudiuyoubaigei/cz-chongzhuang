class_name LightingTest

extends Node2D
















@onready var layers: Node2D = $"Layers"


@onready var emission: EmissionLayer = $"Emission"


@onready var lights: Node2D = $"Lights"


@onready var overlay: CanvasModulate = $"Overlay"


@onready var glow: GlowController = $"Glow"


@onready var camera: Camera2D = $"Camera"






var light_element: PackedScene = load("res://resources/lights/light_element.tscn")


var _o6766cb39: Texture2D = load("res://images/lights/cone_light.png")


var preview_cone: PointLight = null


var _o066655f3: Array[Vector2i] = []


var recorded_cells: Dictionary = {}


var bounds: Rect2i = Rect2i()


var _o3d2a2636: bool = false


var dragging: bool = false







const _o9eaf06f8: Array[String] = ["user://region_dumps", "res://tests/dumps"]





const CACHE_REGIONS: Array[int] = [511]


const _o7d695a54: Vector2i = Vector2i(175, 175)


const _o0d9bec36: float = 3200.0



const _o309c9f67: int = 32


const _o0f6cf15b: float = 256.0


const _od730cb41: float = 600.0






func _ready() -> void :

	emission.glow = glow

	var loaded: int = 0

	for directory in _o9eaf06f8:
		loaded += _o7624416d(directory)

	var cached: int = _oefff8d05()

	loaded += cached

	if loaded == 0:
		print("No region dumps or cached regions found. Turn on the kaetram/debug/dump_region_data project setting or list ids in CACHE_REGIONS, play once, then relaunch this scene.")

		return

	_o9d4e0c51()




	if cached > 0:
		camera.position = Vector2(MapParser._o66ae2dbe(_o7d695a54))
	elif not _o066655f3.is_empty():
		var total: Vector2 = Vector2.ZERO

		for cell in _o066655f3:
			total += Vector2(cell)

		camera.position = total / _o066655f3.size() * MapParser.tile_size
	elif _o3d2a2636:
		camera.position = Vector2(bounds.get_center() * MapParser.tile_size)

	print("Loaded %d region dump(s), %d emissive cell(s), %d light(s)." % [loaded, _o066655f3.size(), lights.get_child_count()])
	print("Controls: arrows/drag pan, wheel zooms, D darkness, G glow, L lights.")








func _oefff8d05() -> int:
	if CACHE_REGIONS.is_empty():
		return 0

	var cache: Dictionary = Storage.load(false, "map.kd")

	if cache.is_empty():
		return 0

	var blobs: Dictionary = cache.get("blobs", {})
	var dynamic: Dictionary = cache.get("dynamic", {})
	var parser: Map = Map.new()
	var wanted: Dictionary = {}
	var drawn: int = 0


	for region in CACHE_REGIONS:
		for id in MapParser._oede3b1a5(region):
			wanted[id] = true

	for region in wanted:
		var blob: Variant = blobs.get(str(region), null)

		if blob == null:
			continue


		var raw: PackedByteArray = Marshalls.base64_to_raw(blob.d)


		if blob.c:
			raw = raw.decompress(int(blob.s), FileAccess.COMPRESSION_GZIP)


		for tile in parser._odf18c70d(raw):
			draw_tile(tile)

		for tile in dynamic.get(str(region), []):
			draw_tile(tile)

		drawn += 1

	parser.free()

	if drawn > 0:
		print("Drew %d region(s) from the map cache." % drawn)

	return drawn



func _o7624416d(directory: String) -> int:
	if not DirAccess.dir_exists_absolute(directory):
		return 0

	var drawn: int = 0

	for file_name in DirAccess.get_files_at(directory):
		if not file_name.ends_with(".json"):
			continue

		var file: FileAccess = FileAccess.open(directory + "/" + file_name, FileAccess.READ)

		if file == null:
			continue

		var dump: Variant = JSON.parse_string(file.get_as_text())

		if not dump is Dictionary:
			continue


		for group in ["static", "dynamic", "housing"]:
			for tile in dump.get(group, []):
				draw_tile(tile)

		drawn += 1

	return drawn


func draw_tile(tile: Dictionary) -> void :
	if not "data" in tile:
		return

	var x: int = int(tile.x)
	var y: int = int(tile.y)

	if tile.data is Array:
		for index in tile.data.size():
			place_tile(x, y, int(tile.data[index]), index, int(tile.t[index]) if "t" in tile else 0)
	else:
		place_tile(x, y, int(tile.data), 0, int(tile.t) if "t" in tile else 0)


func place_tile(x: int, y: int, tile_id: int, index: int, tile_transform: int) -> void :
	if tile_id <= 0:
		return

	while index > layers.get_child_count() - 1:
		add_layer()


	var flip_flag: int = 0

	if tile_transform != 0:
		if tile_transform >> 2 & 1 != 0:
			flip_flag |= TileSetAtlasSource.TRANSFORM_FLIP_H

		if tile_transform >> 1 & 1 != 0:
			flip_flag |= TileSetAtlasSource.TRANSFORM_FLIP_V

		if tile_transform & 1 != 0:
			flip_flag |= TileSetAtlasSource.TRANSFORM_TRANSPOSE

	var coordinate: Vector2i = Vector2i(x, y)
	var source_id: int = MapParser._o7e56d481(tile_id)
	var atlas_coordinate: Vector2i = MapParser._o8ed0e4c2(tile_id)

	(layers.get_child(index) as TileMapLayer).set_cell(coordinate, source_id, atlas_coordinate, flip_flag)

	_o6b96ca03(coordinate)


	emission._of70d760a(coordinate, tile_id, source_id, atlas_coordinate)

	if MapParser._o9b9a480f.has(str(tile_id)) and not recorded_cells.has(coordinate):
		recorded_cells[coordinate] = tile_id

		_o066655f3.append(coordinate)


func add_layer() -> void :
	var layer: TileMapLayer = TileMapLayer.new()

	layer.name = "Layer" + str(layers.get_child_count())
	layer.tile_set = MapParser.tile_set

	layer.y_sort_enabled = false
	layer.navigation_enabled = false

	layers.add_child(layer)


func _o6b96ca03(coordinate: Vector2i) -> void :
	if not _o3d2a2636:
		bounds = Rect2i(coordinate, Vector2i.ONE)
		_o3d2a2636 = true

		return

	bounds = bounds.expand(coordinate)




func _o9d4e0c51() -> void :
	if _o066655f3.is_empty():
		return

	var covered: Dictionary = {}

	for anchor in _o066655f3:
		if covered.has(anchor):
			continue


		var info: Dictionary = MapParser._o9b9a480f.get(str(recorded_cells[anchor]), {})
		var radius: float = minf(float(info.get("distance", 600)), _o0d9bec36)
		var colour: Color = Utils._o6ba3064c(info.get("colour", "rgba(255, 110, 26, 1.0)"))


		colour.a = 1.0



		if info.get("cone", false):
			covered[anchor] = true

			_o1b9d8166(anchor, radius, colour, 0, covered, true, int(info.get("height", 0)))

			continue

		var reach_tiles: int = clampi(int(radius * 0.9 / MapParser.tile_size), 2, _o309c9f67)

		_o1b9d8166(_oa7c2f2cf(anchor, reach_tiles, covered), radius, colour, reach_tiles, covered)


func _oa7c2f2cf(anchor: Vector2i, reach_tiles: int, covered: Dictionary) -> Vector2i:
	var reach_squared: int = reach_tiles * reach_tiles
	var total: Vector2i = Vector2i.ZERO
	var count: int = 0

	for cell in _o066655f3:
		if covered.has(cell):
			continue

		var delta: Vector2i = cell - anchor

		if delta.x * delta.x + delta.y * delta.y > reach_squared:
			continue

		total += cell

		count += 1

	return Vector2i(roundi(float(total.x) / count), roundi(float(total.y) / count))


func _o1b9d8166(cell: Vector2i, radius: float, colour: Color, reach_tiles: int, covered: Dictionary, cone: bool = false, height: int = 0) -> void :
	var light: PointLight = light_element.instantiate() as PointLight



	light.position = Vector2(MapParser._o66ae2dbe(cell)) + Vector2(0.0, float(height))
	light.texture_scale = radius / _o0f6cf15b
	light.flicker_speed = 2.5




	if cone:
		light.cone = true
		light.height = float(height)

		if height > 0:
			Lights.apply_mounted_cone(light, float(height))
		else:
			light.texture = _o6766cb39
			light.offset = Vector2(0.0, Lights._o93880e57 * light.texture_scale)

		light.energy = Lights._o3489e16e

	lights.add_child(light)
	light._oeeda4fc7(colour)

	var reach_squared: int = reach_tiles * reach_tiles

	for candidate in _o066655f3:
		if covered.has(candidate):
			continue

		var delta: Vector2i = candidate - cell

		if delta.x * delta.x + delta.y * delta.y <= reach_squared:
			covered[candidate] = true



func toggle_preview_cone() -> void :
	if preview_cone != null:
		preview_cone.queue_free()
		preview_cone = null

		return

	preview_cone = light_element.instantiate() as PointLight

	preview_cone.position = camera.position
	preview_cone.cone = true
	preview_cone.texture_scale = 300.0 / _o0f6cf15b
	preview_cone.energy = Lights._o3489e16e
	preview_cone.height = 48.0
	preview_cone.flicker_speed = 2.5

	Lights.apply_mounted_cone(preview_cone, 48.0)

	lights.add_child(preview_cone)
	preview_cone._oeeda4fc7(Color(1.0, 0.72, 0.35))


func _unhandled_input(event: InputEvent) -> void :
	if event is InputEventMouseButton:
		var button: InputEventMouseButton = event

		match button.button_index:
			MOUSE_BUTTON_LEFT, MOUSE_BUTTON_MIDDLE:
				dragging = button.pressed
			MOUSE_BUTTON_WHEEL_UP:
				if button.pressed:
					camera.zoom = (camera.zoom * 1.1).clampf(0.25, 8.0)
			MOUSE_BUTTON_WHEEL_DOWN:
				if button.pressed:
					camera.zoom = (camera.zoom / 1.1).clampf(0.25, 8.0)

		return

	if event is InputEventMouseMotion and dragging:
		camera.position -= (event as InputEventMouseMotion).relative / camera.zoom.x

		return

	if event is InputEventKey and event.is_pressed() and not event.is_echo():
		match (event as InputEventKey).keycode:
			KEY_D:
				overlay.visible = not overlay.visible
			KEY_G:
				glow.visible = not glow.visible
			KEY_L:
				lights.visible = not lights.visible
			KEY_C:
				toggle_preview_cone()


func _process(delta: float) -> void :
	var direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")

	if direction != Vector2.ZERO:
		camera.position += direction * _od730cb41 * delta / camera.zoom.x
