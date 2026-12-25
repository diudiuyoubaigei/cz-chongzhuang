class_name PartyState

extends GameState



















var in_party: bool = false



var id: String = ""


var leader_id: String = ""


var experience_share: bool = false


var loot_mode: int = Modules.PartyLootMode.Personal



var members: Dictionary = {}


var order: Array[String] = []



var loot_log: Array = []



var ready_check: Dictionary = {}







const _o2ea9ac70: int = 10


const _offb235ea: int = 20



const _o88fcf37f: Array[String] = [
	"P_LOOT_PERSONAL", 
	"P_LOOT_FREE_FOR_ALL", 
	"P_LOOT_ROUND_ROBIN", 
	"P_LOOT_RANDOM_SHARE"
]


const READY_UNANSWERED: int = -1
const _o439d4cbd: int = 0
const _o0deb74d9: int = 1



const _o37c5c88a: Array[int] = [
	Modules.PartyFlag.InRange, 
	Modules.PartyFlag.LevelOk, 
	Modules.PartyFlag.Active, 
	Modules.PartyFlag.SameInstance, 
	Modules.PartyFlag.Alive
]



const _oc7f98bbe: Dictionary = {
	Modules.PartyFlag.InRange: "P_GATE_RANGE", 
	Modules.PartyFlag.LevelOk: "P_GATE_LEVEL", 
	Modules.PartyFlag.Active: "P_GATE_IDLE", 
	Modules.PartyFlag.SameInstance: "P_GATE_INSTANCE", 
	Modules.PartyFlag.Alive: "P_GATE_DEAD"
}


const _o3e7cace0: Texture2D = preload("res://resources/party/exp_share.tres")
const _o94a13b3c: Texture2D = preload("res://resources/party/exp_share_disabled.tres")



const _ofee1f20b: Texture2D = preload("res://images/interface/checkmarks/checkmark-checked.png")
const _ofb47d445: Texture2D = preload("res://resources/friends/decline.tres")



const _o221ad5e1: Color = Color(1, 0.35, 0.35, 1)



const _o0299c767: float = 2.0 / 3.0
const _o1b1b019b: float = 3.0 / 2.0




const _o3bd184b8: int = 256













func apply(_0: Dictionary) -> void :

	match _0.opcode:
		Opcodes.Party.Roster:
			apply_roster(_0)

		Opcodes.Party.Sync:
			apply_sync(_0)

		Opcodes.Party.Promote:
			leader_id = str(_0.get("leader_id", ""))

		Opcodes.Party.Settings:
			apply_settings(_0)

		Opcodes.Party.Loot:
			apply_loot(_0)

		Opcodes.Party.Ready:
			apply_ready(_0)

		Opcodes.Party.Create:
			apply_create(_0)

		Opcodes.Party.Add:
			apply_legacy_add(str(_0.get("display_name", "")))

		Opcodes.Party.Remove:
			apply_legacy_remove(str(_0.get("display_name", "")))

		Opcodes.Party.LootShare:
			loot_mode = Modules.PartyLootMode.FreeForAll if _0.get("state", false) else Modules.PartyLootMode.Personal

		Opcodes.Party.ExperienceShare:
			experience_share = _0.get("state", false)

		_:
			return

	emit_changed()





func apply_roster(_1: Dictionary) -> void :
	var _2: Dictionary = members

	id = str(_1.get("party_id", ""))
	leader_id = str(_1.get("leader_id", ""))
	experience_share = _1.get("experience_share", false)
	loot_mode = int(_1.get("loot_mode", Modules.PartyLootMode.Personal))

	members = {}
	order.clear()



	ready_check.clear()


	for _3 in _1.get("members", []):
		var _4: String = str(_3.get("id", ""))


		var _5: Dictionary = _2.get(_4, {})

		members[_4] = {
			"id": _4, 
			"name": str(_3.get("name", "")), 
			"level": int(_3.get("level", 0)), 
			"health": int(_5.get("health", 0)), 
			"max_health": int(_5.get("max_health", 0)), 
			"location": str(_5.get("location", "")), 
			"flags": int(_5.get("flags", 0)), 
			"joined_at": int(_3.get("joined_at", 0)), 
			"ready": READY_UNANSWERED
		}

		order.append(_4)

	in_party = members.size() >= 1


	if not members.has(Modules.USERNAME):
		clear_party()



func apply_sync(_6: Dictionary) -> void :

	for _7 in _6.get("sync", []):
		var _8: String = str(_7.get("id", ""))


		if not members.has(_8):
			continue

		var _9: Dictionary = members[_8]

		_9.health = int(_7.get("health", 0))
		_9.max_health = int(_7.get("max_health", 0))
		_9.level = int(_7.get("level", _9.level))
		_9.location = str(_7.get("location", ""))
		_9.flags = int(_7.get("flags", 0))



func apply_settings(_10: Dictionary) -> void :
	experience_share = _10.get("experience_share", false)
	loot_mode = int(_10.get("loot_mode", Modules.PartyLootMode.Personal))



func apply_loot(_11: Dictionary) -> void :
	var _12: String = str(_11.get("recipient_id", ""))

	loot_log.append({
		"recipient_id": _12, 
		"recipient_name": str(_o52722c65(_12).get("name", "")), 
		"mob_key": str(_11.get("mob_key", "")), 
		"mode": int(_11.get("mode", Modules.PartyLootMode.Personal)), 
		"items": _11.get("items", []).duplicate(true)
	})


	while loot_log.size() > _offb235ea:
		loot_log.remove_at(0)



func apply_ready(_13: Dictionary) -> void :
	var _14: String = str(_13.get("member_id", ""))


	match int(_13.get("state", Modules.PartyReadyState.Start)):
		Modules.PartyReadyState.Start:
			ready_check = {
				"expires_at_ms": Time.get_ticks_msec() + int(_13.get("expires_in_ms", 0)), 
				"leader_id": _14
			}


			for _15 in members:
				members[_15].ready = _o0deb74d9 if _15 == _14 else READY_UNANSWERED

		Modules.PartyReadyState.Ready:
			set_ready(_14, _o0deb74d9)

		Modules.PartyReadyState.NotReady:
			set_ready(_14, _o439d4cbd)



func apply_create(_16: Dictionary) -> void :
	id = ""
	leader_id = str(_16.get("owner", ""))
	experience_share = _16.get("experience_share", false)
	loot_mode = Modules.PartyLootMode.FreeForAll if _16.get("loot_share", false) else Modules.PartyLootMode.Personal

	members = {}
	order.clear()


	for _17 in _16.get("members", []):
		add_legacy_member(str(_17))

	in_party = members.size() >= 1


func apply_legacy_add(_18: String) -> void :

	if _18.is_empty():
		return

	add_legacy_member(_18)

	in_party = members.size() >= 1



func apply_legacy_remove(_19: String) -> void :

	if _19 == Modules.DISPLAY_NAME or _19 == leader_id:
		clear_party()
		return

	members.erase(_19)
	order.erase(_19)


func add_legacy_member(_20: String) -> void :

	if members.has(_20):
		return

	members[_20] = {
		"id": _20, 
		"name": _20, 
		"level": 0, 
		"health": 0, 
		"max_health": 0, 
		"location": "", 
		"flags": 0, 
		"joined_at": 0, 
		"ready": READY_UNANSWERED
	}

	order.append(_20)






func set_ready(_21: String, _22: int) -> void :

	if not members.has(_21):
		return

	members[_21].ready = _22






func _oc3b0dcdd() -> bool:
	return not ready_check.is_empty() and Time.get_ticks_msec() < int(ready_check.get("expires_at_ms", 0))





func _o9d4df972() -> void :
	ready_check.clear()


	for _23 in members:
		members[_23].ready = READY_UNANSWERED

	emit_changed()






func is_leader() -> bool:
	return in_party and leader_id == Modules.USERNAME


func _o4513696d(_24: String) -> bool:
	return members.has(_24)


func _o52722c65(_25: String) -> Dictionary:
	return members.get(_25, {})


func _o8504f753() -> Array:
	var _26: Array = []


	for _27 in order:
		if members.has(_27):
			_26.append(members[_27])

	return _26


func _o09ac4ba7() -> String:
	return str(_o52722c65(leader_id).get("name", ""))


func _o33d7385a(_28: String) -> bool:

	return int(_o52722c65(_28).get("flags", 0)) & Modules.PartyFlag.Eligible != 0



func failed_gate(_29: String) -> int:
	var _30: int = int(_o52722c65(_29).get("flags", 0))


	for _31 in _o37c5c88a:
		if _30 & _31 == 0:
			return _31


	return 0








func _o849a12dc(_32: String) -> String:

	if not experience_share:
		return tr("P_SHIELD_OFF")

	var _33: int = failed_gate(_32)


	if _33 == 0:
		return tr("P_SHIELD_SHARING")



	return tr("P_SHIELD_NOT_SHARING") % tr(str(_oc7f98bbe.get(_33, "P_GATE_RANGE")))














func _o27576706(_34: Dictionary) -> String:
	var _35: int = int(_34.get("flags", 0))
	var _36: String = str(_34.get("location", ""))



	if _35 == 0 or _35 & Modules.PartyFlag.SameInstance != 0:


		return tr(_36)


	if _35 & Modules.PartyFlag.InRealm != 0:
		return tr("P_STATUS_REALM")

	return tr("P_TRACKER_ELSEWHERE")








static func _oda5e8c31(_37: int) -> String:

	if _37 < 0 or _37 >= _o88fcf37f.size():
		return _o88fcf37f[Modules.PartyLootMode.Personal]

	return _o88fcf37f[_37]




func _o01934b97() -> Vector2i:
	var _38: float = float(StateHub.skills.combat_level)

	return Vector2i(int(ceil(_38 * _o0299c767)), 
		mini(int(floor(_38 * _o1b1b019b)), _o3bd184b8))


func clear_party() -> void :
	in_party = false
	id = ""
	leader_id = ""
	experience_share = false
	loot_mode = Modules.PartyLootMode.Personal

	members.clear()
	order.clear()
	loot_log.clear()
	ready_check.clear()



func clear() -> void :
	clear_party()

	emit_changed()
