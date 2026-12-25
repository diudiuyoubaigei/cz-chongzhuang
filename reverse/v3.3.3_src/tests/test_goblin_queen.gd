extends GutTest










const _o081e4e5b: String = "res://scenes/entities/impl/goblin_queen.tscn"


const QUEEN_INSTANCE: String = "1-queen"


const _odf656f0a: Dictionary = {
	"spawn": 0.6, "staff": 1.6, "hammer": 2.1, "slam": 1.4, "slam_break": 1.4, "wand": 1.5
}


const _o0f0d1432: float = 0.6
const _oc134d51c: int = 63
const _o66d210bc: int = 71


const LANDING: Vector2i = Vector2i(55, 909)


const MOVEMENT_SPEED: int = 200









func _o720e9dd5() -> GoblinQueen:
	var known: Array = Node.get_orphan_node_ids()
	var queen: GoblinQueen = (load(_o081e4e5b) as PackedScene).instantiate() as GoblinQueen

	add_child_autofree(queen)


	for id in Node.get_orphan_node_ids():
		var stray: Node = instance_from_id(id) as Node

		if not known.has(id) and stray is Sprite2D and stray.get_parent() == null:
			autofree(stray)

	queen._o97410544({
		"instance": QUEEN_INSTANCE, 
		"key": "goblin_queen", 
		"x": 10.5, 
		"y": 12.5, 
		"movement_speed": MOVEMENT_SPEED
	})

	queen.spawn()

	return queen




func _o4774803c(queen: GoblinQueen) -> StringName:
	return queen.animation.animation.current_animation






func _o301fca04(queen: GoblinQueen, clip: String, time: float) -> int:
	var animation: Animation = queen.animation.animation.get_animation(clip)

	return int(animation.value_track_interpolate(0, time))




func _o57d686ae() -> void :
	var queen: GoblinQueen = _o720e9dd5()

	for clip in _odf656f0a:
		assert_almost_eq(queen.animation.animation.get_animation(clip).length, _odf656f0a[clip], 0.001, clip + " runs as long as the server waits")


func _o1800bfbe() -> void :
	var queen: GoblinQueen = _o720e9dd5()

	assert_eq(_o301fca04(queen, "slam", _o0f0d1432), _oc134d51c, "the slam hits the ground at the impact")
	assert_eq(_o301fca04(queen, "slam_break", _o0f0d1432), _o66d210bc, "and so does the breaking one")


func _o0bf68f5a() -> void :
	var queen: GoblinQueen = _o720e9dd5()

	assert_eq(queen.artwork_row, GoblinQueen._o5748fef1, "her standing row is measured")




func _o768ae519() -> void :
	var queen: GoblinQueen = _o720e9dd5()

	queen.play_clip("hammer")
	queen.handle_animation_finished("hammer")

	assert_false(queen.animation.visible, "the hammer ends with her gone")

	queen.play_clip("slam")

	assert_true(queen.animation.visible, "the slam brings her back")
	assert_eq(_o4774803c(queen), &"slam", "on the slam")


func _of2bde52a() -> void :
	var queen: GoblinQueen = _o720e9dd5()

	queen.play_clip("slam")
	queen.handle_animation_finished("slam")
	queen.play_clip("slam")

	assert_eq(_o4774803c(queen), &"slam", "the second slam plays")
	assert_almost_eq(queen.animation.animation.current_animation_position, 0.0, 0.001, "from its first frame")


func _o2653846e() -> void :
	var queen: GoblinQueen = _o720e9dd5()

	queen.play_clip("staff")

	assert_true(queen.queen_animation._oe20de3a5, "the sequence holds the sprite")

	queen.handle_animation_finished("staff")

	assert_eq(_o4774803c(queen), &"staff_loop", "the loop follows the build-up")

	queen.play_clip("idle")

	assert_false(queen.queen_animation._oe20de3a5, "idle releases her")
	assert_eq(_o4774803c(queen), &"idle", "and she idles")



func _o72cce010() -> void :
	var queen: GoblinQueen = _o720e9dd5()
	var start: Vector2i = queen.grid_position

	queen.play_clip("wand")

	assert_true(queen._odcfc6ae2(LANDING), "the move is held while the drag plays")
	assert_eq(queen.grid_position, start, "she has not moved mid-clip")

	queen.handle_animation_finished("wand")

	assert_eq(queen.grid_position, LANDING, "she lands once the clip is done")
	assert_false(queen.animation.visible, "hidden as she arrives")


func _o780d1418() -> void :
	var queen: GoblinQueen = _o720e9dd5()

	assert_false(queen._odcfc6ae2(LANDING), "nothing to wait for while she idles")


func _o0dd6b451() -> void :
	var queen: GoblinQueen = _o720e9dd5()

	queen.play_clip("wand")
	queen.handle_animation_finished("wand")
	queen.death()

	assert_true(queen.animation.visible, "she is back on the field to die")
	assert_eq(_o4774803c(queen), &"death", "on the death clip")
