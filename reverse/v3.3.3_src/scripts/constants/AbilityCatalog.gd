class_name AbilityCatalog



























const _o021ceec4: int = 3


const _o89855627: int = 5







const _obf00418a: float = 0.05







const _o7ac13cc1: float = 0.001



const EMPTY: Dictionary = {}





const _o8243f900: Array = ["ACTIVE_TARGETED", "ACTIVE_AIMED", "ACTIVE_AOE_GROUND", "ACTIVE_CHANNELED"]














const _o6b44bde9: Dictionary = {}

const _o0a48137e: Dictionary = {
	"cleaving_strike": {"shape": "cone", "half_angle": 1.047}, 
	"shield_bash": {"shape": "cone", "half_angle": 0.523}, 
	"phantom_volley": {"shape": "cone", "half_angle": 0.785}, 
	"execute": {"shape": "cone", "half_angle": 0.785}, 
	"precise_strike": {"shape": "line", "width": 1.0, "length_mode": "fixed"}, 
	"double_tap": {"shape": "line", "width": 1.0, "length_mode": "fixed", "reach_source": "cast"}, 
	"cyclone": {"shape": "line", "width": 1.0, "length_mode": "fixed", "reach_source": "cast"}, 
	"cryostasis": {"shape": "line", "width": 1.0, "length_mode": "fixed", "reach_source": "cast"}
}



const _off62db59: Dictionary = {
	"HEALTH_STAMINA": Modules.AbilityBranch.HealthStamina, 
	"MELEE": Modules.AbilityBranch.Melee, 
	"ARCHERY": Modules.AbilityBranch.Archery, 
	"MAGIC": Modules.AbilityBranch.Magic, 
	"WAYFARER": Modules.AbilityBranch.Wayfarer
}





















const _o7dad7096: Dictionary = {

	Modules.AbilityBranch.HealthStamina: {
		"cell_w": 60, "cell_h": 60, 
		"tier_rows": [4, 3, 2, 1, 0], 
		"positions": {

			"inner_flame": {"col": 0, "row": 0}, 
			"too_angry_to_die": {"col": 2, "row": 0}, 
			"eternal_vigil": {"col": 4, "row": 0}, 

			"breakthrough_charge": {"col": 0, "row": 1}, 
			"adrenaline_surge": {"col": 2, "row": 1}, 
			"full_sprint": {"col": 4, "row": 1}, 

			"turtle_mode": {"col": 1, "row": 2}, 
			"defensive_stance": {"col": 3, "row": 2}, 

			"trail_rations": {"col": 1, "row": 3}, 
			"health_regen": {"col": 2, "row": 3}, 
			"stamina_regen": {"col": 3, "row": 3}, 

			"vitality": {"col": 1, "row": 4}, 
			"endurance": {"col": 3, "row": 4}
		}
	}, 


	Modules.AbilityBranch.Melee: {
		"cell_w": 60, "cell_h": 60, 
		"tier_rows": [4, 3, 2, 1, 0], 
		"positions": {

			"war_cry": {"col": 2, "row": 0}, 

			"execute": {"col": 1, "row": 1}, 
			"shield_bash": {"col": 2, "row": 1}, 
			"bulwark": {"col": 3, "row": 1}, 

			"precise_strike": {"col": 0, "row": 2}, 
			"sundering": {"col": 1, "row": 2}, 
			"cleaving_strike": {"col": 3, "row": 2}, 
			"berserk": {"col": 4, "row": 2}, 

			"spear_mastery": {"col": 1, "row": 3}, 
			"blunt_mastery": {"col": 2, "row": 3}, 
			"slash_mastery": {"col": 3, "row": 3}, 

			"archery_defense": {"col": 1, "row": 4}, 
			"steady_hand": {"col": 3, "row": 4}
		}
	}, 



	Modules.AbilityBranch.Archery: {
		"cell_w": 60, "cell_h": 60, 
		"tier_rows": [4, 3, 2, 1, 0], 
		"positions": {

			"rangers_vision": {"col": 0, "row": 0}, 
			"phantom_volley": {"col": 3, "row": 0}, 

			"pinning_shot": {"col": 0, "row": 1}, 
			"predators_mark": {"col": 1, "row": 1}, 
			"caltrops": {"col": 3, "row": 1}, 

			"double_tap": {"col": 0, "row": 2}, 
			"marksmans_edge": {"col": 1, "row": 2}, 
			"quickdraw": {"col": 2, "row": 2}, 
			"cripple": {"col": 3, "row": 2}, 

			"aimed_shot": {"col": 0, "row": 3}, 
			"hunters_mark": {"col": 3, "row": 3}, 

			"magic_defense": {"col": 0, "row": 4}, 
			"steady_aim": {"col": 3, "row": 4}
		}
	}, 


	Modules.AbilityBranch.Magic: {
		"cell_w": 60, "cell_h": 60, 
		"tier_rows": [4, 3, 2, 1, 0], 
		"positions": {

			"arcane_convergence": {"col": 2, "row": 0}, 

			"frost_armour": {"col": 0, "row": 1}, 
			"stone_armour": {"col": 1, "row": 1}, 
			"wind_armour": {"col": 3, "row": 1}, 
			"flame_armour": {"col": 4, "row": 1}, 

			"cryostasis": {"col": 0, "row": 2}, 
			"tectonic_rupture": {"col": 1, "row": 2}, 
			"spell_resonance": {"col": 2, "row": 2}, 
			"cyclone": {"col": 3, "row": 2}, 
			"conflagration": {"col": 4, "row": 2}, 

			"hydromancy": {"col": 0, "row": 3}, 
			"geomancy": {"col": 1, "row": 3}, 
			"aeromancy": {"col": 3, "row": 3}, 
			"pyromancy": {"col": 4, "row": 3}, 

			"melee_defense": {"col": 1, "row": 4}, 
			"mana_spark": {"col": 3, "row": 4}
		}
	}, 


	Modules.AbilityBranch.Wayfarer: {
		"cell_w": 60, "cell_h": 60, 
		"tier_rows": [0], 
		"positions": {

			"dash": {"col": 0, "row": 0}
		}
	}
}










static func get_entry(_0: String) -> Dictionary:
	return Utils._o8051c615(_0)


static func _o541086e5(_1: String) -> bool:
	var _2: Array = Utils.ability_definitions.get("abilities", [])

	for _3 in _2:
		if _3.get("key", "") == _1:
			return true

	return false








static func get_display_name(_4: String) -> String:
	var _5: String = "description:ability." + _4 + ".name"
	var _6: String = TranslationServer.translate(_5)

	if _6 == _5:
		return get_entry(_4).get("name", _4)

	return _6





static func _o7ada88b0(_7: String) -> bool:
	return get_entry(_7).get("type", "PASSIVE") == "PASSIVE"




static func _o4be20cc2(_8: String) -> int:
	return int(get_entry(_8).get("castRange", Modules._o9e538697.MAX_ABILITY_CAST_RANGE))







static func _o0f8693a4(_9: String) -> float:
	return _o4be20cc2(_9) - _obf00418a









static func _o53a079af(_10: String, _11: Vector2, _12: Vector2) -> Vector2:
	return _11 + (_12 - _11).limit_length(_o0f8693a4(_10))







static func _o58006fea(_13: String, _14: Vector2, _15: Vector2) -> bool:
	return _14.distance_to(_15) <= _o0f8693a4(_13) + _o7ac13cc1









static func _obcb0082a(_16: String) -> int:


	if _o0a48137e.get(_16, EMPTY).get("reach_source", "") == "cast":
		return _o4be20cc2(_16)

	var _17: Dictionary = get_entry(_16)
	var _18: int = int(_17.get("range", 0))

	return _18 if _18 > 0 else _o4be20cc2(_16)








static func _o926c6b47(_19: String) -> bool:
	return get_entry(_19).get("type", "PASSIVE") == "ACTIVE_AIMED"










static func _o4813fc0a(_20: String) -> int:
	return _o6b44bde9.get(_20, AimReticle.SnapPolicy.COMBAT)







static func _oce655e83(_21: String) -> Dictionary:
	return _o0a48137e.get(_21, EMPTY)









static func _o305f7f4b(_22: String) -> bool:
	var _23: Array = get_entry(_22).get("weapons", [])

	if _23.is_empty():
		return true


	var _24: GameBase = Engine.get_main_loop().current_scene as GameBase


	if _24 == null or _24.player == null:
		return true

	var _25: Equipment = _24.player.animation.equipments[Modules.Equipment.Weapon]

	return _25 != null and _25._o0269b6b3 in _23










static func _o73a9dbde(_26: String) -> int:

	var _27: GameBase = Engine.get_main_loop().current_scene as GameBase

	if _27 == null or _27.interface == null or _27.interface.hotbar == null:
		return 0

	return _27.interface.hotbar._o73a9dbde(_26)






static func cast(_28: String) -> void :
	var _29: String = get_entry(_28).get("type", "PASSIVE")

	if _29 == "PASSIVE":
		return

	if _29 == "ACTIVE_TOGGLE":
		Network.send(Packets.Ability, Opcodes.Ability.Toggle, {"key_string" = _28})
		return











	if _o73a9dbde(_28) > 0:
		var _30: GameBase = Engine.get_main_loop().current_scene as GameBase

		if _30 != null:
			_30.interface.chatbox._o469bd163({
				"source": "SERVER", 
				"message": "abilities:ON_COOLDOWN", 
				"colour": "FFFFFF", 
				"chat_type": Modules.ChatType.Game, 
				"target": ""
			})

		return







	if not _o305f7f4b(_28):
		Network.send(Packets.Ability, Opcodes.Ability.Use, {
			"key_string" = _28, 
			"target_x_double" = 0.0, 
			"target_y_double" = 0.0
		})

		return



	if _29 in _o8243f900:
		if Cursor.armed_ability == _28:
			Cursor._oea6bfba3()
		else:
			Cursor._ofa757f41(_28)

		return




	var _31: GameBase = Engine.get_main_loop().current_scene as GameBase


	if _31 != null and _31.player != null:
		_31.player.movement_controller.send_position_immediately(true)

	Network.send(Packets.Ability, Opcodes.Ability.Use, {
		"key_string" = _28, 
		"target_x_double" = 0.0, 
		"target_y_double" = 0.0
	})






static func get_cost(_32: String) -> int:
	return get_entry(_32).get("cost", 1)






static func _o1b466b4e(_33: String) -> int:
	return get_entry(_33).get("maxRank", _o89855627)





static func _ob773e441(_34: String) -> int:
	return int(get_entry(_34).get("freeRanks", 0))









static func _o1227e79c(_35: Dictionary, _36: bool) -> Dictionary:
	if not _36:
		return _35.duplicate()

	var _37: Dictionary = {}

	for _38 in Utils.ability_definitions.get("abilities", []):
		var _39: String = _38.get("key", "")
		var _40: int = mini(int(_35.get(_39, 0)) + _ob773e441(_39), _o1b466b4e(_39))

		if _40 > 0:
			_37[_39] = _40

	return _37






static func get_branch(_41: String) -> int:
	var _42: String = get_entry(_41).get("branch", "HEALTH_STAMINA")

	return _off62db59.get(_42, Modules.AbilityBranch.HealthStamina)







static func _o54d26612(_43: int) -> bool:
	return _o7dad7096.get(_43, {}).get("tier_rows", []).size() > 0







static func _o119712dd(_44: int) -> Array:
	var _45: Dictionary = _o7dad7096.get(_44, {})

	return _45.get("tier_rows", []) if _o54d26612(_44) else _45.get("tier_cols", [])






static func _o7c1055f7(_46: int) -> Vector2:
	var _47: Dictionary = _o7dad7096.get(_46, {})

	return Vector2(_47.get("cell_w", 50), _47.get("cell_h", 46))







static func _o7f7cc0d2(_48: int) -> int:
	var _49: Dictionary = _o7dad7096.get(_48, {})
	var _50: Dictionary = _49.get("positions", {})
	var _51: bool = _o54d26612(_48)
	var _52: int = 0

	for _53 in _50.values():
		var _54: int = _53.get("col", 0) if _51 else _53.get("row", 0)

		if _54 > _52:
			_52 = _54

	return _52 + 1









static func _oa5fe3b43(_55: int, _56: int, _57: int) -> String:
	var _58: Dictionary = _o7dad7096.get(_55, {})
	var _59: Dictionary = _58.get("positions", {})
	var _60: bool = _o54d26612(_55)

	for _61 in _59:
		var _62: Dictionary = _59[_61]

		if _60:
			if _62.get("row", -1) == _56 and _62.get("col", -1) == _57:
				return _61
		else:
			if _62.get("col", -1) == _56 and _62.get("row", -1) == _57:
				return _61

	return ""





static func _o9edf3305(_63: int) -> Dictionary:
	return _o7dad7096.get(_63, {})





static func _oc711282b(_64: int) -> Array:
	var _65: Array = []
	var _66: Array = Utils.ability_definitions.get("abilities", [])

	for _67 in _66:
		var _68: String = _67.get("branch", "HEALTH_STAMINA")

		if _off62db59.get(_68, -1) == _64:
			_65.append([_67.get("key", ""), _67])

	return _65
