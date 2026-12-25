extends GutTest











const _o0e7722d3: String = "res://scenes/entities/impl/runaway_sleigh.tscn"


const SLEIGH_KEY: String = "runaway_sleigh"
const SLEIGH_INSTANCE: String = "1-sleigh"


const _ofaffc412: float = 1.6
const _oc3911d95: float = 1.0


const _oe5ea2d3d: String = "res://images/sprites/bosses/spirit_of_celebration.png"






func _o8d502f94() -> void :
	Resources._o23418237.erase(SLEIGH_KEY)


func _o74f711a7() -> LeapingBoss:
	var known: Array = Node.get_orphan_node_ids()
	var sleigh: LeapingBoss = (load(_o0e7722d3) as PackedScene).instantiate() as LeapingBoss

	add_child_autofree(sleigh)


	for id in Node.get_orphan_node_ids():
		var stray: Node = instance_from_id(id) as Node

		if not known.has(id) and stray is Sprite2D and stray.get_parent() == null:
			autofree(stray)

	sleigh._o97410544({
		"instance": SLEIGH_INSTANCE, 
		"key": SLEIGH_KEY, 
		"x": 10.5, 
		"y": 12.5, 
		"movement_speed": 200, 
		"variety_index": 1
	})

	sleigh.spawn()

	return sleigh


func _o497afe91() -> void :
	var sleigh: LeapingBoss = _o74f711a7()

	assert_not_null(sleigh, "the scene root is a LeapingBoss")
	assert_true(sleigh.animation is RunawaySleighAnimation, "drawn by the sleigh animation")


func _o57d686ae() -> void :
	var player: AnimationPlayer = _o74f711a7().animation.animation

	for clip in ["idle", "walk", "leap", "land", "death"]:
		assert_true(player.has_animation(clip), "the scene authors %s" % clip)

	assert_almost_eq(player.get_animation("leap").length, _ofaffc412, 0.001, "the leap")
	assert_almost_eq(player.get_animation("land").length, _oc3911d95, 0.001, "the arrival")


func _oac626181() -> void :
	var sleigh: LeapingBoss = _o74f711a7()

	sleigh._o66642375(Modules.Actions.Telegraph)

	assert_eq(sleigh.animation.animation.current_animation, &"leap", "the leap plays")
	assert_true(sleigh.leap_animation._oe20de3a5, "under the latch")

	sleigh.handle_animation_finished("leap")

	assert_false(sleigh.animation.visible, "off the field")

	sleigh._o66642375(Modules.Actions.Activate)

	assert_true(sleigh.animation.visible, "back on the field")
	assert_eq(sleigh.animation.animation.current_animation, &"land", "on the arrival clip")

	sleigh.handle_animation_finished("land")

	assert_false(sleigh.leap_animation._oe20de3a5, "the latch is released")


func _o4228444e() -> void :
	var reference: String = MarkerConstants._oa12ec983 + SLEIGH_KEY

	assert_eq(Resources._od60713cb(reference), Resources._of790dd8f(SLEIGH_KEY), "no pin: the portrait path")

	Resources._o23418237[SLEIGH_KEY] = _oe5ea2d3d

	assert_eq(Resources._od60713cb(reference), load(_oe5ea2d3d), "its own pin")
