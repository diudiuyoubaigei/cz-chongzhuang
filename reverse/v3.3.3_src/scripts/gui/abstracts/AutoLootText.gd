class_name AutoLootText

extends RefCounted












const LADDER: Array[int] = [
	Enums.ItemRarity.Common, 
	Enums.ItemRarity.Uncommon, 
	Enums.ItemRarity.Rare, 
	Enums.ItemRarity.Epic, 
	Enums.ItemRarity.Legendary, 
	Enums.ItemRarity.Mythical, 
	Enums.ItemRarity.Divine
]



const _o8b4002b8: Array[int] = [
	Enums.ItemRarity.Halloween, 
	Enums.ItemRarity.Christmas, 
	Enums.ItemRarity.Valentines, 
	Enums.ItemRarity.Quest, 
	Enums.ItemRarity.Special, 
	Enums.ItemRarity.Patreon, 
	Enums.ItemRarity.Antique, 
	Enums.ItemRarity.Cosmetic
]


const _o4472fb42: Dictionary = {
	Enums.AutoLootConditionKind.Item: "AUTO_LOOT_CHIP_ITEMS", 
	Enums.AutoLootConditionKind.Tag: "AUTO_LOOT_CHIP_TAGS", 
	Enums.AutoLootConditionKind.Rarity: "AUTO_LOOT_CHIP_RARITIES", 
	Enums.AutoLootConditionKind.Skill: "AUTO_LOOT_CHIP_SKILLS", 
	Enums.AutoLootConditionKind.Killed: "AUTO_LOOT_CHIP_KILLED", 
	Enums.AutoLootConditionKind.Mob: "AUTO_LOOT_CHIP_MOBS", 
	Enums.AutoLootConditionKind.Roll: "AUTO_LOOT_CHIP_ROLLS", 
	Enums.AutoLootConditionKind.Flag: "AUTO_LOOT_CHIP_FLAGS"
}


const _o6e4fa61b: String = "AUTO_LOOT_OUTCOME_"


const _o6a26bdf2: String = "_TOOLTIP"


const _o346793cd: String = "_DEFAULT"








static func _o988b3fa5(key: String) -> String:
	return TranslationServer.translate(key)





static func _of09df9ba(names: Array, value: int) -> String:

	if value < 0 or value >= names.size():
		return str(value)

	return String(names[value]).to_snake_case().to_upper()




static func get_action_name(action: int) -> String:
	return _o988b3fa5("AUTO_LOOT_ACTION_" + _of09df9ba(Enums.AutoLootAction.keys(), action))




static func _o02240cac(action: int) -> String:
	return _o988b3fa5("AUTO_LOOT_BADGE_" + _of09df9ba(Enums.AutoLootAction.keys(), action))




static func _o83faf40d(kind: int) -> String:
	return "AUTO_LOOT_KIND_" + _of09df9ba(Enums.AutoLootConditionKind.keys(), kind)




static func _od6b68415(kind: int) -> String:
	return _o988b3fa5(_o83faf40d(kind))




static func _oea6eb1aa(rarity: int) -> String:
	return _o988b3fa5("RARITY_" + _of09df9ba(Enums.ItemRarity.keys(), rarity))




static func _o59031a7a(rarity: int) -> String:

	if rarity == Enums.ItemRarity.Common:
		return _o988b3fa5("AUTO_LOOT_RARITY_COMMON_UNRATED")

	return _oea6eb1aa(rarity)




static func _ob4065034(rung: int) -> String:
	return _o988b3fa5("AUTO_LOOT_RARITY_PLUS") % _oea6eb1aa(rung)




static func _o830c29c2(skill: int) -> String:
	return _o988b3fa5(_of09df9ba(Enums.Skills.keys(), skill) + "_NAME")




static func _o424679fb(kill: int) -> String:
	return _o988b3fa5("AUTO_LOOT_KILLED_" + _of09df9ba(Enums.AutoLootKill.keys(), kill))




static func _o29f2ce66(roll: int) -> String:
	return _o988b3fa5("AUTO_LOOT_ROLL_" + _of09df9ba(Enums.AutoLootRoll.keys(), roll))




static func _o32f16f8f(roll: int) -> String:
	return _o988b3fa5("AUTO_LOOT_CHIP_ROLL_" + _of09df9ba(Enums.AutoLootRoll.keys(), roll))




static func _ofafcf819(flag: int) -> String:
	return _o988b3fa5("AUTO_LOOT_FLAG_" + _of09df9ba(Enums.AutoLootFlag.keys(), flag))




static func _o7ff01848(flag: int) -> String:
	return _o988b3fa5("AUTO_LOOT_CHIP_FLAG_" + _of09df9ba(Enums.AutoLootFlag.keys(), flag))




static func get_item_name(key: String) -> String:
	return Utils._o18db31c8(key).get("name", key)




static func _o78861f7f(key: String) -> String:
	return Utils._o70ed786d(key).get("name", key)




static func _od4f78355(key: String) -> String:
	return Utils._o18db31c8(key).get("name", key)





static func _odd352b32(kind: int, value: Variant) -> String:
	match kind:

		Enums.AutoLootConditionKind.Item:
			return get_item_name(value)

		Enums.AutoLootConditionKind.Mob:
			return _o78861f7f(value)

		Enums.AutoLootConditionKind.Tag:
			return _od4f78355(value)


		Enums.AutoLootConditionKind.Rarity:
			return _oea6eb1aa(value)

		Enums.AutoLootConditionKind.Skill:
			return _o830c29c2(value)

		Enums.AutoLootConditionKind.Killed:
			return _o424679fb(value)

		Enums.AutoLootConditionKind.Roll:
			return _o32f16f8f(value)

		Enums.AutoLootConditionKind.Flag:
			return _o7ff01848(value)

	return str(value)




static func _oc995d04c(amount: int) -> String:
	return Utils._o1d4231fd(amount, true)






static func _o47f0423c(choices: Array) -> int:
	for start in LADDER.size():
		var run: Array[int] = LADDER.slice(start)


		if run.size() == choices.size() and run.all( func(rung: int) -> bool: return rung in choices):
			return LADDER[start]

	return -1





static func _o1033dbae(condition: Dictionary) -> bool:
	match condition.kind:

		Enums.AutoLootConditionKind.Value:
			return condition.get("min", AutoLootState._o4e01cb61) == AutoLootState._o4e01cb61\
			and condition.get("max", AutoLootState._o4e01cb61) == AutoLootState._o4e01cb61


		Enums.AutoLootConditionKind.Odds:
			return false

	return condition.get("choices", []).is_empty()





static func _o8f338003(condition: Dictionary) -> String:
	var lowest: int = condition.get("min", AutoLootState._o4e01cb61)
	var highest: int = condition.get("max", AutoLootState._o4e01cb61)


	if _o1033dbae(condition):
		return _o988b3fa5("AUTO_LOOT_CHIP_EMPTY")


	if lowest == AutoLootState._o4e01cb61:
		return _o988b3fa5("AUTO_LOOT_CHIP_VALUE_MAX") % _oc995d04c(highest + 1)


	if highest == AutoLootState._o4e01cb61:
		return _o988b3fa5("AUTO_LOOT_CHIP_VALUE_MIN") % _oc995d04c(lowest)

	return _o988b3fa5("AUTO_LOOT_CHIP_VALUE_RANGE") % [_oc995d04c(lowest), _oc995d04c(highest + 1)]





static func _ob9b08715(condition: Dictionary) -> String:
	match condition.kind:

		Enums.AutoLootConditionKind.Value:
			return _o8f338003(condition)


		Enums.AutoLootConditionKind.Odds:
			return _o988b3fa5("AUTO_LOOT_CHIP_ODDS") % Utils._odaa9ab7d(condition.one_in)

	var choices: Array = condition.get("choices", [])


	if choices.is_empty():
		return _o988b3fa5("AUTO_LOOT_CHIP_EMPTY")


	if condition.kind == Enums.AutoLootConditionKind.Rarity:
		var start: int = _o47f0423c(choices)


		if start != -1 and start != Enums.ItemRarity.Divine:
			return _o988b3fa5("AUTO_LOOT_CHIP_RARITY_PLUS") % _oea6eb1aa(start)


	if choices.size() == 1:
		return _odd352b32(condition.kind, choices[0])

	return _o988b3fa5(_o4472fb42[condition.kind]) % choices.size()




static func _o4b77f613(condition: Dictionary) -> String:
	var choices: Array = condition.get("choices", [])


	if choices.size() <= 1:
		return _ob9b08715(condition)

	var names: PackedStringArray = []


	for choice in choices:
		names.append(_odd352b32(condition.kind, choice))

	return ", ".join(names)




static func _o68be367f(condition: Dictionary) -> String:
	var kind_name: String = _od6b68415(condition.kind)

	return _o988b3fa5("AUTO_LOOT_RULE_TOOLTIP_LINE") % [kind_name, _o4b77f613(condition)]






static func _o0e3fc4e8(kind: int, value: Variant) -> String:
	match kind:

		Enums.AutoLootConditionKind.Roll:
			return _o29f2ce66(value)

		Enums.AutoLootConditionKind.Flag:
			return _ofafcf819(value)

		Enums.AutoLootConditionKind.Rarity:
			return _o59031a7a(value)

	return _odd352b32(kind, value)





static func _o7cc462c1(condition: Dictionary) -> String:

	if _o1033dbae(condition):
		return _o988b3fa5("AUTO_LOOT_CHIP_EMPTY")

	var kind_key: String = _of09df9ba(Enums.AutoLootConditionKind.keys(), condition.kind)
	var sentence: String = _o988b3fa5("AUTO_LOOT_MATCH_" + kind_key)

	match condition.kind:

		Enums.AutoLootConditionKind.Value:
			return sentence % _o8f338003(condition)


		Enums.AutoLootConditionKind.Odds:
			return sentence % Utils._odaa9ab7d(condition.one_in)

	var names: PackedStringArray = []


	for choice in condition.get("choices", []):
		names.append(_o0e3fc4e8(condition.kind, choice))

	return sentence % ", ".join(names)



static func _o6fdc7992() -> Array[int]:
	return LADDER.slice(1, LADDER.size() - 1)




static func _ofe270b14(index: int) -> String:

	if index < 0:
		return _o988b3fa5("AUTO_LOOT_RULE_NEW")

	return _o988b3fa5("AUTO_LOOT_RULE_EDIT") % (index + 1)






static func _o8f45e801(total: int, droppable: int) -> String:

	if total == 0:
		return _o988b3fa5("AUTO_LOOT_PREVIEW_NONE")

	return _o988b3fa5("AUTO_LOOT_PREVIEW_COUNT") % [total, droppable]




static func _o460ce842(kind: int) -> String:
	return "AUTO_LOOT_HINT_" + _of09df9ba(Enums.AutoLootConditionKind.keys(), kind)





static func _oa8e18314(lowest: int, highest: int) -> String:
	return _o988b3fa5("AUTO_LOOT_ODDS_ERROR") % [
		Utils._odaa9ab7d(lowest), 
		Utils._odaa9ab7d(highest)
	]





static func get_status_text(status: int) -> String:
	match status:

		Enums.AutoLootRuleStatus.NeedsTier:
			return _o988b3fa5("AUTO_LOOT_RULE_NEEDS_TIER")


		Enums.AutoLootRuleStatus.Broken:
			return _o988b3fa5("AUTO_LOOT_RULE_BROKEN")

	return ""






static func _o262850c9(rule: Dictionary, cap: int) -> String:
	var lines: PackedStringArray = [
		_o988b3fa5("AUTO_LOOT_RULE_TOOLTIP_" + _of09df9ba(Enums.AutoLootAction.keys(), rule.action))
	]

	for condition in rule.conditions:
		lines.append(_o68be367f(condition))

	match rule.status:

		Enums.AutoLootRuleStatus.NeedsTier:
			lines.append(_o988b3fa5("AUTO_LOOT_RULE_TOOLTIP_NEEDS_TIER") % cap)


		Enums.AutoLootRuleStatus.Broken:
			lines.append(_o988b3fa5("AUTO_LOOT_RULE_TOOLTIP_BROKEN"))


	return Utils._o17a407cb("\n".join(lines))






static func _o5d7cff2d(outcome: int, rule_index: int) -> String:
	var key: String = _o6e4fa61b + _of09df9ba(Enums.AutoLootOutcome.keys(), outcome)

	match outcome:

		Enums.AutoLootOutcome.Looted:
			return key + _o346793cd if rule_index == AutoLootState._o2792ef48 else key


		Enums.AutoLootOutcome.SkippedByRule:
			return key if rule_index != AutoLootState._o2792ef48 else _o6e4fa61b + "SKIPPED_BY_DEFAULT"

	return key





static func _o4a6af8fc(outcome: int, rule_index: int) -> String:
	var text: String = _o988b3fa5(_o5d7cff2d(outcome, rule_index))


	if text.contains("%d"):
		return text % (rule_index + 1)

	return text






static func _of5d95192(outcome: int, rule_index: int, mob: String) -> String:
	var text: String = _o988b3fa5(_o5d7cff2d(outcome, rule_index) + _o6a26bdf2)
	var mob_name: String = _o78861f7f(mob)


	if text.contains("%d"):
		text = text % [rule_index + 1, mob_name]


	elif text.contains("%s"):
		text = text % mob_name


	return Utils._o17a407cb(text)
