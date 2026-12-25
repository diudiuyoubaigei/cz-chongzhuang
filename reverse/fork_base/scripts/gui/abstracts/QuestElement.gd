class_name QuestElement

extends Control









@onready var name_label: Label = $"Container/Text/Name"






var key: String = ""


var quest_name: String = ""


var stage: int = 0


var stage_count: int = 0


var short_description: String = ""


var long_description: String = ""


var rewards: String = " "


var skill_requirements: Dictionary = {}


var quest_requirements: Array = []


var achievement_requirements: Array = []


var objectives: Array = []


var progress: Array[int] = []


var npc_keys: Array = []


var npc_positions: Array = []


var raw_description: String = ""


var raw_rewards: Array = []


var _ob4c6a33b: bool = true


var _oeec6713a: int = 0


var _o06d40d80: String = ""


var _od9b3e060: String = ""






const _o01f3a6c8: Dictionary = {
	Enums.QuestStageTask.Lumberjacking: "QUEST_TASK_CHOP", 
	Enums.QuestStageTask.Mining: "QUEST_TASK_MINE", 
	Enums.QuestStageTask.Fishing: "QUEST_TASK_FISH", 
	Enums.QuestStageTask.Cooking: "QUEST_TASK_COOK", 
	Enums.QuestStageTask.Smelting: "QUEST_TASK_SMELT", 
	Enums.QuestStageTask.Foraging: "QUEST_TASK_FORAGE", 
	Enums.QuestStageTask.Smithing: "QUEST_TASK_SMITH", 
	Enums.QuestStageTask.Crafting: "QUEST_TASK_CRAFT", 
	Enums.QuestStageTask.Chiseling: "QUEST_TASK_CHISEL", 
	Enums.QuestStageTask.Fletching: "QUEST_TASK_FLETCH", 
	Enums.QuestStageTask.Milling: "QUEST_TASK_MILL", 
	Enums.QuestStageTask.Alchemy: "QUEST_TASK_BREW"
}


const _o9fa45c16: Dictionary = {
	Enums.QuestStageTask.Door: "QUEST_TASK_DOOR", 
	Enums.QuestStageTask.Ironman: "QUEST_TASK_IRONMAN", 
	Enums.QuestStageTask.Chest: "QUEST_TASK_CHEST", 
	Enums.QuestStageTask.Interface: "QUEST_TASK_INTERFACE"
}






func update(quest_info: Dictionary) -> void :
	name = quest_info.key
	key = quest_info.key

	if "stage" in quest_info:
		stage = quest_info.stage

	if quest_info.finished:
		stage = 1

	var definition: Dictionary = Utils._oc3c1aff9(quest_info.key)

	if "stageCount" in definition:
		stage_count = definition.stageCount

		if quest_info.finished:
			stage = stage_count

	if "name" in definition:
		quest_name = definition.name


	if "description" in definition:
		raw_description = definition.description

	_o20623dfa()

	if "rewards" in definition:
		raw_rewards = definition.rewards
		_o02bc0bbc()

	if "skillRequirements" in definition:
		skill_requirements = definition.skillRequirements

	if "questRequirements" in definition:
		quest_requirements = definition.questRequirements

	if "achievementRequirements" in definition:
		achievement_requirements = definition.achievementRequirements


	progress.assign(quest_info.get("progress", []))
	npc_keys = quest_info.get("npc_keys", [])
	npc_positions = quest_info.get("npc_positions", [])
	objectives = _oe3bf6a3d().get("objectives", [])



	name_label.text = tr(quest_name)





func _o0089b675(new_stage: int) -> void :
	var finished: bool = is_finished()

	update({
		"key": key, 
		"stage": new_stage if new_stage != QuestStageData._oe48c62e8 and not finished else stage, 
		"finished": finished, 
		"progress": progress.duplicate(), 
		"npc_keys": npc_keys, 
		"npc_positions": npc_positions
	})


func _oabf663c3() -> void :
	name_label.text = tr(quest_name) if quest_name != "" else tr("NOTHING_HERE")

	_o20623dfa()
	_o02bc0bbc()


func _o20623dfa() -> void :
	var description: PackedStringArray = Utils._o21becd7d(raw_description).split("|")

	if description.size() > 0:
		short_description = description[0]

	if description.size() > 1:
		long_description = description[1]


func _o02bc0bbc() -> void :
	rewards = " "

	if raw_rewards.size() == 0:
		rewards += tr("NO_REWARDS")
	else:
		for i in raw_rewards:
			rewards += "- " + Utils._o21becd7d(i) + "\n "






func _oe3bf6a3d() -> Dictionary:
	var stages: Array = Utils._oc3c1aff9(key).get("stages", [])

	if stage < 0 or stage >= stages.size():
		return {}

	return stages[stage]


func _ob53bc0be() -> bool:
	return objectives.size() > 1




func _oae21b93e(index: int) -> int:
	return int(objectives[index].get("count", 1))




func _of97de9f8(index: int) -> int:
	return progress[index] if index < progress.size() else 0




func _o4da88e9b(index: int) -> bool:
	return _of97de9f8(index) >= _oae21b93e(index)





func _o87e74286(index: int) -> String:
	var count: int = _oae21b93e(index)


	if count <= 1:
		return ""

	return " (%d/%d)" % [mini(_of97de9f8(index), count), count]






func _obe8103e9() -> String:

	if _ob53bc0be():
		var summary: String = _o6520d262(_oe3bf6a3d())

		if summary != "":
			return Utils._o21becd7d(summary)

		return "\n".join(_o330e8dbf())

	var objective: String = _o80921227()

	if objective != "":
		return objective


	if objectives.is_empty():
		return ""

	return _o3bc73504(0)







func _o80921227() -> String:
	var objective: String = _o6520d262(_oe3bf6a3d())


	if objective == "" and objectives.size() == 1:
		objective = _o6520d262(objectives[0])

	if objective == "":
		return ""


	var text: String = Utils._o21becd7d(objective)


	if objectives.size() == 1:
		text += _o87e74286(0)

	return text




func _ob2297cab(index: int) -> String:
	var authored: String = _o6520d262(objectives[index])


	if authored != "":
		return Utils._o21becd7d(authored) + _o87e74286(index)

	return _o3bc73504(index)




func _o330e8dbf() -> PackedStringArray:
	var open: PackedStringArray = []
	var all: PackedStringArray = []
	var unworded: bool = false

	for index in range(objectives.size()):
		var line: String = _ob2297cab(index)
		var done: bool = _o4da88e9b(index)


		if line == "":
			unworded = unworded or not done
			continue

		all.append(line)


		if not done:
			open.append(line)

	var summary: String = _o6520d262(_oe3bf6a3d())

	if unworded and summary != "":
		return PackedStringArray([Utils._o21becd7d(summary)])

	return all if open.is_empty() else open









func _o6520d262(definition: Dictionary) -> String:
	if Modules.GameSettings.movement_mode == Enums.MovementMode.Free:
		var free: String = definition.get("objectiveFree", "")

		if free != "":
			return free

	return definition.get("objective", "")





func _o3bc73504(index: int) -> String:
	var objective: Dictionary = objectives[index]
	var task: int = int(objective.get("task", Enums.QuestStageTask.None))


	if task == Enums.QuestStageTask.Talk:
		return _o18c89a80(objective)

	if task == Enums.QuestStageTask.Kill:
		return _oe2657c12(index)


	if task in _o01f3a6c8:
		return _o31277eea(index, _o01f3a6c8[task])


	if not task in _o9fa45c16:
		return ""

	return tr(_o9fa45c16[task])




func _o18c89a80(objective: Dictionary) -> String:
	var keys: Array = objective.get("keys", [])


	if keys.is_empty():
		return ""

	var npc_name: String = Utils._o1538c7b6(keys[0]).name
	var items: Array = objective.get("itemRequirements", [])


	if items.is_empty():
		return tr("QUEST_TASK_TALK") % [npc_name]

	var text: String = tr("QUEST_TASK_TALK_ITEMS") % [npc_name]

	for item in items:
		var item_definition: Dictionary = Utils._o18db31c8(item.key)


		if item_definition.size() == 0:
			continue

		text += "\n - " + (tr("QUEST_ITEM_LINE") % [item_definition.name, int(item.count)])

	return text




func _oe2657c12(index: int) -> String:
	var mob_keys: Array = objectives[index].get("keys", [])
	var count: int = _oae21b93e(index)
	var killed: int = _of97de9f8(index)
	var names: String = ""

	for i in range(mob_keys.size()):
		var mob_definition_name: String = Utils._o70ed786d(mob_keys[i]).name


		if mob_keys.size() == 1:
			names = mob_definition_name
			break


		if i != mob_keys.size() - 1:
			names += mob_definition_name + ", "
		else:
			names = names + tr("OR") + " " + mob_definition_name


	if mob_keys.size() == 1 and count == 1:
		return tr("QUEST_TASK_KILL_UNIQUE") % [names]


	if killed == 0 or killed >= count:
		return tr("QUEST_TASK_KILL_COUNTED") % [str(count), names]

	return tr("QUEST_TASK_KILL_COUNTED_REMAINING") % [str(count - killed), names]









func _o31277eea(index: int, template: String) -> String:
	var count: int = _oae21b93e(index)


	if count > 1 and not _o4da88e9b(index):
		return tr(template + "_COUNTED") % [str(count - _of97de9f8(index))]

	return tr(template)


func is_started() -> bool:
	return stage > 0


func is_finished() -> bool:
	return stage >= stage_count
