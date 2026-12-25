class_name LessonTriggers

extends Node









var game: GameBase


var runner: LessonRunner


var elapsed: float = 0.0


var unspent_seconds: float = 0.0


var known_weapons: Dictionary = {}
var _odaf1b797: bool = false



var equip_weapon: String = ""
var _o3b525252: bool = false


var wear_item: String = ""


var _o9682c9be: String = ""




var _ofab36544: String = ""
var gear_seen: String = ""


var belt_type: int = -1




var stage_moments: Dictionary = {}



var skill_levels: Dictionary = {}
var _oe08f9ec3: int = -1


var cooldown_cooling: bool = false



var _oab05ddf8: Dictionary = {}


var ghost_wall: GhostWall



var _od8622674: Node2D
var _o38d5c09a: String = ""
var loot_pointed: bool = false


var _o1c72ecdd: bool = false






const _ob59300c5: float = 0.5


const _o31ad701b: float = 0.5


const _oeffdab9f: String = "dash"
const _obc5416a4: String = "cooldown"
const _o2f92a50e: String = "dodge"
const _ob007ce9d: String = "eat_hotbar"
const _od9d0e8c9: String = "loot_pickup"
const EQUIP_LESSON: String = "equip"
const _o39f6fba7: String = "house"
const _o3e70f5c6: String = "house_comfort"
const _o95dc7101: String = "boat_sail"
const _obfb4813c: String = "boat_fish"
const _o0c3d7e04: String = "workbench"
const _o12374ee2: String = "workbench_unspent"
const _o59b35f47: String = "full_bag"
const _o6f9c23a6: String = "first_death"
const _off018911: String = "craft"
const _o8a7f625e: String = "wear"
const TOOLBELT_LESSON: String = "toolbelt"
const _o7d08442d: String = "skills"
const _o56bf4784: String = "knife"
const _o18e776a7: String = "fish_cast"
const EQUIP_TOOL_LESSON: String = "equip_tool"
const _of38aff8b: String = "equip_shield"
const _o953e8429: String = "spell"
const _o3e6c80f4: String = "mob_click"
const _o37195b7e: String = "interact_cycle"



const _oc2e319c5: String = "fishing:cast"
const _o1ab14329: String = "bank"
const _o8093145c: String = "exchange"


const _ocaebfa2f: String = "dash"
const _o057fdd29: String = "hotbar:dash"


const _oa50f1ab7: int = 3


const _o7b53af80: String = "world:loot"


const WEAPON_TARGET: String = "inventory:weapon"



const _o381bf135: String = "inventory:equip"


const _o8463e6a8: String = "mob:targeted"


const _o3d1949d8: String = "world:mob"


const _o6e3c0718: String = "world:interact"


const _oda00fcff: String = "inventory:item"



const _o77fef3e0: String = "spellbook:spell"
const _o99395f9f: String = "spell:picked"


const _o55923cf4: String = "shield"


const _odbe3c649: String = "skills:levelled"



const _o0d5a2752: String = "item:worn"


const _o0e0c8120: String = "profile:tool"


const _o601b3b44: Dictionary = {
	Enums.QuestStageTask.Mining: Enums.Equipment.ToolPickaxe, 
	Enums.QuestStageTask.Lumberjacking: Enums.Equipment.ToolAxe, 
	Enums.QuestStageTask.Fishing: Enums.Equipment.ToolFishingRod, 
	Enums.QuestStageTask.Foraging: Enums.Equipment.ToolScythe
}



const _ob7143741: String = "crafting:"


const _o113b63df: String = "knife"
const _o55a65ce8: String = "logs"


const _oe2381a8d: String = "bank"


const _o8b8305d6: String = "exchange"


const _o88f4f349: float = 600.0









func initialize(game_scene: GameBase, lesson_runner: LessonRunner) -> void :
	game = game_scene
	runner = lesson_runner

	NetEvents.ability_received.connect(_o51f08849)
	NetEvents.vehicle_received.connect(_o4f7dd8c3)
	NetEvents.death_received.connect(_o98c2185d)
	NetEvents.equipment_updated.connect(_ob566aeff)
	NetEvents.skill_updated.connect(_o5fbecbf2)

	StateHub.lessons.fact_reported.connect(_ob04e26e7)
	StateHub.lessons.changed.connect(_o30b2428d)
	StateHub.lessons.cleared.connect(_o4c12f8f4)
	StateHub.inventory.changed.connect(_o9e6beacc)
	StateHub.quest_stages.stage_changed.connect(handle_stage_changed)

	game.interface.house_entered.connect(_o0712def3)
	game.interface.housing.build_mode_changed.connect(_o9dc24744)
	game.interface.action_buttons.fishing_pressed.connect(StateHub.lessons.report.bind(_oc2e319c5))
	game.interface.equip_requested.connect(_o4877719c)

	_o9b2f04e5()

	runner._od77086b0(_o2f92a50e)

	_o5a3f75d7()

	ghost_wall = GhostWall.new()
	ghost_wall.visible = false

	add_child(ghost_wall)

	runner.step_changed.connect(_of411b03c)

	LessonTargets._o28395965(_o0d5a2752, _oaf5f9cba)
	LessonTargets._o28395965(_o99395f9f, _o122c9e3c)


	for quest_key in StateHub.quest_stages._oef6fbbfe():
		handle_stage_changed(quest_key, StateHub.quest_stages._o375283b9(quest_key))




func request_lesson(id: String) -> void :

	if LessonBook.is_enabled(id):
		runner.request(id)




func _o5a3f75d7() -> void :
	for id in LessonBook.get_ids():

		if id != _off018911 and _o2680ef9a(id):
			runner._od77086b0(id)




func _o2680ef9a(id: String) -> bool:
	var steps: Array = LessonBook._o4baf6903(id).get("steps", [])

	return not steps.is_empty() and str((steps[0] as Dictionary).get("target", "")).begins_with(_ob7143741)






func _of411b03c(id: String, step: Dictionary) -> void :
	match str(step.get("target", "")):

		WEAPON_TARGET:
			point_at_slot(WEAPON_TARGET, _o45945e2b(true, equip_weapon))

		_oda00fcff:
			point_at_slot(_oda00fcff, _o113b63df if id == _o56bf4784 else _o45945e2b(false, wear_item))

		_o0e0c8120:
			point_at_tool()

		_odbe3c649:
			point_at_skill()

		_o77fef3e0:
			point_at_spell()


	if str(step.get("target", "")) != GhostWall.TARGET:
		ghost_wall._oc57d095f()

		return


	if game.player != null:
		ghost_wall._oe9a4d5e8(game.get("build_controller"), game.player.grid_position)



func _o4c12f8f4() -> void :

	if not StateHub.inventory.changed.is_connected(_o9e6beacc):
		StateHub.inventory.changed.connect(_o9e6beacc)

	known_weapons.clear()
	_odaf1b797 = false
	_o3b525252 = false
	_o9682c9be = ""
	_ofab36544 = ""
	gear_seen = ""


	stage_moments.clear()







func handle_stage_changed(quest_key: String, stage_id: String) -> void :
	if quest_key == StageGuide._oda4c971d:
		retire_passed(stage_id)

	var items: Array = _o5ba3acf4(quest_key)


	if items.is_empty() or _o8eb37ced(items):
		return

	_o7cad6815(items, true)





func retire_passed(stage_id: String) -> void :
	var wanted: Array[String] = _od61b0091(StageGuide._oda4c971d)

	for id in stage_moments.keys():

		if stage_moments[id] == stage_id or wanted.has(id):
			stage_moments[id] = stage_id

			continue

		stage_moments.erase(id)

		runner._o97a550fd(id)




func _od61b0091(quest_key: String) -> Array[String]:
	var lessons: Array[String] = []
	var named: String = str(StateHub.quest_stages._o6b9b2f68(quest_key, "lesson", ""))

	if not named.is_empty():
		lessons.append(named)

	var items: Array = _o5ba3acf4(quest_key)


	if not items.is_empty():
		lessons.append(get_put_on_lesson(_oc08b63cb(items)))

	return lessons




static func _o5ba3acf4(quest_key: String) -> Array:
	for objective in StateHub.quest_stages.get_stage(quest_key).get("objectives", []):

		if objective is Dictionary and int(objective.get("task", Enums.QuestStageTask.None)) == Enums.QuestStageTask.Equip:
			return Array(objective.get("keys", []))

	return []






func _o45945e2b(weapon: bool, fallback: String) -> String:
	for quest_key in StateHub.quest_stages._oef6fbbfe():
		var items: Array = _o5ba3acf4(quest_key)


		if items.is_empty():
			continue

		var item: String = _oc08b63cb(items)


		if _o8400f46f(item) == weapon:
			return item

	return fallback




static func _o8eb37ced(items: Array) -> bool:
	for slot in StateHub.equipment.slots:

		if items.has(str(slot.get("key", ""))):
			return true

	return false





static func _o8400f46f(key: String) -> bool:
	return Utils._o18db31c8(key).has("weaponType") or Utils._o67e8aa85(key) != -1








func request_stage_moment(id: String, first: bool = false) -> void :

	if not LessonBook.is_enabled(id):
		return

	var island: bool = not game.interface._o596c5a94()


	if not island:
		runner.request(id)

		return

	stage_moments[id] = StateHub.quest_stages._o375283b9(StageGuide._oda4c971d)

	runner.request(id, first, true)





func _o51f08849(info: Dictionary) -> void :

	if info.get("opcode") == Opcodes.Ability.Add and info.get("key") == _ocaebfa2f:
		request_lesson(_oeffdab9f)


	if info.get("opcode") == Opcodes.Ability.Telegraph and not info.get("friendly", false):
		runner._o4ca0729a(_o2f92a50e)




func _o4f7dd8c3(info: Dictionary) -> void :

	if info.get("opcode") != Opcodes.Vehicle.Boarded:
		return

	var hull: Node = game.entities.entities.get(str(info.get("instance", "")))


	if hull is Node2D:
		LessonTargets.register("boat:sail", hull)

	request_lesson(_o95dc7101)





func _o98c2185d(info: Dictionary) -> void :


	runner._o75de1306(true)

	_o9682c9be = ""


	if Modules._oa94db18d != Modules.Minigame.None or game.interface.housing.is_inside_house:
		return


	if not game.interface._o596c5a94():
		return

	request_lesson(_o6f9c23a6)




func _ob04e26e7(fact: String) -> void :
	match fact:
		"ability_used:dash":
			request_lesson(_obc5416a4)
		"housing:comfort":
			request_lesson(_o3e70f5c6)
		Crafting._ocec49276:
			guide_quest_recipe()





func guide_quest_recipe() -> void :
	var id: String = _o3e2cbdf8()
	var island: bool = not game.interface._o596c5a94()


	runner._o4ca0729a(id)


	if not LessonBook.is_enabled(id) or runner._o6bcd1128(id):
		return


	if not island and _od6266e19(id):
		return

	request_stage_moment(id)





func _od6266e19(id: String) -> bool:

	if StateHub.lessons._obc2be6f8(id):
		return true

	return id == _off018911 and LessonBook.get_ids().any(
		func(other: String) -> bool: return _o2680ef9a(other) and StateHub.lessons._obc2be6f8(other)
	)



func _o3e2cbdf8() -> String:
	for quest_key in StateHub.quest_stages.stages:
		var lesson: String = str(StateHub.quest_stages._o6b9b2f68(quest_key, "lesson", ""))


		if not lesson.is_empty() and _o2680ef9a(lesson):
			return lesson

	return _off018911


func _o9e6beacc() -> void :
	var bag: InventoryState = StateHub.inventory


	if bag.size > 0 and bag._o74bdc216() >= bag.size:
		request_lesson(_o59b35f47)

	var weapons: Dictionary = _oecc5c6bd()



	for key in weapons:
		if _odaf1b797 and not known_weapons.has(key):
			equip_weapon = key
			_o3b525252 = true

	known_weapons.merge(weapons)
	_oe6aa2892()
	_odaf1b797 = true

	_oa04d82f9()


func _oa04d82f9() -> void :

	if StateHub.lessons._obc2be6f8(_o56bf4784) or not game.interface._o596c5a94():
		return

	var knife: bool = false
	var wood: bool = false

	for slot in StateHub.inventory.slots:
		var key: String = str(slot.get("key", ""))


		if key.is_empty():
			continue

		knife = knife or key == _o113b63df
		wood = wood or Utils._o18db31c8(key).get("category", "") == _o55a65ce8


	if knife and wood:
		request_lesson(_o56bf4784)



func _o9b2f04e5() -> void :

	if StateHub.inventory.slots.is_empty():
		return

	known_weapons = _oecc5c6bd()
	_oe6aa2892()
	_odaf1b797 = true


func _oe6aa2892() -> void :
	for slot in StateHub.equipment.slots:
		var key: String = str(slot.get("key", ""))


		if key != "" and _o8400f46f(key):
			known_weapons[key] = true


func _oecc5c6bd() -> Dictionary:
	var weapons: Dictionary = {}

	for slot in StateHub.inventory.slots:
		var key: String = str(slot.get("key", ""))


		if key != "" and Utils._o18db31c8(key).has("weaponType"):
			weapons[key] = true

	return weapons



func _oc122b20c() -> void :

	if not _o3b525252:
		return

	_o3b525252 = false


	if _oecc5c6bd().has(equip_weapon):
		request_stage_moment(_obd418d9e(equip_weapon))





static func _obd418d9e(key: String) -> String:

	if Utils._o67e8aa85(key) != -1:
		return EQUIP_TOOL_LESSON

	return _of38aff8b if Utils._o18db31c8(key).get("weaponType", "") == _o55923cf4 else EQUIP_LESSON






func _o4877719c(items: Array) -> void :

	if items.is_empty():
		return

	_o7cad6815(items, true)






func _o7cad6815(items: Array, first: bool) -> void :
	var item: String = _oc08b63cb(items)


	if _o8400f46f(item):
		equip_weapon = item
	else:
		wear_item = item

	request_stage_moment(get_put_on_lesson(item), first)




static func get_put_on_lesson(key: String) -> String:
	return _obd418d9e(key) if _o8400f46f(key) else _o8a7f625e





func _oc08b63cb(items: Array) -> String:
	for slot in StateHub.inventory.slots:
		var key: String = str(slot.get("key", ""))


		for item in items:
			if key == str(item):
				return key

	return str(items[0])






func point_at_slot(target: String, key: String) -> void :
	LessonTargets._o5c9c3ca2(_o381bf135, ActionMenu._o6921ea16 % key)


	var slot: Control = game.interface.inventory._o79cbab49(key) if not key.is_empty() else null


	if slot != null:
		LessonTargets.register(target, slot)



func refresh_item_target() -> void :
	var step: Dictionary = runner.get_step()


	if not str(step.get("target", "")) in [WEAPON_TARGET, _oda00fcff, _o0e0c8120]:
		return

	_of411b03c(runner.lesson_id, step)



func point_at_tool() -> void :
	var type: int = _o0477a2fb()


	if type < 0:
		type = belt_type

	LessonTargets._o5c9c3ca2(_o0e0c8120, ProfileEquipment._o37f9ece6 % type if type >= 0 else ProfileEquipment._ocf627a6b)




func _oaf5f9cba() -> bool:
	return _o8eb37ced(_o20a5eaa8().filter( func(key: Variant) -> bool: return not str(key).is_empty()))



func _o20a5eaa8() -> Array:
	var items: Array = []

	match runner.lesson_id:
		EQUIP_LESSON, _of38aff8b, EQUIP_TOOL_LESSON:
			items.append(_o45945e2b(true, equip_weapon))
		_o8a7f625e:
			items.append(_o45945e2b(false, wear_item))

	for quest_key in StateHub.quest_stages._oef6fbbfe():
		items.append_array(_o5ba3acf4(quest_key))

	items.append_array(StageGuide._o9c760b06(StageGuide._odbdb100c(StateHub.quest_stages)))

	return items


static func _o0477a2fb() -> int:
	for objective in StateHub.quest_stages.get_stage(StageGuide._oda4c971d).get("objectives", []):

		if not objective is Dictionary:
			continue

		var task: int = int((objective as Dictionary).get("task", Enums.QuestStageTask.None))


		if _o601b3b44.has(task):
			return _o601b3b44[task]

	return -1




static func _o7538fb39(type: int) -> String:
	for slot in StateHub.equipment.slots:

		if int(slot.get("type", -1)) == type and not str(slot.get("key", "")).is_empty():
			return str(slot.get("key", ""))

	return ""




static func _o06c9f872(type: int) -> String:
	for slot in StateHub.inventory.slots:
		var key: String = str(slot.get("key", ""))


		if not key.is_empty() and Utils._o67e8aa85(key) == type:
			return key

	return ""




static func _o3d69e59d(items: Array) -> String:
	for item in items:
		for slot in StateHub.inventory.slots:

			if str(slot.get("key", "")) == str(item):
				return str(item)

	return ""





func _obf508917() -> Dictionary:
	var fetch: Dictionary = StageGuide._odbdb100c(StateHub.quest_stages)


	if StageGuide._o3942b0e3(fetch):
		var carried: String = _o3d69e59d(StageGuide._o9c760b06(fetch))

		return {} if carried.is_empty() else {"lesson": get_put_on_lesson(carried), "item": carried}

	var type: int = _o0477a2fb()


	if type < 0:
		return {}

	var worn: String = _o7538fb39(type)



	if not worn.is_empty():
		var named: bool = not str(StateHub.quest_stages._o6b9b2f68(StageGuide._oda4c971d, "lesson", "")).is_empty()

		return {} if named or StateHub.lessons._obc2be6f8(TOOLBELT_LESSON) else {"lesson": TOOLBELT_LESSON, "item": worn}

	var tool: String = _o06c9f872(type)

	return {} if tool.is_empty() else {"lesson": EQUIP_TOOL_LESSON, "item": tool}





func _ocb6c5e9c() -> void :
	var stage: String = StateHub.quest_stages._o375283b9(StageGuide._oda4c971d)


	if game.interface._o596c5a94() or stage.is_empty():
		gear_seen = ""

		return

	var gear: Dictionary = _obf508917()
	var asked: String = "" if gear.is_empty() else "%s:%s" % [stage, gear.lesson]


	if asked.is_empty() or asked == _ofab36544:
		gear_seen = ""

		return


	if gear_seen != asked:
		gear_seen = asked

		return

	_ofab36544 = asked
	gear_seen = ""

	var item: String = str(gear.item)


	if _o8400f46f(item):
		equip_weapon = item
	else:
		wear_item = item

	request_stage_moment(str(gear.lesson), true)


func point_at_spell() -> void :
	var spell: String = _od4ceea0e()


	if not spell.is_empty():
		LessonTargets._o5c9c3ca2(_o77fef3e0, Abilities._o77fef3e0 % spell)


static func _od4ceea0e() -> String:
	for quest_key in StateHub.quest_stages._oef6fbbfe():
		for objective in StateHub.quest_stages.get_stage(quest_key).get("objectives", []):

			if objective is Dictionary and int(objective.get("task", Enums.QuestStageTask.None)) == Enums.QuestStageTask.Spell:
				var keys: Array = objective.get("keys", [])

				return "" if keys.is_empty() else str(keys[0])

	return ""



func _o122c9e3c() -> bool:
	return _od4ceea0e().is_empty()



func point_at_skill() -> void :
	var type: int = _oe08f9ec3 if _oe08f9ec3 >= 0 else _oce24e803()


	if type < 0 or not Modules._occbfc01c.has(type):
		return

	var row: Variant = LessonTargets.targets.get(Skills._o62bbf474 % str(Modules._occbfc01c[type]).to_lower())


	if is_instance_valid(row) and row is Control:
		LessonTargets.register(_odbe3c649, row as Control)


func _oce24e803() -> int:
	var best: int = -1
	var most: int = -1

	for skill in StateHub.skills.skills.values():
		var experience: int = int((skill as Dictionary).get("experience", 0))


		if experience > most:
			best = int((skill as Dictionary).get("type", -1))
			most = experience

	return best





func _ob566aeff(info: Dictionary) -> void :
	var key: String = str(info.get("key", ""))


	if info.get("opcode") == Opcodes.Equipment.Equip and key != "" and _o8400f46f(key):
		known_weapons[key] = true


	if info.get("opcode") == Opcodes.Equipment.Equip and Utils._oa37df30c(int(info.get("type", -1))):
		belt_type = int(info.get("type", -1))


	if not game.interface._o596c5a94():
		return


	if info.get("opcode") == Opcodes.Equipment.Equip and Utils._oa37df30c(int(info.get("type", -1))):
		request_lesson(TOOLBELT_LESSON)





func _o5fbecbf2(info: Dictionary) -> void :

	if info.get("opcode") == Opcodes.Skill.Batch:
		for skill in info.get("skills", []):
			skill_levels[int(skill.type)] = int(skill.level)

		return


	if info.get("opcode") != Opcodes.Skill.Update:
		return

	var type: int = int(info.get("type", -1))
	var level: int = int(info.get("level", 0))
	var known: int = int(skill_levels.get(type, level))


	if type == Modules.Skills.Fishing:
		StateHub.lessons.report(_oc2e319c5)

	skill_levels[type] = level


	if level <= known:
		return

	_oe08f9ec3 = type


	if game.interface._o596c5a94():
		request_lesson(_o7d08442d)



func _o30b2428d() -> void :

	if StateHub.lessons.listed and not Modules.GameSettings.show_house_guide and LessonBook._odd71fa17(_o39f6fba7):
		StateHub.lessons._o6a65d5af(_o39f6fba7)




func _o0712def3(is_owner: bool) -> void :

	if is_owner:
		request_lesson(_o39f6fba7)





func _o9dc24744(enabled: bool) -> void :
	if not enabled:
		ghost_wall._oc57d095f()


func poll() -> void :

	if not _o1c72ecdd and game.interface._o596c5a94():
		var hotbar: Variant = game.interface.get("hotbar")

		_o1c72ecdd = true


		if hotbar is Hotbar:
			(hotbar as Hotbar)._oc07f4180()


	if StateHub.vehicle.boarded != "" and game.interface.action_buttons.fishing_available:
		request_lesson(_obfb4813c)



	if StateHub.vehicle.boarded == "" and game.interface.action_buttons.fishing_available and not _o9491218e()\
	and game.interface._o596c5a94():
		request_lesson(_o18e776a7)

	_oc122b20c()
	_ocb6c5e9c()



	if game.interface.crafting.visible and _o3e2cbdf8() == _off018911 and not _od6266e19(_off018911):
		request_lesson(_off018911)


	if game.interface.is_open(_oe2381a8d) and game.interface._o596c5a94():
		request_lesson(_o1ab14329)


	if game.interface.is_open(_o8b8305d6) and game.interface._o596c5a94():
		request_lesson(_o8093145c)

	_o82220c4e()
	_o3700b179()
	_o6c101072()
	_occ38eb6f()
	_o6de5c35b()



func _o9491218e() -> bool:
	return not StateHub.lessons.listed or StateHub.lessons._obc2be6f8(_obfb4813c)


func _o82220c4e() -> void :
	var player: PlayerState = StateHub.player


	if player.max_health <= 0:
		return


	if float(player.health) / player.max_health >= _o31ad701b:
		runner.withdraw(_ob007ce9d)

		return


	if LessonTargets._o2b136e48(Hotbar._o2de3e841) != null:
		request_lesson(_ob007ce9d)



func _o3700b179() -> void :

	if not runner._off727ee6(_obc5416a4):
		cooldown_cooling = false

		return

	var slot: Control = LessonTargets._o2b136e48(_o057fdd29)


	if slot == null or not "cooldown" in slot:
		return


	if (slot.get("cooldown") as Control).visible:
		cooldown_cooling = true
	elif cooldown_cooling:
		cooldown_cooling = false

		runner.withdraw(_obc5416a4)


func _o6c101072() -> void :

	if loot_pointed and _o4d57a49d():
		loot_pointed = false


		if is_instance_valid(_od8622674):
			LessonTargets.release(_o7b53af80, _od8622674)

		StateHub.lessons.report("loot_picked")


	if StateHub.lessons._obc2be6f8(_od9d0e8c9) or game.player == null:
		return

	var here: Vector2i = game.player.grid_position

	for entity in game.entities.entities.values():

		if not is_instance_valid(entity) or not entity.is_item() or _oab05ddf8.has(entity.instance):
			continue


		if not _o349fee93(entity):
			continue

		var tile: Vector2i = entity.grid_position



		if Utils._oc8e552cf(tile, here) > _oa50f1ab7:
			continue

		_oab05ddf8[entity.instance] = true

		_od8622674 = entity
		_o38d5c09a = entity.instance
		loot_pointed = true

		LessonTargets.register(_o7b53af80, entity)

		request_lesson(_od9d0e8c9)

		return



func _occ38eb6f() -> void :
	var nearest: Node2D = _o15973d79()


	if game.interface._o596c5a94() or nearest == null:
		return



	if not StageGuide._ode92f17e(StateHub.quest_stages):
		runner.withdraw(_o3e6c80f4)

		_o9682c9be = ""

		return



	if StageGuide._o3942b0e3(StageGuide._odbdb100c(StateHub.quest_stages)):
		runner.withdraw(_o3e6c80f4)

		_o9682c9be = ""

		return

	LessonTargets.register(_o3d1949d8, nearest)

	var stage: String = StateHub.quest_stages._o375283b9(StageGuide._oda4c971d)


	if stage == _o9682c9be or not LessonBook.is_enabled(_o3e6c80f4):
		return

	_o9682c9be = stage

	request_stage_moment(_o3e6c80f4)


func _o15973d79() -> Node2D:
	var pointers: Variant = game.get("pointers")
	var player: Node2D = game.get("player") as Node2D


	if pointers == null or player == null:
		return null

	var nearest: Node2D = null
	var nearest_distance: float = INF

	for pointer in pointers.pointers.values():
		var entity: Variant = pointer.get("entity") if is_instance_valid(pointer) else null


		if not is_instance_valid(entity) or not (entity as Entity).is_mob() or entity.get("dead"):
			continue

		var distance: float = (entity as Node2D).global_position.distance_squared_to(player.global_position)


		if distance < nearest_distance:
			nearest = entity as Node2D
			nearest_distance = distance

	return nearest




func _o6de5c35b() -> void :

	if StateHub.lessons._obc2be6f8(_o37195b7e) or game.interface._o596c5a94() or InputGlyphs._oe3f89ae6():
		return

	var interaction: Variant = game.get("interaction")


	if interaction == null or not interaction.call("is_stage_contested"):
		return

	var offered: Node2D = interaction.call("resolve_interact_target") as Node2D


	if offered == null:
		return

	LessonTargets.register(_o6e3c0718, offered)

	request_lesson(_o37195b7e)






static func _o349fee93(drop: Node2D) -> bool:
	return drop.is_visible_in_tree() and drop.get("toss_tween") == null




func _o4d57a49d() -> bool:

	if not is_instance_valid(_od8622674) or not _od8622674.is_inside_tree():
		return true

	return game.entities.entities.get(_o38d5c09a) != _od8622674






func _o87b14a07(delta: float) -> void :
	var unspent: int = game.interface.ability_workbench.unspent_points


	if unspent <= 0 or not game.interface._o596c5a94():
		unspent_seconds = 0.0

		return

	request_lesson(_o0c3d7e04)

	unspent_seconds += delta


	if unspent_seconds >= _o88f4f349:
		request_lesson(_o12374ee2)


func _exit_tree() -> void :
	for pair in [
		[NetEvents.ability_received, _o51f08849], 
		[NetEvents.vehicle_received, _o4f7dd8c3], 
		[NetEvents.death_received, _o98c2185d], 
		[NetEvents.equipment_updated, _ob566aeff], 
		[NetEvents.skill_updated, _o5fbecbf2], 
		[StateHub.lessons.fact_reported, _ob04e26e7], 
		[StateHub.lessons.changed, _o30b2428d], 
		[StateHub.lessons.cleared, _o4c12f8f4], 
		[StateHub.inventory.changed, _o9e6beacc], 
		[StateHub.quest_stages.stage_changed, handle_stage_changed]
	]:
		if (pair[0] as Signal).is_connected(pair[1]):
			(pair[0] as Signal).disconnect(pair[1])


func _process(delta: float) -> void :
	refresh_item_target()

	elapsed += delta


	if elapsed < _ob59300c5:
		return

	_o87b14a07(elapsed)
	poll()

	elapsed = 0.0
