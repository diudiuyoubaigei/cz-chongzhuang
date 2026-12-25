extends GutTest













var saved_definitions: Dictionary = {}






const _o54f2db20: Array[int] = [2, 5, 7, 10, 12]


const _oba80e61d: Array[float] = [0.0, 0.004, 0.006, 0.137, 0.4949, 0.505, 0.75, 0.994, 0.999]


const _o096f8ca5: int = 36


const _o4f4b4e61: Vector2 = Vector2(328.0, 271.0)







func _o7594f807() -> void :
	saved_definitions = Utils.ability_definitions

	var abilities: Array = []

	for cast_range in _o54f2db20:
		abilities.append({"key": ability_key(cast_range), "type": "ACTIVE_AOE_GROUND", "castRange": cast_range})

	Utils.ability_definitions = {"abilities": abilities}
	Utils.ability_index.clear()

func _o8d502f94() -> void :
	Utils.ability_definitions = saved_definitions
	Utils.ability_index.clear()


func ability_key(cast_range: int) -> String:
	return "reach_" + str(cast_range)



func _o24423bfb(origin_tiles: Vector2, target_tiles: Vector2, cast_range: int) -> bool:
	var origin_x: float = roundf(origin_tiles.x * 100.0) / 100.0
	var origin_y: float = roundf(origin_tiles.y * 100.0) / 100.0
	var dx: float = target_tiles.x - origin_x
	var dy: float = target_tiles.y - origin_y

	return sqrt(dx * dx + dy * dy) <= float(cast_range)


func _o0fe79bc2(cast_range: int, distance: float) -> int:
	var rejected: int = 0

	for fraction_x in _oba80e61d:
		for fraction_y in _oba80e61d:
			var origin: Vector2 = _o4f4b4e61 + Vector2(fraction_x, fraction_y)

			for step in _o096f8ca5:
				var direction: Vector2 = Vector2.from_angle(TAU * float(step) / float(_o096f8ca5))

				if not _o24423bfb(origin, origin + direction * distance, cast_range):
					rejected += 1

	return rejected



func _oa0ef436d() -> void :
	for cast_range in _o54f2db20:
		var limit: float = AbilityCatalog._o0f8693a4(ability_key(cast_range))

		assert_lt(limit, float(cast_range), "limit inside the range for %d" % cast_range)
		assert_almost_eq(limit, cast_range - AbilityCatalog._obf00418a, 1e-06)

func _ocdc49641() -> void :
	var expected: float = Modules._o9e538697.MAX_ABILITY_CAST_RANGE - AbilityCatalog._obf00418a

	assert_almost_eq(AbilityCatalog._o0f8693a4("missing"), expected, 1e-06)

func _obdfec4eb() -> void :


	var rejected: int = 0

	for cast_range in _o54f2db20:
		rejected += _o0fe79bc2(cast_range, float(cast_range))

	assert_gt(rejected, 0, "the sweep must reproduce the rejection the margin exists for")

func _oc1fed641() -> void :
	for cast_range in _o54f2db20:
		var limit: float = AbilityCatalog._o0f8693a4(ability_key(cast_range))

		assert_eq(_o0fe79bc2(cast_range, limit), 0, "no rejection at the limit for %d" % cast_range)

func _o242d4470() -> void :
	var key: String = ability_key(5)
	var origin: Vector2 = _o4f4b4e61 + Vector2(0.25, 0.75)
	var near: Vector2 = origin + Vector2(2.0, -1.0)
	var far: Vector2 = origin + Vector2(6.0, 8.0)
	var limited: Vector2 = AbilityCatalog._o53a079af(key, origin, far)

	assert_eq(AbilityCatalog._o53a079af(key, origin, near), near, "an aim inside the limit is untouched")
	assert_almost_eq(origin.distance_to(limited), AbilityCatalog._o0f8693a4(key), 0.0001)
	assert_almost_eq((limited - origin).angle(), (far - origin).angle(), 0.0001)
	assert_true(_o24423bfb(origin, limited, 5), "the limited aim passes the gate")

func _o397e2f56() -> void :
	var player: Player = autofree(Player.new())
	var reticle: AimReticle = add_child_autofree(AimReticle.new())


	autofree(player.light)
	var tile: float = float(MapParser.tile_size)
	var limit: float = AbilityCatalog._o0f8693a4(ability_key(5))

	reticle.initialize(player)
	player.global_position = (_o4f4b4e61 + Vector2(0.137, 0.505)) * tile
	reticle.global_position = player.global_position + Vector2(1.0, 0.6).normalized() * 12.0 * tile

	reticle._o7e92db27(limit)

	assert_true(reticle._o53d1b7f4, "a reticle pushed past the limit is pinned")
	assert_almost_eq(reticle.global_position.distance_to(player.global_position) / tile, limit, 0.001)
	assert_true(_o24423bfb(player.global_position / tile, reticle._o64c6567d() / tile, 5))

	reticle.global_position = player.global_position + Vector2(tile, 0.0)
	reticle._o7e92db27(limit)

	assert_false(reticle._o53d1b7f4, "a reticle inside the limit is left alone")
