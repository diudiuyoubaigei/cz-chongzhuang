extends GutTest









var game: GameBase
var runner: LessonRunner
var triggers: LessonTriggers


var saved_slots: Array[Dictionary] = []
var _o9d2d93ef: int = 0
var _o0379f76c: Vector2i = Vector2i.ZERO
var _o518bef47: String = ""


var sent_before: int = 0






const Fakes = preload("res://tests/fixtures/lesson_fakes.gd")






func _o7594f807() -> void :
	Fakes._o4d703307()

	sent_before = Fakes._o051f6591()
	saved_slots = StateHub.inventory.slots.duplicate()
	_o9d2d93ef = StateHub.inventory.size
	_o0379f76c = Vector2i(StateHub.player.health, StateHub.player.max_health)
	_o518bef47 = StateHub.vehicle.boarded


	StateHub.vehicle.boarded = ""

	game = Fakes._ofd77f1e3(self)
	runner = game.interface.lesson_runner

	triggers = LessonTriggers.new()

	game.add_child(triggers)

	triggers.initialize(game, runner)
	triggers.set_process(false)


func _o8d502f94() -> void :
	game.free()

	StateHub.inventory.slots.assign(saved_slots)
	StateHub.inventory.size = _o9d2d93ef
	StateHub.player.health = _o0379f76c.x
	StateHub.player.max_health = _o0379f76c.y
	StateHub.vehicle.boarded = _o518bef47

	Network.send_queue.resize(sent_before)

	Fakes._o8cf4fe4a()




func _o790d5631(id: String) -> bool:
	return runner._o6bcd1128(id)


func _o116414a1() -> void :
	NetEvents.ability_received.emit({"opcode": Opcodes.Ability.Add, "key": "dash", "slot": 0})

	assert_true(_o790d5631("dash"), "gaining Dash asks for its lesson")

	StateHub.lessons.report("ability_used:dash")

	assert_true(_o790d5631("cooldown"), "the first use asks for the cooldown")


func _of9356614() -> void :
	var food: Button = Button.new()

	game.interface.add_child(food)

	LessonTargets.register(Hotbar._o2de3e841, food)

	StateHub.player.max_health = 100
	StateHub.player.health = 80

	triggers._o82220c4e()

	assert_false(_o790d5631("eat_hotbar"), "healthy, nothing")

	StateHub.player.health = 30

	triggers._o82220c4e()

	assert_true(_o790d5631("eat_hotbar"), "under half with food on the bar")



func _o190cc53a() -> void :
	var food: Button = Button.new()

	game.interface.add_child(food)

	LessonTargets.register(Hotbar._o2de3e841, food)

	runner.request("dash")

	StateHub.player.max_health = 100
	StateHub.player.health = 30

	triggers._o82220c4e()

	assert_true(runner._off727ee6("eat_hotbar"), "waits behind the lesson on screen")

	StateHub.player.health = 90

	triggers._o82220c4e()

	assert_false(_o790d5631("eat_hotbar"), "healed meanwhile, it is taken back")

	runner.end(false)

	StateHub.player.health = 30

	triggers._o82220c4e()

	assert_eq(runner.lesson_id, "eat_hotbar", "hurt again, it plays")

	StateHub.player.health = 90

	triggers._o82220c4e()

	assert_eq(runner.lesson_id, "eat_hotbar", "one on screen plays on")



func _o70d0632e() -> void :
	var slot: Fakes.LessonCoolingSlot = Fakes.LessonCoolingSlot.new()

	game.interface.add_child(slot)

	LessonTargets.register(LessonTriggers._o057fdd29, slot)

	runner.request("dash")

	StateHub.lessons.report("ability_used:dash")
	slot.cooldown.visible = true

	triggers._o3700b179()

	assert_true(runner._off727ee6("cooldown"), "waits behind the lesson on screen while the slot cools")

	slot.cooldown.visible = false

	triggers._o3700b179()

	assert_false(_o790d5631("cooldown"), "the slot came back first, so it is taken back")

	runner.end(false)

	StateHub.lessons.report("ability_used:dash")

	assert_eq(runner.lesson_id, "cooldown", "the next dash plays it")


func _ob84ef068() -> void :
	var far: Fakes.LessonDrop = _o762d68e3("far", Fakes._o20f40944 + Vector2i(9, 0))

	triggers._o6c101072()

	assert_false(_o790d5631("loot_pickup"), "a drop out of reach is not the player's")

	var near: Fakes.LessonDrop = _o762d68e3("near", Fakes._o20f40944 + Vector2i(1, 1))

	triggers._o6c101072()

	assert_true(_o790d5631("loot_pickup"), "one in reach is")
	assert_eq(LessonTargets._oe9bbf86a(LessonTriggers._o7b53af80), near, "and is what the lesson points at")

	watch_signals(StateHub.lessons)

	near.free()
	triggers._o6c101072()

	assert_signal_emitted_with_parameters(StateHub.lessons, "fact_reported", ["loot_picked"])

	far.free()


func _o364b98ad() -> void :
	var meat: Fakes.LessonDrop = _o762d68e3("meat", Fakes._o20f40944 + Vector2i(1, 6))

	triggers._o6c101072()

	assert_false(_o790d5631("loot_pickup"), "not while it lies out of reach")

	game.player.grid_position = Fakes._o20f40944 + Vector2i(1, 4)
	triggers._o6c101072()

	assert_true(_o790d5631("loot_pickup"), "walking over to it asks")
	assert_eq(LessonTargets._oe9bbf86a(LessonTriggers._o7b53af80), meat, "and points at it")

	game.player.grid_position = Fakes._o20f40944
	meat.free()


func _obb9fc7c0() -> void :
	StateHub.inventory.size = 4
	StateHub.inventory.slots.assign([slot(0, "coppersword"), slot(1, ""), slot(2, ""), slot(3, "")])
	StateHub.inventory.emit_changed()

	assert_false(_o790d5631("equip"), "the weapon logged in with is not new")

	StateHub.inventory.slots[1] = slot(1, "bronzesword")
	StateHub.inventory.emit_changed()

	assert_false(_o790d5631("equip"), "not on the frame it lands, the server may be putting it on")

	triggers._oc122b20c()

	assert_true(_o790d5631("equip"), "a weapon picked up and still in the bag is")
	assert_eq(triggers.equip_weapon, "bronzesword", "and is what the lesson is about")


func _o766dd983() -> void :
	StateHub.inventory.size = 2
	StateHub.inventory.slots.assign([slot(0, ""), slot(1, "")])
	StateHub.inventory.emit_changed()

	StateHub.inventory.slots[0] = slot(0, "coppersword")
	StateHub.inventory.emit_changed()
	StateHub.inventory.slots[0] = slot(0, "")
	StateHub.inventory.emit_changed()

	triggers._oc122b20c()

	assert_false(_o790d5631("equip"), "gone from the bag by the next look, so nothing to teach")


func _o6a07a566() -> void :
	StateHub.inventory.size = 2
	StateHub.inventory.slots.assign([slot(0, "coppersword"), slot(1, "")])

	triggers._odaf1b797 = false
	triggers._o9b2f04e5()

	assert_true(triggers._odaf1b797, "the bag is known at once")

	StateHub.inventory.slots[1] = slot(1, "bowoak")
	StateHub.inventory.emit_changed()
	triggers._oc122b20c()

	assert_true(_o790d5631("equip"), "the first weapon after it is new")
	assert_eq(triggers.equip_weapon, "bowoak", "the bow, not the sword")


func _o32adbee5() -> void :
	StateHub.inventory.size = 2
	StateHub.inventory.slots.assign([slot(0, ""), slot(1, "")])
	StateHub.inventory.emit_changed()

	triggers._ob566aeff({
		"opcode": Opcodes.Equipment.Equip, "type": Modules.Equipment.Weapon, "key": "coppersword"
	})

	StateHub.inventory.slots[0] = slot(0, "coppersword")
	StateHub.inventory.emit_changed()
	triggers._oc122b20c()

	assert_false(_o790d5631("equip"), "the sword taken off for the bow teaches nothing")



func _of5c9e0a1() -> void :
	var bow_slot: Button = Button.new()

	game.interface.add_child(bow_slot)
	(game.interface.inventory.slots as Dictionary)["bowoak"] = bow_slot

	StateHub.inventory.size = 2
	StateHub.inventory.slots.assign([slot(0, "bowoak"), slot(1, "")])
	StateHub.inventory.emit_changed()

	game.interface.equip_requested.emit(["aerostaff", "bowoak"])

	assert_true(_o790d5631("equip"), "the equip lesson comes up")
	assert_eq(triggers.equip_weapon, "bowoak", "about the item the player carries")

	triggers._of411b03c("equip", {"target": LessonTriggers.WEAPON_TARGET})

	assert_eq(LessonTargets._o2b136e48(LessonTriggers.WEAPON_TARGET), bow_slot, "the second step points at its slot")



func _o07f10a67() -> void :
	runner.request("dodge")

	assert_true(_o790d5631("dodge"), "asked for")
	assert_ne(runner.lesson_id, "dodge", "but not playing before the lane")

	runner.request("cooldown")

	assert_eq(runner.lesson_id, "cooldown", "another lesson plays meanwhile")

	runner.skip()

	assert_eq(runner.lesson_id, "", "and the dodge still waits")

	NetEvents.ability_received.emit({"opcode": Opcodes.Ability.Telegraph, "friendly": true})

	assert_eq(runner.lesson_id, "", "the player's own footprint is no warning")

	NetEvents.ability_received.emit({"opcode": Opcodes.Ability.Telegraph, "friendly": false})

	assert_eq(runner.lesson_id, "dodge", "the first warning lane plays it")



func _o91df43a3() -> void :
	var drop: Fakes.LessonDrop = _o762d68e3("meat", Fakes._o20f40944 + Vector2i(1, 0))

	triggers._o6c101072()

	assert_true(_o790d5631("loot_pickup"), "asked for")

	watch_signals(StateHub.lessons)

	drop.visible = false
	triggers._o6c101072()

	assert_signal_not_emitted(StateHub.lessons, "fact_reported", "hidden but still listed, it is not gone")
	assert_true(LessonTargets._oc80e9e40(LessonTriggers._o7b53af80), "and still holds the target")

	game.entities.entities.erase("meat")
	triggers._o6c101072()

	assert_signal_emitted_with_parameters(StateHub.lessons, "fact_reported", ["loot_picked"])
	assert_null(LessonTargets._oe9bbf86a(LessonTriggers._o7b53af80), "a hidden drop is no target")
	assert_false(LessonTargets._oc80e9e40(LessonTriggers._o7b53af80), "and a taken one lets the target go")

	game.entities.entities["meat"] = drop

	drop.visible = true
	triggers.loot_pointed = true
	game.entities.entities.erase("meat")
	game.entities.entities["bones"] = drop

	assert_true(triggers._o4d57a49d(), "handed out again as another drop, it is gone too")


func _o0bae368b() -> void :
	StateHub.inventory.size = 2
	StateHub.inventory.slots.assign([slot(0, "logs"), slot(1, "logs")])
	StateHub.inventory.emit_changed()

	assert_true(_o790d5631("full_bag"), "every slot taken")


func _o698259db() -> void :
	game.interface.house_entered.emit(false)

	assert_false(_o790d5631("house"), "a visitor gets nothing")

	game.interface.house_entered.emit(true)

	assert_true(_o790d5631("house"), "the owner gets the lesson")

	StateHub.lessons.report("housing:comfort")

	assert_true(_o790d5631("house_comfort"), "a comfort piece landing asks for its line")


func _o053c5dc7() -> void :
	NetEvents.vehicle_received.emit({"opcode": Opcodes.Vehicle.Boarded, "instance": "hull"})

	assert_true(_o790d5631("boat_sail"), "boarding asks for sailing")

	StateHub.vehicle.boarded = "hull"
	game.interface.action_buttons.fishing_available = true

	triggers.poll()

	assert_true(_o790d5631("boat_fish"), "the rod ready aboard asks for fishing")



func _o95f893d4() -> void :
	LessonBook.lessons["fish_cast"] = {"steps": [{"target": "fishing", "caption": "lessons:BOAT_FISH", "until": "fishing:cast|seconds:20"}]}

	var rod: Button = Button.new()

	rod.position = Vector2(300, 200)
	rod.size = Vector2(40, 40)

	game.interface.add_child(rod)
	LessonTargets.register("fishing", rod)

	game.interface.action_buttons.fishing_available = true
	triggers.poll()

	assert_eq(runner.lesson_id, "fish_cast", "the rod ready on foot plays the casting lesson")

	runner._process(0.1)


	var saved_skills: Dictionary = StateHub.skills.skills.duplicate(true)

	NetEvents.skill_updated.emit({
		"opcode": Opcodes.Skill.Update, 
		"type": Modules.Skills.Fishing, 
		"level": 1, 
		"experience": 10, 
		"percentage": 0.1, 
		"next_experience": 83
	})
	runner._process(0.1)

	StateHub.skills.skills = saved_skills

	assert_eq(runner.lesson_id, "", "the catch ends its step")
	assert_true(StateHub.lessons._obc2be6f8("fish_cast"), "and the lesson is saved")



func _o338529b2() -> void :
	game.interface.ability_workbench.unspent_points = 1
	game.interface._o5b748d6b = false

	triggers._o87b14a07(LessonTriggers._o88f4f349)

	assert_false(_o790d5631("workbench"), "held while the tutorial is unfinished")
	assert_false(_o790d5631("workbench_unspent"), "and the island's time does not count as unspent")

	game.interface._o5b748d6b = true

	triggers._o87b14a07(1.0)

	assert_true(_o790d5631("workbench"), "the first point asks for the workbench")
	assert_false(_o790d5631("workbench_unspent"), "not the reminder yet")

	triggers._o87b14a07(LessonTriggers._o88f4f349)

	assert_true(_o790d5631("workbench_unspent"), "ten minutes unspent asks again")


func _ocd42af92() -> void :
	Modules._oa94db18d = Modules.Minigame.Colosseum
	NetEvents.death_received.emit({})
	Modules._oa94db18d = Modules.Minigame.None

	assert_false(_o790d5631("first_death"), "a minigame keeps the bag, so nothing is asked")

	game.interface.housing.is_inside_house = true
	NetEvents.death_received.emit({})
	game.interface.housing.is_inside_house = false

	assert_false(_o790d5631("first_death"), "a house drops nothing, so nothing is asked")

	NetEvents.death_received.emit({})

	assert_true(_o790d5631("first_death"), "a death outside asks for it")



func _o868f4257() -> void :

	game.interface.crafting.visible = true
	game.interface.open["crafting"] = true

	StateHub.lessons.report(Crafting._ocec49276)

	assert_true(_o790d5631("craft"), "a quest's recipe on offer plays the guide")

	StateHub.lessons.report(Crafting._ocec49276)

	assert_eq(runner.queue.size(), 0, "a second report while it plays queues nothing more")

	runner.end(true)
	StateHub.lessons._o6a65d5af("craft")

	triggers.poll()
	StateHub.lessons.report(Crafting._ocec49276)

	assert_false(_o790d5631("craft"), "seen, no later window plays it again")



func _o13405520() -> void :
	LessonBook.lessons["craft_many"] = {"steps": [{"target": "crafting:recipe", "caption": "lessons:CRAFT_PICK", "until": "interface:crafting_picked"}]}
	StateHub.lessons._o6a65d5af("craft_many")

	game.interface.crafting.visible = true
	game.interface.open["crafting"] = true

	triggers.poll()

	assert_false(_o790d5631("craft"), "the first window after it plays nothing")

	StateHub.lessons.report(Crafting._ocec49276)

	assert_false(_o790d5631("craft"), "nor does a quest's recipe on offer")


func _o53dc3077() -> void :
	LessonBook.lessons["first_death"] = LessonBook._o4baf6903("first_death").merged({"enabled": false}, true)

	assert_false(LessonBook.is_enabled("first_death"), "switched off")

	NetEvents.death_received.emit({})

	assert_false(_o790d5631("first_death"), "dying asks for nothing")
	assert_eq(runner.lesson_id, "", "nothing plays")
	assert_true(runner.queue.is_empty(), "and nothing waits")


func _oe604d971() -> void :
	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": LessonBook.get_ids()})

	NetEvents.ability_received.emit({"opcode": Opcodes.Ability.Add, "key": "dash", "slot": 0})
	NetEvents.vehicle_received.emit({"opcode": Opcodes.Vehicle.Boarded, "instance": "hull"})
	NetEvents.death_received.emit({})
	game.interface.house_entered.emit(true)

	assert_eq(runner.lesson_id, "", "nothing plays")
	assert_true(runner.queue.is_empty(), "and nothing waits")


func _of6338c8e() -> void :
	var saved: bool = Modules.GameSettings.show_house_guide

	Modules.GameSettings.show_house_guide = false

	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": []})
	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": ["house"]})

	assert_true(StateHub.lessons._obc2be6f8("house"), "the house lesson reads as seen")
	assert_eq(Fakes._o051f6591() - sent_before, 1, "and Seen went once")

	Modules.GameSettings.show_house_guide = saved





func _o762d68e3(instance: String, tile: Vector2i) -> Fakes.LessonDrop:
	var drop: Fakes.LessonDrop = Fakes.LessonDrop.new()

	drop.instance = instance
	drop.grid_position = tile

	game.entities.add_child(drop)
	game.entities.entities[instance] = drop

	return drop





func slot(index: int, key: String) -> Dictionary:
	return {"index": index, "key": key, "count": 1 if key != "" else 0}
