extends GutTest


















const _o6c551ed1: Array[int] = [
	Orientation.Points.Up, Orientation.Points.UpRight, Orientation.Points.Right, 
	Orientation.Points.DownRight, Orientation.Points.Down, Orientation.Points.DownLeft, 
	Orientation.Points.Left, Orientation.Points.UpLeft
]














func _obfb1180c() -> FishingCast:
	var cast: FishingCast = autofree(FishingCast.new())
	var player: Player = autofree(Player.new())


	autofree(player.light)

	cast.player = player

	return cast




func _oac57ae67() -> float:
	return FishingConstants._o40ce3fc3 * MapParser.tile_size



func _o90dd30dd() -> void :

	assert_true(_obfb1180c().last_aim_offset.is_zero_approx(), "nothing is remembered before a cast")

func _ocf0b6016() -> void :
	var cast: FishingCast = _obfb1180c()
	var reach: float = _oac57ae67()

	for facing in _o6c551ed1:
		var offset: Vector2 = cast._ode837105(facing, reach)

		assert_almost_eq(offset.length(), reach, 0.001, "facing %d seeds at the full reach" % facing)

func _o0df8f2ca() -> void :
	var cast: FishingCast = _obfb1180c()

	for facing in _o6c551ed1:
		var offset: Vector2 = cast._ode837105(facing, _oac57ae67())
		var wanted: Vector2 = Vector2(Orientation._o498becdb(facing))


		assert_almost_eq(offset.angle(), wanted.angle(), 0.0001, "facing %d keeps its bearing" % facing)

func _o6e8bd0fd() -> void :
	var cast: FishingCast = _obfb1180c()

	cast.player.position = Vector2(480.0, 320.0)

	cast._oa45013c0(cast.player.position + Vector2(64.0, -32.0))

	assert_eq(cast.aim_point, Vector2(544.0, 288.0), "the arc points where it was told")
	assert_eq(cast.last_aim_offset, Vector2(64.0, -32.0), "the memory is an offset, not a point")



	cast.player.position = Vector2(96.0, 800.0)

	assert_eq(cast.player.position + cast.last_aim_offset, Vector2(160.0, 768.0), 
		"the remembered aim re-anchors on the caster instead of staying put")

func _o9dc06305() -> void :
	var cast: FishingCast = _obfb1180c()

	cast._o7faf5511 = FishingCast._oeba1b922



	cast._o8d35afde(FishingCast._oeba1b922 * 0.5)

	assert_gt(cast._o7faf5511, 0.0, "the arc holds while the beat is still running")

	cast._o8d35afde(FishingCast._oeba1b922)

	assert_lte(cast._o7faf5511, 0.0, "the beat runs out and the rod lets go")

	var spent: float = cast._o7faf5511

	cast._o8d35afde(1.0)

	assert_eq(cast._o7faf5511, spent, "a spent beat stops counting instead of throwing every frame")

func _o0154ae5e() -> void :



	assert_gte(FishingCast._oeba1b922, ClickMarker._occaf4295, "long enough to be seen")
	assert_lt(FishingCast._oeba1b922, Floater._o153cd4bd * 0.5, "short enough to stay an answer")
