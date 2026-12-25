extends GutTest














const _o43d03c71: Dictionary = {
	"test_oak_floor": {"name": "Oak Floor", "type": "ground", "family": "oak", "shape": "floor", "materials": [{"key": "boardoak", "count": 2}]}, 
	"test_stone_floor": {"name": "Stone Floor", "type": "ground", "family": "stone", "shape": "floor", "materials": [{"key": "stone", "count": 3}]}, 
	"test_oak_wall": {"name": "Oak Wall", "type": "wall", "family": "oak", "shape": "wall", "materials": []}, 
	"test_stone_wall": {"name": "Stone Wall", "type": "wall", "family": "stone", "shape": "wall", "materials": []}, 
	"test_oak_wall_edge": {"name": "Oak Wall Edge", "type": "wall", "family": "oak", "shape": "wall_edge", "materials": []}, 
	"test_old_floor": {"name": "Old Floor", "type": "ground", "materials": []}, 
	"test_old_rug_floor": {"name": "Old Rug Floor", "type": "ground", "materials": []}, 
	"test_old_door": {"name": "Old Door", "type": "doorway", "materials": []}, 
	"test_bench": {"name": "Bench", "type": "furniture", "materials": []}
}


const TILE: Vector2i = Vector2i(1580, 520)






func _o7594f807() -> void :
	for key in _o43d03c71:
		Utils.piece_definitions[key] = _o43d03c71[key]


func _o8d502f94() -> void :
	for key in _o43d03c71:
		Utils.piece_definitions.erase(key)


func _oe521e059(key: String) -> Vector2i:
	return Vector2i(1, 2) if key.contains("wall") else Vector2i.ONE


func piece(id: int, key: String, tile: Vector2i, layer: int, placed_by: String = "alice", flipped: bool = false) -> Dictionary:
	return {"id": id, "key": key, "x": tile.x, "y": tile.y, "layer": layer, "flipped": flipped, "placed_by": placed_by}


func _o59ccacbc(value: int) -> PackedByteArray:
	return PackedByteArray([(value >> 8) & 255, value & 255])


func _o39dc51f3(value: int) -> PackedByteArray:
	return PackedByteArray([(value >> 24) & 255, (value >> 16) & 255, (value >> 8) & 255, value & 255])


func _od530ce23(value: String) -> PackedByteArray:
	var bytes: PackedByteArray = _o59ccacbc(value.to_utf8_buffer().size())

	bytes.append_array(value.to_utf8_buffer())

	return bytes


func _od62bfa1d() -> BuildController:
	var controller: BuildController = BuildController.new(null)

	add_child_autofree(controller)

	return controller


func _o20501ea5(keycode: Key, ctrl: bool = false) -> InputEventKey:
	var event: InputEventKey = InputEventKey.new()

	event.keycode = keycode
	event.physical_keycode = keycode
	event.ctrl_pressed = ctrl
	event.pressed = true

	return event



func _oc6bdf42e() -> void :
	var ops: Array = [
		HousingBuildQueue._o07d07e29("oak_floor", Vector2i(1580, 520), 0, false), 
		HousingBuildQueue._oe52c5498(piece(70000, "oak_wall", TILE, 1)), 
		HousingBuildQueue._o100f51e8(piece(5, "oak_wall", TILE, 1), "stone_wall", true)
	]



	var expected: PackedByteArray = PackedByteArray([
		0, 3, 
		0, 0, 9, 111, 97, 107, 95, 102, 108, 111, 111, 114, 6, 44, 2, 8, 0, 0, 
		1, 0, 1, 17, 112, 
		2, 0, 0, 0, 5, 0, 10, 115, 116, 111, 110, 101, 95, 119, 97, 108, 108, 1
	])

	assert_eq(HousingBuildQueue.encode(ops), expected)

func _o1d219a93() -> void :
	var packet: OutgoingPacket = OutgoingPacket.new(Packets.Housing, Opcodes.Housing.Batch)

	packet.write_data({"ops_bytes": PackedByteArray([0, 1, 1, 0, 0, 0, 0, 7])})

	assert_eq(packet.buffer, PackedByteArray([Packets.Housing, Opcodes.Housing.Batch, 0, 1, 1, 0, 0, 0, 0, 7]))



func _o8c270df1() -> void :
	var bytes: PackedByteArray = PackedByteArray([Packets.Housing, Opcodes.Housing.Batch, 1])

	bytes.append_array(_od530ce23("alice"))
	bytes.append_array(_o59ccacbc(1))
	bytes.append_array(_o39dc51f3(7))
	bytes.append_array(_od530ce23("oak_floor_2"))
	bytes.append_array(_o59ccacbc(1580))
	bytes.append_array(_o59ccacbc(520))
	bytes.append_array(PackedByteArray([1, 1, 0]))
	bytes.append_array(_o59ccacbc(1))
	bytes.append_array(_o39dc51f3(9))
	bytes.append_array(PackedByteArray([1]))
	bytes.append_array(_od530ce23(""))
	bytes.append_array(_o59ccacbc(1))
	bytes.append_array(_o59ccacbc(0))
	bytes.append_array(_o39dc51f3(7))
	bytes.append_array(_o59ccacbc(1))
	bytes.append_array(_o59ccacbc(1))
	bytes.append_array(_od530ce23("housing:PIECE_OVERLAP"))

	var info: Dictionary = HousingHandler.read(IncomingPacket.new(bytes))

	assert_eq(info.opcode, Opcodes.Housing.Batch)
	assert_eq(info.added, [{"id": 7, "key": "oak_floor_2", "x": 1580, "y": 520, "layer": 1, "flipped": true, "placed_by": "alice"}])
	assert_eq(info.removed, [9])
	assert_true(info.has_result)
	assert_eq(info.refusal, "")
	assert_eq(info.placed, [{"index": 0, "id": 7}])
	assert_eq(info.refused, [{"index": 1, "reason": "housing:PIECE_OVERLAP"}])

func _od817dea0() -> void :
	var bytes: PackedByteArray = PackedByteArray([Packets.Housing, Opcodes.Housing.Batch, 0])

	bytes.append_array(_o59ccacbc(0))
	bytes.append_array(_o59ccacbc(2))
	bytes.append_array(_o39dc51f3(3))
	bytes.append_array(_o39dc51f3(4))
	bytes.append_array(PackedByteArray([0]))

	var info: Dictionary = HousingHandler.read(IncomingPacket.new(bytes))

	assert_eq(info.removed, [3, 4])
	assert_false(info.has_result)
	assert_false(info.has("placed"))

func _of0cb68ec() -> void :
	var bytes: PackedByteArray = PackedByteArray([Packets.Housing, Opcodes.Housing.Batch, 2])

	bytes.append_array(_od530ce23("alice"))
	bytes.append_array(_od530ce23("bob"))
	bytes.append_array(_o59ccacbc(3))

	for placer in [1, 0, 255]:
		bytes.append_array(_o39dc51f3(placer))
		bytes.append_array(_od530ce23("oak_floor_2"))
		bytes.append_array(_o59ccacbc(1580))
		bytes.append_array(_o59ccacbc(520))
		bytes.append_array(PackedByteArray([0, 0, placer]))

	bytes.append_array(_o59ccacbc(0))
	bytes.append_array(PackedByteArray([0]))

	var packet: IncomingPacket = IncomingPacket.new(bytes)
	var info: Dictionary = HousingHandler.read(packet)

	assert_eq(info.added.map( func(added: Dictionary) -> String: return added.placed_by), ["bob", "alice", ""], "a roommate, the owner, then nobody")
	assert_eq(packet.position, bytes.size(), "the whole packet is read")

func _oda2696fd() -> void :
	var bytes: PackedByteArray = PackedByteArray([Packets.Housing, Opcodes.Housing.Batch, 255])

	for i in range(255):
		bytes.append_array(_od530ce23("placer-%d" % i))

	bytes.append_array(_o59ccacbc(1))
	bytes.append_array(_o39dc51f3(1))
	bytes.append_array(_od530ce23("oak_floor_2"))
	bytes.append_array(_o59ccacbc(1580))
	bytes.append_array(_o59ccacbc(520))
	bytes.append_array(PackedByteArray([0, 0, 254]))
	bytes.append_array(_o59ccacbc(0))
	bytes.append_array(PackedByteArray([0]))

	var info: Dictionary = HousingHandler.read(IncomingPacket.new(bytes))

	assert_eq(info.added[0].placed_by, "placer-254", "the last slot is a name, not the reserved index")



func _oea95ba81() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()

	assert_false(queue._o0f9dfcce(1000), "nothing pending")

	queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE, 0, false), 1000)
	queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE + Vector2i.RIGHT, 0, false), 1050)

	assert_false(queue._o0f9dfcce(1000 + HousingBuildQueue._ob8934380 - 1))
	assert_true(queue._o0f9dfcce(1000 + HousingBuildQueue._ob8934380), "timed from the first pending op")

func _o36246845() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()

	for i in 300:
		queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE + Vector2i(i % 90, i / 90), 0, false), 0)

	var batches: Array[Dictionary] = queue.flush(0)

	assert_eq(batches.size(), 2)
	assert_eq(batches[0].ops.size(), HousingBuildQueue._o5c64e0c8)
	assert_eq(batches[1].ops.size(), 300 - HousingBuildQueue._o5c64e0c8)
	assert_eq(queue._o87083930.size(), 2)
	assert_true(queue.pending.is_empty())
	assert_false(queue._o0f9dfcce(1000), "nothing left to flush")

func _oeefa39d9() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()

	queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE, 0, false), 0)
	queue.queue(HousingBuildQueue._oe52c5498(piece(4, "test_oak_wall", TILE, 1)), 0)
	queue.flush(0)

	assert_true(queue._o7b5950d6(TILE, 0), "in flight still counts")
	assert_false(queue._o7b5950d6(TILE, 1), "another layer")
	assert_true(queue._o6709a281(4))
	assert_false(queue._o6709a281(5))

func _of2e57b89() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()

	queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE, 0, false), 0)

	assert_eq(queue._o8095d2e1().size(), 1, "a pending op is a ghost")

	queue.flush(0)

	assert_eq(queue._o8095d2e1().size(), 1, "so is one in flight")

	queue.settle({"placed": [{"index": 0, "id": 11}], "refused": [], "refusal": "", "added": []})

	assert_true(queue._o8095d2e1().is_empty(), "the reply clears it")

func _o1d2295a0() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()
	var wall: Dictionary = piece(4, "test_oak_wall", TILE, 1)

	queue.begin_gesture()
	queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE, 0, false), 0)
	queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE + Vector2i.RIGHT, 0, false), 0)
	queue.flush(0)

	queue.begin_gesture()
	queue.queue(HousingBuildQueue._o100f51e8(wall, "test_stone_wall", false), 0)
	queue.flush(0)

	var added: Dictionary = piece(11, "test_oak_floor", TILE, 0, "alice")

	added.key = "test_oak_floor_variant"

	var first: Dictionary = queue.settle({"placed": [{"index": 0, "id": 11}], "refused": [{"index": 1, "reason": "housing:PIECE_OVERLAP"}], "refusal": "", "added": [added]})

	assert_eq(first.batch.gesture, 1)
	assert_eq(first.changes.size(), 1)
	assert_eq(first.changes[0].before, null)
	assert_eq(first.changes[0].after.key, "test_oak_floor_variant", "the variant the server chose")
	assert_eq(first.refused.size(), 1)
	assert_eq(first.refused[0].reason, "housing:PIECE_OVERLAP")
	assert_eq(first.refused[0].op.x, TILE.x + 1)

	var second: Dictionary = queue.settle({"placed": [{"index": 0, "id": 12}], "refused": [], "refusal": "", "added": []})

	assert_eq(second.batch.gesture, 2)
	assert_eq(second.changes[0].before, wall)
	assert_eq(second.changes[0].after.id, 12)
	assert_eq(second.changes[0].after.key, "test_stone_wall")
	assert_eq(Vector2i(second.changes[0].after.x, second.changes[0].after.y), TILE, "a replace keeps the tile")

	assert_true(queue.settle({}).is_empty(), "nothing left in flight")

func _odeb6c703() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()

	queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE, 0, false), 0)
	queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE + Vector2i.RIGHT, 0, false), 0)
	queue.flush(0)

	var settled: Dictionary = queue.settle({"placed": [], "refused": [], "refusal": "housing:BUILDING_TOO_FAST", "added": []})

	assert_true(settled.changes.is_empty())
	assert_eq(settled.refused.size(), 2)
	assert_eq(settled.refused[1].reason, "housing:BUILDING_TOO_FAST")

func _o9a171e91() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()

	queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE, 0, false), 0)
	queue.flush(0)
	queue.queue(HousingBuildQueue._o07d07e29("test_oak_floor", TILE + Vector2i.RIGHT, 0, false), 500)
	queue.flush(500)

	assert_true(queue._o34d3d399(HousingBuildQueue._o54c7ccc7 - 1).is_empty())
	assert_eq(queue._o34d3d399(HousingBuildQueue._o54c7ccc7).size(), 2)
	assert_true(queue._o87083930.is_empty())



func _o60f39388() -> void :
	var placed: Dictionary = piece(11, "test_oak_floor", TILE, 0, "alice")
	var ops: Array[Dictionary] = HousingUndoStack._o43f97e25([{"before": null, "after": placed}])

	assert_eq(ops.size(), 1)
	assert_eq(ops[0].op, Enums.HousingBatchOp.Remove)
	assert_eq(ops[0].id, 11)
	assert_false(ops[0].has("flags"), "a removal asks for nothing back")

func _od886b1d9() -> void :
	var removed: Dictionary = piece(4, "test_oak_wall", TILE, 1, "bob", true)
	var placed: Dictionary = piece(12, "test_oak_wall", TILE + Vector2i.RIGHT, 1, "alice", true)
	var swapped_in: Dictionary = piece(13, "test_stone_floor", TILE, 0, "bob")
	var swapped_out: Dictionary = piece(5, "test_oak_floor", TILE, 0, "alice")
	var changes: Array = [
		{"before": removed, "after": null}, 
		{"before": null, "after": placed}, 
		{"before": swapped_out, "after": swapped_in}
	]

	var ops: Array[Dictionary] = HousingUndoStack._o43f97e25(changes)

	assert_eq(ops.size(), 3)


	assert_eq(ops[0].op, Enums.HousingBatchOp.Replace)
	assert_eq(ops[0].id, 13)
	assert_eq(ops[0].key, "test_oak_floor")

	assert_eq(ops[1].op, Enums.HousingBatchOp.Remove)
	assert_eq(ops[1].id, 12)

	assert_eq(ops[2].op, Enums.HousingBatchOp.Add)
	assert_eq(Vector2i(ops[2].x, ops[2].y), TILE)
	assert_eq(ops[2].layer, 1)
	assert_true(ops[2].flipped, "the removed piece comes back as it stood")

func _o237d39d7() -> void :
	var stack: HousingUndoStack = HousingUndoStack.new()

	stack.record([{"before": null, "after": piece(1, "test_oak_floor", TILE, 0)}], HousingBuildQueue._od10a8f1f, 7)
	stack.record([{"before": null, "after": piece(2, "test_oak_floor", TILE, 0)}], HousingBuildQueue._od10a8f1f, 7)
	stack.record([{"before": null, "after": piece(3, "test_oak_floor", TILE, 0)}], HousingBuildQueue._od10a8f1f, 8)

	assert_eq(stack.undo_steps.size(), 2)
	assert_eq(stack.undo_steps[0].changes.size(), 2)

func _od99cd734() -> void :
	var stack: HousingUndoStack = HousingUndoStack.new()

	stack.record([], HousingBuildQueue._od10a8f1f, 1)

	assert_false(stack.can_undo())

func _o85f0ceb5() -> void :
	var stack: HousingUndoStack = HousingUndoStack.new()

	stack.record([{"before": null, "after": piece(1, "test_oak_floor", TILE, 0)}], HousingBuildQueue._od10a8f1f, 1)

	var step: Dictionary = stack._o5fbbc004()

	assert_eq(step.changes.size(), 1)
	assert_false(stack.can_undo())


	stack.record([{"before": piece(1, "test_oak_floor", TILE, 0), "after": null}], HousingBuildQueue._o1668981b, 2)

	assert_true(stack.can_redo())
	assert_eq(stack._o797baf56().changes[0].before.id, 1)

	stack.record([{"before": null, "after": piece(2, "test_oak_floor", TILE, 0)}], HousingBuildQueue._o03f386bd, 3)

	assert_true(stack.can_undo(), "a redo is undoable again")
	assert_false(stack.can_redo())

	stack.record([{"before": piece(2, "test_oak_floor", TILE, 0), "after": null}], HousingBuildQueue._o1668981b, 4)
	stack.record([{"before": null, "after": piece(5, "test_oak_floor", TILE, 0)}], HousingBuildQueue._od10a8f1f, 5)

	assert_false(stack.can_redo(), "building again clears redo")

func _o68c47329() -> void :
	var stack: HousingUndoStack = HousingUndoStack.new()

	for gesture in 60:
		stack.record([{"before": null, "after": piece(gesture, "test_oak_floor", TILE, 0)}], HousingBuildQueue._od10a8f1f, gesture)

	assert_eq(stack.undo_steps.size(), HousingUndoStack._oeebcd44a)
	assert_eq(stack.undo_steps[0].gesture, 10, "the oldest fall off")



func _o046f97a2() -> void :
	var tiles: Array[Vector2i] = HousingBuildTools._ob8c14ab9(TILE, TILE + Vector2i(2, 1), Vector2i.ONE, false)

	assert_eq(tiles.size(), 6)
	assert_true(TILE + Vector2i(1, 1) in tiles)

func _oc45182eb() -> void :
	var tiles: Array[Vector2i] = HousingBuildTools._ob8c14ab9(TILE, TILE + Vector2i(3, 2), Vector2i.ONE, true)

	assert_eq(tiles.size(), 10)
	assert_false(TILE + Vector2i(1, 1) in tiles)
	assert_false(TILE + Vector2i(2, 1) in tiles)

func _ob59e5c8e() -> void :
	var tiles: Array[Vector2i] = HousingBuildTools._ob8c14ab9(TILE, TILE + Vector2i(-2, -3), Vector2i(1, 2), false)


	assert_eq(tiles.size(), 6)
	assert_true(TILE + Vector2i(-2, -2) in tiles)
	assert_false(TILE + Vector2i(0, -1) in tiles)

func _oab869447() -> void :
	assert_eq(HousingBuildTools._ob8c14ab9(TILE, TILE, Vector2i.ONE, true), [TILE] as Array[Vector2i])

func _o122d7d2b() -> void :
	var totals: Array[Dictionary] = HousingBuildTools._ob6a12b19(_o43d03c71.test_stone_floor, 12)

	assert_eq(totals, [{"key": "stone", "count": 36}] as Array[Dictionary])



func _oa2b3c9be() -> void :
	var north: Vector2i = TILE + Vector2i.UP
	var pieces: Array = [piece(1, "floor_oak", north, 0), piece(2, "floor_oak", TILE, 0), piece(3, "wall_oak", TILE, 1)]

	assert_eq(HousingBuildTools._od402af5c(pieces, north, _oe521e059).id, 3, "the wall draws its top over the floor north of it")
	assert_eq(HousingBuildTools._od402af5c(pieces, TILE, _oe521e059).id, 3, "and stands over the floor on its own tile")
	assert_eq(HousingBuildTools._od402af5c(pieces, north, _oe521e059, 0).id, 1, "a locked ground layer still reaches the floor")

func _o1792da29() -> void :
	var north: Vector2i = TILE + Vector2i.UP
	var pieces: Array = [piece(1, "wall_oak", north, 1), piece(2, "wall_oak", TILE, 1)]

	assert_eq(HousingBuildTools._od402af5c(pieces, north, _oe521e059).id, 1)

func _oc79b9bd9() -> void :
	var pieces: Array = [piece(1, "floor_oak", TILE, 0)]

	assert_true(HousingBuildTools._od402af5c(pieces, TILE + Vector2i.UP, _oe521e059).is_empty(), "only structures draw a top")

func _o7678b9c8() -> void :
	var pieces: Array = [piece(1, "floor_oak", TILE + Vector2i.UP, 0), piece(2, "wall_oak", TILE, 1)]

	assert_eq(HousingBuildTools._o4a5539ae(pieces, TILE + Vector2i.UP, "wall_stone", _oe521e059).id, 2)



func _o05ad82a7() -> void :
	var pieces: Array = [piece(1, "test_oak_floor", TILE, 0), piece(2, "test_oak_wall", TILE + Vector2i(0, -1), 1)]

	assert_eq(HousingBuildTools._o4a5539ae(pieces, TILE, "floor_marble", _oe521e059).id, 1)
	assert_eq(HousingBuildTools._o4a5539ae(pieces, TILE, "wall_stone", _oe521e059).id, 2, "the wall covers the tile from above")
	assert_eq(HousingBuildTools._o4a5539ae([piece(3, "test_old_door", TILE, 1)], TILE, "door_oak", _oe521e059).id, 3, "a doorway is a structure")

func _oa43c89c2() -> void :
	var pieces: Array = [piece(1, "test_oak_floor", TILE, 0), piece(2, "floor_oak", TILE + Vector2i.RIGHT, 0)]

	assert_true(HousingBuildTools._o4a5539ae(pieces, TILE, "test_stone_floor", _oe521e059).is_empty(), "over a classic piece")
	assert_true(HousingBuildTools._o4a5539ae(pieces, TILE + Vector2i.RIGHT, "test_stone_floor", _oe521e059).is_empty(), "over a kit piece")

func _o464b06cd() -> void :
	var pieces: Array = [piece(1, "test_oak_wall_edge", TILE, 1), piece(2, "test_stone_floor", TILE + Vector2i.RIGHT, 0)]

	assert_true(HousingBuildTools._o4a5539ae(pieces, TILE, "floor_oak", _oe521e059).is_empty(), "a wall is not a floor")
	assert_true(HousingBuildTools._o4a5539ae(pieces, TILE + Vector2i.RIGHT, "wall_oak", _oe521e059).is_empty(), "a floor is not a wall")
	assert_true(HousingBuildTools._o4a5539ae([piece(3, "floor_oak", TILE, 0)], TILE, "floor_oak", _oe521e059).is_empty(), "the same piece")



func _o7366905a() -> void :
	assert_true(HousingBuildTools._o0f7fb0b1(_o43d03c71.test_oak_floor))
	assert_false(HousingBuildTools._o0f7fb0b1(Utils.piece_definitions.floor_oak))
	assert_false(HousingBuildTools._o0f7fb0b1({}), "a key that is no piece")

func _oef1fdd26() -> void :
	assert_eq(HousingBuildTools._o991e6ee2(Utils.piece_definitions.wooden_floor_normal), "floor_oak")
	assert_eq(HousingBuildTools._o991e6ee2({"family": "wooden", "type": "wall"}), "wall_oak")
	assert_eq(HousingBuildTools._o991e6ee2({"family": "wooden", "type": "corner"}), "wall_oak", "a corner is a wall to the kit")
	assert_eq(HousingBuildTools._o991e6ee2({"family": "stone", "type": "doorway"}), "door_stone_archway", "by material, whatever the key")
	assert_eq(HousingBuildTools._o991e6ee2({"family": "marble", "type": "ground"}), "floor_marble")

func _od03e5565() -> void :
	assert_eq(HousingBuildTools._o991e6ee2({"family": "wooden_light", "type": "ground"}), "floor_oak_light", "not the oak floor")
	assert_eq(HousingBuildTools._o991e6ee2({"family": "wooden_bloodwood", "type": "doorway"}), "door_bloodwood")
	assert_eq(HousingBuildTools._o991e6ee2({"family": "stone_light", "type": "ground"}), "floor_stone_light", "not the stone floor")
	assert_eq(HousingBuildTools._o991e6ee2({"family": "marble_ruby_light", "type": "wall"}), "wall_marble_ruby_light")
	assert_eq(HousingBuildTools._o991e6ee2({"family": "granite", "type": "wall"}), "wall_granite")

func _o81cd5664() -> void :
	assert_eq(HousingBuildTools._o991e6ee2({"family": "granite_lapis_light_wood", "type": "wall"}), "wall_granite_lapis_light_timber")
	assert_eq(HousingBuildTools._o991e6ee2({"family": "granite_lapis_light_wood", "type": "corner"}), "wall_granite_lapis_light_timber")
	assert_eq(HousingBuildTools._o991e6ee2({"family": "granite_lapis_light_wood", "type": "ground"}), "floor_granite_lapis_light_cobble")
	assert_eq(HousingBuildTools._o991e6ee2({"family": "stone_wood", "type": "doorway"}), "door_oak", "a timbered wall takes the oak doorway")

func _od76bd0f5() -> void :
	var unmapped: Array = []

	for key in Utils.piece_definitions:
		var definition: Dictionary = Utils.piece_definitions[key]

		if not HousingBuildTools._o0f7fb0b1(definition) or str(definition.get("family", "")).is_empty() or not definition.get("type", "") in HousingBuildTools._o48ccff7d:
			continue

		var kit_key: String = HousingBuildTools._o991e6ee2(definition)

		if kit_key.is_empty() or HousingBuildTools._o0164c0e4(Utils.piece_definitions[kit_key]) != HousingBuildTools._o48ccff7d[definition.type]:
			unmapped.append(key)

	assert_eq(unmapped, [], "every classic floor, wall, corner, and doorway has its kit piece")

func _ob2b04fdf() -> void :
	assert_eq(HousingBuildTools._o991e6ee2({"family": "granite_moss", "type": "wall"}), "", "a family the kit has not got")
	assert_eq(HousingBuildTools._o991e6ee2({"family": "stone", "type": "furniture"}), "", "a type the kit has not got")
	assert_eq(HousingBuildTools._o991e6ee2({"type": "ground"}), "", "no family")

func _oa6ee6e38() -> void :
	assert_eq(HousingBuildTools._ocb49ed15(Utils.piece_definitions.wall_marble_ruby), "door_marble_ruby")
	assert_eq(HousingBuildTools._ocb49ed15(Utils.piece_definitions.window_stone), "door_stone_archway")
	assert_false(HousingBuildTools._o7c18207d(Utils.piece_definitions.wall_bloodwood))

func _o09ffb85f() -> void :
	assert_true(HousingBuildTools._o7c18207d(Utils.piece_definitions.wall_granite_lapis_timber))
	assert_eq(HousingBuildTools._ocb49ed15(Utils.piece_definitions.wall_granite_lapis_timber), "door_oak")
	assert_eq(HousingBuildTools._ocb49ed15(Utils.piece_definitions.window_marble_ruby_light_timber), "door_oak")

func _o3636f342() -> void :
	assert_eq(HousingBuildTools._ocb49ed15(Utils.piece_definitions.floor_granite_lapis_cobble), "")
	assert_eq(HousingBuildTools._ocb49ed15(Utils.piece_definitions.door_oak), "")
	assert_true(HousingBuildTools._o7c18207d(Utils.piece_definitions.floor_stone_cobble), "a cobbled floor goes with timber")



func _o295d2d97() -> void :
	var window: Dictionary = Utils.piece_definitions.window_granite_lapis_light_timber

	assert_eq(HousingBuildTools._o5fae910e(window), "granite_lapis_light_timber")
	assert_eq(HousingBuildTools._o49611187(window), "granite_lapis")
	assert_true(HousingBuildTools._o8ee751e9(window))
	assert_true(HousingBuildTools._o7c18207d(window))

	assert_eq(HousingBuildTools._o49611187(Utils.piece_definitions.floor_stone_coal_light_cobble), "stone_coal")
	assert_eq(HousingBuildTools._o49611187(Utils.piece_definitions.floor_oak_light), "oak", "light oak is a variant of oak")
	assert_eq(HousingBuildTools._o49611187(Utils.piece_definitions.door_stone_archway), "stone", "by material, whatever the key")
	assert_false(HousingBuildTools._o8ee751e9(Utils.piece_definitions.wall_marble_ruby))

func _o623aa75a() -> void :
	var materials: Dictionary = HousingBuildTools._o02e5a636()

	assert_eq(materials.keys(), ["oak", "palm", "heliphatit", "aquasillius", "alkythn", "bloodwood", "puhrix", "soul", "stone", "stone_coal", "stone_opal", "granite", "granite_lapis", "marble", "marble_citrine", "marble_emerald", "marble_ruby", "marble_amethyst"])
	assert_eq(materials.marble_ruby, {"level": 90, "icon_key": "wall_marble_ruby"})
	assert_eq(materials.stone_opal.level, 20, "the plain colourway decides")

func _od68be503() -> void :
	assert_eq(HousingBuildTools._ob538e1e9("marble_ruby", false, false), ["floor_marble_ruby", "wall_marble_ruby", "door_marble_ruby", "window_marble_ruby"])
	assert_eq(HousingBuildTools._ob538e1e9("stone", false, false), ["floor_stone", "wall_stone", "door_stone_archway", "window_stone"])
	assert_eq(HousingBuildTools._ob538e1e9("oak", true, false), ["floor_oak_light", "wall_oak_light", "door_oak_light", "window_oak_light"])

func _o8b104506() -> void :
	assert_eq(HousingBuildTools._ob538e1e9("granite_lapis", false, true), ["floor_granite_lapis_cobble", "wall_granite_lapis_timber", "door_oak", "window_granite_lapis_timber"])
	assert_eq(HousingBuildTools._ob538e1e9("stone_opal", true, true), ["floor_stone_opal_light_cobble", "wall_stone_opal_light_timber", "door_oak", "window_stone_opal_light_timber"])

func _o4b89c572() -> void :
	assert_true(HousingBuildTools._occf3213c("oak", true, false), "light oak")
	assert_false(HousingBuildTools._occf3213c("oak", false, true), "no timbered oak")
	assert_false(HousingBuildTools._occf3213c("bloodwood", true, false), "no light bloodwood")
	assert_true(HousingBuildTools._occf3213c("marble_ruby", true, true))



func _o90dcb5b3() -> void :
	assert_eq(HousingBuildTools._o987bcdbf(_o43d03c71.test_oak_floor, 2), HousingBuildTools._o0e79df1f)
	assert_eq(HousingBuildTools._o987bcdbf(_o43d03c71.test_oak_wall, 0), HousingBuildTools._o4841e184)
	assert_eq(HousingBuildTools._o987bcdbf(_o43d03c71.test_old_door, 0), HousingBuildTools._o4841e184)
	assert_eq(HousingBuildTools._o987bcdbf(_o43d03c71.test_bench, 2), 2, "anything else keeps the chosen layer")

func _o5d20ccad() -> void :
	var pieces: Array = [piece(1, "test_oak_floor", TILE, 0), piece(2, "test_oak_wall", TILE + Vector2i(0, -1), 1)]

	assert_eq(HousingBuildTools._od402af5c(pieces, TILE, _oe521e059).id, 2)
	assert_eq(HousingBuildTools._od402af5c(pieces, TILE, _oe521e059, 0).id, 1)
	assert_true(HousingBuildTools._od402af5c(pieces, TILE + Vector2i.RIGHT, _oe521e059).is_empty())



func _of74649a6() -> void :
	assert_eq(HotbarChords._ob43ce0f9.size(), HotbarChords._o3579f04e.size())

	for action in HotbarChords._ob43ce0f9:
		if not action.is_empty():
			assert_true(InputMap.has_action(action), "%s is an action" % action)

func _ofbc4b0a5() -> void :
	for action in ["build_undo", "build_redo", "build_grid", "build_eyedropper"]:
		assert_false(InputMap.action_get_events(action).is_empty(), "%s is bound" % action)



func _o1aee6855() -> void :
	var was_building: bool = Modules._o5e6ea8bc
	var controller: BuildController = _od62bfa1d()

	Modules._o5e6ea8bc = true
	controller.active_tool = BuildController._o42468226

	assert_true(controller._ocd3b2f17(_o20501ea5(KEY_ESCAPE)), "Escape disarms the tool")
	assert_eq(controller.active_tool, BuildController._o4798a34b)
	assert_true(controller._o510208df(), "and claims the press, so Settings does not open too")

	var grid: bool = controller.layer_overlay.grid_shown

	assert_true(controller._ocd3b2f17(_o20501ea5(KEY_G, true)), "Ctrl+G is the grid")
	assert_ne(controller.layer_overlay.grid_shown, grid)

	Modules._o5e6ea8bc = was_building

func _obd95263e() -> void :
	var was_building: bool = Modules._o5e6ea8bc
	var controller: BuildController = _od62bfa1d()

	Modules._o5e6ea8bc = true

	assert_false(controller._ocd3b2f17(_o20501ea5(KEY_ESCAPE)), "nothing armed, so Escape is the panels' own")
	assert_false(controller._o510208df())

	Modules._o5e6ea8bc = was_building

func _o32af8dab() -> void :
	var was_building: bool = Modules._o5e6ea8bc
	var controller: BuildController = _od62bfa1d()
	var field: LineEdit = LineEdit.new()

	add_child_autofree(field)
	field.grab_focus()

	Modules._o5e6ea8bc = true
	controller.active_tool = BuildController._o42468226

	assert_false(controller._ocd3b2f17(_o20501ea5(KEY_L)), "the layer key types instead")
	assert_false(controller._ocd3b2f17(_o20501ea5(KEY_ESCAPE)))
	assert_eq(controller.active_tool, BuildController._o42468226, "the armed tool is untouched")
	assert_false(controller._o510208df())

	field.release_focus()
	Modules._o5e6ea8bc = was_building

func _o3c043700() -> void :
	var dropdown: DropdownElement = (load("res://resources/dropdown.tscn") as PackedScene).instantiate()

	add_child_autofree(dropdown)

	assert_false(DropdownElement._ob6e169ca())

	dropdown.get_popup().popup()

	assert_true(DropdownElement._ob6e169ca(), "an open list hears Escape first")

	dropdown.get_popup().hide()

	assert_true(DropdownElement._ob6e169ca(), "and the Escape that closed it opens nothing else")

	DropdownElement.last_closed_frame = Vector2i(-1, -1)

	assert_false(DropdownElement._ob6e169ca(), "a closed list holds nothing after that frame")

func _oa080fbbb() -> void :
	var dropdown: DropdownElement = (load("res://resources/dropdown.tscn") as PackedScene).instantiate()

	add_child(dropdown)
	dropdown.get_popup().popup()
	dropdown.free()

	DropdownElement.last_closed_frame = Vector2i(-1, -1)

	assert_false(DropdownElement._ob6e169ca(), "the freed list cannot keep Escape")

func _o43cbfa25() -> void :
	var stamp: Vector2i = Utils._o0839447c()

	assert_true(Utils._o81461437(stamp))
	assert_false(Utils._o81461437(stamp - Vector2i.ONE))

func _ob14e660f() -> void :
	var controller: BuildController = _od62bfa1d()

	controller.is_placing = true
	controller._obfaae93a = "test_bench"
	controller._o873b4295 = Time.get_ticks_msec()

	controller._o8e58bf3d("housing:MISSING_MATERIALS")

	assert_true(controller.is_placing, "still armed")
	assert_true(controller.placement_reason.visible, "the reason hangs under the ghost")
	assert_eq(controller.placement_reason.text, Utils._o21becd7d("housing:MISSING_MATERIALS"))

func _od073ed17() -> void :
	var controller: BuildController = _od62bfa1d()

	controller.is_placing = true
	controller._obfaae93a = "test_bench"
	controller._o873b4295 = Time.get_ticks_msec() - HousingBuildQueue._o54c7ccc7 - 1

	controller._o8e58bf3d("housing:MISSING_MATERIALS")

	assert_false(controller.placement_reason.visible)
