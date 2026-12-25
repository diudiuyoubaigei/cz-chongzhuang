extends GutTest













var controller: EntityController
var router: EntityInputRouter
var tree: NPC


var saved_touch: bool = false






const _o21ba5ce7: Vector2i = Vector2i(169, 55)
const _od9d94127: Vector2i = Vector2i(4, 3)


const _of41c9e76: String = "winterlight_tree"
const _o1addd762: String = "winterlight_lantern_post"






func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	Platform._o8fc0f70e = true

	controller = EntityController.new()
	add_child_autofree(controller)

	router = EntityInputRouter.new()
	controller.add_child(router)

	tree = _oad0ab8a4("npc-tree", _of41c9e76, _o21ba5ce7, _od9d94127)


func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch


func _o946b0167() -> void :
	var covered: Rect2 = _of6fa4841(tree)

	assert_gt(_o4e0f22db(tree).size.y, 100.0, "the sheet is the tree's, drawn four tiles above its base")

	assert_true(tree.interaction_shape.shape is RectangleShape2D, "boxed, not capped")
	assert_true(covered.grow(0.01).encloses(_o4e0f22db(tree)), "over all of the art")
	assert_true(covered.grow(0.01).encloses(tree._of57b9172()), "over every tile it stands on")


func _o502cb422() -> void :
	var footprint: Rect2i = tree.get_footprint()
	var local: Rect2 = tree._of57b9172()

	assert_true(tree._off32b64d(), "it spans tiles")
	assert_eq(footprint, Rect2i(_o21ba5ce7.x, _o21ba5ce7.y - _od9d94127.y + 1, _od9d94127.x, _od9d94127.y), "up and right from the anchor")
	assert_eq(Rect2(tree.position + local.position, local.size), Rect2(Vector2(footprint.position * MapParser.tile_size), Vector2(footprint.size * MapParser.tile_size)), "the same tiles in pixels")


func _o8f4b2b4b() -> void :
	await wait_physics_frames(2)

	var footprint: Rect2i = tree.get_footprint()

	for x in range(footprint.position.x, footprint.end.x):
		for y in range(footprint.position.y, footprint.end.y):
			assert_has(router._oa20d60a8(_obb874b47(Vector2i(x, y))), tree, "tile " + str(Vector2i(x, y)))

	var art: Rect2 = _o4e0f22db(tree)

	assert_has(router._oa20d60a8(tree.position + Vector2(art.get_center().x, art.position.y + 2.0)), tree, "the top of the canopy")


func _oe59c63ab() -> void :
	await wait_physics_frames(2)

	var footprint: Rect2i = tree.get_footprint()
	var ring: Rect2i = footprint.grow(1)

	for x in range(ring.position.x, ring.end.x):
		for y in range(ring.position.y, ring.end.y):
			var tile: Vector2i = Vector2i(x, y)


			if footprint.has_point(tile):
				continue

			assert_true(_o2ee981e7(tile), "from " + str(tile))


func _oa8e7bc9d() -> void :
	await wait_physics_frames(2)

	var footprint: Rect2i = tree.get_footprint()

	assert_false(_o2ee981e7(Vector2i(footprint.position.x + 1, footprint.end.y + 1)), "south")
	assert_false(_o2ee981e7(Vector2i(footprint.position.x - 2, footprint.position.y + 1)), "west")
	assert_false(_o2ee981e7(Vector2i(footprint.end.x + 1, footprint.position.y + 1)), "east")


func _o67b52091() -> void :
	var lantern: NPC = _oad0ab8a4("npc-lantern", _o1addd762, _o21ba5ce7 + Vector2i(8, 0), Vector2i.ONE)
	var covered: Rect2 = _of6fa4841(lantern)

	assert_false(lantern._off32b64d(), "one tile")
	assert_true(lantern.interaction_shape.shape is RectangleShape2D, "boxed")
	assert_true(covered.grow(0.01).encloses(_o4e0f22db(lantern)), "over all of the art")
	assert_true(covered.grow(0.01).encloses(lantern._of57b9172()), "over its tile")




func _o664d7cf0() -> void :
	var footprint: Rect2i = tree.get_footprint()
	var ring: Rect2i = footprint.grow(1)

	for x in range(ring.position.x, ring.end.x):
		for y in range(ring.position.y, ring.end.y):
			if not footprint.has_point(Vector2i(x, y)):
				assert_true(InteractionHandler._ofd091865(footprint, Vector2i(x, y)), "the ring " + str(Vector2i(x, y)))

	var south: Vector2i = Vector2i(footprint.position.x + 1, footprint.end.y + 1)
	var west: Vector2i = Vector2i(footprint.position.x - 2, footprint.position.y + 1)
	var east: Vector2i = Vector2i(footprint.end.x + 1, footprint.position.y + 1)
	var north: Vector2i = Vector2i(footprint.position.x + 1, footprint.position.y - 2)

	for tile in [south, west, east, north]:
		assert_true(InteractionHandler._ofd091865(footprint, tile), "one tile of ground off " + str(tile))
		assert_false(InteractionHandler._ofd091865(footprint, tile + (tile - footprint.get_center()).sign()), "two off " + str(tile))


func _oad0ab8a4(instance: String, key: String, anchor: Vector2i, size: Vector2i) -> NPC:
	var npc: NPC = (load("res://scenes/entities/npc.tscn") as PackedScene).instantiate() as NPC

	controller.add_child(npc)

	npc._o97410544({
		"instance": instance, 
		"key": key, 
		"x": anchor.x + 0.5, 
		"y": anchor.y + 0.5, 
		"movement_speed": 0, 
		"width": size.x, 
		"height": size.y
	})

	return npc


func _of6fa4841(character: Character) -> Rect2:
	var box: RectangleShape2D = character.interaction_shape.shape as RectangleShape2D
	var centre: Vector2 = character.interaction_area.position + character.interaction_shape.position

	return Rect2(centre - box.size / 2.0, box.size)


func _o4e0f22db(character: Character) -> Rect2:
	var sprite: Sprite2D = character.animation.base_sprite
	var bounds: Rect2 = character.measure_artwork_bounds()

	return Rect2(sprite.get_relative_transform_to_parent(character).origin + sprite.offset + bounds.position, bounds.size)


func _obb874b47(tile: Vector2i) -> Vector2:
	return (Vector2(tile) + Vector2(0.5, 0.5)) * MapParser.tile_size


func _o2ee981e7(tile: Vector2i) -> bool:
	var detector: CapsuleShape2D = CapsuleShape2D.new()

	detector.radius = Player._od6a284b0
	detector.height = Player._o8ccc0bf1

	var params: PhysicsShapeQueryParameters2D = PhysicsShapeQueryParameters2D.new()

	params.shape = detector
	params.transform = Transform2D(0.0, _obb874b47(tile))
	params.collision_mask = Player._ofe719a4a
	params.collide_with_areas = true
	params.collide_with_bodies = false

	for hit in router.get_space().intersect_shape(params, 32):
		if hit.collider == tree.interaction_area:
			return true

	return false
