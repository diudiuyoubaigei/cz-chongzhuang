extends GutTest























var parser: NetworkParser






const _oe7e30300: int = (1 << Modules.GuildPermission.Kick) | (1 << Modules.GuildPermission.EditRanks)
const _oa27df8aa: String = "Vanguard"


const _o01a706a0: int = 31









const _oc7539c4d: int = 2150532779
const _ob8e990a1: int = 16166445
const _o95c22c92: int = 10239316



const _oe5f1f978: int = 4294356525


const GUILD_TASK_SLOTS: int = 5
const _odb908461: int = 1726000500000



const _ocf6d4f8c: int = 1726000000000
const _o356ce55a: int = 1726043200000
const _oe0600bc9: int = 30
const GUILD_TASK_PURCHASE_SIZE: int = 5



const _o4cd7b842: int = 37
const _oada0d0b8: int = 69


const _o328b0ba7: int = 4
const _oaa442338: int = 15


const _o421b75b1: int = 4
const _oacd1f23c: int = 42


const _o3946d552: int = Modules.GuildRank.Master
const _o0f428fbf: int = 7


const _obf641aec: int = 1726000777000


const _o78b47b7a: int = 2
const _o2ee2e6d9: int = 37
const _oc1fbc6ba: int = 3
const _o3014e682: int = 250


const _o67831fd1: int = -1


const _o39c484fe: int = 4815162342
const _o5fa9ed5e: int = 1800000000000


const _o4ac4364b: int = 2
const _o0cc340f9: int = 1726000888000



const _o7633a357: String = "misc:GUILD_AREA_BASIC"
const _o6e8a249e: int = 24
const GUILD_AREA_PRICE: int = 1000000


const _o71a6abe6: String = "guild_banner"



const _o65d7ba0b: int = 1790812800000
const _of20e0d24: int = 1788221100000





func _o7594f807() -> void :
	parser = NetworkParser.new()
	add_child_autofree(parser)





func _ofe452643(packet_id: int, opcode: int = -1, data: Dictionary = {}) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(packet_id, opcode)
	outgoing.write_data(data)



	return IncomingPacket.new(outgoing.buffer)





func _of7adf70f(packet: IncomingPacket) -> Dictionary:
	return GuildHandler.read(packet)






func _o7a20daf0(type: int, level: int) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.Login)

	outgoing.write_string("shardvale")
	outgoing.write_string("Shardvale")
	outgoing.write_string("owner-1")
	outgoing.write_byte(Modules.GuildJoinPolicy.Approval)

	outgoing.write_int(_oc7539c4d)
	outgoing.write_byte(Modules.BannerOutline.StyleThree)
	outgoing.write_int(_ob8e990a1)
	outgoing.write_byte(Modules.BannerCrests.Phoenix)
	outgoing.write_int(_o95c22c92)

	outgoing.write_byte(type)
	outgoing.write_short(level)

	outgoing.write_long(_oe7e30300)

	for rank in range(Modules.GuildRank.size()):
		outgoing.write_string(_oa27df8aa if rank == Modules.GuildRank.Elite else "")


	outgoing.write_short(_o01a706a0)
	outgoing.write_short(1)

	outgoing.write_double(0.625)
	outgoing.write_long(9001)


	outgoing.write_long(8000)
	outgoing.write_long(12000)


	outgoing.write_short(1)
	outgoing.write_string("owner-1")
	outgoing.write_string("Aurora")
	outgoing.write_short(-1)
	outgoing.write_byte(7)
	outgoing.write_long(1726000000000)
	outgoing.write_long(1726000123456)
	outgoing.write_short(1)

	return IncomingPacket.new(outgoing.buffer)





func _oeb8442a7() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Interface, Opcodes.Interface.Open, {
		"identifier_string": "inventory"
	})

	assert_eq(packet.id, Packets.Interface, "packet id should survive the round-trip")

	var info: Dictionary = parser._o1a051dca(packet)

	assert_eq(info.get("opcode"), Opcodes.Interface.Open, "opcode byte should decode to Interface.Open")
	assert_eq(info.get("identifier"), "inventory", "identifier string should decode intact")



func _o7baecdf4() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Interface, Opcodes.Interface.Close, {
		"identifier_string": "bank"
	})

	var info: Dictionary = parser._o1a051dca(packet)

	assert_eq(info.get("opcode"), Opcodes.Interface.Close, "opcode should decode to Interface.Close")
	assert_eq(info.get("identifier"), "bank", "identifier should decode intact")





func _o0d3b575a() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Bubble, Opcodes.Bubble.Entity, {
		"instance_string": "mob-42", 
		"message_string": "Hello traveller"
	})

	var info: Dictionary = parser._o1a051dca(packet)

	assert_eq(info.get("opcode"), Opcodes.Bubble.Entity, "opcode should decode to Bubble.Entity")
	assert_eq(info.get("instance"), "mob-42", "instance string should decode intact")
	assert_eq(info.get("message"), "Hello traveller", "trailing message should decode intact")





func _o5ddb5962() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Diurnal, -1, {
		"progress_double": 0.75
	})

	var info: Dictionary = parser._o1a051dca(packet)

	assert_almost_eq(float(info.get("progress", -1.0)), 0.75, 0.0001, "progress double should round-trip")





func _o4b847623() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Warp, Opcodes.Warp.Sync, {
		"time_int": 12345
	})

	var info: Dictionary = parser._o1a051dca(packet)

	assert_eq(info.get("opcode"), Opcodes.Warp.Sync, "opcode should decode to Warp.Sync")
	assert_eq(info.get("time"), 12345, "time int should round-trip")





func _o6281ec88() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Area, Opcodes.Area.Location, {
		"name_string": "Ogre Cave"
	})

	var info: Dictionary = AreaHandler.read(packet)

	assert_eq(Opcodes.Area.Location, 11, "Location is appended after WildFishing (wire ordinal 11)")
	assert_eq(info.get("opcode"), Opcodes.Area.Location, "opcode should decode to Area.Location")
	assert_eq(info.get("name"), "Ogre Cave", "place name should round-trip")




func _o3de74abc() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Network, Opcodes.Network.Sync, {
		"value_short": 42, 
		"server_time_long": 1725000123456
	})

	var info: Dictionary = parser._o1a051dca(packet)

	assert_eq(info.get("opcode"), Opcodes.Network.Sync, "opcode should decode to Network.Sync")
	assert_eq(info.get("value"), 42, "sequence short should decode intact")
	assert_eq(info.get("server_time"), 1725000123456, "server timestamp should decode intact")
	assert_eq(packet.remaining(), 0, "SYNC parser should consume its timestamp")




func _o353589a3() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Movement, Opcodes.Movement.Position)

	outgoing.write_string("player-7")
	outgoing.write_int(1250)
	outgoing.write_int(-375)
	outgoing.write_long(1725000123456)
	outgoing.write_short(32767)
	outgoing.write_short(-1)
	outgoing.write_short(-125)
	outgoing.write_short(250)
	outgoing.write_byte(1)
	outgoing.write_byte(3)

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)

	assert_eq(packet.id, Packets.Movement, "packet id should decode as Movement")
	assert_eq(packet.read_byte(), Opcodes.Movement.Position, "opcode should decode as Position")
	assert_eq(packet.read_string(), "player-7", "entity instance should survive the legacy prefix")
	assert_eq(packet.read_int(), 1250, "x fixed-point position should survive the prefix")
	assert_eq(packet.read_int(), -375, "y fixed-point position should survive the prefix")
	assert_eq(packet.read_long(), 1725000123456, "server source timestamp should survive the prefix")
	assert_eq(packet.remaining(), 10, "state snapshot suffix must remain exactly ten bytes")
	assert_eq(packet.read_short(), 32767, "snapshot sequence should retain the full 15-bit range")
	assert_eq(packet.read_short(), -1, "owner acknowledgement sentinel should remain signed")
	assert_eq(packet.read_short(), -125, "x velocity should remain signed Q100")
	assert_eq(packet.read_short(), 250, "y velocity should remain signed Q100")
	assert_eq(packet.read_unsigned_byte(), 1, "moving flags should remain unsigned")
	assert_eq(packet.read_byte(), 3, "orientation should remain the server ordinal")
	assert_eq(packet.remaining(), 0, "POSITION parser fixture should consume the entire suffix")


func _o96d36ef0() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Movement, Opcodes.Movement.Interpolate)

	outgoing.write_string("player-7")
	outgoing.write_short(-2)
	outgoing.write_short(14)
	outgoing.write_short(32767)
	outgoing.write_byte(23)
	outgoing.write_int(-175)
	outgoing.write_int(1425)

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)

	assert_eq(packet.id, Packets.Movement, "packet id should decode as Movement")
	assert_eq(packet.read_byte(), Opcodes.Movement.Interpolate, "opcode should decode as Interpolate")
	assert_eq(packet.read_string(), "player-7", "entity instance should survive the packet prefix")
	assert_eq(packet.read_short(), -2, "legacy grid x should remain signed")
	assert_eq(packet.read_short(), 14, "legacy grid y should remain signed")
	assert_eq(packet.read_short(), 32767, "correction sequence should retain the 15-bit range")
	assert_eq(packet.read_unsigned_byte(), 23, "error magnitude should remain unsigned")
	assert_eq(packet.remaining(), 8, "exact position suffix must remain exactly eight bytes")
	assert_eq(packet.read_int(), -175, "exact x should remain signed Q100")
	assert_eq(packet.read_int(), 1425, "exact y should remain signed Q100")
	assert_eq(packet.remaining(), 0, "INTERPOLATE parser fixture should consume the exact suffix")




func _o3c4c9379() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Movement, Opcodes.Movement.Stop)

	outgoing.write_string("player-7")
	outgoing.write_short(42)
	outgoing.write_short(-1)
	outgoing.write_short(32767)

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)

	assert_eq(packet.id, Packets.Movement, "packet id should decode as Movement")
	assert_eq(packet.read_byte(), Opcodes.Movement.Stop, "opcode should decode as Stop")
	assert_eq(packet.read_string(), "player-7", "entity instance should survive the prefix")
	assert_eq(packet.read_short(), 42, "grid x should survive the prefix")
	assert_eq(packet.read_short(), -1, "grid y sentinel should remain signed")
	assert_eq(packet.remaining(), 2, "control sequence suffix must remain exactly two bytes")
	assert_eq(packet.read_short(), 32767, "control sequence should retain the full 15-bit range")
	assert_eq(packet.remaining(), 0, "STOP parser fixture should consume the control suffix")


func _o6b972aa2() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Movement, Opcodes.Movement.Stop)

	outgoing.write_string("player-7")
	outgoing.write_short(10)
	outgoing.write_short(20)

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)

	assert_eq(packet.read_byte(), Opcodes.Movement.Stop, "opcode should decode as Stop")
	assert_eq(packet.read_string(), "player-7", "entity instance should survive the prefix")
	assert_eq(packet.read_short(), 10, "grid x should survive the prefix")
	assert_eq(packet.read_short(), 20, "grid y should survive the prefix")
	assert_eq(packet.remaining(), 0, "legacy STOP has no control suffix to read")




func _o86cfb058() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Movement, Opcodes.Movement.DashAck)

	outgoing.write_short(12345)

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)

	assert_eq(packet.id, Packets.Movement, "packet id should decode as Movement")
	assert_eq(packet.read_byte(), Opcodes.Movement.DashAck, "opcode should decode as DashAck")
	assert_eq(packet.remaining(), 2, "dash ack payload must be exactly one short")
	assert_eq(packet.read_short(), 12345, "dash generation should round-trip")
	assert_eq(packet.remaining(), 0, "DashAck fixture should consume its payload")





func _of616eb93() -> void :

	var packet: IncomingPacket = IncomingPacket.new(PackedByteArray([250]))

	var info: Dictionary = parser._o1a051dca(packet)

	assert_eq(info, {}, "unrecognized packet id should decode to an empty dictionary")





func _o7c352b8f() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Hit)

	outgoing.write_short(-2)
	outgoing.write_int(70000)
	outgoing.write_boolean(true)
	outgoing.write_string("codec")

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)

	assert_eq(packet.id, Packets.Hit, "leading byte is the packet id")
	assert_eq(packet.read_short(), -2, "signed short should sign-extend correctly")
	assert_eq(packet.read_int(), 70000, "int beyond the short range should decode")
	assert_true(packet.read_boolean(), "boolean byte should decode to true")
	assert_eq(packet.read_string(), "codec", "length-prefixed string should decode")
	assert_eq(packet.remaining(), 0, "all bytes should be consumed")






func _oe9c189f1() -> void :
	var packet: IncomingPacket = _o7a20daf0(Modules.GuildType.Competitive, 42)

	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("opcode"), Opcodes.Guild.Login, "opcode should decode to Guild.Login")
	assert_eq(info.get("identifier"), "shardvale", "identifier should lead the payload")
	assert_eq(info.get("name"), "Shardvale", "name should follow the identifier")
	assert_eq(info.get("owner"), "owner-1", "owner should follow the name")
	assert_eq(info.get("join_policy"), Modules.GuildJoinPolicy.Approval, "join policy byte should follow the owner")
	assert_eq(info.get("type"), Modules.GuildType.Competitive, "type byte should follow the decoration")
	assert_eq(info.get("level"), 42, "level short should follow the type byte")
	assert_eq(info.get("permissions"), _oe7e30300, "permission mask should follow the level short")
	assert_eq(info.get("rank_names", []).size(), Modules.GuildRank.size(), "one rank name should follow per rank")
	assert_eq(info.get("member_cap"), _o01a706a0, "member cap should follow the rank names")
	assert_eq(info.get("member_total"), 1, "member count should follow the cap")
	assert_almost_eq(float(info.get("percentage", -1.0)), 0.625, 0.0001, "percentage should follow the rank names")
	assert_eq(info.get("experience"), 9001, "experience long should follow the percentage")
	assert_eq(packet.remaining(), 0, "Login parser should consume the whole payload")




func _oe50a0e2c() -> void :
	var packet: IncomingPacket = _o7a20daf0(Modules.GuildType.Social, 1)

	var info: Dictionary = _of7adf70f(packet)

	var decoration: Dictionary = info.get("decoration", {})

	assert_eq(Utils._o7b2b31b3(decoration.get("banner", Color.BLACK)), _oc7539c4d, "banner colour should decode first, intensity and all")
	assert_eq(decoration.get("outline"), Modules.BannerOutline.StyleThree, "outline should follow the banner")
	assert_eq(Utils._o7b2b31b3(decoration.get("outline_colour", Color.BLACK)), _oe5f1f978, "outline colour should follow the outline")
	assert_eq(decoration.get("crest"), Modules.BannerCrests.Phoenix, "crest should close the decoration")
	assert_eq(info.get("type"), Modules.GuildType.Social, "type should decode right after the crest")



func _o9d3331bd() -> void :
	var packet: IncomingPacket = _o7a20daf0(Modules.GuildType.Competitive, 42)

	var info: Dictionary = _of7adf70f(packet)

	var members: Array = info.get("members", [])

	assert_eq(members.size(), 1, "the member count short should decode as one")
	assert_eq(members[0].get("username"), "owner-1", "member character id should decode intact")
	assert_eq(members[0].get("display_name"), "Aurora", "member display name should decode intact")
	assert_eq(members[0].get("rank"), 7, "member rank byte should decode intact")
	assert_eq(members[0].get("server_id"), 1, "member server id should close the roster entry")




func _o2f25d6ca() -> void :
	var packet: IncomingPacket = _o7a20daf0(Modules.GuildType.Competitive, 42)
	var state: GuildState = GuildState.new()

	state.apply_login(_of7adf70f(packet))

	assert_true(state.in_guild, "a login payload should mark the player as in a guild")
	assert_eq(state.join_policy, Modules.GuildJoinPolicy.Approval, "join policy should land on the state")
	assert_eq(state.type, Modules.GuildType.Competitive, "type should land on the state")
	assert_eq(state.level, 42, "level should land on the state")
	assert_almost_eq(state.percentage, 0.625, 0.0001, "percentage should land on the state")
	assert_eq(state.members.size(), 1, "the roster should land on the state")


func _ob730cfc3() -> void :
	var packet: IncomingPacket = _o7a20daf0(Modules.GuildType.Competitive, 42)
	var state: GuildState = GuildState.new()

	state.apply_login(_of7adf70f(packet))

	assert_eq(state.permissions, _oe7e30300, "the mask should land on the state")
	assert_true(state._oddb622ac(Modules.GuildPermission.Kick), "a granted flag should read back as held")
	assert_false(state._oddb622ac(Modules.GuildPermission.Invite), "an ungranted flag should read back as absent")

	assert_eq(state.rank_names[Modules.GuildRank.Elite], _oa27df8aa, "a stored rank name should land")
	assert_eq(state.rank_names[Modules.GuildRank.Master], "", "an unnamed rank should land empty")


func _o2eb4689d() -> void :
	var packet: IncomingPacket = _o7a20daf0(Modules.GuildType.Competitive, 42)
	var state: GuildState = GuildState.new()

	state.apply_login(_of7adf70f(packet))

	assert_eq(state._o4a230be5(Modules.GuildRank.Elite), _oa27df8aa, "a stored name should win")
	assert_ne(state._o4a230be5(Modules.GuildRank.Master), "", "an unnamed rank should still render a name")


func _o2b8bed7b() -> void :
	var packet: IncomingPacket = _o7a20daf0(Modules.GuildType.Social, 1)
	var state: GuildState = GuildState.new()

	state.apply_login(_of7adf70f(packet))

	assert_eq(state.type, Modules.GuildType.Social, "a social guild should land as Social")
	assert_eq(state.level, 1, "a social guild should still carry its level")




func _o7dcc6fec(outgoing: OutgoingPacket, identifier: String) -> void :
	outgoing.write_string(identifier)
	outgoing.write_string(identifier.capitalize())
	outgoing.write_short(12)
	outgoing.write_int(_oc7539c4d)
	outgoing.write_byte(Modules.BannerOutline.StyleThree)
	outgoing.write_int(_ob8e990a1)
	outgoing.write_byte(Modules.BannerCrests.Phoenix)
	outgoing.write_int(_o95c22c92)



func _ob867828b() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.List)

	outgoing.write_byte(0)
	outgoing.write_byte(2)
	outgoing.write_byte(1)
	_o7dcc6fec(outgoing, "open")
	outgoing.write_byte(Modules.GuildJoinPolicy.Everyone)
	outgoing.write_short(_o4cd7b842)

	outgoing.write_byte(1)
	_o7dcc6fec(outgoing, "asking")
	outgoing.write_long(1726000900000)
	outgoing.write_byte(Modules.GuildJoinPolicy.Approval)
	outgoing.write_short(_oada0d0b8)

	return IncomingPacket.new(outgoing.buffer)


func _o32beb05d() -> void :
	var packet: IncomingPacket = _ob867828b()
	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("max_page"), 2, "the last page should lead the payload")
	assert_eq(info.guilds[0].get("policy"), Modules.GuildJoinPolicy.Everyone, "a row should carry its policy")
	assert_eq(info.guilds[0].get("max_size"), _o4cd7b842, "a row should end on its own member cap")
	assert_eq(info.promoted[0].get("promoted_until"), 1726000900000, "a paid slot should keep its deadline")
	assert_eq(info.promoted[0].get("policy"), Modules.GuildJoinPolicy.Approval, "a paid slot should carry its policy")
	assert_eq(info.promoted[0].get("max_size"), _oada0d0b8, "a paid slot should end on its own member cap")
	assert_eq(packet.remaining(), 0, "List parser should consume the whole payload")


func _o98c7cba8() -> void :
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_ob867828b()))

	assert_eq(state.guild_list[0].get("max_size"), _o4cd7b842, "a listed guild should keep its cap")
	assert_eq(state._ofe7c2853[0].get("max_size"), _oada0d0b8, "a paid slot should keep its cap")


func _o591612d5() -> void :
	var packet: IncomingPacket = _ofe452643(Packets.Guild, Opcodes.Guild.JoinPolicy, {
		"policy_byte": Modules.GuildJoinPolicy.InviteOnly
	})
	var info: Dictionary = _of7adf70f(packet)
	var state: GuildState = GuildState.new()

	state.apply(info)

	assert_eq(info.get("policy"), Modules.GuildJoinPolicy.InviteOnly, "the policy byte should decode")
	assert_eq(state.join_policy, Modules.GuildJoinPolicy.InviteOnly, "the relay should land on the state")



func _ocd11c870(direction: int, expires_at: int, approved: bool = false) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.Applications)

	outgoing.write_byte(direction)
	outgoing.write_short(1)
	outgoing.write_string("applicant-1")
	outgoing.write_string("Aurora")
	outgoing.write_string("I fish a lot.")
	outgoing.write_long(1726000000000)
	outgoing.write_long(expires_at)
	outgoing.write_boolean(approved)

	return IncomingPacket.new(outgoing.buffer)


func _o8fde4513() -> void :
	var later: int = int(Time.get_unix_time_from_system() * 1000.0) + 3600000
	var packet: IncomingPacket = _ocd11c870(Modules.ApplicationDirection.Guild, later)
	var info: Dictionary = _of7adf70f(packet)
	var state: GuildState = GuildState.new()

	assert_eq(info.get("application_direction"), Modules.ApplicationDirection.Guild, "the direction should lead")
	assert_eq(info.applications[0].get("note"), "I fish a lot.", "the note should follow the name")
	assert_eq(info.applications[0].get("expires_at"), later, "the deadline should follow the sent stamp")
	assert_false(info.applications[0].get("approved"), "a guild row is never approved")
	assert_eq(packet.remaining(), 0, "Applications parser should consume the whole payload")

	state.apply(info)

	assert_eq(state.applications_guild.size(), 1, "a guild list should land on the guild side")
	assert_true(state._o24f696d5.is_empty(), "the player side should be left alone")
	assert_eq(state._o509566de(true).size(), 1, "a row with time left should be live")


func _o0e551900() -> void :
	var later: int = int(Time.get_unix_time_from_system() * 1000.0) + 3600000
	var packet: IncomingPacket = _ocd11c870(Modules.ApplicationDirection.Mine, later, true)
	var info: Dictionary = _of7adf70f(packet)
	var state: GuildState = GuildState.new()

	assert_true(info.applications[0].get("approved"), "the approved flag should close the row")
	assert_eq(packet.remaining(), 0, "Applications parser should consume the whole payload")

	state.apply(info)

	assert_true(state._o24f696d5["applicant-1"].get("approved"), "the state should keep the flag")
	assert_eq(state._o509566de(false).size(), 1, "an approved row should still be listed")


func _o0a1f6641() -> void :
	var later: int = int(Time.get_unix_time_from_system() * 1000.0) + 3600000
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_ocd11c870(Modules.ApplicationDirection.Guild, later)))

	assert_eq(state._o0ae24979(), 0, "no badge without the approve right")

	state.permissions = 1 << Modules.GuildPermission.ApproveRequests

	assert_eq(state._o0ae24979(), 1, "an approver should count the waiting row")

	state.apply(_of7adf70f(_ocd11c870(Modules.ApplicationDirection.Guild, 1)))

	assert_eq(state._o0ae24979(), 0, "a lapsed row should not count")


func _o6dd2cf01() -> void :
	var state: GuildState = GuildState.new()
	var plain: String = state._ob6865afe({"type": Modules.GuildChronicleType.Join, "actor": "aurora", "subject": ""})
	var approved: String = state._ob6865afe({"type": Modules.GuildChronicleType.Join, "actor": "aurora", "subject": "boreas"})

	assert_ne(plain, approved, "an approved join should not reuse the plain line")







func _oe2426945() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.TaskBoard)

	outgoing.write_long(_ocf6d4f8c)
	outgoing.write_long(_o356ce55a)
	outgoing.write_int(_oe0600bc9)
	outgoing.write_byte(GUILD_TASK_PURCHASE_SIZE)

	outgoing.write_byte(1)
	_oae466a63(outgoing, "guild_kill_chicken", Modules.GuildTaskCategory.Killing)

	outgoing.write_byte(_o328b0ba7)
	outgoing.write_byte(_oaa442338)
	outgoing.write_byte(GUILD_TASK_SLOTS)


	outgoing.write_boolean(true)
	outgoing.write_long(0)

	_oae466a63(outgoing, "guild_gather_coal", Modules.GuildTaskCategory.Gathering)

	outgoing.write_int(60)
	outgoing.write_int(24)
	outgoing.write_long(1726000000000)
	outgoing.write_long(0)
	outgoing.write_short(1)
	outgoing.write_string("owner-1")
	outgoing.write_int(24)


	for slot in range(1, GUILD_TASK_SLOTS):
		outgoing.write_boolean(false)
		outgoing.write_long(_odb908461 if slot == 1 else 0)

	return IncomingPacket.new(outgoing.buffer)






func _oae466a63(outgoing: OutgoingPacket, task_key: String, category: int) -> void :
	outgoing.write_string(task_key)
	outgoing.write_byte(category)


	outgoing.write_short(2)
	outgoing.write_string("coal")
	outgoing.write_string("coke")

	outgoing.write_int(60)
	outgoing.write_short(10)
	outgoing.write_byte(2)
	outgoing.write_int(250)
	outgoing.write_int(25)



func _of0134295() -> void :
	var packet: IncomingPacket = _oe2426945()

	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("opcode"), Opcodes.Guild.TaskBoard, "opcode should decode to Guild.TaskBoard")
	assert_eq(info.get("task_refreshed_at"), _ocf6d4f8c, "the draw stamp should lead the payload")
	assert_eq(info.get("task_refresh_due"), _o356ce55a, "the due stamp should follow the draw stamp")
	assert_eq(info.get("task_purchase_price"), _oe0600bc9, "the purchase price should follow the stamps")
	assert_eq(info.get("task_purchase_size"), GUILD_TASK_PURCHASE_SIZE, "the purchase size should follow the price")
	assert_eq(info.get("task_offers", []).size(), 1, "the offer count should follow the purchase size")

	var offer: Dictionary = info.task_offers[0]

	assert_eq(offer.get("task_key"), "guild_kill_chicken", "the offer key should decode first")
	assert_eq(offer.get("category"), Modules.GuildTaskCategory.Killing, "the category byte should follow the key")
	assert_eq(offer.get("target_keys", []).size(), 2, "the target keys should follow the category")
	assert_eq(offer.get("required_count"), 60, "the required count should follow the targets")
	assert_eq(offer.get("level_requirement"), 10, "the level requirement should follow the count")
	assert_eq(offer.get("difficulty_tier"), 2, "the tier should follow the level requirement")
	assert_eq(offer.get("guild_experience"), 250, "the guild experience should follow the tier")
	assert_eq(offer.get("points_reward"), 25, "the points reward should close the offer")

	assert_eq(info.get("task_slot_entitlement"), _o328b0ba7, "the entitlement should follow the offers")
	assert_eq(info.get("task_slot_max"), _oaa442338, "the ceiling should follow the entitlement")
	assert_eq(info.get("task_slots", []).size(), GUILD_TASK_SLOTS, "every slot should decode, free or not")
	assert_eq(packet.remaining(), 0, "the board parser should consume the whole payload")


func _o744cd3f6() -> void :
	var packet: IncomingPacket = _oe2426945()

	var slots: Array = _of7adf70f(packet).get("task_slots", [])

	var accepted: Dictionary = slots[0]

	assert_true(accepted.get("occupied"), "slot zero should decode as accepted")
	assert_eq(accepted.get("task_key"), "guild_gather_coal", "the accepted task key should decode intact")
	assert_eq(accepted.get("target"), 60, "the slot target should follow the definition fields")
	assert_eq(accepted.get("progress"), 24, "the slot progress should follow the target")
	assert_eq(accepted.get("contributions", []).size(), 1, "the contribution readout should decode")
	assert_eq(accepted.contributions[0].get("count"), 24, "the contributor count should decode intact")

	assert_false(slots[1].get("occupied"), "a free slot should decode as unoccupied")
	assert_eq(slots[1].get("cooldown_until"), _odb908461, "a shut slot should carry its cooldown")
	assert_eq(slots[2].get("cooldown_until"), 0, "a slot with no cooldown should read zero")


func _ob882b362() -> void :
	var packet: IncomingPacket = _oe2426945()
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(packet))

	assert_eq(state.task_offers.size(), 1, "the offers should land on the state")
	assert_eq(state.task_slots.size(), GUILD_TASK_SLOTS, "every slot should land on the state")
	assert_eq(state.task_slots[0].get("progress"), 24, "an accepted slot should keep its progress")
	assert_eq(state.task_purchase_price, _oe0600bc9, "the purchase price should land on the state")
	assert_eq(state.task_purchase_size, GUILD_TASK_PURCHASE_SIZE, "the purchase size should land on the state")


func _ob84cbbe3() -> void :
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_oe2426945()))
	state.clear_guild()

	assert_eq(state.task_purchase_price, 0, "the purchase price should be dropped on leaving")
	assert_eq(state.task_purchase_size, 0, "the purchase size should be dropped on leaving")





func _o9425c0fd() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.Scoreboard)

	outgoing.write_int(41)
	outgoing.write_int(12)

	outgoing.write_byte(2)

	outgoing.write_string("ironclad")
	outgoing.write_int(9)

	outgoing.write_string("nightfall")
	outgoing.write_int(4)

	return IncomingPacket.new(outgoing.buffer)


func _oadba117d() -> void :
	var packet: IncomingPacket = _o9425c0fd()

	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("opcode"), Opcodes.Guild.Scoreboard, "opcode should decode to Guild.Scoreboard")
	assert_eq(info.get("kills"), 41, "the kill tally should lead the payload")
	assert_eq(info.get("deaths"), 12, "the death tally should follow the kills")
	assert_eq(info.get("opponents", []).size(), 2, "the opponent count should follow the tallies")
	assert_eq(info.opponents[0].get("identifier"), "ironclad", "the first opponent should decode intact")
	assert_eq(info.opponents[1].get("events"), 4, "each opponent should carry its own event count")
	assert_eq(packet.remaining(), 0, "the scoreboard parser should consume the whole payload")


func _ob37d65fe() -> void :
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_o9425c0fd()))

	assert_eq(state.scoreboard.get("kills"), 41, "the kill tally should land on the state")
	assert_eq(state.scoreboard.get("opponents", []).size(), 2, "every opponent should land on the state")
	assert_false(state.scoreboard.has("opcode"), "the opcode should not be kept as scoreboard data")







func _oa5397717(open: bool = false) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.BankState)

	outgoing.write_boolean(open)
	outgoing.write_byte(_o421b75b1)

	for tab in range(_o421b75b1):
		outgoing.write_byte(_oacd1f23c)

		if tab != 0:
			outgoing.write_short(0)
			continue

		outgoing.write_short(2)

		outgoing.write_short(0)
		outgoing.write_string("coal")
		outgoing.write_int(500)

		outgoing.write_short(17)
		outgoing.write_string("rune_bar")
		outgoing.write_int(3)

	return IncomingPacket.new(outgoing.buffer)



func _o3dcdc633() -> void :
	var packet: IncomingPacket = _oa5397717()

	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("opcode"), Opcodes.Guild.BankState, "opcode should decode to Guild.BankState")
	assert_false(info.get("open"), "a sidebar read and a relay leave the panel where it was")

	var tabs: Array = info.get("bank_tabs", [])

	assert_eq(tabs.size(), _o421b75b1, "every tab should decode, filled or not")
	assert_eq(tabs[0].get("slots"), _oacd1f23c, "each tab should carry its own size")
	assert_eq(tabs[0].get("items", {}).size(), 2, "only the occupied slots should decode")
	assert_eq(tabs[0].items[0].get("key"), "coal", "an item should be keyed by the slot it sits in")
	assert_eq(tabs[0].items[17].get("count"), 3, "a sparse slot index should survive the decode")
	assert_true(tabs[3].get("items", {}).is_empty(), "an empty tab should decode with no items")
	assert_eq(packet.remaining(), 0, "the bank parser should consume the whole payload")



func _oe43a33a9() -> void :
	var info: Dictionary = _of7adf70f(_oa5397717(true))

	assert_true(info.get("open"), "the chest sends the open flag so the panel lands on the bank view")
	assert_eq(info.get("bank_tabs", []).size(), _o421b75b1, "every tab should still decode behind it")


func _oddd66e6c() -> void :
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_oa5397717()))

	assert_eq(state.bank_tabs.size(), _o421b75b1, "every tab should land on the state")
	assert_eq(state.bank_tabs[0].items[0].get("count"), 500, "an item count should survive the apply")





func _o80bacb3c() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.BankConfig)

	outgoing.write_byte(Modules.GuildRank.size())
	outgoing.write_byte(_o421b75b1)

	for rank in range(Modules.GuildRank.size()):
		for tab in range(_o421b75b1):
			outgoing.write_boolean(rank >= Modules.GuildRank.Elite)
			outgoing.write_boolean(rank >= Modules.GuildRank.Master)
			outgoing.write_int(-1 if rank == Modules.GuildRank.Landlord else 10)

	outgoing.write_byte(_o3946d552)

	for tab in range(_o421b75b1):
		outgoing.write_int(_o0f428fbf if tab == 0 else -1)

	return IncomingPacket.new(outgoing.buffer)


func _o55388710() -> void :
	var packet: IncomingPacket = _o80bacb3c()

	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("opcode"), Opcodes.Guild.BankConfig, "opcode should decode to Guild.BankConfig")

	var rights: Array = info.get("bank_rights", [])

	assert_eq(rights.size(), Modules.GuildRank.size(), "every rank should decode a row")
	assert_eq(rights[0].size(), _o421b75b1, "every row should cover every tab")
	assert_false(rights[Modules.GuildRank.Fledgling][0].get("deposit"), "the lowest rank should hold nothing")
	assert_true(rights[Modules.GuildRank.Master][0].get("withdraw"), "a high rank should hold both rights")
	assert_eq(rights[Modules.GuildRank.Landlord][0].get("allowance"), -1, "an uncapped allowance should survive as -1")
	assert_eq(info.get("viewer_rank"), _o3946d552, "the viewer rank should follow the matrix")
	assert_eq(info.get("bank_remaining", [])[0], _o0f428fbf, "each tab should carry its own remainder")
	assert_eq(packet.remaining(), 0, "the config parser should consume the whole payload")


func _oefeee072() -> void :
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_o80bacb3c()))

	assert_eq(state.bank_config.get("viewer_rank"), _o3946d552, "the viewer rank should land on the state")
	assert_true(state.bank_rights(0).get("withdraw"), "the viewer's own row should resolve")
	assert_eq(state.bank_remaining(0), _o0f428fbf, "a capped tab should report what it has left")
	assert_eq(state.bank_remaining(1), -1, "an uncapped tab should report -1 rather than a count")
	assert_false(state.bank_rights(99).get("deposit"), "a tab off the end should resolve to no rights")




func _o5cd5e9b3() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.BankLedger)

	outgoing.write_short(2)
	outgoing.write_byte(1)

	outgoing.write_long(_obf641aec)
	outgoing.write_string("aurora")
	outgoing.write_byte(Modules.GuildBankOperation.Withdraw)
	outgoing.write_byte(1)
	outgoing.write_string("rune_bar")
	outgoing.write_int(12)

	return IncomingPacket.new(outgoing.buffer)



func _o6a65b007() -> void :
	var packet: IncomingPacket = _o5cd5e9b3()

	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("opcode"), Opcodes.Guild.BankLedger, "opcode should decode to Guild.BankLedger")
	assert_eq(info.get("ledger_page"), 2, "the resolved page should lead the payload")

	var rows: Array = info.get("ledger_rows", [])

	assert_eq(rows.size(), 1, "the row count should follow the page")
	assert_eq(rows[0].get("created_at"), _obf641aec, "the timestamp should lead a row")
	assert_eq(rows[0].get("actor"), "aurora", "the actor should follow the timestamp")
	assert_eq(rows[0].get("direction"), Modules.GuildBankOperation.Withdraw, "the direction should decode as an operation")
	assert_eq(rows[0].get("tab"), 1, "the tab should follow the direction")
	assert_eq(rows[0].get("count"), 12, "the count should close a row")
	assert_eq(packet.remaining(), 0, "the ledger parser should consume the whole payload")


func _ocab3b5d0() -> void :
	var state: GuildState = GuildState.new()

	state.bank_ledger = {"page": 0, "rows": [{}, {}, {}]}

	state.apply(_of7adf70f(_o5cd5e9b3()))

	assert_eq(state.bank_ledger.get("page"), 2, "the answered page should land on the state")
	assert_eq(state.bank_ledger.get("rows", []).size(), 1, "a new page should replace the last")



func _o61d7c037() -> IncomingPacket:
	return _ofe452643(Packets.Guild, Opcodes.Guild.BankOp, {
		"operation_byte" = Modules.GuildBankOperation.Move, 
		"tab_byte" = _o78b47b7a, 
		"index_short" = _o2ee2e6d9, 
		"toTab_byte" = _oc1fbc6ba, 
		"toIndex_short" = _o67831fd1, 
		"count_int" = _o3014e682
	})



func _o813eee82() -> void :
	var packet: IncomingPacket = _o61d7c037()

	assert_eq(packet.read_byte(), Opcodes.Guild.BankOp, "the opcode should lead the payload")
	assert_eq(packet.read_byte(), Modules.GuildBankOperation.Move, "the operation should lead the body")
	assert_eq(packet.read_byte(), _o78b47b7a, "the tab should follow the operation")
	assert_eq(packet.read_short(), _o2ee2e6d9, "the slot should follow the tab")
	assert_eq(packet.read_byte(), _oc1fbc6ba, "the destination tab should follow the slot")
	assert_eq(packet.read_short(), _o67831fd1, "the destination slot should follow its tab")
	assert_eq(packet.read_int(), _o3014e682, "the count should close the payload")
	assert_eq(packet.remaining(), 0, "the world should consume the whole payload")



func _o4c849f66() -> void :
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_oa5397717()))
	state.apply(_of7adf70f(_o80bacb3c()))
	state.apply(_of7adf70f(_o5cd5e9b3()))
	state.apply(_of7adf70f(_o9425c0fd()))

	state.clear_guild()

	assert_true(state.bank_tabs.is_empty(), "the vault should be dropped on leaving")
	assert_true(state.bank_config.is_empty(), "the rights matrix should be dropped on leaving")
	assert_true(state.bank_ledger.is_empty(), "the ledger should be dropped on leaving")
	assert_true(state.scoreboard.is_empty(), "the scoreboard should be dropped on leaving")





func _oeed3aa93() -> void :
	assert_eq(Packets.Hit, 0, "Hit must remain packet id 0")
	assert_eq(Packets.Command, 1, "Command must remain packet id 1")
	assert_eq(Packets.Welcome, 9, "Welcome must remain packet id 9")
	assert_eq(Packets.Handshake, 23, "Handshake must remain packet id 23")


func _o24a28565() -> void :
	assert_eq(Opcodes.Interface.Open, 0, "Interface.Open must remain 0")
	assert_eq(Opcodes.Interface.Close, 1, "Interface.Close must remain 1")
	assert_eq(Opcodes.Combat.Melee, 2, "Combat.Melee must remain 2")
	assert_eq(Opcodes.Combat.Archery, 3, "Combat.Archery must remain 3")
	assert_eq(Opcodes.Combat.Magic, 4, "Combat.Magic must remain 4")


	assert_eq(Opcodes.GuildWar.History, 10, "GuildWar.History must remain 10")
	assert_eq(Opcodes.GuildWar.Setup, 11, "GuildWar.Setup must remain 11")
	assert_eq(Opcodes.GuildWar.Portal, 12, "GuildWar.Portal must remain 12")
	assert_eq(Opcodes.GuildWar.Join, 13, "GuildWar.Join must remain 13")
	assert_eq(Opcodes.GuildWar.Leave, 14, "GuildWar.Leave must remain 14")


	assert_eq(Enums.GuildWarJoinRefusal.None, 0, "GuildWarJoinRefusal.None must remain 0")
	assert_eq(Enums.GuildWarJoinRefusal.NotYourWar, 1, "GuildWarJoinRefusal.NotYourWar must remain 1")
	assert_eq(Enums.GuildWarJoinRefusal.NotStarted, 2, "GuildWarJoinRefusal.NotStarted must remain 2")
	assert_eq(Enums.GuildWarJoinRefusal.LastMinute, 3, "GuildWarJoinRefusal.LastMinute must remain 3")
	assert_eq(Enums.GuildWarJoinRefusal.InCombat, 4, "GuildWarJoinRefusal.InCombat must remain 4")
	assert_eq(Enums.GuildWarJoinRefusal.AlreadyInside, 5, "GuildWarJoinRefusal.AlreadyInside must remain 5")
	assert_eq(Enums.GuildWarJoinRefusal.Dead, 6, "GuildWarJoinRefusal.Dead must remain 6")
	assert_eq(Enums.GuildWarJoinRefusal.Eliminated, 7, "GuildWarJoinRefusal.Eliminated must remain 7")
	assert_eq(Enums.GuildWarJoinRefusal.OutsidePortal, 8, "GuildWarJoinRefusal.OutsidePortal must remain 8")
	assert_eq(Enums.GuildWarJoinRefusal.AnotherMinigame, 9, "GuildWarJoinRefusal.AnotherMinigame must remain 9")


	assert_eq(Enums.GuildPermission.ApproveRequests, 21, "GuildPermission.ApproveRequests must remain 21")
	assert_eq(Enums.GuildPermission.DistributeFishingRewards, 22, "GuildPermission.DistributeFishingRewards must remain 22")
	assert_eq(Enums.GuildChronicleType.SeatPurchase, 16, "GuildChronicleType.SeatPurchase must remain 16")
	assert_eq(Enums.GuildChronicleType.JoinPolicyChange, 17, "GuildChronicleType.JoinPolicyChange must remain 17")
	assert_eq(Enums.GuildJoinPolicy.InviteOnly, 2, "GuildJoinPolicy.InviteOnly must remain 2")
	assert_eq(Enums.ApplicationAction.Withdraw, 2, "ApplicationAction.Withdraw must remain 2")
	assert_eq(Enums.ApplicationDirection.Guild, 1, "ApplicationDirection.Guild must remain 1")


	assert_eq(Opcodes.Guild.TaskPurchase, 49, "Guild.TaskPurchase must remain 49")
	assert_eq(Opcodes.Guild.FishingPayout, 50, "Guild.FishingPayout must remain 50")


	assert_eq(Opcodes.Guild.FishingContributions, 51, "Guild.FishingContributions must remain 51")






func _o2a2720a8() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.GuildWar, Opcodes.GuildWar.History)

	outgoing.write_byte(2)

	outgoing.write_string("ashfall")
	outgoing.write_string("shardvale")
	outgoing.write_byte(2)
	outgoing.write_short(7)
	outgoing.write_short(4)
	outgoing.write_boolean(true)
	outgoing.write_long(1726000000000)

	outgoing.write_string("ironhold")
	outgoing.write_string("")
	outgoing.write_byte(0)
	outgoing.write_short(1)
	outgoing.write_short(1)
	outgoing.write_boolean(false)
	outgoing.write_long(1725000000000)

	return IncomingPacket.new(outgoing.buffer)


func _ob151b333() -> void :
	var info: Dictionary = GuildWarHandler.read(_o2a2720a8())

	assert_eq(info.get("opcode"), Opcodes.GuildWar.History, "opcode should decode to GuildWar.History")
	assert_eq(info.get("history", []).size(), 2, "the row count should drive the row loop")

	var first: Dictionary = info.history[0]

	assert_eq(first.opponent, "ashfall", "the opponent identifier should lead each row")
	assert_eq(first.winner, "shardvale", "the winner should follow the opponent")
	assert_eq(first.mode, 2, "the mode byte should follow the winner")
	assert_eq(first.score_low, 7, "the low score should follow the mode")
	assert_eq(first.score_high, 4, "the high score should follow the low one")
	assert_true(first.rated, "the rated flag should follow the scores")
	assert_eq(first.fought_at, 1726000000000, "the timestamp should close each row")

	assert_eq(info.history[1].winner, "", "a draw should decode as an empty winner")
	assert_false(info.history[1].rated, "an unrated row should decode as unrated")


func _of9c692aa() -> void :
	var state: GuildState = GuildState.new()

	state._obcf934ff(GuildWarHandler.read(_o2a2720a8()))

	assert_eq(state.war_history.size(), 2, "both rows should land on the state")
	assert_eq(state.war_history[0].opponent, "ashfall", "the newest row should stay first")



func _o7f9530a9() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.GuildWar, Opcodes.GuildWar.Challenge)

	outgoing.write_string("ashfall")
	outgoing.write_string("Ashfall")
	outgoing.write_byte(Modules.GuildWarMode.MostKills)
	outgoing.write_byte(15)

	return IncomingPacket.new(outgoing.buffer)







func _oc137cdac(side: int = 0) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.GuildWar, Opcodes.GuildWar.Start)

	outgoing.write_string("Shardvale")
	outgoing.write_string("Ashfall")
	outgoing.write_byte(Modules.GuildWarMode.MostKills)
	outgoing.write_short(5)
	outgoing.write_short(6)
	outgoing.write_byte(side)

	return IncomingPacket.new(outgoing.buffer)



func _o2d7c5f42(score_a: int, score_b: int, remaining: int, alive_a: int = 5, alive_b: int = 6) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.GuildWar, Opcodes.GuildWar.Score)

	outgoing.write_short(score_a)
	outgoing.write_short(score_b)
	outgoing.write_int(remaining)
	outgoing.write_short(alive_a)
	outgoing.write_short(alive_b)

	return IncomingPacket.new(outgoing.buffer)


func _o091e0595(winner: String) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.GuildWar, Opcodes.GuildWar.End)

	outgoing.write_string(winner)
	outgoing.write_short(9)
	outgoing.write_short(3)

	return IncomingPacket.new(outgoing.buffer)


func _of310bb62() -> void :
	var info: Dictionary = GuildWarHandler.read(_o7f9530a9())

	assert_eq(info.get("opcode"), Opcodes.GuildWar.Challenge, "opcode should decode to GuildWar.Challenge")
	assert_eq(info.get("identifier"), "ashfall", "the challenger identifier should lead the payload")
	assert_eq(info.get("name"), "Ashfall", "the challenger name should follow the identifier")
	assert_eq(info.get("mode"), int(Modules.GuildWarMode.MostKills), "the mode byte should follow the name")
	assert_eq(info.get("minutes"), 15, "the duration byte should close the payload")


func _o59efdd2b() -> void :
	var info: Dictionary = GuildWarHandler.read(_oc137cdac())

	assert_eq(info.get("opcode"), Opcodes.GuildWar.Start, "opcode should decode to GuildWar.Start")
	assert_eq(info.get("name_a"), "Shardvale", "team A should lead the payload")
	assert_eq(info.get("name_b"), "Ashfall", "team B should follow team A")
	assert_eq(info.get("mode"), int(Modules.GuildWarMode.MostKills), "the mode byte should follow the names")
	assert_eq(info.get("count_a"), 5, "team A count should follow the mode")
	assert_eq(info.get("count_b"), 6, "team B count should follow team A")
	assert_eq(info.get("side"), 0, "the recipient side byte should close the payload")


func _ofc285eca() -> void :
	var state: GuildState = GuildState.new()

	state.name = "Ashfall"
	state._obcf934ff(GuildWarHandler.read(_oc137cdac(1)))

	assert_eq(state.war_active.get("team"), "B", "the side byte should put us on B")
	assert_eq(state._o837bee28(state.war_active), "Shardvale", "the opponent should be the other side")
	assert_eq(state.war_active.get("score_a"), 0, "a fresh match should open on zero")
	assert_eq(state._o68b6f82a(state.war_active), 6, "everyone should be standing before the first update")


func _o0a5613c8() -> void :
	var state: GuildState = GuildState.new()

	state.name = "Shardvale"
	state._obcf934ff(GuildWarHandler.read(_oc137cdac()))
	state._obcf934ff(GuildWarHandler.read(_o2d7c5f42(4, 2, 120000)))

	assert_eq(state.war_active.get("score_a"), 4, "team A score should decode first")
	assert_eq(state.war_active.get("score_b"), 2, "team B score should follow team A")
	assert_eq(state.war_active.get("time_remaining"), 120000, "the clock should decode as milliseconds")
	assert_eq(state.war_active.get("alive_a"), 5, "team A alive count should follow the clock")
	assert_eq(state.war_active.get("alive_b"), 6, "team B alive count should close the payload")
	assert_eq(state.war_active.get("name_b"), "Ashfall", "a score should not drop the match details")


func _o68773849() -> void :
	var state: GuildState = GuildState.new()

	state._obcf934ff(GuildWarHandler.read(_o2d7c5f42(4, 2, 0)))

	assert_true(state.war_active.is_empty(), "a stray score should not open a match")


func _o79172dfd() -> void :
	var state: GuildState = GuildState.new()

	state.name = "Shardvale"
	state._obcf934ff(GuildWarHandler.read(_oc137cdac()))
	state._obcf934ff(GuildWarHandler.read(_o091e0595("Shardvale")))

	assert_true(state.war_active.is_empty(), "the match should be cleared once it ends")
	assert_eq(state.war_result.get("winner"), "Shardvale", "the winner should land on the result")
	assert_eq(state.war_result.get("score_a"), 9, "the final team A score should decode")
	assert_eq(state.war_result.get("score_b"), 3, "the final team B score should decode")
	assert_eq(state.war_result.get("team"), "A", "the result should keep the side we fought on")


func _od326c9c3() -> void :
	var state: GuildState = GuildState.new()

	state.name = "Shardvale"
	state._obcf934ff(GuildWarHandler.read(_oc137cdac()))
	state._obcf934ff(GuildWarHandler.read(_o091e0595("")))

	assert_eq(state.war_result.get("winner"), "", "a draw should decode as an empty winner")


func _o0a3dec52() -> void :
	var state: GuildState = GuildState.new()

	state.name = "Shardvale"
	state._obcf934ff(GuildWarHandler.read(_oc137cdac()))
	state._obcf934ff(GuildWarHandler.read(_o2a2720a8()))
	state.clear_guild()

	assert_true(state.war_active.is_empty(), "the match should not survive leaving the guild")
	assert_true(state.war_history.is_empty(), "the standings should not survive leaving the guild")



func _ofb8a270b() -> void :
	var state: GuildState = GuildState.new()


	state.name = "Shardvale"
	state._obcf934ff(GuildWarHandler.read(_oc137cdac(1)))

	assert_eq(state._o4cc0f6a8(state.war_active), "B", "the side byte should win over the name match")
	assert_eq(state._oacc30952(state.war_active), "Ashfall", "our own name should follow the side byte")
	assert_eq(state._o837bee28(state.war_active), "Shardvale", "and so should the opponent")



func _o6dc609c8() -> void :
	var state: GuildState = GuildState.new()
	var war: Dictionary = {"name_a": "Shardvale", "name_b": "Ashfall"}

	state.name = "Ashfall"

	assert_eq(state._o4cc0f6a8(war), "B", "the name comparison should stand in for a missing side byte")



func _o80fdbde3() -> void :
	var state: GuildState = GuildState.new()

	state.name = "Ashfall"
	state._obcf934ff(GuildWarHandler.read(_oc137cdac(1)))
	state._obcf934ff(GuildWarHandler.read(_o2d7c5f42(4, 2, 120000, 3, 1)))

	assert_eq(state._oef8985a1(state.war_active), 2, "team B is ours, so its score is ours")
	assert_eq(state._o9e268505(state.war_active), 4, "team A holds the opposing score")
	assert_eq(state._o42fa2580(state.war_active), 6, "team B holds our roster count")
	assert_eq(state._o49aaf2e4(state.war_active), 5, "team A holds the opposing roster count")
	assert_eq(state._o68b6f82a(state.war_active), 1, "team B holds how many of ours are still standing")
	assert_eq(state._of785fd56(state.war_active), 3, "team A holds theirs")



func _o2bb3cc52() -> void :
	var state: GuildState = GuildState.new()

	state.name = "Shardvale"
	state._obcf934ff(GuildWarHandler.read(_oc137cdac()))
	state._obcf934ff(GuildWarHandler.read(_o2d7c5f42(7, 3, 60000, 2, 4)))


	state._obcf934ff(GuildWarHandler.read(_oc137cdac()))

	assert_eq(state.war_active.get("score_a"), 0, "a repeated start should not keep the old score")
	assert_eq(state._o68b6f82a(state.war_active), 5, "nor the old alive count")

	state._obcf934ff(GuildWarHandler.read(_o2d7c5f42(7, 3, 60000, 2, 4)))

	assert_eq(state.war_active.get("score_a"), 7, "the update that follows should restore the real score")
	assert_eq(state._o68b6f82a(state.war_active), 2, "and the real alive count")




func _o694ef157() -> void :
	var state: GuildState = GuildState.new()

	state.name = "Shardvale"
	state._obcf934ff(GuildWarHandler.read(_oc137cdac()))
	state._obcf934ff(GuildWarHandler.read(_o2d7c5f42(1, 0, 0)))

	assert_eq(state.war_active.get("time_remaining"), 0, "a spent clock should decode as zero")





func _o7515480d() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.GuildWar, Opcodes.GuildWar.Setup)

	outgoing.write_byte(2)

	outgoing.write_string("ashfall")
	outgoing.write_string("Ashfall")
	outgoing.write_byte(4)

	outgoing.write_string("ironhold")
	outgoing.write_string("Ironhold")
	outgoing.write_byte(1)

	outgoing.write_byte(3)
	outgoing.write_byte(5)
	outgoing.write_byte(10)
	outgoing.write_byte(30)

	return IncomingPacket.new(outgoing.buffer)







func _o1c1d16d6(remaining: int = 240000, 
		refusal: int = Modules.GuildWarJoinRefusal.None, side: int = 0) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.GuildWar, Opcodes.GuildWar.Portal)

	outgoing.write_string("Shardvale")
	outgoing.write_string("Ashfall")
	outgoing.write_byte(Modules.GuildWarMode.MostKills)
	outgoing.write_int(remaining)
	outgoing.write_short(3)
	outgoing.write_short(2)
	outgoing.write_short(9)
	outgoing.write_short(7)
	outgoing.write_byte(side)
	outgoing.write_byte(refusal)

	return IncomingPacket.new(outgoing.buffer)


func _oef3f372f() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.GuildWar, Opcodes.GuildWar.Leave)

	return IncomingPacket.new(outgoing.buffer)


func _o766c5abe() -> void :
	var info: Dictionary = GuildWarHandler.read(_o7515480d())

	assert_eq(info.get("opcode"), Opcodes.GuildWar.Setup, "opcode should decode to GuildWar.Setup")
	assert_eq(info.get("guilds", []).size(), 2, "the guild count should drive the guild loop")

	var first: Dictionary = info.guilds[0]

	assert_eq(first.identifier, "ashfall", "the identifier should lead each guild")
	assert_eq(first.name, "Ashfall", "the name should follow the identifier")
	assert_eq(first.present, 4, "the present count should close each guild")

	assert_eq(info.guilds[1].identifier, "ironhold", "the second guild should follow the first")
	assert_eq(info.durations, [5, 10, 30], "the durations should follow the guilds, in the offered order")


func _o01ec1c19() -> void :
	var info: Dictionary = GuildWarHandler.read(
		_o1c1d16d6(240000, Modules.GuildWarJoinRefusal.LastMinute, 1))

	assert_eq(info.get("opcode"), Opcodes.GuildWar.Portal, "opcode should decode to GuildWar.Portal")
	assert_eq(info.get("name_a"), "Shardvale", "team A should lead the payload")
	assert_eq(info.get("name_b"), "Ashfall", "team B should follow team A")
	assert_eq(info.get("mode"), int(Modules.GuildWarMode.MostKills), "the mode byte should follow the names")
	assert_eq(info.get("remaining_ms"), 240000, "the clock should decode as milliseconds")
	assert_eq(info.get("arena_a"), 3, "team A in the arena should follow the clock")
	assert_eq(info.get("arena_b"), 2, "team B in the arena should follow team A")
	assert_eq(info.get("online_a"), 9, "team A online should follow the arena pair")
	assert_eq(info.get("online_b"), 7, "team B online should follow team A")
	assert_eq(info.get("side"), 1, "the recipient side byte should follow the headcounts")
	assert_eq(info.get("refusal"), int(Modules.GuildWarJoinRefusal.LastMinute), 
		"the refusal ordinal should close the payload")


func _o1ec62167() -> void :
	var info: Dictionary = GuildWarHandler.read(_oef3f372f())

	assert_eq(info.get("opcode"), Opcodes.GuildWar.Leave, "opcode should decode to GuildWar.Leave")
	assert_eq(info.size(), 1, "a bodyless packet should decode to nothing but its opcode")


func _o199ca857() -> void :
	var state: GuildState = GuildState.new()

	state._obcf934ff(GuildWarHandler.read(_o7515480d()))

	assert_eq(state.war_setup.get("guilds", []).size(), 2, "both guilds should land on the state")
	assert_eq(state.war_setup.get("durations", []), [5, 10, 30], "and so should the durations")



func _odb1e893b() -> void :
	var state: GuildState = GuildState.new()

	state._obcf934ff(GuildWarHandler.read(_o7515480d()))
	state._obcf934ff(GuildWarHandler.read(_o7515480d()))

	var identifiers: Array = []

	for guild in state.war_setup.guilds:
		identifiers.append(guild.identifier)

	assert_eq(identifiers, ["ashfall", "ironhold"], "the refreshed list should hold the order it arrived in")
	assert_eq(state.war_setup.guilds.size(), 2, "and should not have grown by being pushed twice")



func _od555fa90() -> void :
	var state: GuildState = GuildState.new()

	state._obcf934ff(GuildWarHandler.read(_o1c1d16d6()))

	assert_eq(state.war_portal.get("name_b"), "Ashfall", "the readout should land on war_portal")
	assert_eq(state.war_portal.get("arena_a"), 3, "with its headcounts intact")
	assert_false(state.war_portal.has("opcode"), "and without the opcode it arrived under")
	assert_true(state.war_active.is_empty(), "a readout is not a match, so none should open")



func _o4a2c6e28() -> void :
	var state: GuildState = GuildState.new()

	state.name = "Shardvale"
	state._obcf934ff(GuildWarHandler.read(_oc137cdac()))
	state._obcf934ff(GuildWarHandler.read(_o1c1d16d6()))
	state._obcf934ff(GuildWarHandler.read(_oef3f372f()))

	assert_true(state.war_active.is_empty(), "the match should be dropped when the arena lets us go")
	assert_true(state.war_portal.is_empty(), "and so should the window it was joined from")
	assert_true(state.war_result.is_empty(), "a walkout is not a verdict, so no result should appear")



func _o27f95741() -> void :
	var state: GuildState = GuildState.new()

	state.name = "Shardvale"
	state._obcf934ff(GuildWarHandler.read(_oc137cdac()))
	state._obcf934ff(GuildWarHandler.read(_o091e0595("Shardvale")))
	state._obcf934ff(GuildWarHandler.read(_oef3f372f()))

	assert_eq(state.war_result.get("winner"), "Shardvale", "the verdict should outlive the walk out")



func _o3f776002() -> void :
	var state: GuildState = GuildState.new()

	state.name = "Shardvale"
	state._obcf934ff(GuildWarHandler.read(_o1c1d16d6()))
	state._obcf934ff(GuildWarHandler.read(_oc137cdac()))

	assert_true(state.war_portal.is_empty(), "the readout should not outlive the walk in")
	assert_false(state.war_active.is_empty(), "and the match should have opened")



func _ofbd853d3() -> void :
	var state: GuildState = GuildState.new()

	state.name = "Shardvale"
	state._obcf934ff(GuildWarHandler.read(_o1c1d16d6()))
	state._obcf934ff(GuildWarHandler.read(_o091e0595("Shardvale")))

	assert_true(state.war_portal.is_empty(), "the readout should not outlive the war it belonged to")
	assert_eq(state.war_result.get("winner"), "Shardvale", "and the verdict should still land")



func _o8adc7eae() -> void :
	var state: GuildState = GuildState.new()

	for mode in Modules.GuildWarMode.values():
		assert_ne(state._ob0c6a710(mode), "", "mode %d should have a translated name" % mode)

	assert_eq(state._ob0c6a710(-1), "", "a negative mode should render as nothing")
	assert_eq(state._ob0c6a710(Modules.GuildWarMode.size()), "", "an unknown mode should too")






func _o16e9d2a6(answered: bool) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.Events)

	outgoing.write_byte(1)

	outgoing.write_long(_o39c484fe)
	outgoing.write_byte(Modules.GuildEventType.Announcement)
	outgoing.write_string("Wasteland push")
	outgoing.write_string("Meet at the gate.")
	outgoing.write_long(_o5fa9ed5e)
	outgoing.write_boolean(true)


	outgoing.write_short(4)
	outgoing.write_short(2)
	outgoing.write_short(1)

	outgoing.write_boolean(answered)
	outgoing.write_byte(Modules.GuildEventRsvp.Standby)

	return IncomingPacket.new(outgoing.buffer)



func _ocd7e46f9() -> void :
	var info: Dictionary = _of7adf70f(_o16e9d2a6(true))

	assert_eq(info.get("opcode"), Opcodes.Guild.Events, "opcode should decode to Guild.Events")

	var events: Array = info.get("events", [])

	assert_eq(events.size(), 1, "one entry should decode")
	assert_eq(events[0].get("id"), _o39c484fe, "the entry id should lead the row")
	assert_eq(events[0].get("type"), Modules.GuildEventType.Announcement, "the type byte should follow the id")
	assert_eq(events[0].get("title"), "Wasteland push", "the title should follow the type")
	assert_eq(events[0].get("detail"), "Meet at the gate.", "the detail should follow the title")
	assert_eq(events[0].get("starts_at"), _o5fa9ed5e, "the start time should follow the detail")
	assert_true(events[0].get("own"), "the authorship flag should follow the start time")
	assert_eq(events[0].get("counts"), [4, 2, 1], "one tally should follow per answer")
	assert_true(events[0].get("answered"), "the answered flag should follow the tallies")
	assert_eq(events[0].get("own_status"), Modules.GuildEventRsvp.Standby, "the own answer should close the row")


func _oa7f4052e() -> void :
	var packet: IncomingPacket = _o16e9d2a6(false)

	var info: Dictionary = _of7adf70f(packet)

	assert_false(info.events[0].get("answered"), "the answered flag should decode false")
	assert_eq(packet.remaining(), 0, "Events parser should consume the whole payload")





func _oe4d69990() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.Chronicle)

	outgoing.write_short(_o4ac4364b)
	outgoing.write_byte(2)

	outgoing.write_long(_o0cc340f9)
	outgoing.write_byte(Modules.GuildChronicleType.RankChange)
	outgoing.write_string("Aurora")
	outgoing.write_string("Bram")
	outgoing.write_string("{\"rank\":\"MASTER\"}")

	outgoing.write_long(_o0cc340f9)
	outgoing.write_byte(Modules.GuildChronicleType.Join)
	outgoing.write_string("Bram")
	outgoing.write_string("")
	outgoing.write_string("{}")

	return IncomingPacket.new(outgoing.buffer)


func _od5fe4af7() -> void :
	var packet: IncomingPacket = _oe4d69990()

	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("opcode"), Opcodes.Guild.Chronicle, "opcode should decode to Guild.Chronicle")
	assert_eq(info.get("chronicle_page"), _o4ac4364b, "the page short should lead the payload")
	assert_eq(info.get("chronicle_rows", []).size(), 2, "both entries should decode")
	assert_eq(info.chronicle_rows[0].get("type"), Modules.GuildChronicleType.RankChange, "the type should follow the timestamp")
	assert_eq(info.chronicle_rows[0].get("actor"), "Aurora", "the actor should follow the type")
	assert_eq(info.chronicle_rows[0].get("subject"), "Bram", "the subject should follow the actor")
	assert_eq(str(info.chronicle_rows[0].get("detail", {}).get("rank")), "MASTER", "the detail should close the entry")
	assert_eq(info.chronicle_rows[1].get("subject"), "", "an entry with no subject should decode empty")
	assert_true(info.chronicle_rows[1].get("detail") is Dictionary and info.chronicle_rows[1].detail.is_empty(), "an empty detail should decode empty")
	assert_eq(packet.remaining(), 0, "Chronicle parser should consume the whole payload")


func _o5652dbb8() -> void :
	assert_true(GuildHandler.read_chronicle_detail("not json").is_empty(), "malformed text should decode empty")
	assert_true(GuildHandler.read_chronicle_detail("[1, 2]").is_empty(), "a JSON array should decode empty")
	assert_true(GuildHandler.read_chronicle_detail("").is_empty(), "an empty string should decode empty")



func _o0ae46617() -> void :
	var state: GuildState = GuildState.new()

	for type in range(-1, Modules.GuildChronicleType.size() + 2):
		for row in [{"type": type}, {"type": type, "actor": "", "subject": "", "detail": {}}]:
			var line: String = state._ob6865afe(row)

			assert_false(line.strip_edges().is_empty(), "type %d should word a line" % type)
			assert_false("{{" in line, "type %d should leave no placeholder behind: %s" % [type, line])


func _o4f5cfec5() -> void :
	var state: GuildState = GuildState.new()
	var line: String = state._ob6865afe({"type": Modules.GuildChronicleType.Leave, "actor": "", "subject": ""})

	assert_true(line.begins_with(tr("GUILD_CHRONICLE_SOMEONE")), "the stand-in should open the line: %s" % line)


func _ob0e9d482() -> void :
	var state: GuildState = GuildState.new()

	state.rank_names = ["", "", "", "", "", "", "Warden", ""]

	var line: String = state._ob6865afe({"type": Modules.GuildChronicleType.RankChange, "actor": "aurora", 
		"subject": "bram", "detail": {"rank": "MASTER"}})

	assert_true("Warden" in line, "the custom rank name should be named: %s" % line)


func _obe0dceaa() -> void :
	var state: GuildState = GuildState.new()

	state.identifier = "aurora"

	var win: String = state._ob6865afe({"type": Modules.GuildChronicleType.WarResult, "actor": "aurora", 
		"subject": "bram", "detail": {"opponent_name": "Bram", "score": 3.0, "opponent_score": 1.0}})
	var draw: String = state._ob6865afe({"type": Modules.GuildChronicleType.WarResult, "actor": "", 
		"subject": "bram", "detail": {"outcome": "draw", "score": 0.0, "opponent_score": 0.0}})
	var loss: String = state._ob6865afe({"type": Modules.GuildChronicleType.WarResult, "actor": "bram", 
		"subject": "bram", "detail": {}})

	assert_eq(win, tr("GUILD_CHRONICLE_WAR_RESULT_WIN").format({"subject": "Bram", "score": "3", "opponent_score": "1"}, "{{_}}"), 
		"a win should read as one, with the score")
	assert_ne(draw, win, "a draw should not read as a win")
	assert_ne(loss, win, "a loss should not read as a win")
	assert_ne(loss, draw, "a loss should not read as a draw")


func _o30e30803() -> void :
	var state: GuildState = GuildState.new()

	var disband: String = state._ob6865afe({"type": Modules.GuildChronicleType.Disband, "actor": "", "detail": {"reason": "empty_roster"}})
	var unlock: String = state._ob6865afe({"type": Modules.GuildChronicleType.AreaUnlock, "actor": "", "detail": {"area": "misc:GUILD_AREA_BANNER", "auto": true}})

	assert_eq(disband, tr("GUILD_CHRONICLE_DISBAND_SYSTEM"), "a system disband should use its own line")
	assert_false(tr("GUILD_CHRONICLE_SOMEONE") in unlock, "a level unlock should credit nobody: %s" % unlock)






func _ob263130f() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.Motd)

	outgoing.write_string("Raid night on Thursday.")
	outgoing.write_string("We hold the north gate.")


	outgoing.write_byte(3)
	outgoing.write_byte(Modules.GuildInfoSection.Chronicle)
	outgoing.write_boolean(true)
	outgoing.write_byte(Modules.GuildInfoSection.Motd)
	outgoing.write_boolean(true)
	outgoing.write_byte(Modules.GuildInfoSection.About)
	outgoing.write_boolean(false)

	return IncomingPacket.new(outgoing.buffer)


func _o12d2c98a() -> void :
	var packet: IncomingPacket = _ob263130f()

	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("opcode"), Opcodes.Guild.Motd, "opcode should decode to Guild.Motd")
	assert_eq(info.get("motd"), "Raid night on Thursday.", "the message of the day should lead the payload")
	assert_eq(info.get("info"), "We hold the north gate.", "the description should follow it")
	assert_eq_deep(info.get("info_sections"), [
		{"section": Modules.GuildInfoSection.Chronicle, "enabled": true}, 
		{"section": Modules.GuildInfoSection.Motd, "enabled": true}, 
		{"section": Modules.GuildInfoSection.About, "enabled": false}
	])
	assert_eq(packet.remaining(), 0, "Motd parser should consume the whole payload")







func _o0ea6415d(channel: int) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.Chat)

	outgoing.write_short(1)
	outgoing.write_string("[W1] Aurora")
	outgoing.write_string("Officers only.")
	outgoing.write_string("green")
	outgoing.write_byte(channel)
	outgoing.write_unsigned_byte(1)
	outgoing.write_string("staff")
	outgoing.write_byte(1)

	return IncomingPacket.new(outgoing.buffer)


func _of28fa300() -> void :
	var packet: IncomingPacket = _o0ea6415d(Modules.GuildChatChannel.Officer)

	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("source"), "[W1] Aurora", "the label should follow the world id")
	assert_eq(info.get("message"), "Officers only.", "the message should follow the label")
	assert_eq(info.get("colour"), "green", "the colour should follow the message")
	assert_eq(info.get("channel"), Modules.GuildChatChannel.Officer, "the channel byte should follow the colour")
	assert_eq_deep(info.get("name_icons"), [{"family": "staff", "tier": 1}])
	assert_eq(info.get("chat_type"), Modules.ChatType.Guild, "a guild line should carry the guild chat type")
	assert_eq(packet.remaining(), 0, "Chat parser should consume the whole payload")




func _o5ba0ddaa() -> void :
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_o16e9d2a6(true)))

	assert_eq(state.events.size(), 1, "the entry should land on the state")

	state.apply({"opcode": Opcodes.Guild.Events, "events": []})

	assert_true(state.events.is_empty(), "an empty calendar should replace the last one")


func _o95e3d45e() -> void :
	var state: GuildState = GuildState.new()

	state.in_guild = true
	state.apply(_of7adf70f(_oe4d69990()))

	assert_eq(state._od04645cb.get("page"), _o4ac4364b, "the page should land on the state")
	assert_eq(state._od04645cb.get("rows", []).size(), 2, "both entries should land on the state")
	assert_ne(state._ob6865afe(state._od04645cb.rows[0]), "", "a typed entry should word itself")


func _od8fd4e89() -> void :
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_oe4d69990()))

	assert_true(state._od04645cb.is_empty(), "a guildless player should hold no chronicle page")


func _o7d6ae857() -> void :
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_ob263130f()))

	assert_eq(state.motd, "Raid night on Thursday.", "the message of the day should land on the state")
	assert_eq(state._oe743eadc, "We hold the north gate.", "the description should land on the state")
	assert_eq(state.info_sections.size(), 3, "the info layout should land on the state")

	state.clear_guild()

	assert_eq(state.motd, "", "the message of the day should not survive leaving the guild")
	assert_true(state.info_sections.is_empty(), "the info layout should not survive leaving the guild")
	assert_true(state.events.is_empty(), "the calendar should not survive leaving the guild")







func _oe1b0482e() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.Area)

	outgoing.write_boolean(true)
	outgoing.write_string(_o7633a357)
	outgoing.write_short(_o6e8a249e)

	outgoing.write_byte(2)


	outgoing.write_string(_o7633a357)
	outgoing.write_byte(Enums.GuildAreaTier.Starter)
	outgoing.write_short(1)
	outgoing.write_string("gold")
	outgoing.write_int(GUILD_AREA_PRICE)
	outgoing.write_boolean(true)

	outgoing.write_byte(2)

	outgoing.write_string("misc:GUILD_AREA_ENTRANCE")
	outgoing.write_short(0)
	outgoing.write_string("")
	outgoing.write_int(0)
	outgoing.write_boolean(true)
	outgoing.write_boolean(false)


	outgoing.write_string("misc:GUILD_AREA_CHEST")
	outgoing.write_short(12)
	outgoing.write_string("gold")
	outgoing.write_int(50000)
	outgoing.write_boolean(false)
	outgoing.write_boolean(true)


	outgoing.write_string("misc:GUILD_AREA_GRAND")
	outgoing.write_byte(Enums.GuildAreaTier.Starter)
	outgoing.write_short(30)
	outgoing.write_string("gold")
	outgoing.write_int(9000000)
	outgoing.write_boolean(false)

	outgoing.write_byte(0)

	outgoing.write_byte(1)
	outgoing.write_string(_o71a6abe6)

	return IncomingPacket.new(outgoing.buffer)



func _of2965896() -> void :
	var info: Dictionary = _of7adf70f(_oe1b0482e())

	assert_eq(info.get("opcode"), Opcodes.Guild.Area, "opcode should decode to Guild.Area")
	assert_true(info.get("open"), "the board sends the open flag so the panel lands on the area view")
	assert_eq(info.get("current_area_key"), _o7633a357, "the owned area key should follow the flag")
	assert_eq(info.get("guild_level"), _o6e8a249e, "the guild level should follow the key")

	var areas: Array = info.get("areas", [])

	assert_eq(areas.size(), 2, "both areas the map declares should decode")
	assert_eq(areas[0].get("tier"), int(Enums.GuildAreaTier.Starter), "the tier should follow the area key")
	assert_eq(areas[0].get("level"), 1, "the level gate should follow the tier")
	assert_eq(areas[0].get("currency_amount"), GUILD_AREA_PRICE, "the price should ride an int, not a short")
	assert_true(areas[0].get("owned"), "the first area should read as the one the guild owns")
	assert_eq(areas[1].get("level"), 30, "the upgrade should carry its own level requirement")
	assert_eq(areas[1].get("unlockables", []).size(), 0, "an area with nothing inside should decode as empty")

	var unlockables: Array = areas[0].get("unlockables", [])

	assert_eq(unlockables.size(), 2, "both unlockables should decode inside their own area")
	assert_eq(unlockables[0].get("currency_key"), "", "an empty currency key is how the wire says free")
	assert_true(unlockables[0].get("unlocked"), "the free unlockable should read as open")
	assert_eq(unlockables[1].get("currency_amount"), 50000, "the priced unlockable should keep its price")
	assert_false(unlockables[1].get("unlocked"), "the unbought unlockable should read as closed")
	assert_false(unlockables[0].get("competitive_only"), "an ordinary unlockable carries no type gate")
	assert_true(unlockables[1].get("competitive_only"), "the chest is the one the bank gate reaches")

	assert_eq(info.get("recipes", []), [_o71a6abe6], "the learned recipe keys should close the payload")


func _o26ac72f5() -> void :
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_oe1b0482e()))

	assert_eq(state.current_area_key(), _o7633a357, "the owned area key should land on the state")
	assert_eq(state._oe1ee5529().get("level"), 1, "the owned area should resolve out of the catalogue")
	assert_true(state._o90160ee5(_o71a6abe6), "a learned recipe should read as learned")
	assert_false(state._o90160ee5("unlearned_decoration"), "an unlisted recipe should not read as learned")


	assert_false("opcode" in state.area, "the opcode should not survive onto the state")

	state.clear_guild()

	assert_eq(state.current_area_key(), "", "the area should not survive leaving the guild")



func _oa9eb7805() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.Area)

	outgoing.write_boolean(false)
	outgoing.write_string("")
	outgoing.write_short(1)
	outgoing.write_byte(0)
	outgoing.write_byte(0)

	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(IncomingPacket.new(outgoing.buffer)))

	assert_eq(state.current_area_key(), "", "an ownerless guild should carry no current area key")
	assert_true(state._oe1ee5529().is_empty(), "an ownerless guild should resolve to no owned area")






func _o374ec4bb() -> void :
	var expected: Array[int] = [
		11056562, 7449140, 13459603, 8396592, 12548440, 9104369, 8220785, 1161388, 15890710
	]

	assert_eq(Modules._o09c07747.size(), expected.size(), "the preset table should hold nine colours")

	for index in range(expected.size()):
		assert_eq(
			Utils._o7b2b31b3(Modules._o09c07747[index]) & 16777215, 
			expected[index], 
			"preset %d should pack to the colour the server whitelists" % index
		)





func _of80cc7c6() -> void :
	for packed in [4278190080, 4294967295, 2150532779, 32943661, 4278256131]:
		assert_eq(
			Utils._o7b2b31b3(Utils._o422308ac(packed)), 
			packed, 
			"0x%08X should survive an unpack/pack round trip" % packed
		)




func _ob1bb4852() -> void :
	assert_eq(Utils._o422308ac(3049131).a8, 255, "a missing intensity byte should decode at full")
	assert_eq(
		Utils._o7b2b31b3(Utils._o422308ac(3049131)), 
		4281239211, 
		"and should repack carrying that full intensity"
	)






func _o7b7510e2() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.FishingPayout)

	outgoing.write_byte(Modules.GuildPayoutAction.Open)

	outgoing.write_short(2)

	outgoing.write_string("payout-august")
	outgoing.write_string("2026-08")
	outgoing.write_string("fish_caught")
	outgoing.write_short(1)
	outgoing.write_int(FishingConstants._oeb809043)
	outgoing.write_int(100)

	outgoing.write_string("payout-july")
	outgoing.write_string("2026-07")
	outgoing.write_string("fish_caught")
	outgoing.write_short(3)
	outgoing.write_int(FishingConstants._obeb0bf96)
	outgoing.write_int(0)

	outgoing.write_short(2)
	outgoing.write_string("character-aurora")
	outgoing.write_string("Aurora")
	outgoing.write_string("character-thessaly")
	outgoing.write_string("Thessaly")


	outgoing.write_boolean(false)
	outgoing.write_short(2)
	outgoing.write_string("character-aurora")
	outgoing.write_int(340)
	outgoing.write_string("character-thessaly")
	outgoing.write_int(1250)


	outgoing.write_boolean(true)
	outgoing.write_short(1)
	outgoing.write_string("character-thessaly")
	outgoing.write_int(88)

	return IncomingPacket.new(outgoing.buffer)



func _o24e40f24() -> void :
	var packet: IncomingPacket = _o7b7510e2()

	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("opcode"), Opcodes.Guild.FishingPayout, "opcode should decode to Guild.FishingPayout")
	assert_eq(info.get("payout_action"), Modules.GuildPayoutAction.Open, "the action should lead the payload")
	assert_eq(info.get("payout_members", []).size(), 2, "both members should decode ahead of the blocks")

	var pots: Array = info.get("pots", [])

	assert_eq(pots.size(), 2, "both pots should decode")
	assert_eq(pots[0].get("distributed"), 100, "what a pot has paid out should follow its tokens")
	assert_false(pots[0].get("estimated"), "a tracked season should not read as estimated")
	assert_eq_deep(pots[0].get("contributions"), {"character-aurora": 340, "character-thessaly": 1250})
	assert_true(pots[1].get("estimated"), "an untracked season should read as estimated")
	assert_eq_deep(pots[1].get("contributions"), {"character-thessaly": 88})
	assert_eq(packet.remaining(), 0, "the payout parser should consume the whole payload")


func _oa288883e() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.FishingPayout)

	outgoing.write_byte(Modules.GuildPayoutAction.Open)
	outgoing.write_short(0)
	outgoing.write_short(1)
	outgoing.write_string("character-aurora")
	outgoing.write_string("Aurora")

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)

	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("pots"), [], "no pots should decode")
	assert_eq(info.get("payout_members", []).size(), 1, "the members should still decode")
	assert_eq(packet.remaining(), 0, "with no pots there should be no blocks to read")



func _o2712a0b0() -> void :
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_o7b7510e2()))

	assert_eq(state._o2abaca4d.size(), 2, "both pots should land on the state")
	assert_eq(GuildState._o50b37e30(state._o2abaca4d[0], "character-thessaly"), 1250, 
		"a member a block names should read their figure")
	assert_eq(GuildState._o50b37e30(state._o2abaca4d[1], "character-aurora"), 0, 
		"a member a block leaves out put nothing in")
	assert_true(state._o2abaca4d[1].get("estimated"), "the estimated flag should survive the apply")



func _od41e5d4c() -> void :
	var members: Array = [
		{"character_id": "character-dalia", "name": "Dalia"}, 
		{"character_id": "character-brennan", "name": "Brennan"}, 
		{"character_id": "character-aurora", "name": "aurora"}, 
		{"character_id": "character-castor", "name": "Castor"}
	]
	var pot: Dictionary = {"contributions": {"character-castor": 300, "character-brennan": 40, "character-aurora": 40}}

	var sorted: Array = GuildState._oaaf2c359(members, pot)

	assert_eq(sorted.map( func(member: Dictionary) -> String: return member.name), ["Castor", "aurora", "Brennan", "Dalia"], 
		"members should list by what they put in, then by name")
	assert_eq(members[0].name, "Dalia", "the list passed in should keep its own order")



func _o5c0436d9() -> void :
	assert_eq(FishingRecords._o52d9b984, 5, "a press should move a share by five")
	assert_eq(FishingRecords._ob3009354(0, 1, 500), 5, "up should take one step")
	assert_eq(FishingRecords._ob3009354(400, 1, 100), 405, "a large share should keep climbing, since there is no cap")
	assert_eq(FishingRecords._ob3009354(10, 1, 3), 13, "up past what is left should take the rest")
	assert_eq(FishingRecords._ob3009354(10, 1, 0), 10, "up with nothing left should change nothing")
	assert_eq(FishingRecords._ob3009354(12, -1, 0), 7, "down should take one step")
	assert_eq(FishingRecords._ob3009354(3, -1, 0), 0, "down should stop at nothing")


func _o24a323df() -> void :
	assert_eq(FishingRecords._o4e04db1d(40, 60), 100, "a member can take what they hold plus what is left")
	assert_eq(FishingRecords._o4e04db1d(0, 500), 500, "one member can be handed a whole pot")
	assert_eq(FishingRecords._o4e04db1d(0, 0), 0, "nothing held and nothing left leaves nothing to set")






func _od10206d3() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.FishingContributions)

	outgoing.write_string("2026-10")

	outgoing.write_short(2)
	outgoing.write_string("2026-10")
	outgoing.write_string("2026-09")

	outgoing.write_short(4)
	_oc2a90f24(outgoing, "character-aurora", "Aurora", false, false)
	_oc2a90f24(outgoing, "character-brennan", "Brennan", true, false)
	_oc2a90f24(outgoing, "character-castor", "Castor", false, true)
	_oc2a90f24(outgoing, "character-dalia", "Dalia", false, false)

	outgoing.write_byte(4)


	_o4fa4432a(outgoing, "fish_caught", 120, 2, false, false, 
		{"character-aurora": 60, "character-brennan": 30, "character-castor": 30})
	_o4fa4432a(outgoing, "heaviest_fish", 9400, 5, false, true, 
		{"character-aurora": 9400, "character-dalia": 3100})


	_o4fa4432a(outgoing, "total_weight", 3000000000, 0, true, false, 
		{"character-castor": 3100000000})
	_o4fa4432a(outgoing, "trophy_tokens", 0, 0, false, false, {})

	return IncomingPacket.new(outgoing.buffer)


func _oc2a90f24(outgoing: OutgoingPacket, character_id: String, member_name: String, left: bool, 
		ironman: bool) -> void :
	outgoing.write_string(character_id)
	outgoing.write_string(member_name)
	outgoing.write_boolean(left)
	outgoing.write_boolean(ironman)


func _o4fa4432a(outgoing: OutgoingPacket, board: String, total: int, rank: int, estimated: bool, 
		best: bool, figures: Dictionary) -> void :
	outgoing.write_string(board)
	outgoing.write_long(total)
	outgoing.write_short(rank)
	outgoing.write_boolean(estimated)
	outgoing.write_boolean(best)
	outgoing.write_short(figures.size())

	for character_id in figures:
		outgoing.write_string(character_id)
		outgoing.write_long(figures[character_id])



func _oa8b4cee4() -> void :
	var packet: IncomingPacket = _od10206d3()

	var info: Dictionary = _of7adf70f(packet)

	assert_eq(info.get("opcode"), Opcodes.Guild.FishingContributions, "opcode should decode to Guild.FishingContributions")
	assert_eq(info.get("season"), "2026-10", "the season answered should lead the payload")
	assert_eq(info.get("seasons"), ["2026-10", "2026-09"], "the seasons should decode newest first")
	assert_eq(info.get("members", []).size(), 4, "every member should decode")
	assert_eq_deep(info.members[1], {"character_id": "character-brennan", "name": "Brennan", "left": true, "ironman": false})
	assert_true(info.members[2].ironman, "an Ironman should carry the flag")
	assert_eq(info.get("boards", {}).size(), 4, "every board should decode, keyed by board")

	var caught: Dictionary = info.boards.fish_caught

	assert_eq(caught.total, 120, "a board should carry its banked total")
	assert_eq(caught.rank, 2, "and the guild placing on it")
	assert_false(caught.estimated, "a tracked board should not read as estimated")
	assert_false(caught.best, "a summed board should not read as a best")
	assert_eq_deep(caught.contributions, {"character-aurora": 60, "character-brennan": 30, "character-castor": 30})
	assert_true(info.boards.heaviest_fish.best, "the heaviest board should read as a best")
	assert_true(info.boards.total_weight.estimated, "an untracked board should read as estimated")
	assert_eq(info.boards.total_weight.total, 3000000000, "a total past an int should survive the long")
	assert_eq(info.boards.total_weight.contributions["character-castor"], 3100000000, "so should a figure")
	assert_eq(info.boards.trophy_tokens.contributions.size(), 0, "a board nobody scored on should list nobody")
	assert_eq(packet.remaining(), 0, "the contributions parser should consume the whole payload")



func _o139292b0() -> void :
	var state: GuildState = GuildState.new()

	state.apply(_of7adf70f(_od10206d3()))
	state.apply(_of7adf70f(_od10206d3()))

	assert_eq(state._o2e5367d5, 2, "every answer should move the count")
	assert_eq(state.fishing_contributions.get("season"), "2026-10", "the answer should land on the state")
	assert_false(state.fishing_contributions.has("opcode"), "the opcode should not ride along")

	state.clear_guild()

	assert_true(state.fishing_contributions.is_empty(), "leaving the guild should drop the answer")


func _oa9e0092b() -> void :
	var state: GuildState = GuildState.new()

	assert_false(state._o0c0add2e(), "a player in no guild should not be competitive")

	state.apply(_of7adf70f(_o7a20daf0(Modules.GuildType.Social, 1)))

	assert_false(state._o0c0add2e(), "a social guild should not be competitive")

	state.apply(_of7adf70f(_o7a20daf0(Modules.GuildType.Competitive, 1)))

	assert_true(state._o0c0add2e(), "a competitive guild should be")



func _o5eb5ddda() -> void :
	var answer: Dictionary = _of7adf70f(_od10206d3())

	var rows: Array = GuildState._o567860cc(answer, "fish_caught")

	assert_eq(rows.map( func(row: Dictionary) -> String: return row.name), ["Aurora", "Brennan", "Castor", "Dalia"], 
		"members should list by figure, then by name")
	assert_eq(rows.map( func(row: Dictionary) -> int: return row.rank), [1, 2, 2, 0], 
		"a tie should share its place, and nothing on the board should hold none")
	assert_eq(rows.map( func(row: Dictionary) -> int: return row.figure), [60, 30, 30, 0], 
		"a member the board leaves out should read as having nothing on it")
	assert_true(rows[1].left, "a member who left should keep the flag on the row")
	assert_true(rows[2].ironman, "so should an Ironman")



func _of751920f() -> void :
	var answer: Dictionary = {
		"members": [
			{"character_id": "e", "name": "Esme", "left": false, "ironman": false}, 
			{"character_id": "b", "name": "brennan", "left": false, "ironman": false}, 
			{"character_id": "a", "name": "Aurora", "left": false, "ironman": false}, 
			{"character_id": "d", "name": "Dalia", "left": false, "ironman": false}, 
			{"character_id": "c", "name": "Castor", "left": false, "ironman": false}
		], 
		"boards": {"fish_caught": {"contributions": {"a": 9, "b": 5, "c": 5, "d": 2}}}
	}

	var rows: Array = GuildState._o567860cc(answer, "fish_caught")

	assert_eq(rows.map( func(row: Dictionary) -> String: return row.name), ["Aurora", "brennan", "Castor", "Dalia", "Esme"], 
		"members should list by figure, a tie by name")
	assert_eq(rows.map( func(row: Dictionary) -> int: return row.rank), [1, 2, 2, 4, 0], 
		"the member after a tie should skip past the shared place")


func _o516767d3() -> void :
	var answer: Dictionary = {
		"members": [
			{"character_id": "a", "name": "Aurora", "left": false, "ironman": false}, 
			{"character_id": "gone", "name": "", "left": true, "ironman": false}, 
			{"character_id": "b", "name": "Brennan", "left": false, "ironman": false}
		], 
		"boards": {"fish_caught": {"contributions": {"a": 5, "gone": 7, "b": 9}}}
	}

	var rows: Array = GuildState._o567860cc(answer, "fish_caught")

	assert_eq(rows.map( func(row: Dictionary) -> String: return row.character_id), ["b", "gone", "a"], 
		"a nameless member should list by its figure")
	assert_eq(rows.map( func(row: Dictionary) -> int: return row.rank), [1, 2, 3], "and place by it")


func _o9d1aff44() -> void :
	var answer: Dictionary = _of7adf70f(_od10206d3())

	answer.boards.erase("trophy_tokens")

	var rows: Array = GuildState._o567860cc(answer, "trophy_tokens")

	assert_eq(rows.map( func(row: Dictionary) -> String: return row.name), ["Aurora", "Brennan", "Castor", "Dalia"], 
		"every member should still be listed, by name")
	assert_eq(rows.map( func(row: Dictionary) -> int: return row.rank), [0, 0, 0, 0], "nobody should hold a place")



func _of0f432f6() -> void :
	var answer: Dictionary = _of7adf70f(_od10206d3())

	assert_eq(GuildState._o26518b94(answer.boards.fish_caught), 120, "the caught board should list 120 in all")
	assert_eq(GuildState._o26518b94(answer.boards.total_weight), 3100000000, 
		"an estimated board should sum what it lists rather than its total")
	assert_eq(GuildState._o26518b94({}), 0, "a board with nothing listed should sum to nothing")

	assert_eq(FishingRecords.share_text(60, 120), "50", "half the board should read as fifty")
	assert_eq(FishingRecords.share_text(1, 3), "33", "a third should round down")
	assert_eq(FishingRecords.share_text(2, 3), "67", "two thirds should round up")
	assert_eq(FishingRecords.share_text(5, 1000), "1", "a half should round up to one")
	assert_eq(FishingRecords.share_text(1, 1000), "<1", "a part too small to round to one should still read as something")
	assert_eq(FishingRecords.share_text(3100000000, 3100000000), "100", "one member holding everything should read as a hundred")
	assert_eq(FishingRecords.share_text(0, 120), "0", "a member with nothing should read as nothing")
	assert_eq(FishingRecords.share_text(0, 0), "0", "a board with nothing listed should not divide by zero")



func _o51101cce() -> void :
	assert_true(FishingRecords._obcbb0411("2026-08", "2026-10", "2026-08"), "a named season should take its own answer")
	assert_false(FishingRecords._obcbb0411("2026-08", "2026-10", "2026-10"), "and no other")
	assert_true(FishingRecords._obcbb0411("", "", "2026-10"), "the first unnamed answer should be taken")
	assert_true(FishingRecords._obcbb0411("", "2026-10", "2026-10"), "the running season should take its own answer")
	assert_true(FishingRecords._obcbb0411("", "2026-10", "2026-11"), "a month that turned over should still be taken")
	assert_false(FishingRecords._obcbb0411("", "2026-10", "2026-09"), "an older season should be turned away")



func _o4c9abc1d() -> void :
	assert_eq(FishingRecords._oe5bb00bb("2026-10", ["2026-10", "2026-09", "2026-07"]), ["2026-10", "2026-09", "2026-07"], 
		"a running season the guild has a row for should lead once")
	assert_eq(FishingRecords._oe5bb00bb("2026-10", ["2026-08"]), ["2026-10", "2026-08"], 
		"the running season should lead before the guild has a row in it")
	assert_eq(FishingRecords._oe5bb00bb("", ["2026-08"]), ["2026-08"], 
		"with no running season named, only the seasons of the guild should be walked")
	assert_eq(FishingRecords._oe5bb00bb("2026-10", []), ["2026-10"], "a guild with no rows should walk the running season alone")





func _o2716ee58() -> void :
	assert_eq(Packets.Request, 104, "Request must remain packet id 104")
	assert_eq(Opcodes.Request.Show, 0, "Request.Show must remain 0")
	assert_eq(Opcodes.Request.Respond, 1, "Request.Respond must remain 1")
	assert_eq(Opcodes.Request.Cancel, 2, "Request.Cancel must remain 2")
	assert_eq(Enums.RequestType.Trade, 0, "RequestType.Trade must remain 0")
	assert_eq(Enums.RequestType.Duel, 1, "RequestType.Duel must remain 1")







func _o758747f0(type: int = Enums.RequestType.Trade, readout: bool = false) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Request, Opcodes.Request.Show)

	outgoing.write_byte(type)
	outgoing.write_string("player-17")
	outgoing.write_string("Ashfall")
	outgoing.write_int(30000)
	outgoing.write_boolean(readout)

	return IncomingPacket.new(outgoing.buffer)


func _obd200567() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Request, Opcodes.Request.Cancel)

	outgoing.write_byte(Enums.RequestType.Duel)
	outgoing.write_string("player-17")

	return IncomingPacket.new(outgoing.buffer)


func _o774f7427() -> void :
	var packet: IncomingPacket = _o758747f0(Enums.RequestType.Duel, true)
	var info: Dictionary = RequestHandler.read(packet)

	assert_eq(info.get("opcode"), Opcodes.Request.Show, "opcode should decode to Request.Show")
	assert_eq(info.get("type"), int(Enums.RequestType.Duel), "the type byte should lead the payload")
	assert_eq(info.get("instance"), "player-17", "the other player's instance should follow the type")
	assert_eq(info.get("name"), "Ashfall", "the display name should follow the instance")
	assert_eq(info.get("expires_in_ms"), 30000, "the expiry should follow the name")
	assert_true(info.get("outgoing"), "the readout flag should close the payload")
	assert_eq(packet.remaining(), 0, "Show parser should consume the whole payload")


func _o705312c8() -> void :
	var info: Dictionary = RequestHandler.read(_obd200567())

	assert_eq(info.get("opcode"), Opcodes.Request.Cancel, "opcode should decode to Request.Cancel")
	assert_eq(info.get("type"), int(Enums.RequestType.Duel), "the type byte should lead the payload")
	assert_eq(info.get("instance"), "player-17", "the requester instance should close the payload")
	assert_false(info.has("expires_in_ms"), "a cancel carries no expiry to read")





func _o387e9ccb() -> void :
	assert_eq(Packets.Trade, 61, "Trade must remain packet id 61")
	assert_eq(Opcodes.Trade.Accept, 3, "Trade.Accept must remain 3")
	assert_eq(Opcodes.Trade.Close, 4, "Trade.Close must remain 4")
	assert_eq(Opcodes.Trade.Open, 5, "Trade.Open must remain 5")
	assert_eq(Opcodes.Trade.Select, 6, "Trade.Select must remain 6")
	assert_eq(Opcodes.Trade.Stage, 7, "Trade.Stage must remain 7")
	assert_eq(Enums.TradeStage.None, 0, "TradeStage.None must remain 0")
	assert_eq(Enums.TradeStage.FirstScreen, 1, "TradeStage.FirstScreen must remain 1")
	assert_eq(Enums.TradeStage.SecondScreen, 2, "TradeStage.SecondScreen must remain 2")





func _o4e34ba46(stage: int = Enums.TradeStage.SecondScreen) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Trade, Opcodes.Trade.Stage)

	outgoing.write_byte(stage)

	return IncomingPacket.new(outgoing.buffer)


func _o97da704b() -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Trade, Opcodes.Trade.Add)

	outgoing.write_string("player-17")
	outgoing.write_short(4)
	outgoing.write_string("daggerlight")
	outgoing.write_int(250)


	outgoing.write_byte(1)
	outgoing.write_byte(Modules.Enchantments.LifeSteal)
	outgoing.write_byte(3)


	outgoing.write_boolean(false)

	return IncomingPacket.new(outgoing.buffer)


func _o691bc67e() -> void :
	var info: Dictionary = TradeHandler.read(_o4e34ba46(Enums.TradeStage.SecondScreen))

	assert_eq(info.get("opcode"), Opcodes.Trade.Stage, "opcode should decode to Trade.Stage")
	assert_eq(info.get("stage"), int(Enums.TradeStage.SecondScreen), "the stage byte should close the payload")
	assert_false(info.has("instance"), "a stage names no player to read")


	var fallback: Dictionary = TradeHandler.read(_o4e34ba46(Enums.TradeStage.FirstScreen))

	assert_eq(fallback.get("stage"), int(Enums.TradeStage.FirstScreen), "the fall back should decode too")



func _od513c118() -> void :
	var info: Dictionary = TradeHandler.read(_o97da704b())

	assert_eq(info.get("opcode"), Opcodes.Trade.Add, "opcode should decode to Trade.Add")
	assert_eq(info.get("instance"), "player-17", "the offering instance should lead the payload")
	assert_eq(info.get("index"), 4, "the offer index should follow the instance")
	assert_eq(info.get("key"), "daggerlight", "the item key should follow the index")
	assert_eq(info.get("count"), 250, "the count should follow the key")
	assert_eq(info.get("enchantments"), {Modules.Enchantments.LifeSteal: {"level": 3}}, 
		"the enchantment block should follow the count")
	assert_eq(info.get("trophy"), {}, "and an unstamped item should close the payload with nothing")









func _o6af83522(posted: bool) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Fishing, Opcodes.Fishing.Records)


	for figure in [120, 4250, 98000, 600]:
		outgoing.write_long(figure)

	outgoing.write_string("2026-09")
	outgoing.write_long(_o65d7ba0b)

	for figure in [30, 2100, 21000, 150]:
		outgoing.write_long(figure)


	outgoing.write_short(1)
	outgoing.write_string("2026-08")
	outgoing.write_string("fish_caught")
	outgoing.write_short(12)
	outgoing.write_int(50)

	outgoing.write_string("2026-08")
	outgoing.write_long(_of20e0d24)
	outgoing.write_boolean(posted)

	return IncomingPacket.new(outgoing.buffer)



func _obdf051d6() -> void :
	var packet: IncomingPacket = _o6af83522(true)
	var info: Dictionary = FishingHandler.read(packet)

	assert_eq(info.get("opcode"), Opcodes.Fishing.Records, "opcode should decode to Fishing.Records")
	assert_eq(info.get("season"), "2026-09", "the running season should follow the lifetime figures")
	assert_eq(info.get("season_ends"), _o65d7ba0b, "its close should follow it")
	assert_eq(info.get("season_tokens"), 150, "the season figures should end before the payouts")
	assert_eq(info.get("owed").size(), 1, "the one owed placing should decode")
	assert_eq(info.get("owed")[0].rank, 12, "with its rank")
	assert_eq(info.get("owed")[0].tokens, 50, "and its tokens")
	assert_eq(info.get("last_season"), "2026-08", "the closed season should follow the payouts")
	assert_eq(info.get("posts_at"), _of20e0d24, "when its rewards are due should follow it")
	assert_true(info.get("posted"), "whether they went out should close the payload")
	assert_eq(packet.remaining(), 0, "nothing should be left unread behind it")

	assert_false(FishingHandler.read(_o6af83522(false)).get("posted"), "a season not paid yet reads false")
