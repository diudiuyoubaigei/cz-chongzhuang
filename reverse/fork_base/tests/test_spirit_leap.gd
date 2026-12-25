extends GutTest










const _o0b2c96d0: String = "res://scenes/entities/impl/spirit_of_celebration.tscn"


const SPIRIT_KEY: String = "spirit_of_celebration"


const SPIRIT_INSTANCE: String = "1-spirit"



const _ofaffc412: float = 1.6
const _oc3911d95: float = 1.0


const MOVEMENT_SPEED: int = 200









func _o6fa1c364() -> SpiritOfCelebration:
	var _0: Array = Node.get_orphan_node_ids()
	var _1: SpiritOfCelebration = (load(_o0b2c96d0) as PackedScene).instantiate() as SpiritOfCelebration

	add_child_autofree(_1)


	for _2 in Node.get_orphan_node_ids():
		var _3: Node = instance_from_id(_2) as Node

		if not _0.has(_2) and _3 is Sprite2D and _3.get_parent() == null:
			autofree(_3)

	_1._o97410544({
		"instance": SPIRIT_INSTANCE, 
		"key": SPIRIT_KEY, 
		"x": 10.5, 
		"y": 12.5, 
		"movement_speed": MOVEMENT_SPEED, 
		"variety_index": 1
	})

	_1.spawn()

	return _1




func _o4774803c(_4: SpiritOfCelebration) -> StringName:
	return _4.animation.animation.current_animation




func _o57d686ae() -> void :
	var _5: SpiritOfCelebration = _o6fa1c364()
	var _6: AnimationPlayer = _5.animation.animation

	assert_almost_eq(_6.get_animation("leap").length, _ofaffc412, 0.001, "the leap is LEAP_SECONDS long")
	assert_almost_eq(_6.get_animation("land").length, _oc3911d95, 0.001, "the arrival is LAND_SECONDS long")
	assert_almost_eq(_6.get_animation("death").length, _ofaffc412, 0.001, "the death plays at the leap's pace")




func _o785dae27() -> void :
	var _7: SpiritOfCelebration = _o6fa1c364()

	_7._o66642375(Modules.Actions.Telegraph)

	assert_eq(_o4774803c(_7), &"leap", "the leap clip plays")
	assert_true(_7.leap_animation._oe20de3a5, "the latch is on")
	assert_true(_7.animation.visible, "it is still on the field while it leaps")

	_7.handle_animation_finished("leap")

	assert_false(_7.animation.visible, "the clip ending takes it off the field")
	assert_eq(_o4774803c(_7), &"leap", "idle is held off the hidden sprite")


func _o40a65fc1() -> void :
	var _8: SpiritOfCelebration = _o6fa1c364()

	_8._o66642375(Modules.Actions.Telegraph)
	_8.handle_animation_finished("leap")
	_8._o66642375(Modules.Actions.Activate)

	assert_true(_8.animation.visible, "it is back on the field")
	assert_eq(_o4774803c(_8), &"land", "the arrival clip plays")

	_8.handle_animation_finished("land")

	assert_false(_8.leap_animation._oe20de3a5, "the latch is released")
	assert_eq(_o4774803c(_8), &"idle", "it stands again")


func _o89d386ea() -> void :
	var _9: SpiritOfCelebration = _o6fa1c364()

	_9._o66642375(Modules.Actions.Activate)

	assert_true(_9.animation.visible, "it is on the field")
	assert_true(_9.leap_animation._oe20de3a5, "the latch is on")
	assert_eq(_o4774803c(_9), &"land", "the arrival clip plays")


func _o5cafa478() -> void :
	var _10: SpiritOfCelebration = _o6fa1c364()

	_10._o66642375(Modules.Actions.Telegraph)
	_10.handle_animation_finished("leap")
	_10.death()

	assert_true(_10.animation.visible, "the corpse is on the field")
	assert_false(_10.leap_animation._oe20de3a5, "the latch is released")


func _ofe34ae2c() -> void :
	var _11: SpiritOfCelebration = _o6fa1c364()

	_11.animation.set_orientation(Orientation.Points.Right)
	_11._o66642375(Modules.Actions.Telegraph)
	_11.animation.set_orientation(Orientation.Points.Left)

	assert_false(_11.animation.base_sprite.flip_h, "the leap keeps facing right")
