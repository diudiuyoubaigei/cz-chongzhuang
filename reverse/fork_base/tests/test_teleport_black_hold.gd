extends GutTest










var game: Game






const _ofcd39658: String = "res://scenes/entities/player.tscn"


const _o89ca83f6: String = "Player Animation"


const _o1262ea26: String = "res://scenes/transition.tscn"


const _o42e2b49e: float = 2.0


const _o4834ac5d: Vector2i = Vector2i(4, 2)






func _o7594f807() -> void :
	game = Game.new()
	game.map = Map.new()
	game.player = make_player()
	game.camera = Camera2D.new()
	game.transition = (load(_o1262ea26) as PackedScene).instantiate() as Transition
	game.camera_path = CameraPathPlayer.new()
	game.camera_path.game = game

	game.player.add_child(game.camera)
	add_child_autofree(game.transition)
	add_child_autofree(game.teleport_camera_timer)
	autofree(game.camera_path)

	game.camera.zoom = Vector2(_o42e2b49e, _o42e2b49e)
	game.camera.make_current()
	game.player.set_grid_position(_od092007e() + _o4834ac5d)
	game.player.queue_teleport = true

	game.transition.start(true, true, true, 1)
	game.transition.toggle()
	game.teleport_reveal_pending = true
	game._obc41e946 = Time.get_ticks_msec() + Game._oc2e77d1b


func _o8d502f94() -> void :
	game.map.free()
	game.free()


func make_player() -> Player:
	var player: Player = (load(_ofcd39658) as PackedScene).instantiate() as Player
	var rig: PlayerAnimation = player.get_node(_o89ca83f6) as PlayerAnimation

	for stock in [rig.shadow_sprite, rig.base_sprite, rig.mask_sprite]:
		autofree(stock)

	add_child_autofree(player)

	for equipment in rig.equipments.values():
		autofree(equipment)

	for layer in rig.shadow_caster.layers:
		autofree(layer)

	return player


func _od092007e() -> Vector2i:
	return Vector2i(MapParser.division_size * 8, MapParser.division_size * 7)


func _o21891e14() -> Array[int]:
	var regions: Array[int] = []

	for offset in [Vector2i(-1, -1), Vector2i(0, -1), Vector2i(-1, 0), Vector2i(0, 0)]:
		regions.append(MapParser._o13d780bb(_od092007e() + offset * MapParser.division_size))

	return regions


func _oc80e9e40() -> bool:
	return game.transition._offc6b028() and game.teleport_reveal_pending and game.player.queue_teleport

func _o3148368c() -> void :
	game.map.regions_loaded.append(MapParser._o13d780bb(game.player.grid_position))

	assert_true(game.map.is_area_ready(game.player.grid_position), "the ground under the player is drawn")

	game._o88d7c06b()

	assert_true(_oc80e9e40(), "but its neighbours on screen are not, so the black stays up")
	assert_false(game.teleport_camera_timer.is_stopped(), "and the landing looks again")

	game.map.regions_loaded.append_array(_o21891e14())
	game._o88d7c06b()

	assert_false(game.transition._offc6b028(), "every region in view drawn, the screen fades back in")
	assert_false(game.teleport_reveal_pending)
	assert_false(game.player.queue_teleport, "and the player can move")

func _oab7e0615() -> void :
	assert_true(_oc80e9e40(), "the landing's black is up")
	assert_false(game._o4610398e(), "the area packets behind the teleport apply now, not at the next teleport")

	game.teleport_reveal_pending = false

	assert_true(game._o4610398e(), "before the landing they wait for it")

func _ob040c257() -> void :
	game._obc41e946 = Time.get_ticks_msec() - 1

	game._o88d7c06b()

	assert_false(game.transition._offc6b028(), "the deadline passed, the screen comes back anyway")
	assert_false(game.player.queue_teleport, "and the player is not stranded")

func _o8d125bc3() -> void :
	var river: Vector2i = _od092007e() + Vector2i(MapParser.division_size * 4, MapParser.division_size * 2)
	var path_camera: Camera2D = Camera2D.new()

	add_child_autofree(path_camera)

	path_camera.global_position = Vector2(river * MapParser.tile_size)
	game.camera_path.camera = path_camera
	game.camera_path._odaffe3b4 = "arrival"
	game.map.regions_loaded.append_array(_o21891e14())

	game._o88d7c06b()

	assert_true(_oc80e9e40(), "the landing is drawn, but not the river the arrival path opens on")

	game.map.regions_loaded.append_array(MapParser._oede3b1a5(MapParser._o13d780bb(river)))
	game._o88d7c06b()

	assert_false(game.transition._offc6b028(), "both drawn, the screen fades back in")

	game.camera_path._odaffe3b4 = ""

func _o5b0a47d9() -> void :
	game.teleport_reveal_pending = false

	assert_false(game._o264cef1c(), "no tutorial, no held black")

	game._o88d7c06b()

	assert_true(game.player.queue_teleport, "the ground underfoot is not drawn, so input waits")

	game.map.regions_loaded.append(MapParser._o13d780bb(game.player.grid_position))
	game._o88d7c06b()

	assert_false(game.player.queue_teleport, "drawn, the player moves though the regions beside it are not")
