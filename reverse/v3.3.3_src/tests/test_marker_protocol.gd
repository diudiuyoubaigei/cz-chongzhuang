extends GutTest










const _o75d419fa: int = 200
const _od940e6c0: int = 130


const INTERVAL_MS: int = 1000


const EVENT_KEY: String = "event:5-spirit"
const EVENT_ICON: String = "mob:spirit_of_celebration"
const EVENT_LABEL: String = "Spirit of Celebration"
const EVENT_ENTITY: String = "5-spirit"
const EVENT_TILE: Vector2i = Vector2i(300, 450)
const EVENT_PROGRESS: int = 73


const MEMBER_KEY: String = "party:char-1"
const MEMBER_LABEL: String = "Bob"
const MEMBER_TILE: Vector2i = Vector2i(12, 34)








func write_server_string(outgoing: OutgoingPacket, value: String) -> void :

	if value.is_empty():
		outgoing.write_short(-1)
		return

	outgoing.write_string(value)


func _o306a0386(outgoing: OutgoingPacket, row: Dictionary) -> void :
	write_server_string(outgoing, row.key)
	outgoing.write_unsigned_byte(row.category)
	outgoing.write_unsigned_byte(row.scope)
	write_server_string(outgoing, row.icon)
	write_server_string(outgoing, row.label)
	outgoing.write_short(row.x)
	outgoing.write_short(row.y)
	outgoing.write_unsigned_byte(row.progress)
	outgoing.write_unsigned_byte(row.flags)
	write_server_string(outgoing, row.entity)


func _oaa65c905() -> Dictionary:
	return {
		"key": EVENT_KEY, 
		"category": Enums.MarkerCategory.WorldEvent, 
		"scope": Enums.MarkerScope.World, 
		"icon": EVENT_ICON, 
		"label": EVENT_LABEL, 
		"x": EVENT_TILE.x, 
		"y": EVENT_TILE.y, 
		"progress": EVENT_PROGRESS, 
		"flags": Enums.MarkerFlag.Moving | Enums.MarkerFlag.Trackable | Enums.MarkerFlag.Pulse, 
		"entity": EVENT_ENTITY
	}


func _o0306ebf3() -> Dictionary:
	return {
		"key": MEMBER_KEY, 
		"category": Enums.MarkerCategory.PartyMember, 
		"scope": Enums.MarkerScope.Party, 
		"icon": "", 
		"label": MEMBER_LABEL, 
		"x": MEMBER_TILE.x, 
		"y": MEMBER_TILE.y, 
		"progress": MarkerConstants._ob5b77931, 
		"flags": Enums.MarkerFlag.Moving, 
		"entity": ""
	}




func _oaffdd0ac() -> void :
	assert_eq(Packets.Marker, 105, "Marker is packet 105, appended after Request")
	assert_eq(Opcodes.Marker.Snapshot, 0, "SNAPSHOT is opcode 0")
	assert_eq(Opcodes.Marker.Delta, 1, "DELTA is opcode 1")
	assert_eq(Enums.MarkerFlag.Moving, 1, "MOVING is bit 0")
	assert_eq(Enums.MarkerFlag.Trackable, 2, "TRACKABLE is bit 1")
	assert_eq(Enums.MarkerFlag.Pulse, 4, "PULSE is bit 2")




func _ocdf2355e() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Marker, Opcodes.Marker.Snapshot)

	outgoing.write_unsigned_byte(_o75d419fa)
	outgoing.write_short(INTERVAL_MS)
	outgoing.write_unsigned_byte(2)

	outgoing.write_unsigned_byte(_od940e6c0)
	_o306a0386(outgoing, _oaa65c905())

	outgoing.write_unsigned_byte(0)
	_o306a0386(outgoing, _o0306ebf3())

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)
	var info: Dictionary = MarkerHandler.read(packet)

	assert_eq(packet.remaining(), 0, "the snapshot is read to its last byte")
	assert_eq(info.opcode, Opcodes.Marker.Snapshot, "the opcode decodes")
	assert_eq(info.session, _o75d419fa, "the session byte reads unsigned")
	assert_eq(info.interval_ms, INTERVAL_MS, "the cadence is read, never restated")
	assert_eq(info.rows.size(), 2, "both rows are read")

	var event: Dictionary = info.rows[0]
	var expected: Dictionary = _oaa65c905()

	expected["handle"] = _od940e6c0

	assert_eq(event, expected, "the event row reads field for field, its handle unsigned")

	var member: Dictionary = info.rows[1]

	assert_eq(member.handle, 0, "the second handle reads")
	assert_eq(member.icon, "", "a -1 length reads as an empty icon")
	assert_eq(member.entity, "", "a -1 length reads as an empty entity")
	assert_eq(member.progress, MarkerConstants._ob5b77931, "no bar reads as 255, not -1")
	assert_eq(Vector2i(member.x, member.y), MEMBER_TILE, "the tile reads")




func _o70d5b0b5() -> void :
	var bytes: PackedByteArray = PackedByteArray([
		Packets.Marker, Opcodes.Marker.Delta, 
		201, 3, 
		Enums.MarkerChange.Remove, 250, 
		Enums.MarkerChange.Move, 7, 1, 44, 1, 194, 
		Enums.MarkerChange.Update, 7, 255, 255, 0, 3, 66, 111, 98, 42, 5
	])

	var packet: IncomingPacket = IncomingPacket.new(bytes)
	var info: Dictionary = MarkerHandler.read(packet)

	assert_eq(packet.remaining(), 0, "the delta is read to its last byte")
	assert_eq(info.session, 201, "the session byte reads unsigned")
	assert_eq(info.rows.size(), 3, "every row is read")

	assert_eq(info.rows[0], {"change": Enums.MarkerChange.Remove, "handle": 250}, "a removal is its handle alone")

	assert_eq(info.rows[1], {
		"change": Enums.MarkerChange.Move, 
		"handle": 7, 
		"x": 300, 
		"y": 450
	}, "a move carries only the tile")

	assert_eq(info.rows[2], {
		"change": Enums.MarkerChange.Update, 
		"handle": 7, 
		"icon": "", 
		"label": "Bob", 
		"progress": 42, 
		"flags": 5
	}, "an update carries the icon, label, progress and flags")


func _ofef36805() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Marker, Opcodes.Marker.Delta)

	outgoing.write_unsigned_byte(_o75d419fa)
	outgoing.write_unsigned_byte(1)
	outgoing.write_unsigned_byte(Enums.MarkerChange.Add)
	outgoing.write_unsigned_byte(_od940e6c0)
	_o306a0386(outgoing, _oaa65c905())

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)
	var info: Dictionary = MarkerHandler.read(packet)
	var expected: Dictionary = _oaa65c905()

	expected["handle"] = _od940e6c0
	expected["change"] = Enums.MarkerChange.Add

	assert_eq(packet.remaining(), 0, "the ADD is read to its last byte")
	assert_eq(info.rows[0], expected, "the ADD row reads as a snapshot row with its change")


func _o526c893f() -> void :
	var bytes: PackedByteArray = PackedByteArray([
		Packets.Marker, Opcodes.Marker.Delta, 
		1, 2, 
		Enums.MarkerChange.Remove, 4, 
		9, 5, 0, 1
	])

	var info: Dictionary = MarkerHandler.read(IncomingPacket.new(bytes))

	assert_eq(info.rows.size(), 1, "only the rows before the unknown change are kept")
	assert_eq(info.rows[0].handle, 4, "the removal before it stands")


func _o2d6a74b2() -> void :
	var info: Dictionary = MarkerHandler.read(IncomingPacket.new(PackedByteArray([Packets.Marker, 9, 1, 2])))

	assert_eq(info, {"opcode": 9}, "nothing past the opcode is guessed at")




func _oa3229dfb() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Party, Opcodes.Party.Sync)
	var flags: int = Modules.PartyFlag.OnGroupTask | Modules.PartyFlag.Eligible

	outgoing.write_unsigned_byte(1)
	write_server_string(outgoing, "char-1")
	outgoing.write_int(55)
	outgoing.write_int(99)
	outgoing.write_short(60)
	write_server_string(outgoing, "REGION_MUDWICH")
	outgoing.write_unsigned_byte(flags)

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)
	var info: Dictionary = PartyHandler.read(packet)

	assert_eq(packet.remaining(), 0, "the row is read to its last byte and no further")

	assert_eq(info.sync, [{
		"id": "char-1", 
		"health": 55, 
		"max_health": 99, 
		"level": 60, 
		"location": "REGION_MUDWICH", 
		"flags": flags
	}], "the trimmed row reads field for field, the flags unsigned")
