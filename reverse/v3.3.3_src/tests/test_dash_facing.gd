extends GutTest










const _oa07efba3: String = "res://scenes/entities/mob.tscn"


const BOAR_KEY: String = "tutorialboar"


const LANDING: Vector2i = Vector2i(1676, 76)
const _o9f1501ba: Vector2i = Vector2i(1676, 70)






func _o8d4c66c0() -> void :
	var _0: Mob = _o7ddbe2a1("1-boar")
	var _1: Mob = _o7ddbe2a1("1-player")

	_0.grid_position = LANDING
	_1.grid_position = _o9f1501ba
	_0.set_orientation(Orientation.Points.Down)
	_0.movement_controller.dashing = true

	_0._ob0064c54(_1)

	assert_eq(_0.animation.orientation, Orientation.Points.Down, "the charge still faces down its lane")


func _o2ed23f39() -> void :
	var _2: Mob = _o7ddbe2a1("1-boar")
	var _3: Mob = _o7ddbe2a1("1-player")

	_2.grid_position = LANDING
	_3.grid_position = _o9f1501ba
	_2.set_orientation(Orientation.Points.Down)

	_2._ob0064c54(_3)

	assert_eq(_2.animation.orientation, Orientation.Points.Up, "it turns to the target above it")




func _o7ddbe2a1(_4: String) -> Mob:
	var _5: Mob = (load(_oa07efba3) as PackedScene).instantiate() as Mob

	add_child_autofree(_5)

	_5._o97410544({"instance": _4, "key": BOAR_KEY, "x": 10.5, "y": 12.5, "movement_speed": 400})
	_5.spawn()
	_5._o6271739c(Modules.MovementMode.Hybrid, null)

	return _5
