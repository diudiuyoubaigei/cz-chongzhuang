extends GutTest









const _od4ab208f: Array[String] = ["res://scenes/game/pointer.tscn", "res://resources/control_arrow.tscn"]



const _o21978a5d: String = "res://map/tileset.tres"
const _o3ec13f9d: String = "tilesheet-1.png"
const _o35327906: Vector2i = Vector2i(78, 8)


const _oee696d3d: String = "res://scenes/entities/player_animation.tscn"
const _o6a774596: String = "GFX/Decoupler/Base Sprite"






func _o0a3bf8ed() -> void :
	for path in _od4ab208f:
		var arrow: Node = (load(path) as PackedScene).instantiate()
		var player: AnimationPlayer = arrow.find_children("*", "AnimationPlayer", true, false)[0] as AnimationPlayer

		for name in [Pointer._of32b90b1, Pointer._o7c6dd2ae]:
			assert_true(player.has_animation(name), "%s has %s" % [path, name])

			var animation: Animation = player.get_animation(name)

			for track in animation.get_track_count():
				assert_ne(str(animation.track_get_path(track)), "Sprite:scale", "%s %s scales its sprite" % [path, name])

		arrow.free()



func _of395f337() -> void :
	var pointer: Pointer = (load(_od4ab208f[0]) as PackedScene).instantiate() as Pointer
	var place: Vector2 = Vector2(400, 300)

	pointer.position = place

	add_child_autofree(pointer)

	pointer._o4daa5d97(false)
	pointer.sprite.frame = 3
	pointer.update(place, Vector2(800, 450))

	assert_true(pointer.ring.visible, "the ring shows under an arrow over its target")
	assert_eq(pointer.ring.frame, 3, "in step with the spin")
	assert_eq(pointer.ring.global_position + pointer.ring.offset, place, "on the tile middle of a place")
	assert_eq(pointer.ring.texture, Pointer._oe2e4b8c5, "in the arrow colour")

	pointer.update(place + Vector2(2000, 0), Vector2(800, 450))

	assert_false(pointer.ring.visible, "an arrow on the screen edge draws no ring")

	pointer._o4daa5d97(true)

	assert_eq(pointer.ring.texture, Pointer._o33019228, "a red arrow has a red ring")

	pointer._o4daa5d97(false, true)
	pointer.update(place, Vector2(800, 450))

	assert_false(pointer.ring.visible, "the small pair draws none")



func _ocd492cf8() -> void :
	var pointer: Pointer = (load(_od4ab208f[0]) as PackedScene).instantiate() as Pointer

	add_child_autofree(pointer)

	var plank: int = _o07b7a81a(_o3ec13f9d, _o35327906)
	var rig: Node = (load(_oee696d3d) as PackedScene).instantiate()
	var body: Sprite2D = rig.get_node(_o6a774596) as Sprite2D

	assert_false(pointer.ring.z_as_relative, "its level holds wherever its layer sits")
	assert_gte(pointer.ring.z_index, plank, "at least the dock plank's level, and drawn after the map")
	assert_lt(pointer.ring.z_index, body.z_index, "under a body")

	rig.free()





func _o07b7a81a(sheet: String, coords: Vector2i) -> int:
	var tiles: TileSet = load(_o21978a5d) as TileSet

	for index in tiles.get_source_count():
		var source: TileSetAtlasSource = tiles.get_source(tiles.get_source_id(index)) as TileSetAtlasSource

		if source != null and source.texture != null and source.texture.resource_path.ends_with(sheet):
			return source.get_tile_data(coords, 0).z_index

	fail_test("no sheet %s in the tile set" % sheet)

	return 0



func _ofbcfe2db() -> void :
	var pointer: Pointer = (load(_od4ab208f[0]) as PackedScene).instantiate() as Pointer
	var centre: Vector2 = Vector2(400, 300)
	var view: Vector2 = Vector2(800, 450)

	add_child_autofree(pointer)

	pointer._o4daa5d97(false)

	pointer.original_position = centre + Vector2(0, view.y / 2 - 8)
	pointer.update(centre, view)

	assert_false(pointer.clipped, "a target just above the bottom is on screen")
	assert_true(pointer.ring.visible, "and has its ring")

	pointer.original_position = centre + Vector2(0, view.y / 2 + 20)
	pointer.update(centre, view)

	assert_true(pointer.clipped, "one past the bottom gets the edge arrow")

	pointer.original_position = centre - Vector2(0, view.y / 2 - 10)
	pointer.update(centre, view)

	assert_true(pointer.clipped, "one with no room above it for the arrow gets the edge arrow")




func _o0f2311eb() -> void :
	var view: Rect2 = Rect2(0, 0, 800, 450)
	var reach: float = Pointer._o6e345734 + Pointer._o6a2a845d

	var right: Transform2D = Pointer._o8269b6c9(view, Vector2(2000, 225), [])

	assert_eq(right.origin, Vector2(view.end.x - reach, 225), "on the right edge, level with the target")
	assert_almost_eq(rad_to_deg(right.get_rotation()), -90.0, 0.01, "pointing right")

	var bottom: Transform2D = Pointer._o8269b6c9(view, Vector2(400, 1200), [])

	assert_eq(bottom.origin, Vector2(400, view.end.y - reach), "on the bottom edge, below the middle")
	assert_almost_eq(rad_to_deg(bottom.get_rotation()), 0.0, 0.01, "pointing down")

	var corner: Transform2D = Pointer._o8269b6c9(view, Vector2(5000, 5000), [])

	assert_true(view.has_point(corner.origin), "a far corner keeps the arrow on screen")
	assert_almost_eq(corner.origin.y, view.end.y - reach, 0.01, "at the very edge")



func _o83f13cac() -> void :
	var view: Rect2 = Rect2(0, 0, 800, 450)
	var reach: float = Pointer._o6e345734 + Pointer._o6a2a845d
	var target: Vector2 = Vector2(2000, 225)


	var sidebar: Rect2 = Rect2(700, 150, 100, 150)
	var slid: Transform2D = Pointer._o8269b6c9(view, target, [sidebar])

	assert_eq(slid.origin.x, view.end.x - reach, "still on the right edge")
	assert_true(slid.origin.y <= sidebar.position.y - Pointer._o7bc3e9f8 - Pointer._oe42dac3a
		or slid.origin.y >= sidebar.end.y + Pointer._o7bc3e9f8 + Pointer._oe42dac3a, "clear of the sidebar")


	var inventory: Rect2 = Rect2(600, 0, 200, 450)
	var round_corner: Transform2D = Pointer._o8269b6c9(view, Vector2(2000, 300), [inventory])

	assert_almost_eq(rad_to_deg(round_corner.get_rotation()), 0.0, 0.01, "onto the bottom edge")
	assert_eq(round_corner.origin.y, view.end.y - reach, "at its very edge")
	assert_true(round_corner.origin.x <= inventory.position.x - Pointer._o7bc3e9f8 - Pointer._oe42dac3a, "beside the inventory")



func _o8939c6d5() -> void :
	var pointer: Pointer = (load(_od4ab208f[0]) as PackedScene).instantiate() as Pointer
	var dog: Node2D = Node2D.new()
	var centre: Vector2 = Vector2(400, 225)
	var view: Vector2 = Vector2(800, 450)

	add_child_autofree(pointer)
	add_child_autofree(dog)

	pointer._o4daa5d97(false)
	pointer.follow(dog)

	dog.global_position = centre + Vector2(100, 0)
	pointer.update(centre, view, [], false)

	assert_true(pointer.visible, "over the dog on screen")
	assert_eq(pointer.position, dog.global_position - Vector2(0, MapParser.tile_size), "a tile above it")
	assert_false(pointer.ring.visible, "with no ring")


	var half_frame: float = pointer._o781cf218().x / 2

	dog.global_position = Vector2(centre.x + view.x / 2 - half_frame + Pointer._o78deb6e4 / 2, centre.y)
	pointer.update(centre, view, [], false)

	assert_true(pointer.visible, "a step past the edge it stays over the dog")

	dog.global_position = centre + Vector2(1000, 0)
	pointer.update(centre, view, [], false)

	assert_false(pointer.visible, "off screen it hides rather than stand on the edge")

	pointer.update(centre, view, [], true)

	assert_true(pointer.visible, "where edge arrows are allowed it stands on the edge")
	assert_eq(pointer.position.x, centre.x + view.x / 2 - Pointer._o6e345734 - Pointer._o6a2a845d, "at the right edge")

	pointer._o6981c49b()

	assert_false(pointer.visible, "stood down, it hides")



func _o9991a84e() -> void :
	var world: Node = (load(_od4ab208f[0]) as PackedScene).instantiate()
	var interface: Node = (load(_od4ab208f[1]) as PackedScene).instantiate()
	var world_sheet: Texture2D = (world.get_node("Sprite") as Sprite2D).texture
	var interface_sheet: Texture2D = (interface.get_node("Sprite") as Sprite2D).texture

	assert_ne(interface_sheet.resource_path, world_sheet.resource_path, "not the world arrow's sheet")
	assert_eq(interface_sheet.get_size(), world_sheet.get_size(), "the same frames")

	world.free()
	interface.free()
