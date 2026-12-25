extends RefCounted










const _o66e92733: String = "res://tests/fixtures/ambient_island.json"
const _ob4e76982: String = "res://tests/fixtures/cameras_island.json"


const _o34694271: Array[String] = ["arrive", "dash", "yard_melee", "yard_ranged", "boar", "camp_cook", "camp_eat", "path", "depart"]


const _oadb64f48: int = 2


const _o7da35494: String = "tilesheet-1.png"









static func _ofd77f1e3(parent: Node, tile: Vector2i) -> FakeGame:
	var game: FakeGame = FakeGame.new()

	parent.add_child(game)

	game.build(tile)

	return game





static func _od32b99a6(stage: int, finished: bool = false) -> QuestStageData:
	var stages: QuestStageData = QuestStageData.new()
	var stage_list: Array = []

	for id in _o34694271:
		stage_list.append({"id": id})

	stages.definitions = {"tutorial": {"stages": stage_list}}

	if finished:
		stages.fold({"key": "tutorial", "finished": true})
	elif stage >= 0:
		stages.fold({"key": "tutorial", "finished": false, "stage": stage})

	return stages





static func _o5ee0127f(stages: QuestStageData, stage: int) -> void :
	stages.fold({"key": "tutorial", "finished": false, "stage": stage})




static func point(tile: Vector2i) -> Vector2:
	return Vector2(MapParser._o66ae2dbe(tile))





static func _o0cb082c0(tile: Vector2i, size: Vector2i = Vector2i(30, 17)) -> Rect2:
	var pixels: Vector2 = Vector2(size * MapParser.tile_size)

	return Rect2(point(tile) - pixels / 2.0, pixels)






class FakeGame extends GameBase:

	var player: FakeWalker
	var entities: FakeEntities
	var camera: Camera2D
	var interface: CanvasLayer
	var lights: Lights
	var map: FakeMap


	var transition: Transition


	var camera_path: CameraPathPlayer


	var diurnal_cycle: int = Modules.DiurnalCycles.Day


	var overlay: CanvasModulate




	func build(tile: Vector2i) -> void :
		entities = FakeEntities.new()
		player = FakeWalker.new()
		camera = Camera2D.new()
		interface = CanvasLayer.new()
		lights = Lights.new()
		map = FakeMap.new()

		add_child(map)
		add_child(entities)
		add_child(player)
		add_child(camera)
		add_child(interface)
		add_child(lights)

		map.build()
		player.place(tile)

		entities.entities["local"] = player





	func _o65875b3c(instance: String, tile: Vector2i) -> FakeWalker:
		var walker: FakeWalker = FakeWalker.new()

		add_child(walker)

		walker.place(tile)
		entities.entities[instance] = walker

		return walker


	func has_combat_target() -> bool:
		return false


class FakeEntities extends Node2D:

	var entities: Dictionary = {}


class FakeWalker extends Node2D:

	var grid_position: Vector2i = Vector2i.ZERO


	var effects: Array = []


	var fighting: bool = false


	var key: String = ""




	func place(tile: Vector2i) -> void :
		grid_position = tile
		position = Vector2(MapParser._o66ae2dbe(tile))


	func is_player() -> bool:
		return true


	func has_status_effect(effect: Modules.Effects) -> bool:
		return effect in effects


	func has_been_in_combat() -> bool:
		return fighting


class FakeMap extends Node2D:

	var water: Dictionary = {}


	var sounds: Dictionary = {}


	var drawn: bool = true




	func build() -> void :
		var tiles: TileSet = TileSet.new()

		tiles.tile_size = Vector2i(16, 16)

		for sheet in [AmbientStrips._o2c438fd9, _o7da35494]:
			var atlas: TileSetAtlasSource = TileSetAtlasSource.new()
			var size: Vector2i = AmbientStrips._o18a1028f.end if sheet == AmbientStrips._o2c438fd9 else Vector2i(2, 1)
			var image: Image = Image.create(size.x * 16, size.y * 16, false, Image.FORMAT_RGBA8)

			image.fill(Color.DARK_GREEN)

			atlas.texture = ImageTexture.create_from_image(image)
			atlas.texture.set_path_cache("res://images/tilesets/" + sheet)
			atlas.texture_region_size = Vector2i(16, 16)
			atlas.create_tile(Vector2i(0, 0))
			atlas.create_tile(Vector2i(1, 0))

			if sheet == AmbientStrips._o2c438fd9:
				atlas.create_tile(AmbientStrips._o18a1028f.position)
				atlas.create_tile(AmbientStrips._o18a1028f.position + Vector2i(1, 0))

			tiles.add_source(atlas)

		for index in _oadb64f48:
			var layer: TileMapLayer = TileMapLayer.new()

			layer.tile_set = tiles

			add_child(layer)




	func get_layer(index: int) -> TileMapLayer:
		return get_child(index) as TileMapLayer




	func is_water(cell: Vector2i) -> bool:
		return water.has(cell)




	func is_area_ready(tile: Vector2i) -> bool:
		return drawn




	func get_sound_effect(cell: Vector2i) -> String:
		return sounds.get(cell, "dirt")





	func _o9f0165a8(rect: Rect2i, sound: String) -> void :
		for x in range(rect.position.x, rect.end.x):
			for y in range(rect.position.y, rect.end.y):
				sounds[Vector2i(x, y)] = sound




	func _oa63910ba(rect: Rect2i) -> void :
		for x in range(rect.position.x, rect.end.x):
			for y in range(rect.position.y, rect.end.y):
				water[Vector2i(x, y)] = true
