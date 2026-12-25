extends GutTest










var element: QuestElement


var _o2d7600b3: int = 0






const QUEST_KEY: String = "objectivetest"


const SORT_KEYS: Array[String] = ["objectivetesta", "objectivetestb", "objectivetestc"]


const NPC_KEY: String = "king"
const MOB_KEY: String = "rat"
const ITEM_KEY: String = "book"


const ACHIEVEMENT_KEY: String = "objectivetestachievement"
const ACHIEVEMENT_NAME: String = "Rat Catcher"


const NPC_TILE: Vector2i = Vector2i(301, 452)
const SECOND_NPC_TILE: Vector2i = Vector2i(12, 34)


const SUMMARY: String = "Prepare the feast"
const FISH_LINE: String = "Catch the halibut"
const COOK_LINE: String = "Cook the halibut"
const KILL_LINE: String = "Clear out the rats"
const KILL_LINE_FREE: String = "Swing at the rats"




const DEFINITION: Dictionary = {
	"name": "objectivetest:NAME", 
	"description": "objectivetest:DESCRIPTION", 
	"stageCount": 5, 
	"rewards": [], 
	"questPoints": 1, 
	"startNPC": NPC_KEY, 
	"stages": [
		{"objectives": [{"task": 1, "keys": [NPC_KEY], "itemRequirements": [{"key": ITEM_KEY, "count": 2}]}]}, 
		{
			"objective": SUMMARY, 
			"objectives": [
				{"task": 6, "keys": ["rawhalibut"], "count": 10, "objective": FISH_LINE}, 
				{"task": 7, "keys": ["cookedhalibut"], "count": 10, "objective": COOK_LINE}, 
				{"task": 9, "keys": ["kelpbush"], "count": 20}
			]
		}, 
		{"objective": KILL_LINE, "objectiveFree": KILL_LINE_FREE, "objectives": [{"task": 3, "keys": [MOB_KEY], "count": 5}]}, 
		{"objectives": [{"task": 3, "keys": [MOB_KEY], "count": 5}]}, 
		{"objectives": [{"task": 12, "count": 3}, {"task": 18, "keys": ["sandtreasure"]}]}
	]
}








func _o7594f807() -> void :
	Utils.quest_definitions[QUEST_KEY] = DEFINITION.duplicate(true)

	_o2d7600b3 = Modules.GameSettings.movement_mode
	Modules.GameSettings.movement_mode = Enums.MovementMode.Hybrid

	element = (load("res://resources/quest_element.tscn") as PackedScene).instantiate() as QuestElement

	add_child_autofree(element)


func _o8d502f94() -> void :
	Utils.quest_definitions.erase(QUEST_KEY)

	Modules.GameSettings.movement_mode = _o2d7600b3









func _o5ac945df(outgoing: OutgoingPacket, stage: int, progress: Array, positions: Dictionary) -> void :
	outgoing.write_string(QUEST_KEY)
	outgoing.write_boolean(stage < 0)


	if stage < 0:
		return

	outgoing.write_short(stage)
	outgoing.write_byte(progress.size())

	for value in progress:
		outgoing.write_short(value)

	outgoing.write_byte(positions.size())

	for npc_key in positions:
		outgoing.write_string(npc_key)
		outgoing.write_short(positions[npc_key].x)
		outgoing.write_short(positions[npc_key].y)





func _ofc2b752d(stage: int, progress: Array) -> Dictionary:
	return {"key": QUEST_KEY, "finished": false, "stage": stage, "progress": progress, "npc_keys": [], "npc_positions": []}




func _o2529ef57() -> void :
	assert_eq(Enums.QuestStageTask.Equip, 11, "Equip stays at 11")
	assert_eq(Enums.QuestStageTask.Smithing, 12, "Smithing follows it")
	assert_eq(Enums.QuestStageTask.Crafting, 13, "then Crafting")
	assert_eq(Enums.QuestStageTask.Chiseling, 14, "then Chiseling")
	assert_eq(Enums.QuestStageTask.Fletching, 15, "then Fletching")
	assert_eq(Enums.QuestStageTask.Milling, 16, "then Milling")
	assert_eq(Enums.QuestStageTask.Alchemy, 17, "then Alchemy")
	assert_eq(Enums.QuestStageTask.Chest, 18, "then Chest")
	assert_eq(Enums.QuestStageTask.Interface, 19, "and Interface last")




func _oc7b731bd() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Quest, Opcodes.Quest.Progress)

	_o5ac945df(outgoing, 1, [10, 4, 0], {NPC_KEY: NPC_TILE, "shepherdboy": SECOND_NPC_TILE})

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)
	var info: Dictionary = QuestHandler.read(packet)

	assert_eq(packet.remaining(), 0, "the block is read to its last byte")
	assert_eq(info.opcode, Opcodes.Quest.Progress, "the opcode decodes")
	assert_eq(info.quest.key, QUEST_KEY, "the key leads")
	assert_false(info.quest.finished, "the quest is not finished")
	assert_eq(info.quest.stage, 1, "the stage reads")
	assert_eq(info.quest.progress, [10, 4, 0], "one counter per objective, in order")
	assert_eq(info.quest.npc_keys, [NPC_KEY, "shepherdboy"], "each open NPC reads")
	assert_eq(info.quest.npc_positions, [NPC_TILE, SECOND_NPC_TILE], "with its tile")


func _o51cfbed6() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Quest, Opcodes.Quest.Batch)

	outgoing.write_short(2)

	_o5ac945df(outgoing, -1, [], {})
	_o5ac945df(outgoing, 0, [0], {NPC_KEY: NPC_TILE})

	var packet: IncomingPacket = IncomingPacket.new(outgoing.buffer)
	var info: Dictionary = QuestHandler.read(packet)

	assert_eq(packet.remaining(), 0, "the batch is read to its last byte")
	assert_eq(info.quests.size(), 2, "both blocks are read")
	assert_eq(info.quests[0], {"key": QUEST_KEY, "finished": true}, "a finished block ends at the flag")
	assert_eq(info.quests[1].stage, 0, "the unstarted quest is on stage 0")
	assert_eq(info.quests[1].progress, [0], "with one counter for its talk objective")
	assert_eq(info.quests[1].npc_positions, [NPC_TILE], "and its start NPC to point at")




func _o30d40c33() -> void :
	element.update(_ofc2b752d(1, [10, 4, 0]))

	assert_eq(element.objectives.size(), 3, "the stage holds three objectives")
	assert_true(element._ob53bc0be(), "which the journal lists one by one")
	assert_true(element._o4da88e9b(0), "ten of ten is done")
	assert_false(element._o4da88e9b(1), "four of ten is not")
	assert_false(element._o4da88e9b(2), "nothing of twenty is not")
	assert_eq(element._oae21b93e(2), 20, "the count comes from the definition")


func _o25bbf602() -> void :
	element.update(_ofc2b752d(1, [10, 4, 0]))

	var expected: PackedStringArray = [COOK_LINE + " (4/10)", tr("QUEST_TASK_FORAGE_COUNTED") % ["20"]]

	assert_eq(element._o330e8dbf(), expected, "the done objective drops out, the rest keep order")
	assert_eq(element._ob2297cab(0), FISH_LINE + " (10/10)", "a done objective still reads its count")
	assert_eq(element._obe8103e9(), SUMMARY, "the banner reads the stage summary")


func _ofd9f670e() -> void :
	element.update(_ofc2b752d(4, [1, 0]))

	var expected: String = tr("QUEST_TASK_SMITH_COUNTED") % ["2"] + "\n" + tr("QUEST_TASK_CHEST")

	assert_eq(element._obe8103e9(), expected, "each new task has a fallback line")


func _o9592f40e() -> void :
	element.update(_ofc2b752d(1, [10, 10, 20]))

	assert_eq(element._o330e8dbf().size(), 3, "every line is listed")


func _o0b342156() -> void :
	Utils.quest_definitions[QUEST_KEY].stages[4] = {
		"objective": SUMMARY, 
		"objectives": [
			{"task": Enums.QuestStageTask.Kill, "keys": [MOB_KEY]}, 
			{"task": Enums.QuestStageTask.Loot, "keys": [ITEM_KEY]}
		]
	}

	element.update(_ofc2b752d(4, [0, 0]))

	assert_eq(element._o330e8dbf(), PackedStringArray([SUMMARY]), "before the kill")

	element.update(_ofc2b752d(4, [1, 0]))

	assert_eq(element._o330e8dbf(), PackedStringArray([SUMMARY]), "and after it, with the drop on the ground")


func _o359def96() -> void :
	element.update(_ofc2b752d(2, [3]))

	assert_false(element._ob53bc0be(), "one objective is the stage itself")
	assert_eq(element._obe8103e9(), KILL_LINE + " (3/5)", "the counter is appended")

	Modules.GameSettings.movement_mode = Enums.MovementMode.Free

	assert_eq(element._obe8103e9(), KILL_LINE_FREE + " (3/5)", "free movement reads its own line")


func _o13a49bcb() -> void :
	var rat: String = Utils._o70ed786d(MOB_KEY).name

	element.update(_ofc2b752d(3, [0]))

	assert_eq(element._obe8103e9(), tr("QUEST_TASK_KILL_COUNTED") % ["5", rat], "untouched, the whole number")

	element.update(_ofc2b752d(3, [2]))

	assert_eq(element._obe8103e9(), tr("QUEST_TASK_KILL_COUNTED_REMAINING") % ["3", rat], "then what is left")


func _o30f762aa() -> void :
	var expected: String = tr("QUEST_TASK_TALK_ITEMS") % [Utils._o1538c7b6(NPC_KEY).name]

	expected += "\n - " + tr("QUEST_ITEM_LINE") % [Utils._o18db31c8(ITEM_KEY).name, 2]

	element.update(_ofc2b752d(0, [0]))

	assert_false(element.is_started(), "stage 0 is not started")
	assert_eq(element._obe8103e9(), expected, "the NPC and the items to bring")


func _o66ed4c02() -> void :
	element.update(_ofc2b752d(1, [10, 4, 0]))
	element.update({"key": QUEST_KEY, "finished": true})

	assert_true(element.is_finished(), "the quest is finished")
	assert_true(element.objectives.is_empty(), "no objectives remain")
	assert_true(element.progress.is_empty(), "nor counters")
	assert_eq(element._obe8103e9(), "", "nor a step line")




func _ofcebc41b() -> void :
	var table: Translation = load("res://translations/translations.en.translation") as Translation

	for template in QuestElement._o01f3a6c8.values() + QuestElement._o9fa45c16.values():
		assert_ne(String(table.get_message(template)), "", template + " has an English line")

	for template in QuestElement._o01f3a6c8.values():
		assert_ne(String(table.get_message(template + "_COUNTED")), "", template + "_COUNTED has an English line")





func _of4884f5e() -> void :
	var quests: Quests = (load("res://scenes/gui/elements/quests.tscn") as PackedScene).instantiate() as Quests

	add_child_autofree(quests)

	quests._od2f5c703([_ofc2b752d(1, [10, 4, 0])])
	quests.handle_quest_select(quests._o7e45072e(QUEST_KEY))

	var lines: Array = quests._o651994eb.get_children()

	assert_eq(lines.size(), 6, "one past stage, the summary, three objectives and the tail")
	assert_eq(lines[1].get_node("Text").text, SUMMARY, "the summary heads the stage")
	assert_false(lines[1].get_node("Indent").visible, "at the top level")
	assert_eq(lines[2].get_node("Text").text, FISH_LINE + " (10/10)", "each objective follows with its count")
	assert_true(lines[2].get_node("Indent").visible, "indented under the summary")
	assert_eq(lines[2].get_node("Status").texture, Quests._o09555cdd, "a done objective is ticked")
	assert_eq(lines[3].get_node("Status").texture, Quests._o2013df6f, "an open one is not")
	assert_eq(lines[4].get_node("Text").text, tr("QUEST_TASK_FORAGE_COUNTED") % ["20"], "unauthored, it falls back")


	await wait_process_frames(2)


func _odd4f6c12() -> void :
	var quests: Quests = (load("res://scenes/gui/elements/quests.tscn") as PackedScene).instantiate() as Quests

	add_child_autofree(quests)

	quests._od2f5c703([_ofc2b752d(2, [3])])
	quests.handle_quest_select(quests._o7e45072e(QUEST_KEY))

	var lines: Array = quests._o651994eb.get_children()

	assert_eq(lines.size(), 4, "two past stages, the current one and the tail")
	assert_eq(lines[2].get_node("Text").text, KILL_LINE + " (3/5)", "the stage line carries the counter")
	assert_eq(lines[2].get_node("Status").texture, Quests._o5b577627, "and the in-progress pip")


	await wait_process_frames(2)






func _ofb720446() -> Quests:
	for index in range(3):
		var definition: Dictionary = DEFINITION.duplicate(true)

		definition.name = ["Alpha", "Bravo", "Charlie"][index]

		Utils.quest_definitions[SORT_KEYS[index]] = definition

	var quests: Quests = (load("res://scenes/gui/elements/quests.tscn") as PackedScene).instantiate() as Quests

	add_child_autofree(quests)

	var batch: Array = []

	for key in SORT_KEYS:
		var info: Dictionary = _ofc2b752d(2, [3])

		info.key = key

		batch.append(info)

	quests._od2f5c703(batch)

	return quests


func _o4c2a1131() -> void :
	var quests: Quests = _ofb720446()

	assert_eq(quests.rows_by_key.size(), 3, "every row is indexed")
	assert_eq(quests._o7e45072e(SORT_KEYS[1]).key, SORT_KEYS[1], "a key returns its own row")
	assert_null(quests._o7e45072e("nosuchquest"), "an unknown key returns nothing")

	quests._od2f5c703([])

	assert_true(quests.rows_by_key.is_empty(), "a rebuild drops the old index")

	for key in SORT_KEYS:
		Utils.quest_definitions.erase(key)

	await wait_process_frames(2)



func _o1b549cd6() -> void :
	var quests: Quests = _ofb720446()
	var alpha: QuestElement = quests._o7e45072e(SORT_KEYS[0])
	var bravo: QuestElement = quests._o7e45072e(SORT_KEYS[1])
	var charlie: QuestElement = quests._o7e45072e(SORT_KEYS[2])
	var requirement_passes: Array[int] = [0]

	quests.request_requirement_update.connect( func() -> void : requirement_passes[0] += 1)

	assert_eq(quests.in_progress.get_children(), [alpha, bravo, charlie] as Array[Node], "sorted by name to begin with")

	quests.in_progress.move_child(alpha, 2)

	var moved: Array[Node] = [bravo, charlie, alpha]

	var counter: Dictionary = _ofc2b752d(2, [4])

	counter.key = SORT_KEYS[1]

	quests._o5bd42967(counter)

	assert_eq(quests.in_progress.get_children(), moved, "a counter step leaves the order alone")
	assert_eq(requirement_passes[0], 0, "and asks for no requirement pass")

	var advance: Dictionary = _ofc2b752d(3, [0])

	advance.key = SORT_KEYS[1]

	quests._o5bd42967(advance)

	assert_eq(quests.in_progress.get_children(), moved, "a stage move inside the group leaves it alone too")
	assert_eq(requirement_passes[0], 1, "but does ask for a requirement pass")
	assert_eq(bravo.get_node(Quests._od42dfd6e).text, tr("QUESTS_ROW_PROGRESS") % ["3", "5"], "and repaints the row")

	quests._o5bd42967({"key": SORT_KEYS[1], "finished": true})

	assert_eq(quests.in_progress.get_children(), [alpha, charlie] as Array[Node], "a change of group re-sorts the list")
	assert_eq(quests.completed.get_children(), [bravo] as Array[Node], "and files the row under Completed")

	for key in SORT_KEYS:
		Utils.quest_definitions.erase(key)

	await wait_process_frames(2)





func _o51436952() -> void :
	Utils.quest_definitions[QUEST_KEY].achievementRequirements = [ACHIEVEMENT_KEY]
	Utils.achievement_definitions[ACHIEVEMENT_KEY] = {"name": ACHIEVEMENT_NAME, "description": "", "stageCount": 1}

	var quests: Quests = (load("res://scenes/gui/elements/quests.tscn") as PackedScene).instantiate() as Quests
	var requirement_passes: Array[int] = [0]

	add_child_autofree(quests)

	quests.request_requirement_update.connect( func() -> void : requirement_passes[0] += 1)
	quests._od2f5c703([_ofc2b752d(0, [0])])

	var quest: QuestElement = quests._o7e45072e(QUEST_KEY)

	quests.handle_quest_select(quest)

	var lines: Array = quests._o4e72adfb.get_children()

	assert_eq(quest.achievement_requirements, [ACHIEVEMENT_KEY], "the row reads the gate from the definition")
	assert_false(quests._o980ebee6(quest), "locked before the achievement is finished")
	assert_true(quests._o18820986.visible, "the requirements section shows")
	assert_eq(lines.size(), 1, "one line for the achievement")
	assert_eq(lines[0].text, tr("MUST_COMPLETED_ACHIEVEMENT") % [ACHIEVEMENT_NAME], "named by its definition")
	assert_eq(lines[0].modulate, Quests._oc71a1bbe, "in the unmet colour")

	var passes_before: int = requirement_passes[0]

	quests._o895dfc11._od2f5c703([{"key": ACHIEVEMENT_KEY, "stage": 1}])

	assert_gt(requirement_passes[0], passes_before, "the achievement batch asks for a requirement pass")
	assert_true(quests._o980ebee6(quest), "unlocked once the achievement is finished")

	quests._oca15dd08({})

	assert_eq(quests._o4e72adfb.get_children()[0].modulate, Quests._o756faae8, "the line turns met")

	Utils.achievement_definitions.erase(ACHIEVEMENT_KEY)


	await wait_process_frames(2)
