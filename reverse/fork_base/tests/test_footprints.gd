extends GutTest










var game: GameBase
var controller: AmbientController


var saved_level: Variant






const Fakes = preload("res://tests/fixtures/ambient_fakes.gd")


const _oa07efba3: String = "res://scenes/entities/mob.tscn"
const MOB_KEY: String = "rat"


const HOME: Vector2i = Vector2i(500, 500)
const _ocbdd9edd: Rect2i = Rect2i(500, 500, 8, 1)
const _ob6b70e33: Rect2i = Rect2i(500, 502, 8, 1)






func _o7594f807() -> void :
	saved_level = Modules.GameSettings.get("ambient_life")
	Modules.GameSettings.ambient_life = AmbientController.Level.FULL

	game = Fakes._ofd77f1e3(self, HOME)
	controller = AmbientController._ofaaa954f(game, AmbientData.from_dictionary({}), Fakes._od32b99a6(-1), PlayerState.new())
	controller._of78400c8 = Fakes._o0cb082c0(HOME)
	controller.set_process(false)

	game.add_child(controller)

	var map: Fakes.FakeMap = game.get("map")

	map._o9f0165a8(_ocbdd9edd, "sand")
	map._o9f0165a8(_ob6b70e33, "snow")

	controller.step(AmbientController._o1b2defa3)


func _o8d502f94() -> void :
	if is_instance_valid(game):
		game.free()

	Modules.GameSettings.ambient_life = saved_level


func _o06f144df() -> Footprints:
	return controller._o7fb255fe.footprints




func walk_to(tile: Vector2i) -> void :
	(game.get("player") as Fakes.FakeWalker).place(tile)

	controller.step(Footprints._ob59300c5)


func _ofb13b9a8() -> void :
	controller.step(Footprints._o0c2d62f3)





func _o7ddbe2a1(instance: String, tile: Vector2i) -> Mob:
	var mob: Mob = (load(_oa07efba3) as PackedScene).instantiate() as Mob

	add_child_autofree(mob)

	mob._o97410544({"instance": instance, "key": MOB_KEY, "x": tile.x + 0.5, "y": tile.y + 0.5, "movement_speed": 400})
	mob.grid_position = tile

	(game.get("entities") as Fakes.FakeEntities).entities[instance] = mob

	return mob


func _o40707db1() -> void :
	walk_to(HOME + Vector2i(1, 0))

	assert_eq(_o06f144df().prints.size(), 1, "a print on the tile left, with no ambient data authored")

	var footprint: Sprite2D = _o06f144df().prints[0].sprite

	assert_eq(footprint.texture.resource_path, Footprints._o32849a46.sand, "the sand sheet")
	assert_eq(footprint.frame_coords, Vector2i(0, 1), "the sideways row, fresh")
	assert_false(footprint.flip_h, "walking right")

	_o06f144df().step(Footprints._o6bede5e5 + 0.1)

	assert_eq(footprint.frame_coords.x, 1, "fading after the hold")

	_o06f144df().step(3.0)

	assert_eq(_o06f144df().prints.size(), 0, "gone")
	assert_false(footprint.visible, "its sprite hidden")
	assert_eq(_o06f144df().spare, [footprint] as Array[Sprite2D], "and kept for the next print")

	walk_to(HOME + Vector2i(2, 0))

	assert_eq(_o06f144df().prints[0].sprite, footprint, "the next print reuses it")


func _o6cc105fc() -> void :
	walk_to(_ob6b70e33.position)
	walk_to(_ob6b70e33.position + Vector2i(0, 1))

	var footprint: Sprite2D = _o06f144df().prints[-1].sprite

	assert_eq(footprint.texture.resource_path, Footprints._o32849a46.snow, "the snow sheet")
	assert_eq(footprint.frame_coords.y, 0, "the walking-down row")


func _od5b06369() -> void :
	walk_to(HOME + Vector2i(0, -3))
	walk_to(HOME + Vector2i(1, -3))

	assert_eq(_o06f144df().prints.size(), 0, "not on dirt")

	walk_to(HOME)
	walk_to(HOME + Vector2i(4, 0))

	assert_eq(_o06f144df().prints.size(), 0, "not on a dash or a teleport")


func _o0b9a7154() -> void :
	var near: Mob = _o7ddbe2a1("1-near", HOME + Vector2i(3, 0))
	var far: Mob = _o7ddbe2a1("1-far", HOME + Vector2i(200, 0))

	_ofb13b9a8()

	near.grid_position = HOME + Vector2i(4, 0)
	far.grid_position = HOME + Vector2i(201, 0)
	controller.step(Footprints._ob59300c5)

	assert_eq(_o06f144df().prints.size(), 1, "one print")
	assert_eq(_o06f144df().prints[0].sprite.position.x, float((HOME.x + 3) * MapParser.tile_size + MapParser.tile_size / 2.0), "on the near mob's tile")


func _obcd97195() -> void :
	var bat: Mob = _o7ddbe2a1("1-bat", HOME + Vector2i(2, 0))
	var rat: Mob = _o7ddbe2a1("1-rat", HOME + Vector2i(5, 0))

	bat.flying = true

	_ofb13b9a8()

	bat.grid_position = HOME + Vector2i(3, 0)
	rat.grid_position = HOME + Vector2i(6, 0)
	controller.step(Footprints._ob59300c5)

	assert_eq(_o06f144df().prints.size(), 1, "only the walker printed")
	assert_eq(_o06f144df().prints[0].sprite.position.x, float((HOME.x + 5) * MapParser.tile_size + MapParser.tile_size / 2.0), "on the rat's tile")


func _oe4ba876b() -> void :
	var definition: Dictionary = Utils._o70ed786d(MOB_KEY)

	definition["flying"] = true

	var bat: Mob = _o7ddbe2a1("1-flier", HOME)

	definition.erase("flying")

	assert_true(bat.flying, "flagged in the mob data")
	assert_false(_o7ddbe2a1("1-walker", HOME).flying, "a mob the data leaves alone walks")


func _o2737535c() -> void :
	var walker: Fakes.FakeWalker = game.get("player")

	for index in Footprints._od9601921 + 5:
		walker.place(HOME + Vector2i(index % 2, 0))
		_o06f144df().step(Footprints._ob59300c5)

	assert_eq(_o06f144df().prints.size(), Footprints._od9601921, "capped at full")
	assert_eq(_o06f144df().get_child_count(), Footprints._od9601921, "with no more sprites than the cap")

	Modules.GameSettings.ambient_life = AmbientController.Level.REDUCED
	_ofb13b9a8()

	walker.place(HOME + Vector2i(1, 0))
	_o06f144df().step(Footprints._ob59300c5)

	assert_eq(_o06f144df().prints.size(), Footprints._o201616a5(AmbientController.Level.REDUCED), "half reduced")

	Modules.GameSettings.ambient_life = AmbientController.Level.OFF
	_ofb13b9a8()

	var laid: int = _o06f144df().prints.size()

	walker.place(HOME)
	_o06f144df().step(Footprints._ob59300c5)

	assert_eq(_o06f144df().prints.size(), laid, "none laid off")


func _oc86bdf1f() -> void :
	var walker: Fakes.FakeWalker = game.get("player")
	var mob: Mob = _o7ddbe2a1("1-crowd", HOME + Vector2i(5, 0))

	_ofb13b9a8()

	for index in Footprints._od9601921:
		walker.place(HOME + Vector2i(index % 2, 0))
		_o06f144df().step(Footprints._ob59300c5)

	var oldest: Sprite2D = _o06f144df().prints[0].sprite

	mob.grid_position = HOME + Vector2i(6, 0)
	_o06f144df().step(Footprints._ob59300c5)

	assert_eq(_o06f144df().prints.size(), Footprints._od9601921, "still full")
	assert_eq(_o06f144df().prints[0].sprite, oldest, "the mob lifted nothing")

	walker.place(HOME + Vector2i(Footprints._od9601921 % 2, 0))
	_o06f144df().step(Footprints._ob59300c5)

	assert_ne(_o06f144df().prints[0].sprite, oldest, "the player's step lifted the oldest")
	assert_eq(_o06f144df().prints[-1].sprite, oldest, "and reused its sprite")
