extends GutTest













var fixtures: Dictionary = {}






const _of1e8e9c6: String = "res://tests/fixtures/autotile_fixtures.json"


const _o0cc5d753: String = "#"






func before_all() -> void :
	fixtures = JSON.parse_string(FileAccess.get_file_as_string(_of1e8e9c6))






func build_grid(test: Dictionary, origin: Vector2i) -> Callable:
	var ground: Dictionary = {}
	var structure: Dictionary = {}

	for y in test.ground.size():
		var ground_row: String = test.ground[y]
		var structure_row: String = test.structure[y]

		for x in ground_row.length():
			var cell: Vector2i = origin + Vector2i(x, y)

			ground[cell] = Autotile._od4f002b4 if ground_row[x] == _o0cc5d753 else str(fixtures.legend.get(ground_row[x], ""))
			structure[cell] = str(fixtures.legend.get(structure_row[x], ""))

	return func(plane: int, cell: Vector2i) -> String:
		return ground.get(cell, "") if plane == Enums.AutotilePlane.Ground else structure.get(cell, "")





func describe(stack: Dictionary) -> String:
	var tokens: PackedStringArray = []

	for contribution in stack.contributions:
		tokens.append("%s%s%d" % [contribution.material, "^" if contribution.overhead else ":", contribution.slot])


	if stack.collision:
		tokens.append("!")

	return " ".join(tokens)

func _o40e86ada() -> void :
	var mismatches: Array[String] = []
	var cells: int = 0

	assert_false(fixtures.get("cases", []).is_empty(), "the fixtures hold cases")

	for test in fixtures.cases:
		var origin: Vector2i = Vector2i(int(test.origin[0]), int(test.origin[1])) if test.has("origin") else Vector2i.ZERO
		var grid: Callable = build_grid(test, origin)

		for y in test.ground.size():
			for x in str(test.ground[y]).length():
				var expected: String = str(test.expect.get("%d,%d" % [x, y], ""))
				var actual: String = describe(Autotile.resolve(grid, origin + Vector2i(x, y), fixtures.materials))

				cells += 1


				if expected != actual:
					mismatches.append("%s at %d,%d: expected '%s' but was '%s'" % [test.name, x, y, expected, actual])

	gut.p("%d cases, %d cells" % [fixtures.cases.size(), cells])

	assert_eq(mismatches, [] as Array[String])

func _o42df9dcd() -> void :
	var slots: PackedInt32Array = Autotile._oe29485ee()
	var distinct: Dictionary = {}

	for slot in slots:
		distinct[slot] = true

	assert_eq(slots.size(), 256)
	assert_eq(distinct.size(), 47)
	assert_eq(slots[Autotile._o733e15ff], 46)
	assert_eq(slots[Autotile._o485041a8 | Autotile._oc357c817], slots[Autotile._o485041a8], "a corner without both edges does not count")

func _ob5154400() -> void :
	for cell in [Vector2i(-3, 7), Vector2i(5, -11), Vector2i(-8, -8)]:
		assert_between(Autotile.get_variant(cell, 4), 0, 3, "a floored modulo, as the server takes")
		assert_between(Autotile.get_variant(cell, 3), 0, 2)

func _oefab849b() -> void :
	var cells: Array[Vector2i] = Autotile._o9c964d45(Vector2i(10, 10))

	assert_eq(cells.size(), 12)
	assert_has(cells, Vector2i(9, 8), "two rows up, where the north wall draws its overhang")
	assert_has(cells, Vector2i(11, 11), "one row down")
	assert_does_not_have(cells, Vector2i(10, 12))

func _o2f370b5d() -> void :
	var materials: Dictionary = Utils._ob58b19fc

	assert_eq(Autotile.get_tile_id({"material": "oak_wall", "slot": 16}, materials), int(materials.oak_wall.tile) + 16)
	assert_eq(Autotile.get_plane("floor"), Enums.AutotilePlane.Ground)
	assert_eq(Autotile.get_plane("window"), Enums.AutotilePlane.Structure)
