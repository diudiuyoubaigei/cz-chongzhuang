extends GutTest
















var controller: BuildController


var bag: FixtureBag






const ORIGIN: Vector2i = Vector2i(1580, 520)



const _o43d03c71: Dictionary = {
	"test_floor": {"name": "Test Floor", "level": 1, "type": "ground", "materials": [{"key": "boardoak", "count": 2}]}, 
	"test_wall": {"name": "Test Wall", "level": 1, "type": "wall", "materials": [{"key": "boardoak", "count": 3}]}, 
	"test_kit_floor": {"name": "Test Kit Floor", "level": 1, "type": "ground", "material": "oak_floor", "materials": [{"key": "boardoak", "count": 2}]}, 
	"test_kit_wall": {"name": "Test Kit Wall", "level": 1, "type": "wall", "material": "oak_wall", "materials": []}, 
	"test_kit_high_wall": {"name": "Test Kit High Wall", "level": 50, "type": "wall", "material": "oak_wall", "materials": []}, 
	"test_kit_locked_floor": {"name": "Test Kit Locked Floor", "level": 1, "type": "ground", "material": "oak_floor", "unlockable": true, "materials": []}
}


const _o5d7ffe7d: Dictionary = {
	"test_floor": Vector2i(1, 1), 
	"test_wall": Vector2i(1, 2), 
	"test_kit_floor": Vector2i(1, 1), 
	"test_kit_wall": Vector2i(1, 1), 
	"test_kit_high_wall": Vector2i(1, 1), 
	"test_kit_locked_floor": Vector2i(1, 1)
}


const DECORATIONS: Dictionary = {
	"test_table": {"name": "Test Table", "level": 1, "width": 2, "height": 2, "materials": [{"key": "boardoak", "count": 3}]}, 
	"test_lamp": {"name": "Test Lamp", "level": 1, "width": 1, "height": 1, "materials": [{"key": "boardoak", "count": 1}]}, 
	"test_tall_lamp": {"name": "Test Tall Lamp", "level": 1, "width": 1, "height": 2, "materials": []}, 
	"test_bookcase": {"name": "Test Bookcase", "level": 1, "width": 1, "height": 3, "materials": []}, 
	"test_bed": {"name": "Test Bed", "level": 1, "width": 2, "height": 1, "materials": []}, 
	"test_sconce": {"name": "Test Sconce", "level": 1, "width": 1, "height": 1, "wallMounted": true, "materials": []}, 
	"test_rug": {"name": "Test Rug", "level": 1, "width": 1, "height": 1, "bottomLayer": true, "materials": []}, 
	"test_statue": {"name": "Test Statue", "level": 30, "width": 1, "height": 1, "materials": []}, 
	"test_chest": {"name": "Test Chest", "level": 1, "width": 1, "height": 1, "unlockable": true, "materials": []}, 
	"test_throne": {"name": "Test Throne", "level": 1, "width": 1, "height": 1, "onlyOne": true, "materials": []}, 
	"test_bench": {"name": "Test Bench", "level": 1, "width": 1, "height": 1, "materials": [], "rotations": {"down": {"width": 1, "height": 1}, "right": {"width": 2, "height": 1}}}
}






func _o7594f807() -> void :
	for key in _o43d03c71:
		Utils.piece_definitions[key] = _o43d03c71[key]

	for key in DECORATIONS:
		Utils._o78099ae8[key] = DECORATIONS[key]

	controller = BuildController.new(null)
	controller._o6887f2bd = _o5d7ffe7d.duplicate()

	bag = FixtureBag.new()
	bag.counts = {"boardoak": 10}

	var context: HousingPlacementContext = controller.placement_context


	for x in range(4):
		for y in range(3):
			controller.index_piece({"key": "test_floor", "x": ORIGIN.x + x, "y": ORIGIN.y + y, "layer": 0})

	controller.index_piece({"key": "test_wall", "x": ORIGIN.x, "y": ORIGIN.y - 1, "layer": 1})


	context.decorations.append({"key": "test_table", "x": ORIGIN.x, "y": ORIGIN.y + 2, "rotation": 0, "instance": "table1"})

	context.spawn = ORIGIN + Vector2i(3, 2)
	context.level = 10
	context.unlocked_recipes = []
	context.inventory = bag

func _o8d502f94() -> void :
	for key in _o43d03c71:
		Utils.piece_definitions.erase(key)

	for key in DECORATIONS:
		Utils._o78099ae8.erase(key)

	controller.free()
	bag.free()



func _of0f61a13() -> void :
	assert_eq(controller.validate_piece("test_kit_floor", ORIGIN + Vector2i(5, 0), 0), "")

func _od83f2abb() -> void :
	assert_eq(controller.validate_piece("test_floor", ORIGIN + Vector2i(5, 0), 0), "housing:CLASSIC_RETIRED")

	controller.moving_piece = {"id": 1, "key": "test_floor", "x": ORIGIN.x, "y": ORIGIN.y, "layer": 0}

	assert_eq(controller.validate_piece("test_floor", ORIGIN + Vector2i(5, 0), 0), "", "a built one is moved")

func _oebd45b52() -> void :
	assert_eq(controller.validate_piece("test_nothing", ORIGIN, 0), "housing:UNKNOWN_PIECE_TYPE")

func _o58319c9c() -> void :
	assert_eq(controller.validate_piece("test_kit_high_wall", ORIGIN + Vector2i(5, 0), 1), "housing:LEVEL_TOO_LOW;level=50")

func _o7738f2ef() -> void :
	assert_eq(controller.validate_piece("test_kit_locked_floor", ORIGIN + Vector2i(5, 0), 0), "housing:PIECE_LOCKED")

	controller.placement_context.unlocked_recipes = ["test_kit_locked_floor"]

	assert_eq(controller.validate_piece("test_kit_locked_floor", ORIGIN + Vector2i(5, 0), 0), "")

func _o5e22c31f() -> void :
	var area: Rect2i = BuildController._ob37571df

	assert_eq(controller.validate_piece("test_kit_floor", area.position, 0), "", "the first tile is inside")
	assert_eq(controller.validate_piece("test_kit_floor", area.position - Vector2i(1, 0), 0), "housing:INVALID_POSITION")
	assert_eq(controller.validate_piece("test_kit_floor", area.end - Vector2i.ONE, 0), "", "the last tile is inside")
	assert_eq(controller.validate_piece("test_kit_wall", area.position + Vector2i(1, 0), 1), "housing:NO_ROOM_ABOVE", "a wall top needs the row above")
	assert_eq(controller.validate_piece("test_kit_wall", area.position + Vector2i(1, 1), 1), "", "one row down it fits")

func _oc27e36a2() -> void :
	assert_eq(controller.validate_piece("test_kit_floor", ORIGIN, 0), "housing:PIECE_OVERLAP")
	assert_eq(controller.validate_piece("test_kit_wall", ORIGIN + Vector2i(1, 0), 1), "", "the wall layer is free there")

func _o8da5a72e() -> void :

	assert_eq(controller.validate_piece("test_kit_wall", ORIGIN, 1), "housing:PIECE_OVERLAP")
	assert_eq(controller.validate_piece("test_kit_wall", ORIGIN + Vector2i(0, 1), 1), "")

func _oacd5f4e4() -> void :
	bag.counts = {"boardoak": 1}

	assert_eq(controller.validate_piece("test_kit_floor", ORIGIN + Vector2i(5, 0), 0), "housing:MISSING_MATERIALS")

func _o917c6931() -> void :
	bag.counts = {}
	controller.placement_context._o01fa6895 = true

	assert_eq(controller.validate_piece("test_kit_floor", ORIGIN + Vector2i(5, 0), 0), "", "the server pulls the rest from the bank")
	assert_eq(controller._o38a08103("test_lamp", ORIGIN + Vector2i(2, 2), 0), "")

func _odf24999f() -> void :
	assert_eq(controller.validate_piece("test_kit_wall", ORIGIN + Vector2i(10, 10), 1), "", "the server lets pieces stand on the void")

func _oe5a57f09() -> void :
	var standing: Vector2i = ORIGIN + Vector2i(5, 0)


	controller.placement_context.occupied = [standing]

	assert_eq(controller.validate_piece("test_kit_wall", standing, 1), "housing:POSITION_BLOCKED")
	assert_eq(controller.validate_piece("test_kit_floor", standing, 0), "", "a floor goes under their feet")
	assert_eq(controller.validate_piece("test_kit_wall", standing + Vector2i(1, 0), 1), "", "the next cell is free")



func _o29741c96() -> void :
	assert_eq(controller._o38a08103("test_lamp", ORIGIN + Vector2i(2, 2), 0), "")

func _o58bcd100() -> void :
	assert_eq(controller._o38a08103("test_nothing", ORIGIN, 0), "housing:UNKNOWN_DECORATION")

func _o805d82ec() -> void :
	assert_eq(controller._o38a08103("test_statue", ORIGIN + Vector2i(2, 2), 0), "housing:LEVEL_TOO_LOW;level=30")

func _o5a206c6d() -> void :
	assert_eq(controller._o38a08103("test_chest", ORIGIN + Vector2i(2, 2), 0), "housing:DECORATION_LOCKED")

	controller.placement_context.unlocked_recipes = ["test_chest"]

	assert_eq(controller._o38a08103("test_chest", ORIGIN + Vector2i(2, 2), 0), "")

func _o8d1005fc() -> void :
	assert_eq(controller._o38a08103("test_throne", ORIGIN + Vector2i(2, 2), 0), "")

	controller.placement_context.decorations.append({"key": "test_throne", "x": ORIGIN.x + 3, "y": ORIGIN.y, "rotation": 0, "instance": "throne1"})

	assert_eq(controller._o38a08103("test_throne", ORIGIN + Vector2i(2, 2), 0), "housing:ONLY_ONE_ALLOWED")

func _o12e67fd3() -> void :
	var area: Rect2i = BuildController._ob37571df

	assert_eq(controller._o38a08103("test_lamp", area.position, 0), "housing:INVALID_POSITION", "the edge row is outside for a decoration")
	assert_eq(controller._o38a08103("test_table", Vector2i(area.end.x - 1, ORIGIN.y), 0), "housing:INVALID_POSITION", "its far corner reaches the edge")

func _o7ee8de45() -> void :
	assert_eq(controller._o38a08103("test_lamp", ORIGIN + Vector2i(5, 2), 0), "housing:NO_FLOOR")
	assert_eq(controller._o38a08103("test_table", ORIGIN + Vector2i(3, 2), 0), "housing:NO_FLOOR", "half of it overhangs the floor")

func _ob1c6b4d5() -> void :

	controller.index_piece({"key": "test_wall", "x": ORIGIN.x + 3, "y": ORIGIN.y - 1, "layer": 1})


	assert_eq(controller._o38a08103("test_bookcase", ORIGIN + Vector2i(3, 1), 0), "")


	assert_eq(controller._o38a08103("test_bookcase", ORIGIN + Vector2i(2, 1), 0), "housing:NO_FLOOR")

func _o1d2601cd() -> void :

	assert_eq(controller._o38a08103("test_lamp", ORIGIN, 0), "housing:POSITION_BLOCKED")
	assert_eq(controller._o38a08103("test_bed", ORIGIN, 0), "housing:POSITION_BLOCKED", "half of it in the wall")
	assert_eq(controller._o38a08103("test_bed", ORIGIN + Vector2i(1, 0), 0), "", "beside the wall")


	controller._oaf30854b = "table1"

	assert_eq(controller._o38a08103("test_bed", ORIGIN, 0), "housing:POSITION_BLOCKED")

func _of25ed46e() -> void :
	assert_eq(controller._o38a08103("test_sconce", ORIGIN, 0), "")

func _o77d136da() -> void :

	assert_eq(controller._o38a08103("test_lamp", ORIGIN + Vector2i(1, 1), 0), "housing:POSITION_OCCUPIED")
	assert_eq(controller._o38a08103("test_lamp", ORIGIN + Vector2i(2, 1), 0), "")

func _o13c1e982() -> void :
	controller._oaf30854b = "table1"

	assert_eq(controller._o38a08103("test_table", ORIGIN + Vector2i(1, 2), 0), "")

	controller._oaf30854b = ""

	assert_eq(controller._o38a08103("test_table", ORIGIN + Vector2i(1, 2), 0), "housing:POSITION_OCCUPIED")

func _o97da2911() -> void :
	controller.placement_context.occupied = [ORIGIN + Vector2i(2, 2)]

	assert_eq(controller._o38a08103("test_lamp", ORIGIN + Vector2i(2, 2), 0), "housing:POSITION_BLOCKED", "someone on the base row")
	assert_eq(controller._o38a08103("test_tall_lamp", ORIGIN + Vector2i(2, 1), 0), "", "only the base row walls anyone in")
	assert_eq(controller._o38a08103("test_rug", ORIGIN + Vector2i(2, 2), 0), "", "a rug lies under their feet")


	controller._oaf30854b = "table1"

	assert_eq(controller._o38a08103("test_table", ORIGIN + Vector2i(1, 2), 0), "housing:POSITION_BLOCKED")

func _od7d7aefd() -> void :
	assert_eq(controller._o38a08103("test_lamp", controller.placement_context.spawn, 0), "housing:CANNOT_BLOCK_SPAWN")

func _o0d2a950f() -> void :
	assert_eq(controller._o38a08103("test_rug", controller.placement_context.spawn, 0), "")

func _ofb16e98e() -> void :
	bag.counts = {}

	assert_eq(controller._o38a08103("test_lamp", ORIGIN + Vector2i(2, 2), 0), "housing:MISSING_MATERIALS")

func _o5b29713b() -> void :
	bag.counts = {}
	controller._oaf30854b = "table1"

	assert_eq(controller._o38a08103("test_table", ORIGIN + Vector2i(2, 1), 0), "")

func _o05a533fb() -> void :

	assert_eq(controller._o38a08103("test_bench", ORIGIN + Vector2i(3, 1), 0), "")
	assert_eq(controller._o38a08103("test_bench", ORIGIN + Vector2i(3, 1), 90), "housing:NO_FLOOR")








class FixtureBag extends ContainerNode:

	var counts: Dictionary = {}


	func get_count(key: String, _noted = false) -> int:
		return counts.get(key, 0)


	func _notification(what: int) -> void :
		if what == NOTIFICATION_PREDELETE:
			hold_timer.free()
