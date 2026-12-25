extends GutTest










var gui: GUI


var saved_touch: bool = false


var _o3a642c7a: bool = false






const TILE: Vector2i = Vector2i(1580, 520)


const _o0ef8bd9b: float = 252.0


const TOUCH_FLOOR: String = "test_touch_floor"





func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	_o3a642c7a = Modules._o5e6ea8bc

func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch
	Modules._o5e6ea8bc = _o3a642c7a
	Utils.piece_definitions.erase(TOUCH_FLOOR)


func piece(id: int, key: String, tile: Vector2i, layer: int, placed_by: String = "alice", flipped: bool = false) -> Dictionary:
	return {"id": id, "key": key, "x": tile.x, "y": tile.y, "layer": layer, "flipped": flipped, "placed_by": placed_by}


func _od62bfa1d() -> BuildController:
	var controller: BuildController = BuildController.new(null)

	add_child_autofree(controller)

	return controller



func _oba20234d() -> TouchController:
	var controller: TouchController = TouchController.new(null)

	add_child_autofree(controller)

	Utils.piece_definitions[TOUCH_FLOOR] = {"name": "Test Touch Floor", "level": 1, "type": "ground", "material": "oak_floor", "materials": []}
	controller._o6887f2bd[TOUCH_FLOOR] = Vector2i(1, 1)
	controller.placement_context.level = 10
	controller.placement_context._o01fa6895 = true
	controller.is_placing = true
	controller._o5fdf0ac6 = TOUCH_FLOOR

	Platform._o8fc0f70e = true
	Modules._o5e6ea8bc = true

	return controller


func open_panel() -> HousingHUD:
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	return gui.housing_hud





func _o4e1f619e(active_tool: String, removing: bool = false) -> Dictionary:
	return {"can_undo": false, "can_redo": false, "active_tool": active_tool, "removing": removing, "grid_shown": false, "dim_layers": false, "pieces": true}



func _oe127ce55() -> void :
	assert_eq(Enums.Effects.EscapeCharge, 104)
	assert_eq(Enums.Effects.EscapeOut, 105)
	assert_eq(Enums.Effects.EscapeIn, 106)
	assert_eq(Enums.TeleportStyle.Escape, 2)

func _o0b112c2a() -> void :
	var charge: Dictionary = Modules._o23cccf32[Modules.Effects.EscapeCharge]

	assert_true(Modules._o23cccf32[Modules.Effects.EscapeOut].get("one_shot", false))
	assert_true(Modules._o23cccf32[Modules.Effects.EscapeIn].get("one_shot", false))
	assert_false(charge.get("one_shot", false), "each stage loops within its window")
	assert_eq(charge.stages, ["escape_charge_1", "escape_charge_2", "escape_charge_3"])
	assert_eq(charge.stage_seconds, 5, "each strip was drawn for five seconds")
	assert_eq(charge.frames, 32, "the three stages share one 32-frame clock")

func _oc4749d78() -> void :
	assert_eq(StatusEffect._o8dbd9390(0.0, 15.0, 3), 0)
	assert_eq(StatusEffect._o8dbd9390(4.9, 15.0, 3), 0)
	assert_eq(StatusEffect._o8dbd9390(5.0, 15.0, 3), 1)
	assert_eq(StatusEffect._o8dbd9390(10.0, 15.0, 3), 2)
	assert_eq(StatusEffect._o8dbd9390(20.0, 15.0, 3), 2, "the last stage holds past the end")
	assert_eq(StatusEffect._o8dbd9390(3.0, 0.0, 3), 0, "no duration shows the first")

func _o2d6ff439() -> void :
	var status: StatusEffect = (load("res://scenes/entities/status_effect.tscn") as PackedScene).instantiate() as StatusEffect

	status.name = "escapecharge"
	add_child_autofree(status)

	var charge: Dictionary = Modules._o23cccf32[Modules.Effects.EscapeCharge]

	status._o66bc68e4(charge.stages, charge.stages.size() * float(charge.stage_seconds), 4.0)

	assert_eq(status.stage, 2, "eleven seconds in is the surge")

func _o47c4ec1f() -> void :
	var status: StatusEffect = (load("res://scenes/entities/status_effect.tscn") as PackedScene).instantiate() as StatusEffect

	status.name = "escapecharge"
	status.frames = 32
	add_child_autofree(status)

	assert_eq(status.hframes, 32)
	assert_almost_eq(status.animation.get_animation("effect").length, 32 * StatusEffect._o78a64b03, 0.001)

func _o5c2d554c() -> void :
	var departure_end: float = (Character._o68901e41.x + Character._o68901e41.y) * StatusEffect._o78a64b03
	var arrival_end: int = Character._o5abb55c8.x + Character._o5abb55c8.y

	assert_true(departure_end <= Handler._o7a44db97, "gone before the screen goes black")
	assert_eq(Character._o5abb55c8.x, 3, "hidden through frames 1 to 3")
	assert_eq(arrival_end, 5, "whole by the start of frame 6")

	for effect in Character._ocdc24627 + Character._o6a6d1ef2:
		assert_true(Character._o062848f7.has(effect))

func _obebf5d3f() -> void :
	assert_true(Modules.Effects.EscapeOut in Character._ocdc24627)
	assert_true(Modules.Effects.EscapeIn in Character._o6a6d1ef2)
	assert_true(Modules.Effects.TeleportOut in Character._ocdc24627)
	assert_true(Modules.Effects.TeleportIn in Character._o6a6d1ef2)

func _o8818c364() -> void :
	for key in ["escape_charge_1", "escape_charge_2", "escape_charge_3", "escapeout", "escapein"]:
		assert_not_null(Resources._o0ffa3c53(key), key)

	assert_not_null(Utils._oa1d66526(Modules.Effects.EscapeCharge), "the charge shows its time left in the effect strip")



func _o89324187() -> void :
	var op: Dictionary = HousingBuildQueue._o2cf3b553(piece(70000, "oak_wall", TILE, 1), TILE + Vector2i(2, 3), 2, true)


	var expected: PackedByteArray = PackedByteArray([0, 1, 3, 0, 1, 17, 112, 6, 46, 2, 11, 2, 1])

	assert_eq(HousingBuildQueue.encode([op]), expected)

func _ofbfc065b() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()
	var wall: Dictionary = piece(4, "test_oak_wall", TILE, 1, "bob")

	queue.begin_gesture()
	queue.queue(HousingBuildQueue._o2cf3b553(wall, TILE + Vector2i.RIGHT, 1, true), 0)
	queue.flush(0)

	assert_true(queue._o6709a281(4), "a piece on its way is not picked twice")

	var settled: Dictionary = queue.settle({"placed": [{"index": 0, "id": 4}], "refused": [], "refusal": "", "added": []})
	var after: Dictionary = settled.changes[0].after

	assert_eq(settled.changes[0].before, wall)
	assert_eq(after.id, 4)
	assert_eq(Vector2i(after.x, after.y), TILE + Vector2i.RIGHT)
	assert_true(after.flipped)
	assert_eq(after.placed_by, "bob", "a move keeps who placed it")

func _o83dbe99e() -> void :
	var before: Dictionary = piece(4, "test_oak_wall", TILE, 1)
	var after: Dictionary = piece(4, "test_oak_wall", TILE + Vector2i(3, 0), 2, "alice", true)
	var ops: Array[Dictionary] = HousingUndoStack._o43f97e25([{"before": before, "after": after}])

	assert_eq(ops.size(), 1)
	assert_eq(ops[0].op, Enums.HousingBatchOp.Move, "free both ways, never a paid placement")
	assert_eq(ops[0].id, 4)
	assert_eq(Vector2i(ops[0].x, ops[0].y), TILE)
	assert_eq(ops[0].layer, 1)
	assert_false(ops[0].flipped)

func _oc1972099() -> void :
	var ops: Array[Dictionary] = HousingUndoStack._o43f97e25([{"before": piece(5, "test_oak_floor", TILE, 0), "after": piece(13, "test_stone_floor", TILE, 0)}])

	assert_eq(ops[0].op, Enums.HousingBatchOp.Replace)



func _o587368ca() -> void :
	var controller: BuildController = _od62bfa1d()

	for tool in BuildController._o35897013:
		controller.active_tool = tool
		controller.disarm_pick_tool()

		assert_eq(controller.active_tool, BuildController._o4798a34b, tool + " is put down, so the next click places")

func _o8610b030() -> void :
	var controller: BuildController = _od62bfa1d()

	for tool in [BuildController._o42468226, BuildController._o2f50134b, BuildController._o660f5d7b]:
		controller.active_tool = tool
		controller.disarm_pick_tool()

		assert_eq(controller.active_tool, tool, tool + " goes on with the new piece")

func _oe7a974c0() -> void :
	var controller: BuildController = _od62bfa1d()

	controller.handle_tool_requested(BuildController._o42468226)
	assert_eq(controller.active_tool, BuildController._o42468226)

	controller.handle_tool_requested(BuildController._o42468226)
	assert_eq(controller.active_tool, BuildController._o4798a34b)

func _o6be6521d() -> void :
	var controller: BuildController = _od62bfa1d()
	var states: Array = []

	controller.tools_changed.connect( func(state: Dictionary) -> void : states.append(state))
	controller.is_removing_piece = true
	controller.refresh_tool_state()

	assert_true(states.back().removing)



func _obe1f33cc() -> void :
	var hud: HousingHUD = open_panel()
	var container: VBoxContainer = hud.get_node("Frame/Container")

	assert_eq(hud.tool_row.get_parent(), hud.footer)
	assert_eq(hud.footer.get_parent(), container)
	assert_eq(hud.footer.get_index(), container.get_child_count() - 1, "under the catalog")
	assert_eq(hud.layer_label.get_parent(), hud.footer, "the layer reads beside the tools")

func _o04d8fe5c() -> void :
	var hud: HousingHUD = open_panel()

	assert_eq(hud.tool_buttons[BuildController._o0cc8acd5].get_parent(), hud.tool_row)
	assert_eq(hud.tool_buttons[BuildController._ob53c6891].get_parent(), hud.tool_row)
	assert_null(hud.get_node_or_null("Frame/Container/Status/Controls/Remove Button"))
	assert_null(hud.get_node_or_null("Frame/Container/Status/Controls/Blueprints Button"))

func _o934da49d() -> void :
	var hud: HousingHUD = open_panel()
	var columns: int = hud.tool_row.columns
	var rows: int = ceili(float(hud.tool_buttons.size()) / columns)

	assert_eq(rows, 2)
	assert_true(columns * 24.0 <= _o0ef8bd9b)

	for tool in hud.tool_buttons:
		assert_eq(hud.tool_buttons[tool].custom_minimum_size, Vector2(24, 24), tool + " keeps the button size")

func _o565557b7() -> void :
	var hud: HousingHUD = open_panel()

	hud._o9d3e5b83(_o4e1f619e(BuildController._o4798a34b, true))

	assert_true(hud.tool_buttons[BuildController._o0cc8acd5].button_pressed)
	assert_false(hud.tool_buttons[BuildController._o6176bf4c].button_pressed)

	hud._o9d3e5b83(_o4e1f619e(BuildController._o6176bf4c))

	assert_false(hud.tool_buttons[BuildController._o0cc8acd5].button_pressed)
	assert_true(hud.tool_buttons[BuildController._o6176bf4c].button_pressed)

func _obf036de1() -> void :
	var hud: HousingHUD = open_panel()

	hud.handle_tool_pressed(BuildController._ob53c6891)

	assert_true(hud.showing_blueprints)
	assert_true(hud.tool_buttons[BuildController._ob53c6891].button_pressed)

	hud.handle_tool_pressed(BuildController._ob53c6891)

	assert_false(hud.showing_blueprints)
	assert_false(hud.tool_buttons[BuildController._ob53c6891].button_pressed)

func _o9e868b0c() -> void :
	var hud: HousingHUD = open_panel()
	var asked: Array = []

	hud.tool_requested.connect( func(tool: String) -> void : asked.append(tool))
	hud.handle_tool_pressed(BuildController._o0cc8acd5)

	assert_eq(asked, [BuildController._o0cc8acd5])



func _o9a74ec74() -> void :
	var controller: BuildController = _od62bfa1d()
	var was_building: bool = Modules._o5e6ea8bc

	Modules._o5e6ea8bc = true
	controller.build_source = BuildController._o9a74d666
	controller.is_placing = true
	controller._o5fdf0ac6 = "test_oak_floor"
	controller.build_queue.begin_gesture(HousingBuildQueue._o1668981b)

	var before: int = controller.build_queue.gesture

	controller._o7db2b342()

	assert_eq(controller.build_queue.gesture, before + 1, "each tap starts a gesture, so one undo takes back one tap")
	assert_eq(controller.build_queue.purpose, HousingBuildQueue._od10a8f1f, "a tap after an undo builds, it does not redo")

	Modules._o5e6ea8bc = was_building

func _obfa04c1c() -> void :
	var hud: HousingHUD = open_panel()

	Platform._o8fc0f70e = true

	assert_true(hud._o455beedb(BuildController._o42468226), "a finger drags a box")
	assert_true(hud._o455beedb(BuildController._o2f50134b))

func _oe115e0e2() -> void :
	var controller: TouchController = _oba20234d()

	controller._of9330617(TILE)
	controller._o1f832d3c()

	assert_eq(controller.cursor_grid_position, TILE)
	assert_true(controller.build_queue.pending.is_empty(), "the Place button puts a tapped piece down")

func _oaa55a813() -> void :
	var controller: TouchController = _oba20234d()

	controller._of9330617(TILE)
	controller.pointer += Vector2(BuildController._o40051a6c - 1.0, 0.0)
	controller._o3ac92689(TILE + Vector2i.RIGHT)
	controller._o1f832d3c()

	assert_true(controller.build_queue.pending.is_empty(), "a finger over a tile edge is still a tap")

func _o037e2af7() -> void :
	var controller: TouchController = _oba20234d()

	controller._of9330617(TILE)
	controller.pointer += Vector2(60.0, 0.0)
	controller._o3ac92689(TILE + Vector2i(3, 0))

	var tiles: Array = controller.build_queue.pending.map( func(op: Dictionary) -> Vector2i: return Vector2i(op.x, op.y))

	assert_eq(tiles, [TILE, TILE + Vector2i(1, 0), TILE + Vector2i(2, 0), TILE + Vector2i(3, 0)])

	controller._o1f832d3c()

	assert_false(controller._o8b139fc2)
	assert_false(controller.touch_stroke_pending)

func _o42c3fb99() -> void :
	var controller: TouchController = _oba20234d()

	controller.active_tool = BuildController._o42468226
	controller._of9330617(TILE)

	assert_eq(controller.box_start, TILE, "a box starts where the finger lands")
	assert_true(controller._o8b139fc2)

func _o2e9b5b2e() -> void :
	var controller: TouchController = _oba20234d()

	controller._obfaae93a = "test_touch_lamp"
	controller._of9330617(TILE)

	assert_false(controller.touch_stroke_pending, "a decoration goes down once, by the Place button")
	assert_false(controller._o8b139fc2)

func _oe0580237() -> void :
	var recorded: Dictionary = piece(5, "test_oak_wall", TILE, 1)
	var standing: Dictionary = piece(9, "test_oak_wall", TILE, 1)
	var resolve: Callable = func(_piece: Dictionary) -> Dictionary: return standing
	var ops: Array[Dictionary] = HousingUndoStack._o43f97e25([{"before": null, "after": recorded}], resolve)

	assert_eq(ops[0].op, Enums.HousingBatchOp.Remove)
	assert_eq(ops[0].id, 9, "re-placed by an undo and redo, the wall is found by where it stands")

func _oeab40223() -> void :
	var stack: HousingUndoStack = HousingUndoStack.new()
	var first: Dictionary = {"before": null, "after": piece(1, "test_oak_floor", TILE, 0)}
	var second: Dictionary = {"before": null, "after": piece(2, "test_oak_floor", TILE + Vector2i.RIGHT, 0)}
	var ops: Array[Dictionary] = HousingUndoStack._o43f97e25([first, second])
	var refused: Array = [{"op": ops[0], "reason": "housing:BUILDING_TOO_FAST"}, {"op": ops[1], "reason": "housing:BUILDING_TOO_FAST"}]

	stack._o000b5a6b(refused, HousingBuildQueue._o1668981b, 4)

	assert_eq(stack.undo_steps.size(), 1, "the step is kept, to be tried again")
	assert_eq(stack.undo_steps[0].changes, [first, second], "in its own order")

	stack._o000b5a6b(refused, HousingBuildQueue._od10a8f1f, 5)

	assert_eq(stack.undo_steps.size(), 1, "a refused build is no history step")

func _o15137098() -> void :
	var character: Character = (load("res://scenes/entities/character.tscn") as PackedScene).instantiate() as Character

	add_child_autofree(character)

	character._oe69c2c5c(Modules.Effects.EscapeOut)

	assert_true(character._oa12c8d2e(), "the character dissolves into the departure")
	assert_true(character.teleport_departed)

	character._o8d690bd5(character.teleport_serial)

	assert_false(character._oa12c8d2e(), "no landing came, so the character stands where it is")
	assert_false(character.teleport_departed)

func _ocefcd9ee() -> void :
	var character: Character = (load("res://scenes/entities/character.tscn") as PackedScene).instantiate() as Character

	add_child_autofree(character)

	character._oe69c2c5c(Modules.Effects.TeleportOut)
	character.death(true)

	assert_false(character._oa12c8d2e())
	assert_false(character.teleport_departed)
	assert_eq(character._o767e40df, Modules.Effects.None)

func _o56594e18() -> void :
	var character: Character = (load("res://scenes/entities/character.tscn") as PackedScene).instantiate() as Character

	add_child_autofree(character)

	character._oe69c2c5c(Modules.Effects.TeleportOut)

	var departure_wait: int = character.teleport_serial

	character._oe69c2c5c(Modules.Effects.TeleportIn)
	character._o8d690bd5(departure_wait)

	assert_true(character._oa12c8d2e(), "the landing on its way plays when it arrives")
	assert_eq(character._o767e40df, Modules.Effects.TeleportIn, "the departure's wait no longer decides")

func _o7bb1d717() -> void :
	var character: Character = (load("res://scenes/entities/character.tscn") as PackedScene).instantiate() as Character

	add_child_autofree(character)

	character._ob465d7d0({"status_effects": [{"type": Modules.Effects.TeleportIn, "remaining_time": 1, "total_time": 2}]})

	assert_false(character._oa12c8d2e(), "the character simply stands there")
	assert_null(character._o5f48a1d7(Modules.Effects.TeleportIn))

func _oa9ce0429() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()

	for i in 768:
		queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE + Vector2i(i % 90, i / 90), 0, false), 0)

	assert_eq(queue.flush(0).size(), 2, "the bucket holds two batches")
	assert_eq(queue.pending.size(), 256, "the third waits")
	assert_true(queue.flush(500).is_empty(), "half a second refills half a batch")
	assert_eq(queue.flush(1000).size(), 1, "a second refills a whole one")
	assert_true(queue.pending.is_empty())

func _o85d8729a() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()

	queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE, 0, false), 0)
	queue.queue(HousingBuildQueue._oe52c5498(piece(4, "test_oak_wall", TILE, 1)), 0)
	queue.flush(0)

	assert_true(queue._o7b5950d6(TILE, 0))
	assert_true(queue._o6709a281(4))

	queue.settle({"placed": [{"index": 0, "id": 11}], "refused": [], "refusal": "", "added": []})

	assert_false(queue._o7b5950d6(TILE, 0), "a settled placement waits no more")
	assert_false(queue._o6709a281(4))

func _o4432e5fe() -> void :
	var stack: HousingUndoStack = HousingUndoStack.new()

	stack.redo_steps.append({"gesture": 1, "changes": [{"before": null, "after": piece(1, "test_oak_floor", TILE, 0)}]})
	stack.record([{"before": null, "after": piece(2, "test_oak_floor", TILE, 0)}], HousingBuildQueue.PURPOSE_PASTE, 2)

	assert_true(stack.redo_steps.is_empty(), "a paste is a build, so redo goes")

func _o115181b4() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()

	queue._o5ed7b7e9(0)

	var settled: Dictionary = queue.settle({"placed": [], "refused": [], "refusal": "housing:INVALID_POSITION", "added": []})

	assert_eq(settled.refused.size(), 1)
	assert_true(settled.refused[0].get("whole", false), "no count of pieces is claimed")

func _o76724dc9() -> void :
	var controller: BuildController = _od62bfa1d()

	assert_true(controller._oe6c0e791(TILE))
	assert_false(controller._oe6c0e791(BuildController._ob37571df.position), "the edge is outside, as on the server")
	assert_false(controller._oe6c0e791(Vector2i(10, 10)))

func _o50f1bb34() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()

	queue.tokens = 0.0
	queue.tokens_at = 0
	queue._o82d334e6(400)
	queue._o6a925125(800)

	assert_almost_eq(queue.tokens, 0.4 * HousingBuildQueue._od34221aa, 0.01, "only the time since the reply counts")









class TouchController extends BuildController:

	var pointer: Vector2 = Vector2(100.0, 100.0)


	func capture_placement_context() -> void :
		pass


	func refresh_placement_validity() -> void :
		pass


	func _o4de351b0() -> void :
		pass


	func flush_build_queue() -> void :
		pass


	func _o6f209896() -> Vector2:
		return pointer
