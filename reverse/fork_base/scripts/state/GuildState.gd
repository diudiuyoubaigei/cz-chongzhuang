class_name GuildState

extends GameState
















var in_guild: bool = false



var identifier: String = ""


var name: String = ""


var owner: String = ""


var join_policy: Modules.GuildJoinPolicy = Modules.GuildJoinPolicy.Everyone


var type: Modules.GuildType = Modules.GuildType.Social


var level: int = 0
var percentage: float = 0.0




var level_experience: int = 0
var level_requirement: int = 0


var decoration: Dictionary = {}



var member_cap: int = 0


var permissions: int = 0


var rank_names: Array = []


var rank_permissions: Array = []


var members: Dictionary = {}



var task_offers: Array = []




var task_slots: Array = []



var task_refresh_due: int = 0



var task_purchase_price: int = 0


var task_purchase_size: int = 0



var chat_history: Array = []



var _oe877c19f: Dictionary = {}



var outgoing_invites: Dictionary = {}



var _o24f696d5: Dictionary = {}



var applications_guild: Dictionary = {}







var _o2abaca4d: Array = []



var _o902e3e5f: Array = []





var fishing_contributions: Dictionary = {}



var _o2e5367d5: int = 0


var _ofe7c2853: Array = []


var advertise_until: int = 0


var _oba8dcc1c: int = -1



var task_slot_entitlement: int = 0


var task_slot_max: int = 0



var war_history: Array = []




var war_challenge: Dictionary = {}




var war_setup: Dictionary = {}




var war_portal: Dictionary = {}



var war_active: Dictionary = {}



var war_result: Dictionary = {}



var scoreboard: Dictionary = {}




var bank_tabs: Array = []




var bank_config: Dictionary = {}



var bank_ledger: Dictionary = {}




var events: Array = []



var _od04645cb: Dictionary = {}






var area: Dictionary = {}



var decorations: Dictionary = {}


var motd: String = ""




var info_sections: Array = []
var _oe743eadc: String = ""



var disband_at: int = 0



var guild_list: Array = []


var _o1ba19189: int = 0
var _o3a700482: int = 0





var pricing: Dictionary = {}








func apply(_0: Dictionary) -> void :
	match _0.opcode:
		Opcodes.Guild.Login:
			apply_login(_0)
		Opcodes.Guild.Status:
			set_member(_0)
		Opcodes.Guild.Leave:
			apply_leave(_0)
		Opcodes.Guild.Rank:
			set_member_rank(_0)
		Opcodes.Guild.Experience:
			apply_experience(_0)
		Opcodes.Guild.List:
			guild_list = _0.guilds
			_o1ba19189 = _0.get("page", 0)
			_o3a700482 = _0.get("max_page", 0)
			_ofe7c2853 = _0.get("promoted", [])
		Opcodes.Guild.Advertise:
			advertise_until = int(_0.get("promoted_until", 0))
			_oba8dcc1c = int(_0.get("slots_free", 0))
		Opcodes.Guild.JoinPolicy:
			join_policy = int(_0.get("policy", join_policy)) as Modules.GuildJoinPolicy
		Opcodes.Guild.Update:
			owner = _0.owner
		Opcodes.Guild.Seat:

			member_cap = int(_0.get("member_cap", member_cap))
		Opcodes.Guild.Pricing:
			apply_pricing(_0)
		Opcodes.Guild.Permissions:
			apply_ranks(_0)
		Opcodes.Guild.TaskBoard:
			apply_tasks(_0)
		Opcodes.Guild.Scoreboard:
			apply_scoreboard(_0)
		Opcodes.Guild.BankState:
			bank_tabs = _0.get("bank_tabs", [])
		Opcodes.Guild.BankConfig:
			apply_bank_config(_0)
		Opcodes.Guild.BankLedger:
			apply_bank_ledger(_0)
		Opcodes.Guild.Events:
			events = _0.get("events", [])
		Opcodes.Guild.Chronicle:
			apply_chronicle(_0)
		Opcodes.Guild.Motd:
			apply_text(_0)
		Opcodes.Guild.Area:
			apply_area(_0)
		Opcodes.Guild.Decorate:
			set_decoration(_0)
		Opcodes.Guild.RemoveDecoration:
			decorations.erase(_0.get("decoration_id", 0))
		Opcodes.Guild.ChatHistory:
			chat_history = _0.get("chat_history", [])
		Opcodes.Guild.Invites:
			apply_invites(_0)
		Opcodes.Guild.Applications:
			apply_applications(_0)
		Opcodes.Guild.FishingPayout:
			apply_fishing_payout(_0)
		Opcodes.Guild.FishingContributions:
			apply_fishing_contributions(_0)
		Opcodes.Guild.DisbandDate:
			disband_at = int(_0.get("disband_at", 0))

		Opcodes.Guild.Chat, Opcodes.Guild.Error:


			return
		_:


			Log.warning("Unhandled guild opcode %d" % int(_0.opcode), "GuildState")

	emit_changed()






func _obcf934ff(_1: Dictionary) -> void :
	match _1.opcode:
		Opcodes.GuildWar.Challenge:
			war_challenge = _1.duplicate()
			war_challenge.erase("opcode")
		Opcodes.GuildWar.Setup:
			war_setup = {
				"guilds": _1.get("guilds", []), 
				"durations": _1.get("durations", [])
			}
		Opcodes.GuildWar.Portal:
			war_portal = _1.duplicate()
			war_portal.erase("opcode")
		Opcodes.GuildWar.Leave:
			apply_war_leave()
		Opcodes.GuildWar.Start:
			apply_war_start(_1)
		Opcodes.GuildWar.Update, Opcodes.GuildWar.Score:
			apply_war_scores(_1)
		Opcodes.GuildWar.End:
			apply_war_end(_1)
		Opcodes.GuildWar.History:
			war_history = _1.get("history", [])
		_:
			return

	emit_changed()













func apply_war_start(_2: Dictionary) -> void :
	war_active = _2.duplicate()
	war_active.erase("opcode")

	war_active["team"] = _o4cc0f6a8(war_active)
	war_active["score_a"] = 0
	war_active["score_b"] = 0
	war_active["time_remaining"] = 0


	war_active["alive_a"] = _2.get("count_a", 0)
	war_active["alive_b"] = _2.get("count_b", 0)


	war_challenge = {}
	war_result = {}



	war_portal = {}



func apply_war_scores(_3: Dictionary) -> void :
	if war_active.is_empty():
		return

	war_active["score_a"] = _3.get("score_a", 0)
	war_active["score_b"] = _3.get("score_b", 0)
	war_active["time_remaining"] = _3.get("time_remaining", 0)
	war_active["alive_a"] = _3.get("alive_a", war_active.get("alive_a", 0))
	war_active["alive_b"] = _3.get("alive_b", war_active.get("alive_b", 0))








func apply_war_leave() -> void :
	war_active = {}
	war_portal = {}


func apply_war_end(_4: Dictionary) -> void :
	war_result = war_active.duplicate()

	war_result["winner"] = _4.get("winner", "")
	war_result["score_a"] = _4.get("score_a", 0)
	war_result["score_b"] = _4.get("score_b", 0)
	war_result["time_remaining"] = 0

	war_active = {}


	war_portal = {}










func _o4cc0f6a8(_5: Dictionary) -> String:
	if "side" in _5:
		return "A" if int(_5.side) == 0 else "B"

	if name != "":
		if _5.get("name_a", "") == name:
			return "A"

		if _5.get("name_b", "") == name:
			return "B"

	return _5.get("team", "A")




func _oef8985a1(_6: Dictionary) -> int:
	return int(_6.get("score_a", 0) if _o4cc0f6a8(_6) == "A" else _6.get("score_b", 0))




func _o9e268505(_7: Dictionary) -> int:
	return int(_7.get("score_b", 0) if _o4cc0f6a8(_7) == "A" else _7.get("score_a", 0))




func _o42fa2580(_8: Dictionary) -> int:
	return int(_8.get("count_a", 0) if _o4cc0f6a8(_8) == "A" else _8.get("count_b", 0))




func _o49aaf2e4(_9: Dictionary) -> int:
	return int(_9.get("count_b", 0) if _o4cc0f6a8(_9) == "A" else _9.get("count_a", 0))





func _o68b6f82a(_10: Dictionary) -> int:
	return int(_10.get("alive_a", 0) if _o4cc0f6a8(_10) == "A" else _10.get("alive_b", 0))




func _of785fd56(_11: Dictionary) -> int:
	return int(_11.get("alive_b", 0) if _o4cc0f6a8(_11) == "A" else _11.get("alive_a", 0))





func _oacc30952(_12: Dictionary) -> String:
	return _12.get("name_a", "") if _o4cc0f6a8(_12) == "A" else _12.get("name_b", "")




func _o837bee28(_13: Dictionary) -> String:
	return _13.get("name_b", "") if _o4cc0f6a8(_13) == "A" else _13.get("name_a", "")







func _ob0c6a710(_14: int) -> String:
	var _15: Array = Modules.GuildWarMode.keys()

	if _14 < 0 or _14 >= _15.size():
		return ""

	return tr("GUILD_WAR_MODE_" + String(_15[_14]).to_snake_case().to_upper())






func _o673532a9(_16: int) -> String:
	var _17: Array = Modules.GuildJoinPolicy.keys()

	if _16 < 0 or _16 >= _17.size():
		return ""

	return tr("GUILD_JOIN_POLICY_" + String(_17[_16]).to_snake_case().to_upper())


func apply_login(_18: Dictionary) -> void :
	in_guild = true

	if "identifier" in _18:
		identifier = _18.identifier

	if "owner" in _18:
		owner = _18.owner

	if "join_policy" in _18:
		join_policy = int(_18.join_policy) as Modules.GuildJoinPolicy

	if "name" in _18:
		name = _18.name

	if "type" in _18:
		type = _18.type

	if "level" in _18:
		level = int(_18.level)

	if "percentage" in _18:
		percentage = float(_18.percentage)

	if "level_experience" in _18:
		level_experience = int(_18.level_experience)

	if "level_requirement" in _18:
		level_requirement = int(_18.level_requirement)

	if "decoration" in _18:
		decoration = _18.decoration

	if "member_cap" in _18:
		member_cap = int(_18.member_cap)

	if "permissions" in _18:
		permissions = int(_18.permissions)

	if "rank_names" in _18:
		rank_names = _18.rank_names

	if "members" in _18:
		set_members(_18.members)


func set_members(_19: Array) -> void :
	members.clear()

	for _20 in _19:
		members[_20.username] = _20






func set_member(_21: Dictionary) -> void :
	if not "username" in _21:
		return

	if members.has(_21.username):
		members[_21.username].merge(_21, true)
		return

	members[_21.username] = _21


func set_member_rank(_22: Dictionary) -> void :
	if "username" in _22 and "rank" in _22 and members.has(_22.username):
		members[_22.username].rank = _22.rank







func apply_leave(_23: Dictionary) -> void :
	var _24: String = _23.get("username", "")

	if _24 == "" or _24.to_lower() == Modules.USERNAME.to_lower():
		clear_guild()
		return

	members.erase(_24)



func apply_pricing(_25: Dictionary) -> void :
	pricing = _25.duplicate()
	pricing.erase("opcode")


func apply_ranks(_26: Dictionary) -> void :
	rank_permissions = _26.get("rank_permissions", [])
	rank_names = _26.get("rank_names", rank_names)



func apply_tasks(_27: Dictionary) -> void :
	task_offers = _27.get("task_offers", [])
	task_slots = _27.get("task_slots", [])

	if "task_refresh_due" in _27:
		task_refresh_due = int(_27.task_refresh_due)

	if "task_purchase_price" in _27:
		task_purchase_price = int(_27.task_purchase_price)

	if "task_purchase_size" in _27:
		task_purchase_size = int(_27.task_purchase_size)

	if "task_slot_entitlement" in _27:
		task_slot_entitlement = int(_27.task_slot_entitlement)

	if "task_slot_max" in _27:
		task_slot_max = int(_27.task_slot_max)



func apply_scoreboard(_28: Dictionary) -> void :
	scoreboard = _28.duplicate()
	scoreboard.erase("opcode")


func apply_bank_config(_29: Dictionary) -> void :
	bank_config = {
		"rights": _29.get("bank_rights", []), 
		"viewer_rank": _29.get("viewer_rank", 0), 
		"remaining": _29.get("bank_remaining", [])
	}



func apply_bank_ledger(_30: Dictionary) -> void :
	bank_ledger = {
		"page": _30.get("ledger_page", 0), 
		"rows": _30.get("ledger_rows", [])
	}


func apply_chronicle(_31: Dictionary) -> void :

	if not in_guild:
		return

	_od04645cb = {
		"page": _31.get("chronicle_page", 0), 
		"rows": _31.get("chronicle_rows", [])
	}








func apply_area(_32: Dictionary) -> void :
	var _33: String = current_area_key()

	area = _32.duplicate()
	area.erase("opcode")


	if not _33.is_empty() and _33 != current_area_key():
		decorations.clear()


func set_decoration(_34: Dictionary) -> void :
	var _35: int = int(_34.get("decoration_id", 0))

	if _35 == 0:
		return

	decorations[_35] = _34.duplicate()
	decorations[_35].erase("opcode")






func _o158960e0(_36: Vector2i) -> int:
	for _37 in decorations:
		var _38: Dictionary = decorations[_37]

		if not bool(_38.get("bank", false)):
			continue

		if int(_38.get("x", 0)) == _36.x and int(_38.get("y", 0)) == _36.y:
			return int(_37)

	return 0







func _oba8d3938(_39: Vector2i) -> int:
	for _40 in decorations:
		var _41: Dictionary = decorations[_40]

		if int(_41.get("x", 0)) == _39.x and int(_41.get("y", 0)) == _39.y:
			return int(_40)

	return 0






func _o2ce34c8e(_42: Vector2i) -> bool:
	if not in_guild or not _oddb622ac(Modules.GuildPermission.Decorate):
		return false

	return _o158960e0(_42) != 0




func get_area(_43: String) -> Dictionary:
	for _44 in area.get("areas", []):
		if _44.get("key", "") == _43:
			return _44

	return {}


func _oe1ee5529() -> Dictionary:
	return get_area(current_area_key())



func current_area_key() -> String:
	return area.get("current_area_key", "")





func _o90160ee5(_45: String) -> bool:
	return _45 in area.get("recipes", [])


func apply_text(_46: Dictionary) -> void :
	motd = _46.get("motd", "")

	if "info_sections" in _46:
		info_sections = _46.info_sections
	_oe743eadc = _46.get("info", "")







func _ob6865afe(_47: Dictionary) -> String:
	var _48: Array = Modules.GuildChronicleType.keys()
	var _49: int = int(_47.get("type", -1))
	var _50: String = str(_47.get("actor", ""))
	var _51: String = str(_47.get("subject", ""))
	var _52: Dictionary = _47.get("detail", {}) if _47.get("detail", {}) is Dictionary else {}
	var _53: Dictionary = {}


	if _49 < 0 or _49 >= _48.size():
		return _o49398b2f("GUILD_CHRONICLE_UNKNOWN", _50, _51, _53)

	var _54: String = "GUILD_CHRONICLE_" + String(_48[_49]).to_snake_case().to_upper()
	var _55: int = _o0cfa6ed2(_52)


	match _49:
		Modules.GuildChronicleType.Join:

			if not _51.is_empty():
				_54 = "GUILD_CHRONICLE_JOIN_APPROVED"
		Modules.GuildChronicleType.Leave:

			if _52.get("reason", "") == "deleted":
				_54 = "GUILD_CHRONICLE_LEAVE_DELETED"
		Modules.GuildChronicleType.RankChange:

			if _55 >= 0:
				_54 = "GUILD_CHRONICLE_RANK_CHANGE_TO"
				_53["rank"] = _o4a230be5(_55)
		Modules.GuildChronicleType.Disband:

			if _50.is_empty():
				_54 = "GUILD_CHRONICLE_DISBAND_SYSTEM"
		Modules.GuildChronicleType.PermissionChange:

			if _55 >= 0 and _52.get("scope", "") == "bank":
				_54 = "GUILD_CHRONICLE_PERMISSION_CHANGE_BANK"
				_53["rank"] = _o4a230be5(_55)
				_53["tab"] = str(int(_52.get("tab", 0)) + 1)
			elif _55 >= 0:
				_54 = "GUILD_CHRONICLE_PERMISSION_CHANGE_RANK"
				_53["rank"] = _o4a230be5(_55)
		Modules.GuildChronicleType.RankNameChange:

			if _55 >= 0:
				var _56: String = str(_52.get("name", ""))

				_54 = "GUILD_CHRONICLE_RANK_NAME_RESET" if _56.is_empty() else "GUILD_CHRONICLE_RANK_NAME_CHANGE_TO"
				_53["rank"] = _o1b3573b4(_55)
				_53["name"] = _56
		Modules.GuildChronicleType.WarDeclared:

			_53["subject"] = _o8b77068b(_51, _52)


			if _52.has("challenger"):
				_54 = "GUILD_CHRONICLE_WAR_DECLARED_CHALLENGED" if _52.challenger else "GUILD_CHRONICLE_WAR_DECLARED_ACCEPTED"
		Modules.GuildChronicleType.WarResult:

			_53["subject"] = _o8b77068b(_51, _52)
			_53["score"] = str(int(_52.get("score", 0)))
			_53["opponent_score"] = str(int(_52.get("opponent_score", 0)))
			_54 = "GUILD_CHRONICLE_WAR_RESULT_" + _o2615227f(_50, _52).to_upper()


			_50 = ""
		Modules.GuildChronicleType.AreaUnlock:

			var _57: String = str(_52.get("area", ""))


			if not _57.is_empty() and _50.is_empty():
				_54 = "GUILD_CHRONICLE_AREA_UNLOCK_AUTO"
				_53["area"] = tr(_57)
			elif not _57.is_empty():
				_54 = "GUILD_CHRONICLE_AREA_UNLOCK_NAMED"
				_53["area"] = tr(_57)
		Modules.GuildChronicleType.AreaPurchase:

			if not str(_52.get("area", "")).is_empty():
				_54 = "GUILD_CHRONICLE_AREA_PURCHASE_NAMED"
				_53["area"] = tr(str(_52.area))
		Modules.GuildChronicleType.SeatPurchase:

			if int(_52.get("cap", 0)) > 0:
				_54 = "GUILD_CHRONICLE_SEAT_PURCHASE_CAP"
				_53["cap"] = str(int(_52.cap))
		Modules.GuildChronicleType.JoinPolicyChange:

			var _58: String = _o673532a9(int(_52.get("policy", -1)))


			if not _58.is_empty():
				_54 = "GUILD_CHRONICLE_JOIN_POLICY_CHANGE_TO"
				_53["policy"] = _58

	return _o49398b2f(_54, _50, _51, _53)









func _o49398b2f(_59: String, _60: String, _61: String, _62: Dictionary) -> String:
	var _63: String = tr(_59)

	_62["actor"] = _o8611fff7(_60, _63, "{{actor}}")


	if not _62.has("subject"):
		_62["subject"] = _o8611fff7(_61, _63, "{{subject}}")

	var _64: String = _63.format(_62, "{{_}}")


	if _64.strip_edges().is_empty():
		return tr("GUILD_CHRONICLE_UNKNOWN").format({"actor": tr("GUILD_CHRONICLE_SOMEONE")}, "{{_}}")

	return _64






func _o8611fff7(_65: String, _66: String, _67: String) -> String:

	if not _65.is_empty():
		return Utils._o8a5fe642(_65)

	var _68: String = tr("GUILD_CHRONICLE_SOMEONE")


	if _66.find(_67) > 0 and not _68.is_empty():
		return _68.left(1).to_lower() + _68.substr(1)

	return _68





func _o0cfa6ed2(_69: Dictionary) -> int:
	var _70: String = str(_69.get("rank", ""))
	var _71: Array = Modules.GuildRank.keys()

	for _72 in range(_71.size()):
		if String(_71[_72]).to_snake_case().to_upper() == _70:
			return _72

	return -1




func _o1b3573b4(_73: int) -> String:
	return tr("GUILD_RANK_" + String(Modules.GuildRank.keys()[_73]).to_snake_case().to_upper())






func _o8b77068b(_74: String, _75: Dictionary) -> String:
	var _76: String = str(_75.get("opponent_name", ""))


	if _76.is_empty():
		_76 = Utils._o8a5fe642(_74)


	if _76.is_empty():
		return tr("GUILD_CHRONICLE_SOMEONE")

	return _76







func _o2615227f(_77: String, _78: Dictionary) -> String:
	var _79: String = str(_78.get("outcome", ""))


	if _79 in ["win", "loss", "draw"]:
		return _79


	if _77.is_empty():
		return "draw"

	return "win" if _77 == identifier else "loss"





func bank_rights(_80: int) -> Dictionary:
	var _81: Array = bank_config.get("rights", [])
	var _82: int = bank_config.get("viewer_rank", -1)

	if _82 < 0 or _82 >= _81.size() or _80 < 0 or _80 >= _81[_82].size():
		return {"deposit": false, "withdraw": false, "allowance": 0}

	return _81[_82][_80]






func bank_remaining(_83: int) -> int:
	var _84: Array = bank_config.get("remaining", [])

	if _83 < 0 or _83 >= _84.size():
		return -1

	return int(_84[_83])





func _oddb622ac(_85: int) -> bool:
	return permissions & (1 << _85) != 0



func viewer_rank() -> int:
	if not members.has(Modules.USERNAME):
		return 0

	return int(members[Modules.USERNAME].get("rank", 0))






func _occ270b7d(_86: int) -> bool:
	if owner == Modules.USERNAME:
		return true


	if _86 == Modules._o37c9d382:
		return false

	return viewer_rank() > _86




func _o4a230be5(_87: int) -> String:
	if _87 >= 0 and _87 < rank_names.size() and rank_names[_87] != "":
		return rank_names[_87]

	var _88: Array = Modules.GuildRank.keys()

	if _87 < 0 or _87 >= _88.size():
		return ""

	return tr("GUILD_RANK_" + String(_88[_87]).to_snake_case().to_upper())







func apply_invites(_89: Dictionary) -> void :
	var _90: Dictionary = {}

	for _91 in _89.get("invites", []):
		_90[_91.identifier] = _91

	if _89.get("invite_direction", Modules.InviteDirection.Incoming) == Modules.InviteDirection.Outgoing:
		outgoing_invites = _90
		return

	_oe877c19f = _90








func _o94049f47(_92: Dictionary) -> bool:
	return int(_92.get("expires_at", 0)) > Time.get_unix_time_from_system() * 1000.0





func _o4fcd34bd(_93: bool = false) -> Array:
	var _94: Array = []

	for _95 in (outgoing_invites if _93 else _oe877c19f).values():
		if _o94049f47(_95):
			_94.append(_95)

	_94.sort_custom( func(_96, _97): return int(_96.expires_at) < int(_97.expires_at))

	return _94




func apply_applications(_98: Dictionary) -> void :
	var _99: Dictionary = {}

	for _100 in _98.get("applications", []):
		_99[_100.key] = _100


	if int(_98.get("application_direction", Modules.ApplicationDirection.Mine)) == Modules.ApplicationDirection.Guild:
		applications_guild = _99
		return

	_o24f696d5 = _99





func _o509566de(_101: bool = false) -> Array:
	var _102: Array = []

	for _103 in (applications_guild if _101 else _o24f696d5).values():
		if _o94049f47(_103):
			_102.append(_103)

	_102.sort_custom( func(_104, _105): return int(_104.expires_at) < int(_105.expires_at))

	return _102



func _o0ae24979() -> int:
	if not _oddb622ac(Modules.GuildPermission.ApproveRequests):
		return 0

	return _o509566de(true).size()





func apply_fishing_payout(_106: Dictionary) -> void :

	if int(_106.get("payout_action", Modules.GuildPayoutAction.Open)) == Modules.GuildPayoutAction.Awarded:
		return

	_o2abaca4d = _106.get("pots", [])
	_o902e3e5f = _106.get("payout_members", [])



func _oea7c7c76() -> bool:
	return in_guild and _oddb622ac(Modules.GuildPermission.DistributeFishingRewards) and not _o2abaca4d.is_empty()





static func _o06634f02(_107: Dictionary) -> int:
	return maxi(int(_107.get("tokens", 0)) - int(_107.get("distributed", 0)), 0)






static func _o50b37e30(_108: Dictionary, _109: String) -> int:
	return int(_108.get("contributions", {}).get(_109, 0))







static func _oaaf2c359(_110: Array, _111: Dictionary) -> Array:
	var _112: Array = _110.duplicate()

	_112.sort_custom( func(_114: Dictionary, _115: Dictionary) -> bool: return _o92235de2(_111, _114, _115))

	return _112







static func _o92235de2(_116: Dictionary, _117: Dictionary, _118: Dictionary) -> bool:
	var _119: int = _o50b37e30(_116, String(_117.character_id))
	var _120: int = _o50b37e30(_116, String(_118.character_id))


	if _119 != _120:
		return _119 > _120

	return String(_117.name).naturalnocasecmp_to(String(_118.name)) < 0



func _obef2f981() -> void :
	if not in_guild or not _oddb622ac(Modules.GuildPermission.DistributeFishingRewards):
		return

	Network.send(Packets.Guild, Opcodes.Guild.FishingPayout, {
		"action_byte" = Modules.GuildPayoutAction.Open
	})






func _oef0b579b(_121: String, _122: Array) -> void :
	var _123: Dictionary = {
		"action_byte" = Modules.GuildPayoutAction.Distribute, 
		"payout_string" = _121, 
		"count_byte" = _122.size()
	}


	for _124 in range(_122.size()):
		_123["member_%d_string" % _124] = String(_122[_124].character_id)
		_123["tokens_%d_short" % _124] = int(_122[_124].tokens)

	Network.send(Packets.Guild, Opcodes.Guild.FishingPayout, _123)





func apply_fishing_contributions(_125: Dictionary) -> void :
	fishing_contributions = _125.duplicate()
	fishing_contributions.erase("opcode")

	_o2e5367d5 += 1


func _o0c0add2e() -> bool:
	return in_guild and type == Modules.GuildType.Competitive





func _o60d3fe9a(_126: String = "") -> void :

	if not _o0c0add2e():
		return

	Network.send(Packets.Guild, Opcodes.Guild.FishingContributions, {
		"season_string" = _126
	})









static func _o567860cc(_127: Dictionary, _128: String) -> Array:
	var _129: Dictionary = _127.get("boards", {}).get(_128, {})
	var _130: Array = []


	for _131 in _oaaf2c359(_127.get("members", []), _129):
		var _132: Dictionary = _131.duplicate()
		var _133: int = _o50b37e30(_129, String(_131.character_id))

		_132["figure"] = _133


		if _133 <= 0:
			_132["rank"] = 0

		elif not _130.is_empty() and _133 == int(_130[-1].figure):
			_132["rank"] = _130[-1].rank

		else:
			_132["rank"] = _130.size() + 1

		_130.append(_132)

	return _130






static func _o26518b94(_134: Dictionary) -> int:
	var _135: int = 0

	for _136 in _134.get("contributions", {}).values():
		_135 += int(_136)

	return _135


func apply_experience(_137: Dictionary) -> void :
	if "level" in _137:
		level = int(_137.level)

	if "percentage" in _137:
		percentage = float(_137.percentage)


	if "level_experience" in _137:
		level_experience = int(_137.level_experience)

	if "level_requirement" in _137:
		level_requirement = int(_137.level_requirement)


func clear_guild() -> void :
	in_guild = false
	identifier = ""
	name = ""
	owner = ""
	join_policy = Modules.GuildJoinPolicy.Everyone
	type = Modules.GuildType.Social
	level = 0
	percentage = 0.0
	decoration = {}
	permissions = 0
	rank_names = []
	rank_permissions = []
	task_offers = []
	task_slots = []
	task_refresh_due = 0
	task_purchase_price = 0
	task_purchase_size = 0
	chat_history = []
	task_slot_entitlement = 0
	task_slot_max = 0
	war_history = []
	war_challenge = {}
	war_setup = {}
	war_portal = {}
	war_active = {}
	war_result = {}
	scoreboard = {}
	bank_tabs = []
	bank_config = {}
	bank_ledger = {}
	events = []
	_od04645cb = {}
	area = {}
	motd = ""
	info_sections = []
	_oe743eadc = ""
	disband_at = 0
	members.clear()
	decorations.clear()


	outgoing_invites = {}
	applications_guild = {}
	_o2abaca4d = []
	_o902e3e5f = []
	fishing_contributions = {}


	advertise_until = 0
	_oba8dcc1c = -1



func clear() -> void :
	clear_guild()


	_oe877c19f = {}
	_o24f696d5 = {}
	_ofe7c2853 = []

	guild_list = []
	_o1ba19189 = 0
	_o3a700482 = 0
	pricing = {}
	member_cap = 0

	emit_changed()
