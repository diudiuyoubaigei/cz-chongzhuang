extends GutTest



















var player: Player


var mob: Entity






const _o20f40944: Vector2i = Vector2i(40, 40)



const _oe7ff2456: Array[Vector2i] = [
	Vector2i(0, -1), Vector2i(1, -1), Vector2i(1, 0), Vector2i(1, 1), 
	Vector2i(0, 1), Vector2i(-1, 1), Vector2i(-1, 0), Vector2i(-1, -1), 
	Vector2i(1, -2), Vector2i(-2, 1)
]








func _o7594f807() -> void :
	player = Player.new()


	autofree(player.light)
	autofree(player)

	player.animation = autofree(CharacterAnimation.new())


	autofree(player.animation.shadow_sprite)
	autofree(player.animation.base_sprite)
	autofree(player.animation.mask_sprite)

	player.grid_position = _o20f40944
	player.position = Vector2(MapParser._o66ae2dbe(_o20f40944))

	mob = autofree(Entity.new())




func place_mob(offset: Vector2i) -> void :
	mob.grid_position = _o20f40944 + offset
	mob.position = Vector2(MapParser._o66ae2dbe(mob.grid_position))







func faces(facing: int, offset: Vector2i) -> bool:
	var axis: Vector2 = Vector2(Orientation._o498becdb(Orientation._o124704dc(Orientation._o24ec3cef(facing))))
	var forward: float = Vector2(offset).dot(axis)

	return forward > 0.0 and absf(Vector2(offset).cross(axis)) <= forward



func _o5a16e0e9() -> void :

	assert_eq(player.animation.orientation, Orientation.Points.Down, "a new rig faces down")

func _o16a8ec2c() -> void :
	for offset in _oe7ff2456:
		place_mob(offset)

		var facing: int = player._od930c0f5(mob)

		assert_true(faces(facing, offset), "a mob at %s is swung at, not %s" % [offset, Orientation.Points.keys()[facing]])

func _o25a60ddc() -> void :

	for offset in _oe7ff2456:
		place_mob(offset)

		player.animation.orientation = Orientation.Points.Down

		assert_true(faces(player._od930c0f5(mob), offset), "the target at %s is faced after a spawn" % offset)

func _o3ac6d4d9() -> void :
	place_mob(Vector2i(0, 1))


	mob.position += Vector2(7.0, -7.0)

	assert_eq(player._od930c0f5(mob), Orientation.Points.Down, "the tile it stands on decides")

func _o56708fc4() -> void :
	place_mob(Vector2i.ZERO)

	mob.position += Vector2(-5.0, 1.0)

	assert_eq(player._od930c0f5(mob), Orientation.Points.Left, "the side it stands on decides")

func _o37864e31() -> void :
	place_mob(Vector2i.ZERO)

	player.animation.orientation = Orientation.Points.Up

	assert_eq(player._od930c0f5(mob), Orientation.Points.Up, "nowhere to turn, so the facing holds")
