class_name GhostWall

extends Node2D









var controller: Object


var tiles: Array[Vector2i] = []


var piece_key: String = ""






const TARGET: String = "world:ghost_wall"


const _o387b74f2: int = 4


const _oe54fb650: int = 4


const _o6a9507be: float = 0.4


const _oaff6cd4c: String = "wall_oak"
const _o52c15393: String = "wall"






func _init() -> void :
	name = "Ghost Wall"
	z_index = 2






func _oe9a4d5e8(build_controller: Object, around: Vector2i) -> bool:
	controller = build_controller


	controller.call("capture_placement_context")

	piece_key = _oa233c851()
	tiles = _o3a8d7586(around)

	clear_sprites()

	if piece_key.is_empty() or tiles.is_empty():
		return false

	controller.call("start_piece_placement", piece_key)

	var texture: Texture2D = controller.call("get_piece_texture", piece_key) as Texture2D

	for tile in tiles:
		var sprite: Sprite2D = Sprite2D.new()

		sprite.texture = texture if texture != null else BuildController._oe987a6df
		sprite.position = MapParser._o66ae2dbe(tile)
		sprite.modulate = Color(1, 1, 1, _o6a9507be)

		add_child(sprite)

	LessonTargets.register(TARGET, self)

	visible = true

	return true


func _oc57d095f() -> void :
	clear_sprites()

	tiles.clear()

	LessonTargets.release(TARGET, self)

	visible = false



func _oa233c851() -> String:
	var keys: Array = [_oaff6cd4c]

	keys.append_array(Utils.piece_definitions.keys())

	for key in keys:
		var definition: Dictionary = Utils.piece_definitions.get(key, {})

		if str(definition.get("type", "")) != _o52c15393 or HousingBuildTools._o0f7fb0b1(definition):
			continue

		if str(controller.call("validate_eligibility", key, definition, "")).is_empty():
			return str(key)

	return ""




func _o3a8d7586(around: Vector2i) -> Array[Vector2i]:
	var layer: int = HousingBuildTools._o987bcdbf(Utils.piece_definitions.get(piece_key, {}), 0)

	for reach in range(1, _oe54fb650 + 1):
		for offset in [Vector2i(0, - reach), Vector2i(0, reach)]:
			var row: Array[Vector2i] = []
			var start: Vector2i = around + offset - Vector2i(_o387b74f2 / 2, 0)

			for step in _o387b74f2:
				var tile: Vector2i = start + Vector2i(step, 0)

				if not str(controller.call("validate_piece", piece_key, tile, layer)).is_empty():
					break

				row.append(tile)

			if row.size() == _o387b74f2:
				return row

	return []


func get_world_rect() -> Rect2:
	if tiles.is_empty():
		return Rect2(global_position, Vector2.ZERO)

	var first: Vector2 = MapParser._o66ae2dbe(tiles[0])
	var last: Vector2 = MapParser._o66ae2dbe(tiles[tiles.size() - 1])

	return Rect2(first, last - first).grow(MapParser.tile_size * 0.5)


func clear_sprites() -> void :
	for child in get_children():
		child.queue_free()
