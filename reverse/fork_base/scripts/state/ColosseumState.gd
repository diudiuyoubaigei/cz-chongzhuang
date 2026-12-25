class_name ColosseumState

extends GameState















var profile_loaded: bool = false


var completions: int = 0


var best_laurels: int = 0
var best_party_laurels: int = 0



var best_wave: int = 0
var best_peril: int = 0
var fastest_clear: int = 0


var veteran_required: int = _offbcdb9d
var champion_required: int = _o69e99085


var _o88aeac62: Array[int] = [0, 0, 0, 0]


var selected_class: int = Modules.ColosseumClass.None


var runs_left: int = 0
var daily_runs: int = 0


var learner: bool = false


var best_act: int = 1





var run: Dictionary = {}



var draft: Dictionary = {}






var hub: Dictionary = {}



var _o73f50fb1: Dictionary = {}



var _o69b0fb4b: Array = []



var _o5f300236: int = 0



var _o5142948e: Dictionary = {}




var heal_shares: Dictionary = {}



var _o1bbde3bb: Dictionary = {}



var result: Dictionary = {}


var spectate_instances: Array = []



var break_ends_ms: int = 0



var wave_ends_ms: int = 0



var _oe74a7bdf: bool = false







const _oe5ebd9c8: Array[String] = [
	"SWIFT", "RELENTLESS", "BLOODLETTING", "BRUTAL", "SWARM", "LEGION", "SCORCHED_EARTH", "HOURGLASS", "FAMINE"
]



const _o608e5223: Array[String] = ["NONE", "WARRIOR", "MAGE", "RANGER"]



const _o238beca1: Array[String] = [
	"TOKEN_BOUNTY", "TOKEN_HUNTER", "REGENERATION", "IRON_SKIN", "KEEN_EDGE", "FLAME_WARD", "FROST_WARD", 
	"VENOM_WARD", "SWIFT_FEET", "VAMPIRE_FANG", "SECOND_WIND", "LAUREL_WREATH", "GLUTTON", "BULWARK", 
	"BERSERKER", "GAMBLERS_CURSE", "BLOOD_PACT", "STUN_WARD", "VITALITY", "ENDURANCE", "TOO_ANGRY_TO_DIE", 
	"FLURRY", "QUICKENING", "OVERCHARGE", "DAREDEVIL", "HAWKEYE", "MOMENTUM", "SPIKED_HIDE"
]


const _oae49da16: Array[String] = ["COMMON", "RARE", "LEGENDARY", "DIVINE"]



const _o2f5d7f59: Array[String] = ["NONE", "BLOOD_MOON", "FOG", "BOUNTY", "SUPPLY_DROP", "FRENZY", "SIEGE"]


const _obbf3c098: Array[String] = ["NORMAL", "VETERAN", "CHAMPION"]


const _obe9b1977: Array[String] = [
	"COLOSSEUM_OUTCOME_COMPLETED", "COLOSSEUM_OUTCOME_CASHED_OUT", "COLOSSEUM_OUTCOME_DEFEATED", 
	"COLOSSEUM_OUTCOME_FORFEITED"
]


const _obaf548c2: Dictionary = {
	Modules.Skills.Strength: "COLOSSEUM_AXIS_STRENGTH", 
	Modules.Skills.Archery: "COLOSSEUM_AXIS_ARCHERY", 
	Modules.Skills.Magic: "COLOSSEUM_AXIS_MAGIC", 
	Modules.Skills.Accuracy: "COLOSSEUM_AXIS_ACCURACY", 
	Modules.Skills.Defense: "COLOSSEUM_AXIS_DEFENSE", 
	Modules.Skills.Health: "COLOSSEUM_AXIS_HEALTH", 
	Modules.Skills.Divinity: "COLOSSEUM_AXIS_DIVINITY"
}


const RANK_NUMERALS: Array[String] = ["", "I", "II", "III"]


const _oee1c6d7d: Array[String] = ["misc:COLOSSEUM_WAVE_CLEARED", "misc:COLOSSEUM_ACT_CLEARED"]


const _oa66d025e: int = -1


const _offbcdb9d: int = 1
const _o69e99085: int = 5






signal hub_requested


signal hub_shown_changed









func apply(_0: Dictionary) -> void :
	match _0.opcode:
		Opcodes.Minigame.Update:
			apply_update(_0)
		Opcodes.Minigame.Draft:
			draft = {
				"drafter": _0.drafter, 
				"drafter_name": _0.drafter_name, 
				"yours": _0.yours, 
				"offers": _0.offers
			}
		Opcodes.Minigame.Hub:
			apply_hub(_0)
		Opcodes.Minigame.Profile:
			apply_profile(_0)
		Opcodes.Minigame.Result:
			result = {
				"outcome": _0.outcome, 
				"tokens": _0.tokens, 
				"laurels": _0.laurels, 
				"waves": _0.waves, 
				"kills": _0.kills, 
				"peril": _0.peril, 
				"seconds": _0.seconds, 
				"class": _0["class"], 
				"boons": _0.boons, 
				"spent": _0.spent
			}
			run = {}
			draft = {}
			hub = {}
			_o73f50fb1 = {}
			_o69b0fb4b = []
			_o5f300236 = 0
			_o5142948e = {}
			heal_shares = {}
			_o1bbde3bb = {}
			break_ends_ms = 0
			wave_ends_ms = 0
		Opcodes.Minigame.Spectate:
			spectate_instances = _0.instances

	emit_changed()





func apply_update(_1: Dictionary) -> void :
	if _1.phase == Modules.ColosseumPhase.Ended:
		run = {}
		draft = {}
		hub = {}
		_o73f50fb1 = {}
		_o69b0fb4b = []
		_o5f300236 = 0
		_o5142948e = {}
		heal_shares = {}
		_o1bbde3bb = {}
		break_ends_ms = 0
		wave_ends_ms = 0

		return

	var _2: bool = _1.get("fallen", false)


	_o73f50fb1 = {} if _2 else _1.levels.duplicate()
	_o69b0fb4b = [] if _2 else _1.axes.duplicate()
	_o5f300236 = 0 if _2 else int(_1.get("point_levels", 0))
	_o5142948e = {} if _2 else _1.get("spell_levels", {}).duplicate()
	heal_shares = {} if _2 else _1.get("heal_shares", {}).duplicate()
	_o1bbde3bb = {} if _2 else _1.get("effective_levels", {}).duplicate()


	_oec2f3da9(int(_1.get("wave_seconds", _oa66d025e)) if _1.phase == Modules.ColosseumPhase.Combat else _oa66d025e)

	run = {
		"participant": _1.participant, 
		"fallen": _2, 
		"practice": _1.practice, 
		"phase": _1.phase, 
		"wave": _1.wave, 
		"max_waves": _1.max_waves, 
		"act": _1.act, 
		"environment": _1.environment, 
		"difficulty": _1.difficulty, 
		"peril": _1.peril, 
		"tokens": _1.tokens, 
		"laurels": _1.laurels, 
		"streak": _1.streak, 
		"intermission": _1.intermission, 
		"mutator": _1.mutator, 
		"class": _1["class"], 
		"points": _1.points, 
		"modifiers": _1.modifiers, 
		"boons": _1.boons
	}


	if _1.phase != Modules.ColosseumPhase.Intermission:
		draft = {}
		hub = {}
		break_ends_ms = 0

		return

	_oe28644e7(int(_1.intermission))

	if not _1.draft_pending:
		draft = {}




func apply_hub(_3: Dictionary) -> void :
	hub = {
		"seconds": _3.seconds, 
		"tokens": _3.tokens, 
		"points": _3.points, 
		"ready": _3.ready, 
		"rerolled": _3.rerolled, 
		"fallen": _3.fallen, 
		"ready_count": _3.ready_count, 
		"alive_count": _3.alive_count, 
		"levels": _3.levels, 
		"axes": _3.axes, 
		"offer": _3.offer, 
		"alchemist": _3.alchemist, 
		"general": _3.general, 
		"point_price": _3.point_price, 
		"revive_price": _3.revive_price, 
		"reroll_price": _3.reroll_price, 
		"point_levels": _3.get("point_levels", 0)
	}

	_o73f50fb1 = _3.levels.duplicate()
	_o69b0fb4b = _3.axes.duplicate()
	_o5f300236 = int(_3.get("point_levels", 0))

	_oe28644e7(int(_3.seconds))





func _oec2f3da9(_4: int) -> void :

	if _4 < 0:
		wave_ends_ms = 0

		return

	wave_ends_ms = Time.get_ticks_msec() + _4 * 1000


func _o0eb233cd() -> int:
	return maxi(0, wave_ends_ms - Time.get_ticks_msec())


func _o26dbc54b() -> bool:
	return wave_ends_ms > 0




func _oe28644e7(_5: int) -> void :
	break_ends_ms = Time.get_ticks_msec() + _5 * 1000


func _o0572a043() -> int:
	return maxi(0, break_ends_ms - Time.get_ticks_msec())




func apply_profile(_6: Dictionary) -> void :
	profile_loaded = true
	completions = _6.completions
	best_laurels = _6.best_laurels
	best_party_laurels = _6.best_party_laurels
	best_wave = _6.best_wave
	best_peril = _6.best_peril
	fastest_clear = _6.fastest_clear
	veteran_required = _6.veteran_required
	champion_required = _6.champion_required
	_o88aeac62 = [0, _6.warrior_completions, _6.mage_completions, _6.ranger_completions]
	selected_class = _6["class"]
	runs_left = _6.runs_left
	daily_runs = _6.daily_runs
	learner = _6.learner
	best_act = maxi(1, _6.best_act)


func _o805e272b() -> void :
	hub_requested.emit()




func _o42500e34(_7: bool) -> void :

	if _oe74a7bdf == _7:
		return

	_oe74a7bdf = _7

	hub_shown_changed.emit()


func _oc9551021() -> void :
	result = {}

	emit_changed()



func clear() -> void :
	run = {}
	draft = {}
	hub = {}
	_o73f50fb1 = {}
	_o69b0fb4b = []
	_o5f300236 = 0
	_o5142948e = {}
	heal_shares = {}
	_o1bbde3bb = {}
	result = {}
	spectate_instances = []
	_oe74a7bdf = false
	break_ends_ms = 0
	wave_ends_ms = 0

	profile_loaded = false
	completions = 0
	best_laurels = 0
	best_party_laurels = 0
	best_wave = 0
	best_peril = 0
	fastest_clear = 0
	veteran_required = _offbcdb9d
	champion_required = _o69e99085
	_o88aeac62 = [0, 0, 0, 0]
	selected_class = Modules.ColosseumClass.None
	runs_left = 0
	daily_runs = 0
	learner = false
	best_act = 1

	emit_changed()





func _o94f11a75(_8: String) -> float:
	return float(heal_shares[_8]) if _8 in heal_shares else -1.0


func _ocec188a3() -> bool:
	return not run.is_empty()


func _odfcd3ae6() -> bool:
	return _ocec188a3() and run.phase == Modules.ColosseumPhase.Intermission



func _o6f7eabf6() -> bool:
	return _ocec188a3() and not run.get("fallen", false)


func _oa6d15260() -> bool:
	return _ocec188a3() and run.participant



func _o86cb2269() -> bool:
	return _oa6d15260() and not run.get("fallen", false)


func _o35459ac9() -> bool:
	return _odfcd3ae6() and _oa6d15260() and not hub.is_empty()




func _o2335fb9f() -> bool:
	return _o86cb2269() and int(run["class"]) != Modules.ColosseumClass.None



func _o4eb66b6b() -> bool:
	return _o2335fb9f() and not _o5142948e.is_empty()



func _ocacde530() -> int:
	if _o35459ac9():
		return int(hub.points)

	return int(run.get("points", 0))




func _of556b47f(_9: String) -> bool:
	var _10: String = _9.get_slice("\n", 0).get_slice(";", 0)

	return _10 in _oee1c6d7d


func _o18f7ba0d() -> bool:
	return not draft.is_empty() and draft.yours



func _o01b4038a() -> bool:
	return _o18f7ba0d() and not draft.get("offers", []).is_empty()





func _oeb164937(_11: int) -> int:
	match _11:
		Modules.ColosseumDifficulty.Veteran:
			return veteran_required
		Modules.ColosseumDifficulty.Champion:
			return champion_required

	return 0




func _o2e8cb606(_12: int) -> bool:
	return completions >= _oeb164937(_12)




func _o3e63c3fb(_13: int) -> String:
	if _13 < 0 or _13 >= _obbf3c098.size():
		return _obbf3c098[0]

	return _obbf3c098[_13]




func _o443a4b27(_14: int) -> String:
	if _14 < 0 or _14 >= _oe5ebd9c8.size():
		return "COLOSSEUM_MODIFIER_UNKNOWN"

	return "COLOSSEUM_MODIFIER_" + _oe5ebd9c8[_14]





func _o81640592(_15: int, _16: int) -> String:
	if _15 < 0 or _15 >= _oe5ebd9c8.size():
		return "COLOSSEUM_MODIFIER_UNKNOWN"

	return "COLOSSEUM_MODIFIER_" + _oe5ebd9c8[_15] + "_" + str(clampi(_16, 1, RANK_NUMERALS.size() - 1))





func _o5f4a4a0a(_17: int, _18: int) -> String:
	return tr(_o443a4b27(_17)) + " " + RANK_NUMERALS[clampi(_18, 1, RANK_NUMERALS.size() - 1)]




func _ocea186e2(_19: int) -> String:
	if _19 < 0 or _19 >= _o608e5223.size():
		return "COLOSSEUM_CLASS_NONE"

	return "COLOSSEUM_CLASS_" + _o608e5223[_19]




func _o6a568388(_20: int) -> String:
	if _20 < 0 or _20 >= _o238beca1.size():
		return "COLOSSEUM_BOON_UNKNOWN"

	return "COLOSSEUM_BOON_" + _o238beca1[_20]




func _obf72e9e1(_21: int) -> String:
	if _21 < 0 or _21 >= _oae49da16.size():
		return "COLOSSEUM_RARITY_COMMON"

	return "COLOSSEUM_RARITY_" + _oae49da16[_21]




func _o5c4e42f0(_22: int) -> String:
	if _22 < 0 or _22 >= _o2f5d7f59.size():
		return "COLOSSEUM_MUTATOR_NONE"

	return "COLOSSEUM_MUTATOR_" + _o2f5d7f59[_22]




func _obd1c7996(_23: String) -> String:
	return "COLOSSEUM_SHOP_" + _23.to_upper()




func _obfdf3e85(_24: int) -> String:
	return _obaf548c2.get(_24, "")




func _oafdbfe9e(_25: int) -> String:
	if _25 < 0 or _25 >= _obe9b1977.size():
		return _obe9b1977[2]

	return _obe9b1977[_25]
