extends GutTest












const _od4ab208f: Array[String] = [
	"res://scenes/entities/decoration.tscn", 
	"res://scenes/entities/character.tscn", 
	"res://scenes/entities/chest.tscn", 
	"res://scenes/entities/item.tscn", 
	"res://scenes/entities/tree.tscn", 
	"res://scenes/entities/rock.tscn", 
	"res://scenes/entities/bush.tscn", 
	"res://scenes/entities/fish_spot.tscn", 
	"res://scenes/entities/boat.tscn"
]








func _o4b854dd3(root: Node) -> Array[Area2D]:
	var areas: Array[Area2D] = []

	for child in root.get_children():

		if child is Area2D:
			areas.append(child as Area2D)

	return areas


func _o313e308a() -> void :
	for path in _od4ab208f:
		var root: Node = autofree((load(path) as PackedScene).instantiate())
		var areas: Array[Area2D] = _o4b854dd3(root)

		assert_false(areas.is_empty(), "%s has a pick area" % path)

		for area in areas:
			assert_ne(area.collision_layer & Player._ofe719a4a, 0, "%s is on the detector layer" % path)
			assert_eq(area.collision_mask, 0, "%s watches nothing itself" % path)


func _of2fb58b9() -> void :
	var decoration: Decoration = (load("res://scenes/entities/decoration.tscn") as PackedScene).instantiate() as Decoration
	var detector: Area2D = Area2D.new()
	var shape: CollisionShape2D = CollisionShape2D.new()
	var circle: CircleShape2D = CircleShape2D.new()

	circle.radius = Player._od6a284b0
	shape.shape = circle

	detector.collision_layer = 0
	detector.collision_mask = Player._ofe719a4a
	detector.add_child(shape)

	add_child_autofree(decoration)
	add_child_autofree(detector)

	await wait_physics_frames(3)

	assert_true(detector.get_overlapping_areas().has(decoration.interaction_area), "the decoration is picked up")
