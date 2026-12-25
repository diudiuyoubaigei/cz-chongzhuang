extends GutTest










var saved_packer: RefCounted


var state: TabletState







const _o3d256e84: Dictionary = {
	"tablet_zeta": {"name": "Zeta Teleport Tablet", "teleport": {"name": "Zeta", "x": 30, "y": 40, "index": 0}}, 
	"tablet_alpha": {"name": "Alpha Teleport Tablet", "teleport": {"name": "Alpha", "x": 10, "y": 20, "index": 2}}, 
	"tablet_escape": {"name": "Escape Tablet", "teleport": {"name": "Home", "x": 5, "y": 6, "index": 1, "origin": "wastelands", "channel": 5, "quests": ["tutorial"]}}, 
	"tablet_loose": {"name": "Loose Teleport Tablet", "teleport": {"name": "Loose", "x": 1, "y": 1}}, 
	"logs": {"name": "Logs"}
}





func _o7594f807() -> void :
	saved_packer = Network.packer
	Network.packer = EchoPacker.new()

	Network.send_queue.clear()

	state = TabletState.new()
	state._o5d755dbc(_o3d256e84)

func _o8d502f94() -> void :
	Network.send_queue.clear()
	Network.packer = saved_packer






func _o6b3ea4d5(slots: Array) -> InventoryState:
	var inventory: InventoryState = InventoryState.new()

	for index in slots.size():
		var entry: Array = slots[index]

		inventory.slots.append({"index": index, "key": entry[0], "count": entry[1], "locked": entry[2]})

	return inventory


func sent() -> Array[IncomingPacket]:
	var packets: Array[IncomingPacket] = []

	for bytes in Network.send_queue:
		packets.append(IncomingPacket.new(bytes))

	return packets



func _o365fba9c() -> void :
	state.set_count("tablet_old", 9)

	watch_signals(state)

	state.apply({
		"opcode": Opcodes.ContainerOpcode.Open, "type": Enums.ContainerType.TabletStore, 
		"ownership": {"tablet_alpha": 3, "tablet_zeta": 1200, "tablet_none": 0}
	})

	assert_eq(state._o1f0101ac("tablet_alpha"), 3)
	assert_eq(state._o1f0101ac("tablet_zeta"), 1200, "an int count past a short")
	assert_eq(state._o1f0101ac("tablet_old"), 0, "the snapshot replaces what was there")
	assert_false(state.counts.has("tablet_none"), "a zero is no entry")
	assert_signal_emit_count(state, "changed", 1)

func _od2ed02e7() -> void :
	state.apply({"opcode": Opcodes.ContainerOpcode.Update, "type": Enums.ContainerType.TabletStore, "item_key": "tablet_alpha", "quantity": 4})

	assert_eq(state._o1f0101ac("tablet_alpha"), 4)

	state.apply({"opcode": Opcodes.ContainerOpcode.Update, "type": Enums.ContainerType.TabletStore, "item_key": "tablet_alpha", "quantity": 0})

	assert_false(state.counts.has("tablet_alpha"), "spent to zero")

func _of9b268ba() -> void :
	watch_signals(state)

	state.apply({"opcode": Opcodes.ContainerOpcode.Open, "type": Enums.ContainerType.CosmeticBank, "ownership": {"tablet_alpha": 2}})
	state.apply({"opcode": Opcodes.ContainerOpcode.Batch, "type": Enums.ContainerType.TabletStore, "slots": []})

	assert_eq(state._o1f0101ac("tablet_alpha"), 0, "the cosmetic bank is not the store")
	assert_signal_emit_count(state, "changed", 0)

func _oe8366f7b() -> void :
	var open: OutgoingPacket = OutgoingPacket.new(Packets.ContainerPacket, Opcodes.ContainerOpcode.Open)

	open.write_byte(Enums.ContainerType.TabletStore)
	open.write_short(2)
	open.write_string("tablet_alpha")
	open.write_int(1000)
	open.write_string("tablet_zeta")
	open.write_int(7)

	var info: Dictionary = ContainerPacketHandler.read(IncomingPacket.new(open.buffer))

	assert_eq(info.type, Enums.ContainerType.TabletStore)
	assert_eq(info.ownership, {"tablet_alpha": 1000, "tablet_zeta": 7})

	var update: OutgoingPacket = OutgoingPacket.new(Packets.ContainerPacket, Opcodes.ContainerOpcode.Update)

	update.write_byte(Enums.ContainerType.TabletStore)
	update.write_string("tablet_zeta")
	update.write_int(6)

	info = ContainerPacketHandler.read(IncomingPacket.new(update.buffer))

	assert_eq([info.item_key, info.quantity], ["tablet_zeta", 6], "one key and its count, not slot updates")


func _o0adeba68() -> OutgoingPacket:
	var packet: OutgoingPacket = OutgoingPacket.new(Packets.ContainerPacket, Opcodes.ContainerOpcode.Locks)

	packet.write_byte(Enums.ContainerType.TabletStore)
	packet.write_short(2)

	packet.write_string("tablet_alpha")
	packet.write_byte(2)
	packet.write_byte(Enums.TabletRequirement.Quest)
	packet.write_byte(1)
	packet.write_string("royaldrama")
	packet.write_string("Royal Drama")
	packet.write_byte(Enums.TabletRequirement.AnyAchievement)
	packet.write_byte(2)
	packet.write_string("ratking")
	packet.write_string("Rat King")
	packet.write_string("secret")
	packet.write_string("")

	packet.write_string("tablet_zeta")
	packet.write_byte(1)
	packet.write_byte(Enums.TabletRequirement.Achievement)
	packet.write_byte(1)
	packet.write_string("miner")
	packet.write_string("Miner")

	return packet

func _o62357891() -> void :
	var packet: OutgoingPacket = _o0adeba68()
	var info: Dictionary = ContainerPacketHandler.read(IncomingPacket.new(packet.buffer))
	var parser: NetworkParser = autofree(NetworkParser.new())
	var legacy: Dictionary = parser._o3da8555e(IncomingPacket.new(packet.buffer))

	assert_eq([info.opcode, info.type], [Opcodes.ContainerOpcode.Locks, Enums.ContainerType.TabletStore])
	assert_eq(info.locks.size(), 2)
	assert_eq(info.locks[0].key, "tablet_alpha")
	assert_eq(info.locks[0].requirements[0], {"type": Enums.TabletRequirement.Quest, "entries": [{"key": "royaldrama", "name": "Royal Drama"}]})
	assert_eq(info.locks[0].requirements[1].entries[1], {"key": "secret", "name": ""}, "a secret achievement has no name")
	assert_eq(info.locks[1].requirements[0].type, Enums.TabletRequirement.Achievement)
	assert_eq(legacy.locks, info.locks, "the parser the game falls back on reads it the same")

func _oa4860613() -> void :
	var info: Dictionary = ContainerPacketHandler.read(IncomingPacket.new(_o0adeba68().buffer))

	watch_signals(state)

	state.apply(info)

	assert_true(state.is_locked("tablet_alpha"))
	assert_eq(state._o19af8b05("tablet_zeta")[0].entries[0].name, "Miner")
	assert_false(state.is_locked("tablet_escape"), "a tablet left out is open")
	assert_signal_emit_count(state, "changed", 1)


	state.apply({"opcode": Opcodes.ContainerOpcode.Locks, "type": Enums.ContainerType.TabletStore, "locks": []})

	assert_false(state.is_locked("tablet_alpha"), "the empty list opens every tablet")
	assert_signal_emit_count(state, "changed", 2)


	state.apply(info)
	TabletState._o545ad172(_o6b3ea4d5([["tablet_alpha", 3, false]]), "tablet_alpha", 3)

	assert_eq(sent().size(), 1, "the deposit goes out for a locked tablet")

func _oc648e6e6() -> void :
	state.set_count("tablet_alpha", 2)

	watch_signals(state)

	state.locks["tablet_alpha"] = [{"type": Enums.TabletRequirement.Quest, "entries": []}]

	state.clear()

	assert_true(state.counts.is_empty())
	assert_true(state.locks.is_empty(), "and the lock list with it")
	assert_false(state._o58087358, "rebuilt from the next session's data")
	assert_signal_emit_count(state, "changed", 1)



func _o41f865e9() -> void :
	var keys: Array[String] = []

	for tablet in state._o2e86fd08():
		keys.append(tablet.key)

	assert_eq(keys, ["tablet_zeta", "tablet_escape", "tablet_alpha", "tablet_loose"] as Array[String], "by index, unplaced last")

func _o1169835e() -> void :
	var escape: Dictionary = state.get_entry("tablet_escape")

	assert_eq([escape.name, escape.x, escape.y, escape.origin, escape.channel], ["Home", 5, 6, "wastelands", 5])
	assert_eq(escape.quests, ["tutorial"] as Array[String])
	assert_true(state._o37a72fef("tablet_alpha"))
	assert_true(state._o37a72fef("tablet_alpha_noted"), "a noted tablet is still one")
	assert_false(state._o37a72fef("logs"), "no teleport block, no tablet")

func _o529747c6() -> void :
	state.set_count("tablet_alpha", 1)
	state.set_count("tablet_zeta", 3)
	state.set_count("tablet_retired", 5)

	assert_eq(state._o735309f6(), 2, "a stored key no longer in the data is drawn nowhere")



func _o3ac3324f() -> void :
	var bag: InventoryState = _o6b3ea4d5([
		["tablet_alpha", 2, false], ["logs", 5, false], ["tablet_alpha_noted", 10, false], ["tablet_zeta", 4, true]
	])

	assert_eq(TabletState._o65351f04(bag, "tablet_alpha"), 12, "plain and noted")
	assert_eq(TabletState._o65351f04(bag, "tablet_zeta"), 4, "a locked stack is still in the bag")
	assert_eq(TabletState._o65351f04(bag, "tablet_zeta", true), 0, "but Store all leaves it")
	assert_eq(state._oa8490292(bag), 12)
	assert_eq(TabletState.get_locked_slots(bag), [3] as Array[int])



func _o32e4ec3d() -> void :
	TabletState._of73493b0("tablet_alpha")

	var packet: IncomingPacket = sent()[0]

	assert_eq(packet.id, Packets.ContainerPacket)
	assert_eq(packet.read_byte(), Opcodes.ContainerOpcode.Use)
	assert_eq(packet.read_byte(), Enums.ContainerType.TabletStore)
	assert_eq(packet.read_string(), "tablet_alpha")

func _o381ed58c() -> void :
	var bag: InventoryState = _o6b3ea4d5([["tablet_alpha", 3, false], ["logs", 1, false], ["tablet_alpha_noted", 10, false]])

	TabletState._o545ad172(bag, "tablet_alpha", 5)

	var packets: Array[IncomingPacket] = sent()

	assert_eq(packets.size(), 2, "two stacks")

	var moves: Array = []

	for packet in packets:
		moves.append([packet.read_byte(), packet.read_byte(), packet.read_short(), packet.read_int()])

	var deposit: int = Opcodes.ContainerOpcode.Deposit
	var store: int = Enums.ContainerType.TabletStore

	assert_eq(moves, [[deposit, store, 0, 3], [deposit, store, 2, 2]], "the first stack whole, the rest from the noted one")

func _o1d4c97e0() -> void :
	TabletState._o008caab2(_o6b3ea4d5([["tablet_alpha", 3, true], ["logs", 1, false], ["tablet_zeta", 1, true]]))

	var packet: IncomingPacket = sent()[0]

	assert_eq(packet.read_byte(), Opcodes.ContainerOpcode.Deposit)
	assert_eq(packet.read_byte(), Enums.ContainerType.TabletStore)
	assert_eq(packet.read_short(), -1, "every slot")
	assert_eq(packet.read_short(), 2, "two locked")
	assert_eq([packet.read_short(), packet.read_short()], [0, 2])






class EchoPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
