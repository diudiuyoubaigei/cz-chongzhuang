extends GutTest











var game: GameBase
var guide: StageGuide
var runner: LessonRunner
var triggers: LessonTriggers


var saved_definitions: Dictionary = {}
var _o261c36f1: Dictionary = {}
var _o765f7250: Dictionary = {}
var _ob758b2ad: bool = false
var saved_inventory: Array[Dictionary] = []
var _oefa7c286: Array[Dictionary] = []


var sent_before: int = 0


var targets: Dictionary = {}






const Fakes = preload("res://tests/fixtures/teaching_fakes.gd")
const LessonFakes = preload("res://tests/fixtures/lesson_fakes.gd")


const _oa07efba3: String = "res://scenes/entities/mob.tscn"


const QUEST: String = "tutorial"


const _o40533bcc: int = 2



const _o8428658c: Array[Vector2] = [Vector2(640, 360), Vector2(427, 240), Vector2(356, 200), Vector2(285, 160)]







func _o7594f807() -> void :
	saved_definitions = StateHub.quest_stages.definitions
	_o261c36f1 = StateHub.quest_stages.stages.duplicate()
	_o765f7250 = StateHub.quest_stages.finished.duplicate()
	_ob758b2ad = StateHub.quest_stages.received
	saved_inventory = StateHub.inventory.slots.duplicate()
	_oefa7c286 = StateHub.equipment.slots.duplicate()
	sent_before = LessonFakes._o051f6591()

	LessonBook.lessons = {}
	LessonBook.loaded = false

	StateHub.lessons.clear()
	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": []})

	StateHub.quest_stages.definitions = {QUEST: (Utils.quest_definitions[QUEST] as Dictionary).duplicate(true)}
	StateHub.quest_stages.stages = {}
	StateHub.quest_stages.finished = {}

	_ob5f30753([])
	_ocf0a18ed([])

	game = Fakes._ofd77f1e3(self)
	game.interface.size = Vector2(800, 450)

	runner = game.interface.lesson_runner

	guide = StageGuide.new()

	add_child(guide)

	guide.initialize(game, StateHub.quest_stages)
	guide.set_process(false)

	triggers = LessonTriggers.new()

	game.add_child(triggers)

	triggers.initialize(game, runner)
	triggers.set_process(false)

	_oa130bfbe()


func _o8d502f94() -> void :
	guide.free()
	game.free()

	StateHub.quest_stages.definitions = saved_definitions
	StateHub.quest_stages.stages = _o261c36f1
	StateHub.quest_stages.finished = _o765f7250
	StateHub.quest_stages.received = _ob758b2ad
	StateHub.inventory.slots.assign(saved_inventory)
	StateHub.equipment.slots.assign(_oefa7c286)

	Network.send_queue.resize(sent_before)

	LessonTargets.aliases.clear()
	targets.clear()

	LessonFakes._o8cf4fe4a()




func _oa130bfbe() -> void :
	for id in LessonBook.get_ids():
		for step in LessonBook._o4baf6903(id).get("steps", []):
			var target: String = str((step as Dictionary).get("target", ""))


			if target.is_empty() or targets.has(target) or target in [LessonTriggers.WEAPON_TARGET, LessonTriggers._oda00fcff]:
				continue

			add_target(target)

	for type in ProfileEquipment._oce0c6a26:
		add_target(ProfileEquipment._o37f9ece6 % type)




func add_target(target: String) -> void :

	if LessonTargets._oa4d3556d(target):
		var node: Node2D = Node2D.new()

		game.entities.add_child(node)

		node.global_position = game.get_viewport().get_canvas_transform().affine_inverse() * Vector2(400, 225)
		targets[target] = node

		LessonTargets.register(target, node)

		return

	var button: Button = Button.new()

	button.position = Vector2(300, 200)
	button.size = Vector2(40, 40)

	game.interface.add_child(button)

	targets[target] = button

	LessonTargets.register(target, button)




func _ob5f30753(keys: Array) -> void :
	var slots: Array[Dictionary] = []

	for index in keys.size():
		slots.append({"index": index, "key": str(keys[index]), "count": 1})

	StateHub.inventory.slots.assign(slots)




func _ocf0a18ed(keys: Array) -> void :
	var slots: Array[Dictionary] = []

	for index in keys.size():
		var key: String = str(keys[index])
		var belt: int = Utils._o67e8aa85(key)

		slots.append({"type": belt if belt >= 0 else index, "key": key})

	StateHub.equipment.slots.assign(slots)




func add_slot(key: String) -> Button:
	var slot: Button = Button.new()

	slot.position = Vector2(500, 300)
	slot.size = Vector2(32, 32)

	game.interface.add_child(slot)

	game.interface.inventory.slots[key] = slot

	return slot




func get_stage(stage_id: String) -> int:
	return StateHub.quest_stages._o49fd3a90(QUEST, stage_id)




func enter(stage_id: String) -> void :
	StateHub.quest_stages.apply({
		"opcode": Opcodes.Quest.Progress, 
		"quest": {"key": QUEST, "finished": false, "stage": get_stage(stage_id), "progress": [0], "npc_keys": [], "npc_positions": []}
	})





func _o2035fd2f(stage_id: String) -> void :
	var seen: Array = StateHub.lessons.seen.keys()

	StateHub.lessons.clear()
	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": seen})

	StateHub.quest_stages.stages = {}
	StateHub.quest_stages.apply({
		"opcode": Opcodes.Quest.Batch, 
		"quests": [{"key": QUEST, "finished": false, "stage": get_stage(stage_id), "progress": [0], "npc_keys": [], "npc_positions": []}]
	})



func settle() -> void :
	for index in _o40533bcc:
		triggers.poll()

	triggers.refresh_item_target()
	runner._process(0.1)
	guide._o0cfb253d()
	guide._o147ec2a0()
	runner._process(0.1)





func _o9cf3b4bf(key: String, open: bool) -> void :
	game.interface.open[key] = open

	settle()


func add_marked_rat() -> Mob:
	var rat: Mob = (load(_oa07efba3) as PackedScene).instantiate() as Mob

	game.entities.add_child(rat)

	rat._o97410544({"instance": "1-rat", "key": "tutorialrat", "x": 1580.5, "y": 110.5, "movement_speed": 64})
	rat.spawn()

	game.entities.entities[rat.instance] = rat

	var mark: MarkStub = MarkStub.new()

	mark.entity = rat

	game.pointers.add_child(mark)
	game.pointers.pointers[rat.instance] = mark

	return rat



func _of22fdc41() -> Array[String]:
	var asks: Array[String] = []
	var pointers: Variant = game.pointers

	if runner._o829f6f9e():
		asks.append("lesson %s" % runner.lesson_id)

	if pointers.quest_shown and not pointers.pointers.is_empty() and not guide._ocf56e9ba():
		asks.append("quest arrows")

	if not pointers.guide_targets.is_empty():
		asks.append("guide arrows")

	return asks


func _oe4a9e88b() -> bool:
	var bubble_up: bool = guide.bubbles.values().any(
		func(bubble: Variant) -> bool: return is_instance_valid(bubble) and (bubble as CanvasItem).visible
	)

	return bubble_up or is_instance_valid(guide.key_caps) or is_instance_valid(guide.pulsed_control)




func _o2d249f76(where: String) -> void :
	var asks: Array[String] = _of22fdc41()

	assert_lte(asks.size(), 1, "%s: one step at a time, not %s" % [where, asks])


	if runner._o829f6f9e():
		assert_false(_oe4a9e88b(), "%s: nothing beside the lesson %s" % [where, runner.lesson_id])




static func _o1b1e9fd0(control: Control) -> bool:
	return control != null and ControlFlash._o54bb6f04(control) != null





func _o5ed98f9f() -> void :
	game.player.grid_position = Vector2i(1656, 89)

	add_marked_rat()
	add_slot("coppersword")

	enter("yard_melee")
	settle()

	assert_false(runner._o6bcd1128(LessonTriggers._o3e6c80f4), "no click lesson before the sword is taken")
	assert_false(game.pointers.quest_shown, "and no arrow on the rats")

	_ob5f30753(["coppersword"])
	settle()

	assert_eq(runner.lesson_id, LessonTriggers.EQUIP_LESSON, "taken, the equip lesson asks for it")
	assert_false(runner._o6bcd1128(LessonTriggers._o3e6c80f4), "still nothing about the rats")

	_ob5f30753([])
	_ocf0a18ed(["coppersword"])
	settle()

	assert_ne(runner.lesson_id, LessonTriggers.EQUIP_LESSON, "worn, the equip lesson is done")
	assert_true(runner._o6bcd1128(LessonTriggers._o3e6c80f4), "and the rats are next")


func _obabb8c17() -> void :
	enter("yard_ranged")

	_ob5f30753(["bowoak"])
	triggers.poll()
	_ob5f30753([])
	_ocf0a18ed(["bowoak"])
	triggers.poll()

	assert_false(runner._o6bcd1128(LessonTriggers.EQUIP_LESSON), "put on before a second poll saw it in the bag")





func _o71426e46() -> void :
	var pointer: Pointer = (load("res://scenes/game/pointer.tscn") as PackedScene).instantiate() as Pointer

	add_child_autofree(pointer)

	var half: Vector2 = pointer._o781cf218() / 2.0
	var lift: float = - pointer.sprite.offset.y

	for size in _o8428658c:
		var view: Rect2 = Rect2(Vector2.ZERO, size)


		for spot in [
			Vector2(size.x - 10, size.y / 2), Vector2(10, size.y / 2), Vector2(size.x / 2, 40), Vector2(size.x / 2, size.y + 6), 
			Vector2(size.x - 10, 40)
		]:
			pointer.clipped = false
			pointer.original_position = spot
			pointer.update(view.get_center(), size, [], false)


			if not pointer.visible:
				continue

			var top: float = pointer.position.y - lift - half.y - Pointer._of125f599
			var bottom: float = pointer.position.y - lift + half.y
			var arrow: Rect2 = Rect2(pointer.position.x - half.x, top, half.x * 2.0, bottom - top)

			assert_true(view.encloses(arrow), "at %s the arrow over %s is whole on screen (%s)" % [size, spot, arrow])






func _o1ac793c0() -> void :
	var gui: GUI = GUI.new()
	var inventory: Menu = Menu.new()
	var world_map: Menu = Menu.new()
	var profile: Menu = Menu.new()
	var hud_button: Button = Button.new()
	var bag_slot: Button = Button.new()
	var belt_slot: Button = Button.new()

	inventory.darken_background = false
	world_map.hide_joystick = true
	profile.hide_joystick = true

	inventory.add_child(bag_slot)
	profile.add_child(belt_slot)

	gui.interfaces = {"inventory": inventory, "world_map": world_map, "profile": profile}

	assert_false(gui.is_lesson_covered(null, true), "nothing open covers nothing")

	gui.open_interfaces.assign(["inventory"])

	assert_true(gui.is_lesson_covered(null, true), "the bag covers the world")
	assert_false(gui.is_lesson_covered(hud_button, false), "but not the hotbar")

	gui.open_interfaces.assign(["world_map"])

	assert_true(gui.is_lesson_covered(hud_button, false), "the world map covers the HUD")
	assert_true(gui.is_lesson_covered(null, false), "and a step with no target")
	assert_true(gui.is_play_covered(), "and play")

	gui.open_interfaces.assign(["profile", "inventory"])

	assert_false(gui.is_lesson_covered(belt_slot, false), "the equipment holds its own step")
	assert_false(gui.is_lesson_covered(bag_slot, false), "and the bag beside it holds its own")

	gui.open_interfaces.assign(["inventory", "world_map"])

	assert_true(gui.is_lesson_covered(bag_slot, false), "the world map covers the bag")

	for node in [hud_button, inventory, world_map, profile, gui]:
		node.free()


func _o348f8a31() -> void :
	runner.request(LessonTriggers._o37195b7e)
	game.interface.covered = true
	settle()

	assert_eq(runner.lesson_id, LessonTriggers._o37195b7e, "the lesson keeps its place")
	assert_false(runner._o829f6f9e(), "behind the panel")
	assert_false(runner.is_on_screen(), "with its clock still")

	game.interface.covered = false
	settle()

	assert_true(runner._o829f6f9e(), "and back as the panel closes")






func _o61ce410d() -> void :
	var slot: Button = add_slot("bowoak")

	enter("yard_ranged")
	_ob5f30753(["bowoak"])
	settle()

	assert_eq(runner.lesson_id, LessonTriggers.EQUIP_LESSON, "the bow taken asks for the equip lesson")
	assert_eq(runner.step_index, 0, "the bag shut: open it")

	_o9cf3b4bf("inventory", true)

	assert_eq(runner.step_index, 1, "open: the bow")
	assert_same(LessonTargets._o2b136e48(runner._o28975742()), slot, "pointing at its slot")

	_o9cf3b4bf("inventory", false)

	assert_eq(runner.lesson_id, LessonTriggers.EQUIP_LESSON, "closing the bag does not cut it short")
	assert_eq(runner.step_index, 0, "it asks to open the bag again")

	_o9cf3b4bf("inventory", true)

	assert_eq(runner.step_index, 1, "and points at the bow once it is open")

	_ocf0a18ed(["coppersword"])
	StateHub.lessons.report("equipped:any")
	settle()

	assert_eq(runner.step_index, 1, "the sword put on by mistake changes nothing")

	var moved: Button = add_slot("bowoak")

	settle()

	assert_same(LessonTargets._o2b136e48(runner._o28975742()), moved, "the bow dragged to another slot is followed")

	_o2035fd2f("yard_ranged")
	settle()

	assert_eq(runner.lesson_id, LessonTriggers.EQUIP_LESSON, "a reconnect asks for it again")
	assert_eq(runner.step_index, 1, "on the step the open bag says")

	_ocf0a18ed(["bowoak"])
	settle()

	assert_ne(runner.lesson_id, LessonTriggers.EQUIP_LESSON, "worn, it is done")
	assert_true(StateHub.lessons._obc2be6f8(LessonTriggers.EQUIP_LESSON), "and counted")





func _o44b2882a() -> void :
	runner.request(LessonTriggers._ob007ce9d)
	settle()

	assert_true(runner._o829f6f9e(), "the eat lesson is up")
	assert_true(_o1b1e9fd0(targets["hotbar:food"]), "with an arrow at the food on the bar")

	runner.end(false)

	runner.request(LessonTriggers._od9d0e8c9)
	settle()

	assert_true(runner._o829f6f9e(), "the pick-up lesson is up")
	assert_same(game.pointers.lesson_target, targets[LessonTriggers._o7b53af80], "with an arrow over the drop")

	runner.end(false)
	settle()

	assert_null(game.pointers.lesson_target, "and none once it ends")


func _oe1394651() -> void :
	for id in LessonBook.get_ids():
		for step in LessonBook._o4baf6903(id).get("steps", []):
			var named: bool = not str((step as Dictionary).get("target", "")).is_empty() or (step as Dictionary).has(LessonRunner._ofb8365bf)

			assert_true(named, "lesson %s: a step with nothing to point at" % id)





func _ocf4d70c1() -> void :
	add_marked_rat()

	for key in ["coppersword", "bowoak", "copperpickaxe", "copperhelmet", "knife"]:
		add_slot(key)

	var stages: Array = StateHub.quest_stages.definitions[QUEST].stages

	for stage in stages:
		var stage_id: String = str(stage.id)

		enter(stage_id)

		var lead: Variant = StateHub.quest_stages._o38f2ae19(QUEST)


		if lead != null:
			game.player.grid_position = lead

		_ob5f30753(["knife", "copperpickaxe", "copperhelmet"] if stage_id.begins_with("quarry") or stage_id.begins_with("wood") else [])
		settle()

		_o2d249f76(stage_id)

		_ob5f30753(["coppersword", "bowoak"])
		settle()

		_o2d249f76(stage_id + ", carrying the weapons")

		_o9cf3b4bf("inventory", true)

		_o2d249f76(stage_id + ", the bag open")

		_o9cf3b4bf("inventory", false)
		_ob5f30753([])
		_ocf0a18ed(["coppersword", "bowoak", "copperpickaxe", "copperhelmet", "copperscythe", "copperaxe", "fishing_rod_t1"])
		settle()

		_o2d249f76(stage_id + ", armed")


		for index in 4:
			if not runner._o829f6f9e():
				break

			runner.skip()
			settle()

			_o2d249f76(stage_id + ", after a lesson")

		_ocf0a18ed([])





func _o9cd81686() -> void :
	var slot: Button = add_slot("copperpickaxe")

	_ob5f30753(["copperpickaxe"])
	enter("quarry_equip")
	settle()

	assert_eq(runner.lesson_id, LessonTriggers.EQUIP_TOOL_LESSON, "the tool lesson")
	assert_eq(runner._o28975742(), "inventory", "first the bag")
	assert_true(_o1b1e9fd0(targets["inventory"]), "with an arrow")

	_o9cf3b4bf("inventory", true)

	assert_same(LessonTargets._o2b136e48(runner._o28975742()), slot, "then the pickaxe")
	assert_true(_o1b1e9fd0(slot), "with an arrow")

	_o2035fd2f("quarry_equip")
	settle()

	assert_eq(runner.lesson_id, LessonTriggers.EQUIP_TOOL_LESSON, "a reconnect asks again")
	assert_same(LessonTargets._o2b136e48(runner._o28975742()), slot, "at the pickaxe, the bag still open")

	_o9cf3b4bf("inventory", false)
	_ob5f30753([])
	_ocf0a18ed(["copperpickaxe"])
	settle()

	assert_ne(runner.lesson_id, LessonTriggers.EQUIP_TOOL_LESSON, "on the belt, done")

	enter("quarry_mine")
	settle()

	_o5037d5ff(Enums.Equipment.ToolPickaxe, "the pickaxe")




func _oe9a01ecb() -> void :
	var first: bool = true

	for tool in [
		["camp_forage", "copperscythe", Enums.Equipment.ToolScythe], 
		["wood_chop", "copperaxe", Enums.Equipment.ToolAxe], 
		["pier_fish", "fishing_rod_t1", Enums.Equipment.ToolFishingRod]
	]:
		var key: String = str(tool[1])
		var slot: Button = add_slot(key)

		_ob5f30753([key])
		enter(str(tool[0]))
		settle()

		assert_eq(runner.lesson_id, LessonTriggers.EQUIP_TOOL_LESSON, "%s: the tool lesson" % key)
		assert_eq(runner._o28975742(), "inventory", "%s: first the bag" % key)
		assert_true(_o1b1e9fd0(targets["inventory"]), "%s: with an arrow" % key)

		_o9cf3b4bf("inventory", true)

		assert_same(LessonTargets._o2b136e48(runner._o28975742()), slot, "%s: then the tool" % key)
		assert_true(_o1b1e9fd0(slot), "%s: with an arrow" % key)

		_o2035fd2f(str(tool[0]))
		settle()

		assert_eq(runner.lesson_id, LessonTriggers.EQUIP_TOOL_LESSON, "%s: a reconnect asks again" % key)
		assert_same(LessonTargets._o2b136e48(runner._o28975742()), slot, "%s: at the tool, the bag still open" % key)

		_o9cf3b4bf("inventory", false)
		_ob5f30753([])
		_ocf0a18ed([key])
		settle()


		if first:
			assert_eq(runner.lesson_id, LessonTriggers.TOOLBELT_LESSON, "%s: on, then where it hangs" % key)

			_o5037d5ff(int(tool[2]), key)

			_o9cf3b4bf("profile", false)
		else:
			assert_ne(runner.lesson_id, LessonTriggers.TOOLBELT_LESSON, "%s: the belt is not explained again" % key)

		first = false

		_ocf0a18ed([])


func _od117d040() -> void :
	var slot: Button = add_slot("copperaxe")

	_ob5f30753(["copperaxe"])
	enter("wood_chop")
	_o9cf3b4bf("inventory", true)

	assert_eq(runner.lesson_id, LessonTriggers.EQUIP_TOOL_LESSON, "the tool lesson")
	assert_same(LessonTargets._o2b136e48(runner._o28975742()), slot, "at the axe")



func _o3fee64a4() -> void :
	var slot: Button = add_slot("knife")

	_ob5f30753(["knife", "logs"])
	enter("wood_fletch")
	settle()

	assert_eq(runner.lesson_id, LessonTriggers._o56bf4784, "the knife lesson")
	assert_eq(runner._o28975742(), "inventory", "first the bag")

	_o9cf3b4bf("inventory", true)

	assert_same(LessonTargets._o2b136e48(runner._o28975742()), slot, "then the knife")

	_o9cf3b4bf("inventory", false)

	assert_eq(runner._o28975742(), "inventory", "closed, the bag again")

	_o9cf3b4bf("inventory", true)
	_o9cf3b4bf("crafting", true)

	assert_ne(runner.lesson_id, LessonTriggers._o56bf4784, "the carving window open, done")

	_o9cf3b4bf("crafting", false)
	_o9cf3b4bf("inventory", false)
	enter("wood_arrows")
	settle()

	assert_eq(runner.lesson_id, LessonTriggers._o56bf4784, "the arrows ask for the knife again")





func _ocdd2f39d() -> void :
	for weapon in [
		["yard_sword_equip", "coppersword", LessonTriggers.EQUIP_LESSON], 
		["yard_shield_equip", "woodenshield", LessonTriggers._of38aff8b], 
		["yard_bow_equip", "bowoak", LessonTriggers.EQUIP_LESSON], 
		["yard_staff_equip", "aerostaff", LessonTriggers.EQUIP_LESSON]
	]:
		var slot: Button = add_slot(weapon[1])

		_ocf0a18ed([])
		_ob5f30753([weapon[1]])
		enter(weapon[0])
		settle()

		assert_eq(runner.lesson_id, weapon[2], "%s: its lesson" % weapon[1])
		assert_eq(runner._o28975742(), "inventory", "%s: first the bag" % weapon[1])

		_o9cf3b4bf("inventory", true)

		assert_same(LessonTargets._o2b136e48(runner._o28975742()), slot, "%s: then the weapon" % weapon[1])

		_o9cf3b4bf("inventory", false)

		assert_eq(runner._o28975742(), "inventory", "%s: closed, the bag again" % weapon[1])

		_o2035fd2f(weapon[0])
		settle()

		assert_eq(runner.lesson_id, weapon[2], "%s: a reconnect asks again" % weapon[1])

		_ob5f30753([])
		_ocf0a18ed([weapon[1]])
		settle()

		assert_ne(runner.lesson_id, weapon[2], "%s: worn, done" % weapon[1])



func _oad1a9efd() -> void :
	var spell: Button = _oc56f7e44(Abilities._o77fef3e0 % "breeze")
	var shown: Array[bool] = [false]

	LessonTargets._o28395965(Abilities._o403fdfe1, func() -> bool: return shown[0] and game.interface.is_open("abilities"))

	_ocf0a18ed(["aerostaff"])
	enter("yard_spell")
	settle()

	assert_eq(runner.lesson_id, LessonTriggers._o953e8429, "the spell lesson")
	assert_eq(runner._o28975742(), "abilities", "first the spellbook")
	assert_true(_o1b1e9fd0(targets["abilities"]), "with an arrow")

	_o9cf3b4bf("abilities", true)

	assert_eq(runner._o28975742(), Abilities._ob8331f4b, "then the Spells tab")

	shown[0] = true
	settle()

	assert_same(LessonTargets._o2b136e48(runner._o28975742()), spell, "then the spell the stage asks for")
	assert_true(_o1b1e9fd0(spell), "with an arrow")

	_o9cf3b4bf("abilities", false)

	assert_eq(runner._o28975742(), "abilities", "closed, the spellbook again")

	_o2035fd2f("yard_spell")
	settle()

	assert_eq(runner.lesson_id, LessonTriggers._o953e8429, "a reconnect asks again")

	_o9cf3b4bf("abilities", true)

	assert_same(LessonTargets._o2b136e48(runner._o28975742()), spell, "at the spell, the book still open")

	enter("yard_magic")
	settle()

	assert_ne(runner.lesson_id, LessonTriggers._o953e8429, "picked, the stage moved on and the lesson is done")


	LessonTargets.states.erase(Abilities._o403fdfe1)




func _oc56f7e44(target: String) -> Button:
	add_target(target)

	return targets[target]






func _o5037d5ff(type: int, tool: String) -> void :
	assert_eq(runner._o28975742(), "equipment", "%s: first the equipment" % tool)
	assert_true(_o1b1e9fd0(targets["equipment"]), "%s: with an arrow" % tool)

	_o9cf3b4bf("profile", true)

	var belt: Control = targets[ProfileEquipment._o37f9ece6 % type]

	assert_same(LessonTargets._o2b136e48(runner._o28975742()), belt, "%s: then its slot on the belt" % tool)
	assert_false(_o1b1e9fd0(belt), "%s: with no arrow at the tool" % tool)
	assert_eq(LessonRunner.get_button(runner.get_step()), LessonRunner._o83a132fb, "%s: and Okay to close it" % tool)

	_o9cf3b4bf("profile", false)

	assert_eq(runner._o28975742(), "equipment", "%s: closed, the equipment again" % tool)

	_o9cf3b4bf("profile", true)
	runner._oa15df676()
	settle()

	assert_ne(runner.lesson_id, LessonTriggers.TOOLBELT_LESSON, "%s: Okay ends it" % tool)

	_o9cf3b4bf("profile", false)






class MarkStub extends Node2D:

	var entity: Node2D
