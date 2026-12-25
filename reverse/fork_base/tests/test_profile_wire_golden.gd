extends GutTest


















const _o60915487: String = "res://tests/fixtures/profile_wire/"


const _ofcd39658: String = "res://scenes/entities/player.tscn"
const _o89ca83f6: String = "Player Animation"



const _o64b657bb: int = 4294967295










func _o7e47c7cc(_0: String) -> Dictionary:
	var _1: String = _o60915487 + _0 + ".json"


	if not FileAccess.file_exists(_1):
		fail_test("No fixture at %s; run the profile suites with HARNESS_GOLDEN=1." % _1)
		return {}

	var _2: Variant = JSON.parse_string(FileAccess.get_file_as_string(_1))


	if not _2 is Dictionary:
		fail_test("The fixture at %s is not a JSON object." % _1)
		return {}

	return _2




func _o0fc53e17(_3: Dictionary) -> IncomingPacket:
	return IncomingPacket.new(String(_3.hex).hex_decode())




func _o56d52428(_4: Array) -> Array:
	var _5: Array = []

	for _6 in _4:
		_5.append({"family": _6.family, "tier": int(_6.tier)})

	return _5




func whole(_7: Array) -> Array:
	var _8: Array = []

	for _9 in _7:
		_8.append(int(_9))

	return _8





func _o4594d9ad(_10: Array, _11: Array) -> bool:
	for _12 in _11:
		var _13: bool = false

		for _14 in _10:

			if _14.family == _12.family and _14.tier == int(_12.tier):
				_13 = true


		if not _13:
			return false

	return true




func _obf671b84(_15: String) -> Dictionary:
	return {
		"instance": _15, 
		"x": 10.0, 
		"y": 12.0, 
		"name": "Golden", 
		"movement_speed": 250, 
		"level": 3, 
		"pvp": false, 
		"rank": Modules.Ranks.None, 
		"account_type": Modules.AccountType.Normal, 
		"name_icons": [], 
		"equipments": {}, 
		"appearance": {}, 
		"guild": {}
	}



func make_player() -> Player:
	var _16: Player = (load(_ofcd39658) as PackedScene).instantiate() as Player
	var _17: PlayerAnimation = _16.get_node(_o89ca83f6) as PlayerAnimation


	for _18 in [_17.shadow_sprite, _17.base_sprite, _17.mask_sprite]:
		autofree(_18)

	add_child_autofree(_16)


	for _19 in _17.equipments.values():
		autofree(_19)

	for _20 in _17.shadow_caster.layers:
		autofree(_20)

	return _16




func _o703f3c36(_21: String) -> Dictionary:
	var _22: Dictionary = _o7e47c7cc(_21)


	if _22.is_empty():
		return {}

	var _23: IncomingPacket = _o0fc53e17(_22)
	var _24: Dictionary = ProfileHandler.read(_23)

	assert_eq(_23.id, Packets.Profile, "%s is a profile packet" % _21)
	assert_eq(_24.opcode, Opcodes.Profile.View, "%s is a view" % _21)
	assert_eq(_24.reason, int(_22.expected.reason), "%s carries its refusal" % _21)
	assert_eq(_23.remaining(), 0, "every byte of %s is read" % _21)

	_24["expected"] = _22.expected

	return _24




func _o7f806bad(_25: Dictionary) -> void :
	var _26: Dictionary = _25.expected

	assert_eq(_25.own, _26.own, "whose card it is")
	assert_eq(_25.online, _26.online, "whether the character is online")
	assert_eq(_25.world, int(_26.world), "the world it is on")
	assert_eq(_25.character_id, _26.character_id, "the character id")
	assert_eq(_25.display_name.to_lower(), _26.username, "the display name")
	assert_eq(_25.rank, int(_26.rank), "the rank")
	assert_eq(_25.account_type, int(_26.account_type), "the account type")


	if _26.has("last_seen"):
		assert_eq(_25.last_seen, int(_26.last_seen), "no last seen on a live card")
	else:
		assert_gt(_25.last_seen, 0, "a last seen on a card read from saved rows")


	if _26.has("value_blocks"):
		var _27: Array = _25["values"].keys()

		_27.sort()
		assert_eq_deep(_27, whole(_26.value_blocks))
		assert_eq(_25["values"][Enums.ProfileBlock.TotalLevel], _25.skills.total_level, "the total level twice")

	assert_gt(_25.skills.skills.size(), 0, "the skills block carries skills")




func _o7f5fe99c() -> void :
	var _28: Dictionary = _o703f3c36("view_own")


	if _28.is_empty():
		return

	_o7f806bad(_28)
	assert_eq_deep(_28.icons.slice(0, 1), _o56d52428(_28.expected.icons_start))


func _o53ad7a93() -> void :
	var _29: Dictionary = _o703f3c36("view_online_other")


	if _29.is_empty():
		return

	var _30: Dictionary = _29.expected

	_o7f806bad(_29)
	assert_eq_deep(_29.icons, _o56d52428(_30.icons))
	assert_eq_deep(_29.featured, _30.featured)
	assert_eq(_29.frame, _30.frame, "the frame")
	assert_eq(_29.banner, _30.banner, "the banner")
	assert_eq(_29.primary, int(_30.primary), "the primary colour")
	assert_eq(_29.accent, int(_30.accent), "the accent colour")
	assert_eq_deep(_29.board, whole(_30.board))
	assert_eq(_29.privacy, int(_30.privacy), "the privacy")
	assert_true(_o4594d9ad(_29.badges, _30.badges_include), "the granted badge is in the case")


func _ode582698() -> void :
	var _31: Dictionary = _o703f3c36("view_remote_online")


	if _31.is_empty():
		return

	var _32: Dictionary = _31.expected

	_o7f806bad(_31)
	assert_eq_deep(_31.board, whole(_32.board))
	assert_eq(_31.privacy, int(_32.privacy), "the privacy")
	assert_eq(_31.primary, int(_32.primary), "the default primary colour")
	assert_eq(_31.accent, int(_32.accent), "the default accent colour")


func _o585a4e59() -> void :
	var _33: Dictionary = _o703f3c36("view_offline")


	if _33.is_empty():
		return

	_o7f806bad(_33)


func _o9269e222() -> void :
	for _34 in ["view_refused_not_found", "view_refused_private", "view_refused_blocked"]:
		var _35: Dictionary = _o703f3c36(_34)


		if _35.is_empty():
			continue

		assert_false(_35.has("character_id"), "%s carries no card" % _34)





func _oe6771014() -> void :
	var _36: Dictionary = _o7e47c7cc("state_after_loadout")


	if _36.is_empty():
		return

	var _37: IncomingPacket = _o0fc53e17(_36)
	var _38: Dictionary = ProfileHandler.read(_37)
	var _39: Dictionary = _36.expected
	var _40: Dictionary = _39.loadout

	assert_eq(_38.opcode, Opcodes.Profile.State, "a state")
	assert_eq(_37.remaining(), 0, "every byte of the state is read")
	assert_eq_deep(_38.loadout.icons, _40.icons)
	assert_eq(_38.loadout.accountIcon, _40.accountIcon, "the account badge switch")
	assert_eq_deep(_38.loadout.featured, _40.featured)
	assert_eq(_38.loadout.frame, _40.frame, "the frame")
	assert_eq(_38.loadout.banner, _40.banner, "the banner")
	assert_eq(int(_38.loadout.primary) & _o64b657bb, int(_40.primary) & _o64b657bb, "the primary colour")
	assert_eq(int(_38.loadout.accent) & _o64b657bb, int(_40.accent) & _o64b657bb, "the accent colour")
	assert_eq_deep(_38.loadout.board, whole(_40.board))
	assert_eq(_38.loadout.privacy, int(_40.privacy), "the privacy")
	assert_eq(_38.loadout.askedIcons, _40.askedIcons, "the first badge question")
	assert_eq(_38.loadout.page, int(_40.page), "the page the card opens on")
	assert_true(_o4594d9ad(_38.badges, _39.badges_include), "the granted badges are held")

	for _41 in _39.frames_include:
		assert_has(_38.frames, _41, "the frame %s is owned" % _41)

	for _42 in _39.banners_include:
		assert_has(_38.banners, _42, "the banner %s is owned" % _42)

	assert_eq(_38.tier, int(_39.tier), "the membership tier")

	for _43 in _39.caps:
		assert_eq(_38.caps[_43], int(_39.caps[_43]), "the %s cap" % _43)


func _o57449fab() -> void :
	var _44: Dictionary = _o7e47c7cc("unlock_badge")


	if _44.is_empty():
		return

	var _45: IncomingPacket = _o0fc53e17(_44)
	var _46: Dictionary = ProfileHandler.read(_45)

	assert_eq(_46.opcode, Opcodes.Profile.Unlock, "an unlock")
	assert_eq(_46.kind, int(_44.expected.kind), "the kind")
	assert_eq(_46.key, _44.expected.key, "the key")
	assert_eq(_46.tier, int(_44.expected.tier), "the tier")
	assert_eq(_45.remaining(), 0, "every byte of the unlock is read")



func _oa1c88c57() -> void :
	var _47: Dictionary = _o7e47c7cc("definitions")


	if _47.is_empty():
		return

	var _48: IncomingPacket = _o0fc53e17(_47)
	var _49: Dictionary = ProfileHandler.read(_48)
	var _50: Dictionary = _47.expected
	var _51: Dictionary = _49.get("definitions", {})

	assert_eq(_48.id, Packets.Profile, "a profile packet")
	assert_eq(_49.opcode, int(_50.opcode), "the definitions")
	assert_eq(_48.remaining(), 0, "every byte of the definitions is read")
	assert_eq_deep(_51.keys(), ["badges", "frames", "banners"])
	assert_eq_deep(_51.get("badges", {}).keys(), _50.badges)
	assert_eq_deep(_51.get("frames", {}).keys(), _50.frames)
	assert_eq_deep(_51.get("banners", {}).keys(), _50.banners)





func _o1645090d() -> void :
	var _52: Array = ["chat_local_with_icons", "chat_global_with_icons", "chat_private_with_icons", 
		"chat_private_echo", "chat_party_with_icons"]

	for _53 in _52:
		var _54: Dictionary = _o7e47c7cc(_53)


		if _54.is_empty():
			continue

		var _55: IncomingPacket = _o0fc53e17(_54)
		var _56: Dictionary = ChatHandler.read(_55)
		var _57: Dictionary = _54.expected

		assert_eq(_55.id, Packets.Chat, "%s is a chat packet" % _53)
		assert_eq(_56.chat_type, int(_57.chat_type), "%s type" % _53)
		assert_eq(_56.message, _57.message, "%s message" % _53)
		assert_eq_deep(_56.name_icons, _o56d52428(_57.name_icons))
		assert_eq(_55.remaining(), 0, "every byte of %s is read" % _53)


		if _57.has("source_prefix"):
			assert_true(_56.source.begins_with(_57.source_prefix), "%s labelled %s" % [_53, _56.source])

		if _57.has("display_name_lower"):
			assert_eq(_56.display_name.to_lower(), _57.display_name_lower, "%s partner" % _53)

		if _57.has("username"):
			assert_eq(_56.username, _57.username, "%s sender id" % _53)


func _o0058c1ad() -> void :
	var _58: Dictionary = _o7e47c7cc("guild_chat_with_icons")


	if _58.is_empty():
		return

	var _59: IncomingPacket = _o0fc53e17(_58)
	var _60: Dictionary = GuildHandler.read(_59)

	assert_eq(_60.opcode, Opcodes.Guild.Chat, "a guild chat line")
	assert_eq(_60.message, _58.expected.message, "the message")
	assert_eq(_60.channel, int(_58.expected.channel), "the channel")
	assert_eq_deep(_60.name_icons, _o56d52428(_58.expected.name_icons))
	assert_eq(_59.remaining(), 0, "every byte of the guild line is read")




func _o64175826() -> void :
	var _61: Dictionary = _o7e47c7cc("spawn_with_icons")


	if _61.is_empty():
		return

	var _62: IncomingPacket = _o0fc53e17(_61)
	var _63: Dictionary = EntityHandler.read(_62)
	var _64: Dictionary = _61.expected
	var _65: Dictionary = {}

	for _66 in _63.spawns:

		if _66.instance == _64.instance:
			_65 = _66

	assert_eq(_62.remaining(), 0, "every entry of the batch is read")
	assert_false(_65.is_empty(), "the batch spawns %s" % _64.instance)


	if _65.is_empty():
		return

	assert_eq(_65.name.to_lower(), _64.name_lower, "the name")
	assert_eq(_65.rank, int(_64.rank), "the rank")
	assert_eq(_65.account_type, int(_64.account_type), "the account type")
	assert_eq_deep(_65.name_icons, _o56d52428(_64.name_icons))


func _o3d7ccc58() -> void :
	var _67: Dictionary = _o7e47c7cc("identity_flag")


	if _67.is_empty():
		return

	var _68: Dictionary = _67.expected
	var _69: EntityController = autofree(EntityController.new())
	var _70: Player = make_player()

	_70._o97410544(_obf671b84(_68.instance))

	var _71: IncomingPacket = _o0fc53e17(_67)
	var _72: int = _71.read_short()
	var _73: bool = false

	for _74 in range(_72):
		var _75: String = _71.read_string()
		var _76: int = _71.read_byte()


		if _75 == _68.instance:
			_69.handle_entity_flags(_70, _76, _71)
			_73 = true
		else:
			_69.handle_entity_flags(null, _76, _71)

	assert_true(_73, "the packet carries %s" % _68.instance)
	assert_eq(_71.remaining(), 0, "every flag of the packet is read")
	assert_eq(_70.rank, int(_68.rank), "the rank the flag carried")
	assert_eq(_70.account_type, int(_68.account_type), "the account type the flag carried")
	assert_eq_deep(_70.name_icons, _o56d52428(_68.name_icons))
