extends GutTest
























var gui: GUI


var saved_fade_duration: float = 0.0
var saved_packer: RefCounted
var saved_device: InputDeviceManager.Device = InputDeviceManager.Device.KEYBOARD_MOUSE
var _o9fad003a: String = ""
var _od6ab1592: String = ""
var saved_definitions: Dictionary = {}






const _od6e6caca: String = "res://scenes/gui/gui.tscn"


const PARTNER_ID: String = "019f35b5-b76e-7cc8-8bf5-850b2ac8f223"
const PARTNER_NAME: String = "Thessaly"


const OWN_ID: String = "019f35b5-0000-7000-8000-000000000001"
const OWN_NAME: String = "Wren"


const WORLD: int = 2
const _o2f485b14: int = 1727308800


const GUILD_NAME: String = "Ashen Vow"
const GUILD_SEAT: String = "Vanguard"


const EARNED_AT: int = 1727308800000


const PRIMARY: int = -9868951
const ACCENT: int = -13421773


const PACKED_PRIMARY: int = PRIMARY & 4294967295
const PACKED_ACCENT: int = ACCENT & 4294967295


const _ob2405bde: Array[int] = [
	Enums.ProfileBlock.TotalLevel, 
	Enums.ProfileBlock.Quests, 
	Enums.ProfileBlock.Guild, 
	Enums.ProfileBlock.PvpRecord
]


const TOTAL_LEVEL: int = 1234
const QUESTS: int = 42
const MEMBER_SINCE: int = 1700000000
const _o37843bd2: int = 5
const _o869078de: int = 3


const APPEARANCE: Array[int] = [1, 2, 3, 4, 0, 1, 2, 3, 1]


const NIGHTCAP: String = "nightcap_frog"


const TOTAL_EXPERIENCE: int = 5000000000
const COMBAT_LEVEL: int = 61


const HOOK_CHARGES: int = 12
const _oc5bad662: float = 0.6


const FISH_CAUGHT: int = 12


const MAX_NAME_ICONS: int = 3
const MAX_FEATURED: int = 3
const MAX_BOARD: int = 6


const _oada82e78: float = 0.45


const _o18388fbe: float = 3.0


const _od6d77f2a: float = ProfileState._o4a6a4b0e / 1000.0 + 0.6



const FAMILIES: Dictionary = {
	"test_ladder": {
		"name": "Test Angler", "description": "Lands fish for the test.", "category": "fishing", 
		"source": "stat", "slot": "chosen", 
		"tiers": [
			{"icon": "interface/badges/wild_fishing_quantity/quantity_1", "milestone": {"stat": "wild_fish_caught", "minimum": 1}}, 
			{"icon": "interface/badges/wild_fishing_quantity/quantity_2", "milestone": {"stat": "wild_fish_caught", "minimum": 10}}, 
			{"icon": "interface/badges/wild_fishing_quantity/quantity_3", "milestone": {"stat": "wild_fish_caught", "minimum": 25}}
		]
	}, 
	"test_account": {
		"name": "Test Account", "description": "Plays a test mode.", "category": "identity", 
		"source": "account_type", "slot": "account", 
		"tiers": [
			{"icon": "sprites/crowns/ironman", "name": "Test Ironman", "value": ["IRONMAN"]}, 
			{"icon": "sprites/crowns/hardcore_ironman", "name": "Test Hardcore", "value": ["HARDCORE_IRONMAN"]}
		]
	}, 
	"test_member": {
		"name": "Test Supporter", "description": "Supports the test.", "category": "community", 
		"source": "rank", "slot": "chosen", 
		"tiers": [{"icon": "sprites/crowns/tier1", "name": "Test Tier One", "value": ["TIER_ONE"]}]
	}
}


const _o84d5016a: Dictionary = {
	"frames": {"test_gilded": {"name": "Test Gilded"}}, 
	"banners": {"test_dawn": {"name": "Test Dawn"}}
}


const _ob76c7597: Dictionary = {
	"name": "Test Reloaded", "description": "Arrived with a reload.", "category": "events", "source": "grant", 
	"slot": "chosen", "tiers": [{"icon": "sprites/crowns/artist"}]
}


const _o378d1167: String = "Test Reloaded Angler"
const _o23dcab04: String = "Test Reloaded Frame"








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration



func _o7594f807() -> void :
	saved_definitions = Utils.profile_definitions.duplicate(true)
	saved_packer = Network.packer
	saved_device = InputDeviceManager.device
	_o9fad003a = Modules.USERNAME
	_od6ab1592 = Modules.DISPLAY_NAME

	Utils.profile_definitions["badges"] = FAMILIES.duplicate(true)

	for kind in _o84d5016a:
		var definitions: Dictionary = Utils.profile_definitions.get(kind, {}).duplicate(true)

		definitions.merge(_o84d5016a[kind])
		Utils.profile_definitions[kind] = definitions

	Utils._o778be3cb += 1

	Network.packer = IdentityPacker.new()
	InputDeviceManager.device = InputDeviceManager.Device.KEYBOARD_MOUSE
	Modules.USERNAME = OWN_ID
	Modules.DISPLAY_NAME = OWN_NAME

	StateHub.profile.clear()
	StateHub.viewed_profile = {}

	gui = (load(_od6e6caca) as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	Network.send_queue.clear()


func _o8d502f94() -> void :
	UIManager.end_focus_session()

	StateHub.profile.clear()
	StateHub.viewed_profile = {}

	Network.send_queue.clear()
	Network.packer = saved_packer
	InputDeviceManager.device = saved_device
	Modules.USERNAME = _o9fad003a
	Modules.DISPLAY_NAME = _od6ab1592

	Utils.profile_definitions.clear()
	Utils.profile_definitions.merge(saved_definitions)

	Utils._o778be3cb += 1



	await wait_process_frames(4)







func write_text(outgoing: OutgoingPacket, value: String) -> void :

	if value.is_empty():
		outgoing.write_short(-1)

		return

	outgoing.write_string(value)





func write_texts(outgoing: OutgoingPacket, values: Array) -> void :

	if values.is_empty():
		outgoing.write_short(-1)

		return

	outgoing.write_short(values.size())

	for value in values:
		write_text(outgoing, str(value))






func _o48074776(guild_name: String, own: bool = false) -> OutgoingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Profile, Opcodes.Profile.View)

	outgoing.write_byte(Enums.ProfileRefusal.None)
	outgoing.write_boolean(own)
	outgoing.write_boolean(true)
	outgoing.write_short(WORLD)

	_o1ecb40b0(outgoing, guild_name)

	return outgoing




func _o11cee4b5(reason: int) -> OutgoingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Profile, Opcodes.Profile.View)

	outgoing.write_byte(reason)

	return outgoing







func _o1ecb40b0(outgoing: OutgoingPacket, guild_name: String) -> void :
	write_text(outgoing, PARTNER_ID)
	write_text(outgoing, PARTNER_NAME)
	outgoing.write_long(_o2f485b14)
	outgoing.write_byte(Enums.AccountType.HardcoreIronman)
	outgoing.write_byte(Modules.Ranks.TierTwo)
	write_text(outgoing, guild_name)


	if not guild_name.is_empty():
		outgoing.write_byte(Enums.GuildRank.Elite)
		write_text(outgoing, GUILD_SEAT)

	outgoing.write_unsigned_byte(2)
	write_text(outgoing, "test_account")
	outgoing.write_byte(1)
	write_text(outgoing, "test_ladder")
	outgoing.write_byte(2)

	write_texts(outgoing, ["test_ladder"])

	outgoing.write_short(2)
	write_text(outgoing, "test_account")
	outgoing.write_byte(1)
	outgoing.write_long(0)
	write_text(outgoing, "test_ladder")
	outgoing.write_byte(2)
	outgoing.write_long(EARNED_AT)

	write_text(outgoing, "default")
	write_text(outgoing, "default")
	outgoing.write_int(PRIMARY)
	outgoing.write_int(ACCENT)

	outgoing.write_unsigned_byte(_ob2405bde.size())

	for block in _ob2405bde:
		outgoing.write_byte(block)

	outgoing.write_unsigned_byte(5)
	write_value(outgoing, Enums.ProfileBlock.TotalLevel, [TOTAL_LEVEL])
	write_value(outgoing, Enums.ProfileBlock.CombatLevel, [])
	write_value(outgoing, Enums.ProfileBlock.Quests, [QUESTS])
	write_value(outgoing, Enums.ProfileBlock.MemberSince, [MEMBER_SINCE])
	write_value(outgoing, Enums.ProfileBlock.PvpRecord, [_o37843bd2, _o869078de])

	outgoing.write_byte(Enums.ProfilePrivacy.Friends)

	for value in APPEARANCE:
		outgoing.write_byte(value)

	outgoing.write_string(NIGHTCAP)

	outgoing.write_byte(3)
	_o72eacfde(outgoing, Enums.Equipment.Weapon, "scimitar", 100, {2: 3}, 0)
	outgoing.write_byte(Enums.AttackStyle.Slash)
	_o72eacfde(outgoing, Enums.Equipment.Shield, "hook_large_mana", 0, {}, HOOK_CHARGES)
	_o72eacfde(outgoing, Enums.Equipment.Mount, "broom", 0, {}, 0)
	outgoing.write_boolean(true)

	outgoing.write_long(TOTAL_EXPERIENCE)
	outgoing.write_short(COMBAT_LEVEL)
	outgoing.write_short(TOTAL_LEVEL)
	outgoing.write_byte(2)
	_o14322d6b(outgoing, Enums.Skills.Accuracy, 50, 101333, 111945, 0.25)
	_o14322d6b(outgoing, Enums.Skills.Fishing, 12, 1500, 1800, 0.5)






func write_value(outgoing: OutgoingPacket, block: int, numbers: Array) -> void :
	outgoing.write_byte(block)
	outgoing.write_unsigned_byte(numbers.size())

	for number in numbers:
		outgoing.write_long(number)









func _o72eacfde(outgoing: OutgoingPacket, type: int, key: String, durability: int, enchantments: Dictionary, charges: int) -> void :
	outgoing.write_byte(type)
	write_text(outgoing, key)
	outgoing.write_int(1)
	outgoing.write_byte(durability)
	outgoing.write_byte(enchantments.size())

	for enchantment in enchantments:
		outgoing.write_byte(enchantment)
		outgoing.write_byte(enchantments[enchantment])

	outgoing.write_short(charges)









func _o14322d6b(outgoing: OutgoingPacket, type: int, level: int, experience: int, next_experience: int, percentage: float) -> void :
	outgoing.write_byte(type)
	outgoing.write_short(level)
	outgoing.write_int(experience)
	outgoing.write_int(next_experience)
	outgoing.write_double(percentage)









func _of7d909a4(tier: int, icons: Array = [], asked_icons: bool = false, badges: Array = [], changes: Dictionary = {}) -> OutgoingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Profile, Opcodes.Profile.State)

	outgoing.write_short(badges.size())

	for badge in badges:
		write_text(outgoing, badge[0])
		outgoing.write_byte(badge[1])
		outgoing.write_long(EARNED_AT)

	outgoing.write_int(1)
	write_text(outgoing, "wild_fish_caught")
	outgoing.write_long(FISH_CAUGHT)

	write_texts(outgoing, ["default", "test_gilded"])
	write_texts(outgoing, ["default"])
	_o01a4bec6(outgoing, _o4255c01f(icons, asked_icons).merged(changes, true))

	outgoing.write_byte(tier)
	outgoing.write_byte(tier)
	outgoing.write_byte(MAX_NAME_ICONS)
	outgoing.write_byte(MAX_FEATURED)
	outgoing.write_byte(MAX_BOARD)

	return outgoing





func _o01a4bec6(outgoing: OutgoingPacket, loadout: Dictionary) -> void :
	write_texts(outgoing, loadout.icons)
	outgoing.write_boolean(loadout.accountIcon)
	write_texts(outgoing, loadout.featured)
	write_text(outgoing, loadout.frame)
	write_text(outgoing, loadout.banner)
	outgoing.write_int(loadout.primary)
	outgoing.write_int(loadout.accent)
	outgoing.write_unsigned_byte(loadout.board.size())

	for block in loadout.board:
		outgoing.write_byte(block)

	outgoing.write_byte(loadout.privacy)
	outgoing.write_boolean(loadout.askedIcons)
	outgoing.write_byte(loadout.page)






func _ofed53a5b(kind: int, key: String, tier: int) -> OutgoingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Profile, Opcodes.Profile.Unlock)

	outgoing.write_byte(kind)
	write_text(outgoing, key)
	outgoing.write_byte(tier)

	return outgoing




func _oa62a8507(definitions: Dictionary) -> OutgoingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Profile, Opcodes.Profile.Definitions)
	var bytes: PackedByteArray = JSON.stringify(definitions, "", false).to_utf8_buffer()

	outgoing.write_int(bytes.size())
	outgoing.buffer.append_array(bytes)

	return outgoing



func _oc1761610() -> Dictionary:
	var badges: Dictionary = FAMILIES.duplicate(true)
	var frame: Dictionary = ProfileLook._oa2d2261a("frames", ProfileLook._o616c4e37).duplicate(true)
	var banner: Dictionary = ProfileLook._oa2d2261a("banners", ProfileLook._o616c4e37).duplicate(true)

	badges.erase("test_member")
	badges.test_ladder.name = _o378d1167
	badges["test_reloaded"] = _ob76c7597.duplicate(true)
	frame["name"] = _o23dcab04

	return {
		"badges": badges, 
		"frames": {ProfileLook._o616c4e37: frame}, 
		"banners": {ProfileLook._o616c4e37: banner}
	}





func _o4255c01f(icons: Array, asked_icons: bool) -> Dictionary:
	return {
		"icons": icons, 
		"accountIcon": false, 
		"featured": ["test_ladder"], 
		"frame": "default", 
		"banner": "default", 
		"primary": PACKED_PRIMARY, 
		"accent": PACKED_ACCENT, 
		"board": [0, 2, 4, 5], 
		"privacy": Enums.ProfilePrivacy.Everyone, 
		"askedIcons": asked_icons, 
		"page": Enums.ProfilePage.Equipment
	}






func held(family: String, tier: int, completed: int) -> Dictionary:
	return {"family": family, "tier": tier, "completed": completed}




func _o0fc53e17(outgoing: OutgoingPacket) -> IncomingPacket:
	return IncomingPacket.new(outgoing.buffer)




func decode(outgoing: OutgoingPacket) -> Dictionary:
	return ProfileHandler.read(_o0fc53e17(outgoing))




func _oe9103dbd(payload: Dictionary) -> Dictionary:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Profile, Opcodes.Profile.Loadout)

	outgoing.write_data(payload)

	var packet: IncomingPacket = _o0fc53e17(outgoing)

	packet.read_byte()

	return ProfileHandler._o52ee9ac5(packet)


func _o9b81f42f() -> Array[Dictionary]:
	var loadouts: Array[Dictionary] = []

	for sealed in Network.send_queue:
		var packet: IncomingPacket = IncomingPacket.new(sealed)


		if packet.id != Packets.Profile or packet.read_byte() != Opcodes.Profile.Loadout:
			continue

		loadouts.append(ProfileHandler._o52ee9ac5(packet))

	return loadouts





func _o1b8cd11d(card: Profile, index: int) -> String:
	return (card.overview_page.board.get_child(index).get_node("Content/Lines/Value") as Label).text





func _o54f60750(card: Profile, key: String) -> BadgeSlotElement:
	for section in card.badges_page.get_sections():

		if section.family == key and not section.get_slots().is_empty():
			return section.get_slots()[0]

	return null








func receive_state(tier: int, icons: Array = [], asked_icons: bool = false, badges: Array = [], changes: Dictionary = {}) -> void :
	StateHub._ofb8fc0fe(decode(_of7d909a4(tier, icons, asked_icons, badges, changes)))






func receive_unlock(kind: int, key: String, tier: int) -> void :
	var info: Dictionary = decode(_ofed53a5b(kind, key, tier))

	StateHub.profile.apply(info)

	gui._od532e393(info)





func _o9383ca5a(definitions: Dictionary) -> void :
	StateHub._o6f38244b(decode(_oa62a8507(definitions)))

	gui.profile._o57a69efe()




func _o0242f085(row: NameIconRow) -> Array[Texture2D]:
	var shown: Array[Texture2D] = []

	for place in row.get_children():

		if (place as TextureRect).visible:
			shown.append((place as TextureRect).texture)

	return shown


func _ocda9fff7() -> Array[String]:
	var families: Array[String] = []

	for slot in gui.profile.badge_picker.grid.get_children():
		families.append((slot as BadgeSlotElement).family)

	return families




func _o7a95d020() -> void :
	assert_eq(Packets.Profile, 80, "the profile packet")
	assert_eq(Opcodes.Profile.View, 0, "a card")
	assert_eq(Opcodes.Profile.Request, 1, "asking for one")
	assert_eq(Opcodes.Profile.Loadout, 2, "your loadout")
	assert_eq(Opcodes.Profile.State, 3, "your state")
	assert_eq(Opcodes.Profile.Unlock, 4, "an unlock")
	assert_eq(Opcodes.Profile.Definitions, 5, "the reloaded definitions")


func _o7f1d4d8e() -> void :
	var packet: IncomingPacket = _o0fc53e17(_o48074776(GUILD_NAME))
	var info: Dictionary = ProfileHandler.read(packet)

	assert_eq(packet.remaining(), 0, "every byte is read")
	assert_eq(info.opcode, Opcodes.Profile.View, "a view")
	assert_eq(info.reason, Enums.ProfileRefusal.None, "carrying its card")
	assert_false(info.own, "not the viewer, someone else")
	assert_true(info.online, "online")
	assert_eq(info.world, WORLD, "on its world")
	assert_eq(info.character_id, PARTNER_ID, "the id")
	assert_eq(info.display_name, PARTNER_NAME, "the name")
	assert_eq(info.last_seen, _o2f485b14, "last seen")
	assert_eq(info.account_type, Enums.AccountType.HardcoreIronman, "the account type")
	assert_eq(info.rank, Modules.Ranks.TierTwo, "the rank")
	assert_eq_deep(info.guild, {"name": GUILD_NAME, "rank": Enums.GuildRank.Elite, "rank_name": GUILD_SEAT})
	assert_eq_deep(info.icons, [{"family": "test_account", "tier": 1}, {"family": "test_ladder", "tier": 2}])
	assert_eq_deep(info.featured, ["test_ladder"])
	assert_eq_deep(info.badges, [held("test_account", 1, 0), held("test_ladder", 2, EARNED_AT)])
	assert_eq(info.frame, "default", "the frame")
	assert_eq(info.banner, "default", "the banner")
	assert_eq(info.primary, PRIMARY, "the primary colour, signed as stored")
	assert_eq(info.accent, ACCENT, "the accent colour")
	assert_eq_deep(info.board, _ob2405bde)
	assert_eq(info.privacy, Enums.ProfilePrivacy.Friends, "the privacy setting")
	assert_eq_deep(info.appearance, {
		"skin_type": 1, "skin_colour": 2, "hair_type": 3, "hair_colour": 4, "eyes_type": 0, "eyes_colour": 1, 
		"chest_type": 2, "chest_colour": 3, "legs_type": 1, "nightcap": NIGHTCAP
	})


func _o2062a5c2() -> void :
	var info: Dictionary = decode(_o48074776(GUILD_NAME))

	assert_eq_deep(info.values, {
		Enums.ProfileBlock.TotalLevel: TOTAL_LEVEL, 
		Enums.ProfileBlock.Quests: QUESTS, 
		Enums.ProfileBlock.MemberSince: MEMBER_SINCE, 
		Enums.ProfileBlock.PvpRecord: [_o37843bd2, _o869078de]
	})



func _oe39bd33f() -> void :
	var info: Dictionary = decode(_o48074776(GUILD_NAME))

	assert_eq_deep(info.equipment, [
		{
			"type": Enums.Equipment.Weapon, "key": "scimitar", "count": 1, "durability": 100, 
			"enchantments": {2: {"level": 3}}, "charges": 0, "attack_style": Enums.AttackStyle.Slash
		}, 
		{
			"type": Enums.Equipment.Shield, "key": "hook_large_mana", "count": 1, "durability": 0, 
			"enchantments": {}, "charges": HOOK_CHARGES
		}, 
		{
			"type": Enums.Equipment.Mount, "key": "broom", "count": 1, "durability": 0, "enchantments": {}, 
			"charges": 0, "mounted": true
		}
	])

	assert_eq_deep(info.skills, {
		"total_experience": TOTAL_EXPERIENCE, 
		"combat_level": COMBAT_LEVEL, 
		"total_level": TOTAL_LEVEL, 
		"skills": [
			{"type": Enums.Skills.Accuracy, "level": 50, "experience": 101333, "next_experience": 111945, "percentage": 0.25}, 
			{"type": Enums.Skills.Fishing, "level": 12, "experience": 1500, "next_experience": 1800, "percentage": 0.5}
		]
	})


func _ob572319a() -> void :
	var packet: IncomingPacket = _o0fc53e17(_o48074776(""))
	var info: Dictionary = ProfileHandler.read(packet)

	assert_eq(packet.remaining(), 0, "every byte is read")
	assert_true(info.guild.is_empty(), "no guild, no line")
	assert_eq(info.icons.size(), 2, "the icons after it read as written")
	assert_eq(info.skills.combat_level, COMBAT_LEVEL, "and so does the last block")


func _o042a5579() -> void :
	for reason in [Enums.ProfileRefusal.NotFound, Enums.ProfileRefusal.Private, Enums.ProfileRefusal.Blocked]:
		var packet: IncomingPacket = _o0fc53e17(_o11cee4b5(reason))
		var info: Dictionary = ProfileHandler.read(packet)

		assert_eq(packet.remaining(), 0, "every byte is read for reason %d" % reason)
		assert_eq_deep(info, {"opcode": Opcodes.Profile.View, "reason": reason})


func _o296c7191() -> void :
	var packet: IncomingPacket = _o0fc53e17(_of7d909a4(Enums.SubscriptionTier.TierTwo, ["test_ladder"], true, 
		[["test_ladder", 1], ["test_account", 0]]))
	var info: Dictionary = ProfileHandler.read(packet)

	assert_eq(packet.remaining(), 0, "every byte is read")
	assert_eq(info.opcode, Opcodes.Profile.State, "your state")
	assert_eq_deep(info.badges, [held("test_ladder", 1, EARNED_AT), held("test_account", 0, EARNED_AT)])
	assert_eq_deep(info.progress, {"wild_fish_caught": FISH_CAUGHT})
	assert_eq_deep(info.frames, ["default", "test_gilded"])
	assert_eq_deep(info.banners, ["default"])
	assert_eq_deep(info.loadout, _o4255c01f(["test_ladder"], true))
	assert_eq(info.tier, Enums.SubscriptionTier.TierTwo, "the tier")
	assert_eq_deep(info.caps, {"icons": 2, "storedIcons": MAX_NAME_ICONS, "featured": MAX_FEATURED, "board": MAX_BOARD})


func _o1a087d11() -> void :
	var packet: IncomingPacket = _o0fc53e17(_ofed53a5b(Enums.UnlockKind.Badge, "test_ladder", 2))
	var info: Dictionary = ProfileHandler.read(packet)

	assert_eq(packet.remaining(), 0, "every byte is read")
	assert_eq_deep(info, {"opcode": Opcodes.Profile.Unlock, "kind": Enums.UnlockKind.Badge, "key": "test_ladder", "tier": 2})


func _o6ef304ba() -> void :
	var reload: Dictionary = _oc1761610()
	var packet: IncomingPacket = _o0fc53e17(_oa62a8507(reload))
	var info: Dictionary = ProfileHandler.read(packet)

	assert_eq(packet.remaining(), 0, "every byte is read")
	assert_eq(info.opcode, Opcodes.Profile.Definitions, "the definitions")
	assert_eq_deep(info.definitions, JSON.parse_string(JSON.stringify(reload, "", false)))
	assert_eq_deep(info.definitions.badges.keys(), ["test_ladder", "test_account", "test_reloaded"])


func _o4cb08a1f() -> void :
	var registry: PacketRegistry = PacketRegistry.new()

	registry._o49b9d163()

	watch_signals(NetEvents)

	assert_true(registry._o4a24df70(_o0fc53e17(_o48074776(GUILD_NAME))), "the registry owns the packet")
	assert_signal_emit_count(NetEvents, "profile_view_received", 1, "a card on the view signal")
	assert_eq(str(StateHub.viewed_profile.get("display_name", "")), PARTNER_NAME, "kept as the last card viewed")

	registry._o4a24df70(_o0fc53e17(_of7d909a4(Enums.SubscriptionTier.TierOne)))

	assert_signal_emit_count(NetEvents, "profile_state_received", 1, "your state on its own signal")
	assert_true(StateHub.profile._o83a3a79c(), "folded into your profile state")

	registry._o4a24df70(_o0fc53e17(_ofed53a5b(Enums.UnlockKind.Banner, "test_dawn", 0)))

	assert_signal_emit_count(NetEvents, "profile_unlocked", 1, "an unlock on its own signal")
	assert_has(StateHub.profile.banners, "test_dawn", "owned from then on")

	registry._o4a24df70(_o0fc53e17(_oa62a8507(_oc1761610())))

	assert_signal_emit_count(NetEvents, "profile_definitions_received", 1, "the definitions on their own signal")
	assert_true(Utils.profile_definitions.badges.has("test_reloaded"), "put in place of the ones held")
	assert_signal_emit_count(NetEvents, "profile_view_received", 1, "and nothing crossed onto another signal")





func _o55475db1() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Profile, Opcodes.Profile.Loadout)

	outgoing.write_data(ProfileState._of326c764({
		"icons": [], "accountIcon": true, "featured": ["ab"], "frame": "f", "banner": "b", "primary": -1, 
		"accent": 16909060, "board": [0, 5], "privacy": Enums.ProfilePrivacy.OnlyMe, "askedIcons": true, 
		"page": Enums.ProfilePage.Badges
	}))

	assert_eq(outgoing.buffer, PackedByteArray([
		Packets.Profile, Opcodes.Profile.Loadout, 
		255, 255, 
		1, 
		0, 1, 0, 2, 97, 98, 
		0, 1, 102, 
		0, 1, 98, 
		255, 255, 255, 255, 
		1, 2, 3, 4, 
		2, 0, 5, 
		2, 
		1, 
		1
	]), "byte for byte")


func _o247e02be() -> void :
	var loadout: Dictionary = _o4255c01f(["test_ladder", "test_member"], true)

	loadout["accountIcon"] = true
	loadout["privacy"] = Enums.ProfilePrivacy.Friends

	assert_eq_deep(_oe9103dbd(ProfileState._of326c764(loadout)), loadout)




func _odd4f9105() -> void :
	var state: ProfileState = ProfileState.new()
	var revision: int = state._o2119fd5e

	watch_signals(state)

	state.apply(decode(_of7d909a4(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 1]])))

	assert_true(state._o83a3a79c(), "it has arrived")
	assert_eq_deep(state.badges, [held("test_ladder", 1, EARNED_AT)])
	assert_eq_deep(state.progress, {"wild_fish_caught": FISH_CAUGHT})
	assert_eq_deep(state.frames, ["default", "test_gilded"])
	assert_eq_deep(state.banners, ["default"])
	assert_eq(state.tier, Enums.SubscriptionTier.TierOne, "the tier")
	assert_eq(int(state.caps.icons), 1, "the caps")
	assert_eq(state._o2119fd5e, revision + 1, "the loadout was replaced")
	assert_signal_emit_count(state, "changed", 1, "one change for the binders")



func _o5143bc68() -> void :
	var state: ProfileState = ProfileState.new()

	state.apply(decode(_of7d909a4(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 0]])))

	var revision: int = state._o2119fd5e

	state.apply(decode(_ofed53a5b(Enums.UnlockKind.Frame, "test_gilded", 0)))
	state.apply(decode(_ofed53a5b(Enums.UnlockKind.Banner, "test_dawn", 0)))

	assert_eq(state.frames.count("test_gilded"), 1, "a frame owned already is owned once")
	assert_has(state.banners, "test_dawn", "a banner joins the ones owned")
	assert_false(state._od1cac6e7, "looks are not news for the badge case")

	state.apply(decode(_ofed53a5b(Enums.UnlockKind.Badge, "test_ladder", 2)))
	state.apply(decode(_ofed53a5b(Enums.UnlockKind.Badge, "test_member", 0)))

	assert_eq(BadgeText._o3968c4c1(state.badges, "test_ladder").tier, 2, "a held family climbs")
	assert_eq(BadgeText._o3968c4c1(state.badges, "test_member").tier, 0, "a new family joins")
	assert_gt(int(BadgeText._o3968c4c1(state.badges, "test_member").completed), 0, "dated now until the state dates it")
	assert_true(state._od1cac6e7, "a badge is news for the case")

	state._oaaf424f2()

	assert_false(state._od1cac6e7, "until the case is opened")
	assert_eq(state._o2119fd5e, revision, "no unlock, nor the case seen, replaces the loadout")


func _o5f1c6378() -> void :
	var state: ProfileState = ProfileState.new()

	state.apply(decode(_o48074776(GUILD_NAME)))

	assert_false(state._o83a3a79c(), "nothing of it lands")


func _o70400e3b() -> void :
	var state: ProfileState = ProfileState.new()
	var badges: Array[Dictionary] = state.badges
	var loadout: Dictionary = state.loadout

	state.apply(decode(_of7d909a4(Enums.SubscriptionTier.TierThree, [], false, [["test_ladder", 1]])))
	state.apply(decode(_ofed53a5b(Enums.UnlockKind.Badge, "test_member", 0)))

	var revision: int = state._o2119fd5e

	watch_signals(state)

	state.clear()

	assert_same(state.badges, badges, "the same list")
	assert_same(state.loadout, loadout, "the same loadout")
	assert_true(state.badges.is_empty(), "emptied")
	assert_true(state.progress.is_empty(), "no progress")
	assert_true(state.frames.is_empty() and state.banners.is_empty(), "no looks")
	assert_false(state._o83a3a79c(), "waiting for the next state")
	assert_eq(state.tier, Enums.SubscriptionTier.None, "no tier")
	assert_true(state.caps.is_empty(), "no caps")
	assert_false(state._od1cac6e7, "no dot")
	assert_eq(state._o2119fd5e, revision + 1, "the loadout was replaced, emptied")
	assert_signal_emit_count(state, "changed", 1, "one change for the binders")


func _o4daab16a() -> void :
	var state: RecordingState = RecordingState.new()

	state._o33dd510f(_o4255c01f(["test_ladder"], false))
	state._o33dd510f(_o4255c01f(["test_member"], false))
	state._o33dd510f(_o4255c01f([], true))

	assert_eq(state.sent.size(), 1, "the first goes at once")


	await wait_until( func() -> bool: return state.sent.size() == 2, _o18388fbe, "the paced loadout goes out")

	assert_eq(state.sent.size(), 2, "one more once the server would take it")
	assert_eq_deep(_oe9103dbd(state.sent[1]), _o4255c01f([], true))


func _oec57c95e() -> void :
	var state: RecordingState = RecordingState.new()

	state._o33dd510f(_o4255c01f(["test_ladder"], false))
	state._o33dd510f(_o4255c01f(["test_member"], false))
	state.clear()

	await wait_seconds(_oada82e78)

	assert_eq(state.sent.size(), 1, "the waiting one never goes out")



func _obd4bd19f() -> void :
	var state: RecordingState = RecordingState.new()

	state._o33dd510f(_o4255c01f([], true))

	assert_eq(state.sent.size(), 1, "it goes out")

	await wait_until( func() -> bool: return state.sent.size() == 2, _od6d77f2a, "unanswered, it goes again")

	assert_eq_deep(_oe9103dbd(state.sent[1]), _o4255c01f([], true))

	await wait_seconds(_od6d77f2a)

	assert_eq(state.sent.size(), 2, "and only once")


func _o4b9701dc() -> void :
	var state: RecordingState = RecordingState.new()

	state._o33dd510f(_o4255c01f([], true))
	state.apply(decode(_of7d909a4(Enums.SubscriptionTier.TierOne, [], true)))

	assert_true(state.sent_loadout.is_empty(), "the state settles it")

	await wait_seconds(_od6d77f2a)

	assert_eq(state.sent.size(), 1, "nothing goes again")


func _oee870f5c() -> void :
	var state: ProfileState = StateHub.profile


	gui.free()

	StateHub._ofb8fc0fe(decode(_of7d909a4(Enums.SubscriptionTier.TierOne)))
	StateHub._o59491a6c(decode(_o48074776(GUILD_NAME)))
	StateHub._o59491a6c(decode(_o11cee4b5(Enums.ProfileRefusal.Private)))

	assert_true(StateHub.profile._o83a3a79c(), "your state is kept")
	assert_eq(str(StateHub.viewed_profile.get("display_name", "")), PARTNER_NAME, "a refusal leaves the last card")

	StateHub.reset()

	assert_same(StateHub.profile, state, "cleared in place, so bindings survive a relog")
	assert_false(StateHub.profile._o83a3a79c(), "your state is gone")
	assert_true(StateHub.viewed_profile.is_empty(), "and so is the last card")





func _o32896944() -> void :
	gui.guilds.open()
	gui.view_profile(PARTNER_ID, "guilds")
	gui._o24b6273e(decode(_o48074776(GUILD_NAME)))

	var card: Profile = gui.profile

	assert_true(card.visible, "the card opens")
	assert_true(card.displaying_others, "as the card of someone else")
	assert_true(gui.guilds.visible, "over the guild panel, which stays")
	assert_eq(str(gui.open_over_panels.get("profile", {}).get("summoner", "")), "guilds", "recorded as covering it")
	assert_eq(card.overview_page.name_label.text, PARTNER_NAME, "named")
	assert_true(card.overview_page.name_icons.visible, "with the icons before the name")
	assert_eq(card.overview_page.guild_label.text, tr("PROFILE_GUILD_LINE") % [GUILD_NAME, GUILD_SEAT], "the guild and its own name for the seat")
	assert_eq(card.overview_page.status_label.text, tr("PROFILE_ONLINE") % WORLD, "the world they are on")
	assert_eq(_o1b8cd11d(card, 1), Utils._obad342f3(QUESTS), "the board reads the numbers the server sent")
	assert_eq(_o1b8cd11d(card, 2), GUILD_NAME, "the guild block reads the guild line")
	assert_eq(_o1b8cd11d(card, 3), tr("PROFILE_PVP_VALUE") % [str(_o37843bd2), str(_o869078de)], "kills over deaths")
	assert_eq(card.equipment_page.username_label.text, PARTNER_NAME, "the Equipment page names them")
	assert_eq(card.equipment_page._ob3df2878.text, tr("TOTAL_WEIGHT") + ": " + str(_oc5bad662) + " kg", "and weighs their gear")
	assert_true(card.equipment_page.skills.visible and not card.equipment_page.stats.visible, "their skills stand in for the stats")


func _odafbe226() -> void :
	var drawn: Array[String] = []

	watch_signals(AudioController)

	gui.profile.other_card_shown.connect( func() -> void : drawn.append(gui.profile.overview_page.name_label.text))
	gui._o24b6273e(decode(_o48074776(GUILD_NAME)))

	assert_true(gui.profile.visible, "the card opens")
	assert_signal_emitted_with_parameters(AudioController, "play_sfx_requested", 
		[GUI._ob62fbd22["profile"] + "_open", Vector2.ZERO])
	assert_eq(drawn, [PARTNER_NAME] as Array[String], "drawn before it says it is up")


func _o13298208() -> void :
	var helmet: TextureRect = gui.profile.equipment_page.equipments.get_node("Helmet/Icon") as TextureRect

	gui.profile.equipment_page.update(gui.profile.equipment_page._o8f7d8430([{
		"type": Enums.Equipment.Helmet, "key": "wolfhelmet", "count": 1, "durability": 90, "enchantments": {}, "charges": 0
	}]), {})

	assert_eq(helmet.texture, Resources.get_item_icon("wolfhelmet", 1), "your helmet on your sheet")

	gui._o24b6273e(decode(_o48074776(GUILD_NAME)))

	assert_eq(helmet.texture, Resources._o8eeb8d0b[Enums.Equipment.Helmet], "their sheet, with no helmet, shows none")


func _o980e8fa5() -> void :
	var info: Dictionary = decode(_o48074776(GUILD_NAME))

	info.guild.rank_name = ""

	gui._o24b6273e(info)

	assert_eq(gui.profile.overview_page.guild_label.text, tr("PROFILE_GUILD_LINE") % [GUILD_NAME, tr("GUILD_RANK_ELITE")])



func _o7dd8ac7e() -> void :
	gui.toggle("profile")
	gui._o24b6273e(decode(_o48074776(GUILD_NAME, true)))

	assert_true(gui.profile.visible, "your card stays open")
	assert_false(gui.profile.displaying_others, "as your own")
	assert_eq(gui.profile.overview_page.name_label.text, OWN_NAME, "named as you")
	assert_eq(_o1b8cd11d(gui.profile, ProfileOverview._oe49dc0c4.find(Enums.ProfileBlock.Quests)), 
		Utils._obad342f3(QUESTS), "quests read the number the server sent")


func _od6c7c449() -> void :
	gui.profile_request = {"summoner": ""}
	gui._o24b6273e(decode(_o48074776(GUILD_NAME, true)))

	assert_true(gui.profile.visible, "your card opens")
	assert_false(gui.profile.displaying_others, "as your own")
	assert_eq(_o1b8cd11d(gui.profile, ProfileOverview._oe49dc0c4.find(Enums.ProfileBlock.Quests)), 
		Utils._obad342f3(QUESTS), "with the number the server sent")


func _o2100a656() -> void :
	gui.guilds.open()
	gui.view_profile(PARTNER_ID, "guilds")
	gui._o24b6273e(decode(_o11cee4b5(Enums.ProfileRefusal.Private)))

	assert_false(gui.profile.visible, "no card")
	assert_true(gui.guilds.notification_popup.visible, "the guild panel says why")
	assert_string_contains(gui.guilds.notification_popup.message_label.text, tr("PROFILE_REFUSED_PRIVATE"))
	assert_true(gui.profile_request.is_empty(), "nothing is left waiting")


func _ofb8deb57() -> void :
	gui._o24b6273e(decode(_o11cee4b5(Enums.ProfileRefusal.NotFound)))

	await wait_process_frames(4)

	var line: ChatElement = gui.chatbox.chat_log.get_child(gui.chatbox.chat_log.get_child_count() - 1) as ChatElement

	assert_false(gui.profile.visible, "no card")
	assert_eq(line.base_message, tr("PROFILE_REFUSED_NOT_FOUND"), "the chat says why")

	gui.collection_log.open()
	gui.profile_request = {"summoner": "collection_log", "return_focus": null}
	gui._o24b6273e(decode(_o11cee4b5(Enums.ProfileRefusal.Blocked)))

	await wait_process_frames(4)

	line = gui.chatbox.chat_log.get_child(gui.chatbox.chat_log.get_child_count() - 1) as ChatElement

	assert_eq(line.base_message, tr("PROFILE_REFUSED_BLOCKED"), "a panel with no notice of its own leaves it to the chat")


func _oad39ce6b() -> void :
	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 0]])

	var own: Dictionary = gui.profile._o256e267f()

	assert_eq_deep(own.badges, [held("test_ladder", 0, EARNED_AT)])
	assert_eq_deep(own.progress, {"wild_fish_caught": FISH_CAUGHT})

	gui.profile.display_view(own)

	assert_string_contains(gui.profile.badges_page._o3790521a("test_ladder", own.badges[0]), 
		tr("PROFILE_TIP_PROGRESS") % Utils._o81c2a15e("wild_fish_caught", FISH_CAUGHT))




func _o3fcbdfaf() -> void :
	var page: ProfileCustomise = gui.profile.customise_page

	receive_state(Enums.SubscriptionTier.TierOne)

	page.commit({"privacy": Enums.ProfilePrivacy.OnlyMe})
	page.commit({"board": [Enums.ProfileBlock.Quests]})

	assert_eq(_o9b81f42f().size(), 1, "the first edit goes out at once, the second waits its turn")

	receive_state(Enums.SubscriptionTier.TierOne)

	assert_eq(int(page._o329bbeee.privacy), Enums.ProfilePrivacy.OnlyMe, "a state from before them keeps the edit gone out")
	assert_eq_deep(page._o329bbeee.board, [Enums.ProfileBlock.Quests])


	await wait_until( func() -> bool: return _o9b81f42f().size() == 2, _o18388fbe, 
		"the second loadout goes out in its turn")

	var sent: Array[Dictionary] = _o9b81f42f()

	assert_eq(sent.size(), 2, "the second goes out in its turn")
	assert_eq(int(sent[1].privacy), Enums.ProfilePrivacy.OnlyMe, "carrying the first")
	assert_eq_deep(sent[1].board, [Enums.ProfileBlock.Quests])

	receive_state(Enums.SubscriptionTier.TierOne)

	assert_eq(int(page._o329bbeee.privacy), Enums.ProfilePrivacy.OnlyMe, "a state just after it may predate the server taking it")

	StateHub.profile._of80ff9fa -= ProfileState._o4a6a4b0e

	receive_state(Enums.SubscriptionTier.TierOne)

	assert_eq(int(page._o329bbeee.privacy), Enums.ProfilePrivacy.Everyone, "one after the answer carries the loadout kept")
	assert_eq_deep(page._o329bbeee.board, _o4255c01f([], false).board)



func _o443ecf37() -> void :
	var page: ProfileCustomise = gui.profile.customise_page

	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 0]])

	page.commit({"privacy": Enums.ProfilePrivacy.OnlyMe})

	assert_true(StateHub.profile._o70ca8ab4(), "the loadout is on its way")

	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 0]], {"privacy": Enums.ProfilePrivacy.OnlyMe})

	assert_false(StateHub.profile._o70ca8ab4(), "the state carrying it answers it")

	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 0]], {"privacy": Enums.ProfilePrivacy.Friends})

	assert_eq(int(page._o329bbeee.privacy), Enums.ProfilePrivacy.Friends, "so the next state moves the page at once")



func _o6cfbbfac() -> void :
	var page: ProfileCustomise = gui.profile.customise_page

	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 0]])

	page.commit({"privacy": Enums.ProfilePrivacy.OnlyMe})

	StateHub._o2fc84c8c({
		"opcode": Opcodes.Notification.Interface, "key": ProfileState._o667acdb6, 
		"message": "misc:PROFILE_BADGE_NOT_NAME_ICON", "colour": "crimson"
	})

	assert_true(StateHub.profile.refused, "the notice on the profile panel is the refusal")

	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 0]])

	assert_eq(int(page._o329bbeee.privacy), Enums.ProfilePrivacy.Everyone, "the state beside it puts the page back")
	assert_false(StateHub.profile.refused, "and answers the refusal")
	assert_false(StateHub.profile._o70ca8ab4(), "leaving nothing on its way")





func _o00e828b1() -> void :
	var card: Profile = gui.profile

	gui.open_profile(Enums.ProfilePage.Badges)
	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 1]])

	assert_eq_deep(card.view.get("badges", []), [held("test_ladder", 1, EARNED_AT)])
	assert_eq(card.overview_page.featured_slots[0].family, "test_ladder", "a state puts your pinned badge on the card")
	assert_true(_o54f60750(card, "test_member").lock_icon.visible, "with a family not started locked in the case")
	assert_false(card.customise_page._oa86bfa5c.visible, "and draws the Customise page")

	StateHub._oe26e8fd2(decode(_ofed53a5b(Enums.UnlockKind.Badge, "test_member", 0)))

	assert_false(BadgeText._o3968c4c1(card.view.get("badges", []), "test_member").is_empty(), 
		"an unlock is on the card at once")
	assert_eq(card.overview_page.featured_slots[1].family, "test_member", "filling the featured row beside the pin")
	assert_false(_o54f60750(card, "test_member").lock_icon.visible, "and unlocked in the case")



func _od865de61() -> void :
	var card: Profile = gui.profile
	var drawn: Dictionary = card.view

	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 0]])
	StateHub._oe26e8fd2(decode(_ofed53a5b(Enums.UnlockKind.Badge, "test_member", 0)))
	receive_state(Enums.SubscriptionTier.TierOne, ["test_ladder"], false, [["test_ladder", 0], ["test_member", 0]])

	assert_false(card.visible, "the card is shut")
	assert_same(card.view, drawn, "and nothing drew it")
	assert_true(card.customise_page._oa86bfa5c.visible, "nor its Customise page")
	assert_true(card.pending_customise_refresh, "which waits for the card to open")
	assert_eq_deep(card.customise_page._o329bbeee, _o4255c01f(["test_ladder"], false))

	gui.open_profile(Enums.ProfilePage.Overview)

	var opened: Dictionary = card.view

	assert_eq(opened.get("badges", []).size(), 2, "opening draws the card from the latest state")
	assert_false(card.customise_page._oa86bfa5c.visible, "and the Customise page with it")
	assert_false(card.pending_customise_refresh, "leaving nothing to wait for")

	await wait_process_frames(1)

	assert_same(card.view, opened, "drawn once, and nothing after")


func _oc6ce6796() -> void :
	var card: Profile = gui.profile

	gui.open_profile(Enums.ProfilePage.Badges)

	assert_not_null(_o54f60750(card, "test_ladder"), "the case is drawn as the card opens on it")

	gui.hide_interface("profile")
	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 1]])
	gui.open_profile(Enums.ProfilePage.Badges)

	assert_false(_o54f60750(card, "test_ladder").lock_icon.visible, "and again with what moved while it was shut")




func _oee17ec39() -> void :
	receive_unlock(Enums.UnlockKind.Badge, "test_ladder", 1)

	var banner: BannerElement = gui.active_banner

	assert_not_null(banner, "a banner goes up")
	assert_string_contains(banner.text, tr("PROFILE_UNLOCKED_BADGE"))
	assert_string_contains(banner.text, "Test Angler II")

	receive_unlock(Enums.UnlockKind.Frame, "test_gilded", 0)

	assert_eq(str(gui.banner_queue[0][0]), tr("PROFILE_UNLOCKED_FRAME") + "\nTest Gilded", "a frame goes by its name")
	assert_eq(gui.profile._occfabd7e({"kind": Enums.UnlockKind.Badge, "key": "nobody_knows", "tier": 0}), 
		tr("PROFILE_UNLOCKED_BADGE"), "an unknown badge says only what kind it is")


func _o18c1a7bc() -> void :
	assert_false(gui.profile_unread.visible, "no dot to begin with")

	StateHub._oe26e8fd2(decode(_ofed53a5b(Enums.UnlockKind.Frame, "test_gilded", 0)))

	assert_false(gui.profile_unread.visible, "a frame is not news for the badge case")

	StateHub._oe26e8fd2(decode(_ofed53a5b(Enums.UnlockKind.Badge, "test_ladder", 1)))

	assert_true(gui.profile_unread.visible, "a badge puts the dot up")

	gui.open_profile(Enums.ProfilePage.Overview)

	assert_true(gui.profile_unread.visible, "the card open on another page leaves it")

	gui.profile.select_page(Enums.ProfilePage.Badges)

	assert_false(gui.profile_unread.visible, "opening the badge case takes it down")


func _oc69ff6dd() -> void :
	gui.open_profile(Enums.ProfilePage.Badges)

	receive_unlock(Enums.UnlockKind.Badge, "test_ladder", 1)

	assert_false(gui.profile_unread.visible, "no dot")



func _o1e0c6716() -> void :
	watch_signals(gui.profile)

	receive_state(Enums.SubscriptionTier.TierOne)
	gui.open_profile(Enums.ProfilePage.Overview)
	receive_unlock(Enums.UnlockKind.Badge, "test_ladder", 0)

	var notice: MenuNotification = gui.profile.notification_popup

	assert_true(notice.visible, "the unlock folds the badge into your state, so it is asked about at once")
	assert_string_contains(notice.message_label.text, tr("PROFILE_ASK_ICON") % "Test Angler I")

	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 0]])

	assert_true(notice.visible, "the state that follows leaves the question up")

	notice.handle_accepted()

	var submitted: Dictionary = get_signal_parameters(gui.profile, "loadout_submitted")[0]
	var sent: Array[Dictionary] = _o9b81f42f()

	assert_eq_deep(submitted.icons, ["test_ladder"])
	assert_true(submitted.askedIcons, "marked asked")
	assert_eq(sent.size(), 1, "the loadout goes out")
	assert_eq_deep(sent[0].icons, ["test_ladder"])
	assert_true(sent[0].askedIcons, "as sent")

	receive_unlock(Enums.UnlockKind.Badge, "test_member", 0)
	receive_state(Enums.SubscriptionTier.TierOne, ["test_ladder"], true, [["test_ladder", 0], ["test_member", 0]])

	assert_false(notice.visible, "never asked again")


func _o2431e1b1() -> void :
	watch_signals(gui.profile)

	receive_state(Enums.SubscriptionTier.TierTwo, [], false, [["test_ladder", 1]])
	gui.open_profile(Enums.ProfilePage.Overview)
	receive_unlock(Enums.UnlockKind.Badge, "test_ladder", 2)

	var notice: MenuNotification = gui.profile.notification_popup

	assert_true(notice.visible, "a family already held is asked about at once")

	notice.handle_declined()

	await wait_process_frames(1)

	var submitted: Dictionary = get_signal_parameters(gui.profile, "loadout_submitted")[0]

	assert_true(submitted.icons.is_empty(), "nothing by the name")
	assert_true(submitted.askedIcons, "and never asked again")
	assert_false(notice.visible, "the question is down")


func _o51959282() -> void :
	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 0]])
	receive_unlock(Enums.UnlockKind.Badge, "test_ladder", 1)

	assert_false(gui.profile.visible, "the card stays shut")
	assert_false(gui.profile.notification_popup.visible, "nothing is asked over nothing")

	gui.open_profile(Enums.ProfilePage.Overview)

	assert_true(gui.profile.notification_popup.visible, "the card opening asks")


func _o0b53e55a() -> void :
	var notice: MenuNotification = gui.profile.notification_popup

	gui.open_profile(Enums.ProfilePage.Overview)

	receive_state(Enums.SubscriptionTier.None, [], false, [["test_ladder", 0]])
	receive_unlock(Enums.UnlockKind.Badge, "test_ladder", 1)

	assert_false(notice.visible, "no membership, no icon to show")

	receive_state(Enums.SubscriptionTier.TierOne, ["test_ladder"], false, [["test_ladder", 0], ["test_member", 0]])
	receive_unlock(Enums.UnlockKind.Badge, "test_member", 0)

	assert_false(notice.visible, "a name with icons picked already")

	receive_state(Enums.SubscriptionTier.TierOne, [], true, [["test_ladder", 0]])
	receive_unlock(Enums.UnlockKind.Badge, "test_ladder", 1)

	assert_false(notice.visible, "asked once already")

	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_account", 1]])
	receive_unlock(Enums.UnlockKind.Badge, "test_account", 1)

	assert_false(notice.visible, "a badge a name cannot carry")






func _o2520f3b3() -> void :
	var version: int = Utils._o778be3cb

	Resources._o6ab17fca("sprites/crowns/ironman")

	StateHub._o6f38244b(decode(_oa62a8507(_oc1761610())))

	assert_false(Utils.profile_definitions.badges.has("test_member"), "a family the reload dropped is gone")
	assert_eq(BadgeText._o15703203(BadgeText._o64a901df("test_ladder")), _o378d1167, "one it kept reads anew")
	assert_eq(BadgeText.get_position("test_reloaded"), 2, "one it added takes its place in the case order")
	assert_eq_deep(Utils.profile_definitions.frames.keys(), [ProfileLook._o616c4e37])
	assert_false(Utils.profile_definitions.banners.has("test_dawn"), "the looks are only those it sends")
	assert_eq(Utils._o778be3cb, version + 1, "the version moved")
	assert_true(Resources.badge_icons.is_empty(), "and the badge art is resolved again")

	StateHub._o6f38244b({"opcode": Opcodes.Profile.Definitions, "definitions": {}})

	assert_true(Utils.profile_definitions.badges.has("test_reloaded"), "a payload that did not parse changes nothing")
	assert_eq(Utils._o778be3cb, version + 1, "not even the version")




func _oaea4d675() -> void :
	var card: Profile = gui.profile

	gui.open_profile(Enums.ProfilePage.Badges)
	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 1]])

	assert_not_null(_o54f60750(card, "test_member"), "a family not started sits in the case")

	_o9383ca5a(_oc1761610())

	assert_null(_o54f60750(card, "test_member"), "until the reload drops it")
	assert_not_null(_o54f60750(card, "test_reloaded"), "and one it adds joins the case")
	assert_string_contains(_o54f60750(card, "test_ladder").tooltip.text, _o378d1167)
	assert_eq(card._o86b19ff4.text, tr("PROFILE_BADGE_COUNT") % [2, 5], "the header counts the case anew")
	assert_eq(card.customise_page.frame_button.text, _o23dcab04, "the Customise page names the frame anew")


func _od65f3615() -> void :
	var card: Profile = gui.profile

	receive_state(Enums.SubscriptionTier.TierOne, [], false, [["test_ladder", 1]])
	gui.open_profile(Enums.ProfilePage.Overview)
	gui.hide_interface("profile")

	_o9383ca5a(_oc1761610())

	assert_true(card.pending_customise_refresh, "the Customise page waits for the card to open")
	assert_ne(card.customise_page.frame_button.text, _o23dcab04, "drawn from nothing yet")

	gui.open_profile(Enums.ProfilePage.Badges)

	assert_eq(card.customise_page.frame_button.text, _o23dcab04, "and is drawn from the reload as it opens")
	assert_not_null(_o54f60750(card, "test_reloaded"), "with the case the reload defines")



func _ob7e1ad3e() -> void :
	var info: Dictionary = decode(_o48074776(GUILD_NAME))
	var card: Profile = gui.profile

	info.icons.append({"family": "test_reloaded", "tier": 0})
	info.badges.append(held("test_reloaded", 0, EARNED_AT))

	gui._o24b6273e(info)

	assert_eq(_o0242f085(card.overview_page.name_icons).size(), 2, "a family not defined yet is left off")

	_o9383ca5a(_oc1761610())

	var shown: Array[Texture2D] = _o0242f085(card.overview_page.name_icons)

	assert_eq(shown.size(), 3, "and put on the name once the reload defines it")
	assert_eq(shown[2], Resources._o6ab17fca("sprites/crowns/artist"), "in its own art")
	assert_true(card.displaying_others, "on their card still")



func _o869010df() -> void :
	var card: Profile = gui.profile
	var picker: LookPickerPopup = card._o5dc4e4aa

	gui.open_profile(Enums.ProfilePage.Customise)
	receive_state(Enums.SubscriptionTier.TierOne)
	card.customise_page.frame_requested.emit()

	assert_gt(picker.list.get_child_count(), 1, "the picker lists every frame defined")

	_o9383ca5a(_oc1761610())

	assert_eq(picker.list.get_child_count(), 1, "the reload leaves one frame to list")
	assert_eq((picker.list.get_child(0) as LookEntryElement).key, ProfileLook._o616c4e37, "the default")
	assert_eq(picker.detail_name.text, _o23dcab04, "which the plate names anew")
	assert_eq(card._o068b0d11[picker], picker.list.get_child(0), "and a pad lands on it")



func _o15c28445() -> void :
	var card: Profile = gui.profile
	var picker: BadgePickerPopup = card.badge_picker

	gui.open_profile(Enums.ProfilePage.Customise)
	receive_state(Enums.SubscriptionTier.TierOne, ["test_member"], false, 
		[["test_ladder", 1], ["test_member", 0], ["test_reloaded", 0]])
	card.customise_page.icons_requested.emit()

	assert_eq(_ocda9fff7(), ["test_ladder", "test_member"] as Array[String], 
		"a family not defined yet is not offered")
	assert_eq(picker._oe94f384b(), ["test_member"] as Array[String], "the supporter badge is picked")

	_o9383ca5a(_oc1761610())

	assert_eq(_ocda9fff7(), ["test_ladder", "test_reloaded"] as Array[String], 
		"the grid as the reload defines it")
	assert_true(picker._oe94f384b().is_empty(), "a pick the reload dropped is let go")
	assert_eq(card._o068b0d11[picker], picker.grid.get_child(0), "and a pad lands on the grid as it stands")






class IdentityPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer


class RecordingState extends ProfileState:

	var sent: Array[Dictionary] = []




	func _oac6d5992(payload: Dictionary) -> void :
		sent.append(payload)
