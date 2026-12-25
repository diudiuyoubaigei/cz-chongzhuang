extends GutTest











const TILE: Vector2i = Vector2i(1580, 520)






func _o59ccacbc(value: int) -> PackedByteArray:
	return PackedByteArray([(value >> 8) & 255, value & 255])


func _o39dc51f3(value: int) -> PackedByteArray:
	return PackedByteArray([(value >> 24) & 255, (value >> 16) & 255, (value >> 8) & 255, value & 255])


func _od530ce23(value: String) -> PackedByteArray:
	var bytes: PackedByteArray = _o59ccacbc(value.to_utf8_buffer().size())

	bytes.append_array(value.to_utf8_buffer())

	return bytes



func _oba3f470e() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()
	var added: Dictionary = {"id": 21, "key": "test_brick_floor", "x": TILE.x, "y": TILE.y, "layer": 0, "flipped": false, "placed_by": "alice"}

	queue._o5ed7b7e9(0)

	assert_true(queue._o913482e3())

	var settled: Dictionary = queue.settle({"placed": [{"index": 0, "id": 21}], "refused": [{"index": 1, "reason": "housing:MISSING_MATERIALS"}], "refusal": "", "added": [added]})

	assert_eq(settled.batch.purpose, HousingBuildQueue.PURPOSE_PASTE)
	assert_eq(settled.changes, [{"before": null, "after": added}])
	assert_eq(settled.refused.size(), 1)
	assert_eq(settled.refused[0].reason, "housing:MISSING_MATERIALS")
	assert_false(queue._o913482e3())

func _o6c2147bf() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()

	queue.begin_gesture()
	queue._o5ed7b7e9(0)

	assert_eq(queue._o87083930[0].gesture, 2)

func _o893c83ff() -> void :
	var queue: HousingBuildQueue = HousingBuildQueue.new()

	queue._o5ed7b7e9(0)



	assert_true(queue._o34d3d399(HousingBuildQueue._o54c7ccc7 - 1).is_empty())
	assert_eq(queue._o34d3d399(HousingBuildQueue._o54c7ccc7).size(), 1)



func _oa09377a6() -> void :
	var bytes: PackedByteArray = PackedByteArray([Packets.Housing, Opcodes.Housing.HouseStats])

	bytes.append_array(_o59ccacbc(23))
	bytes.append_array(_o59ccacbc(30))
	bytes.append_array(PackedByteArray([2]))
	bytes.append_array(_od530ce23("bed"))
	bytes.append_array(PackedByteArray([6]))
	bytes.append_array(_od530ce23("plant"))
	bytes.append_array(PackedByteArray([2]))
	bytes.append_array(PackedByteArray([1]))

	var info: Dictionary = HousingHandler.read(IncomingPacket.new(bytes))

	assert_eq(info.comfort.total, 23)
	assert_eq(info.comfort.cap, 30)
	assert_eq(info.comfort.categories, [{"category": "bed", "comfort": 6}, {"category": "plant", "comfort": 2}])


	assert_true(info.decorated)

func _o1cc38c9a() -> void :
	var list: PackedByteArray = PackedByteArray([Packets.Housing, Opcodes.Housing.BlueprintList])

	list.append_array(_o59ccacbc(1))
	list.append_array(_od530ce23("hut"))
	list.append_array(_o59ccacbc(12))
	list.append_array(_o59ccacbc(1))
	list.append_array(_od530ce23("boardoak"))
	list.append_array(_o39dc51f3(24))

	var listed: Dictionary = HousingHandler.read(IncomingPacket.new(list))

	assert_eq(listed.blueprints, [{"name": "hut", "pieces": 12, "cost": [{"key": "boardoak", "count": 24}]}])

	var cost: PackedByteArray = PackedByteArray([Packets.Housing, Opcodes.Housing.BlueprintCost])

	cost.append_array(_od530ce23("hut"))
	cost.append_array(_o59ccacbc(12))
	cost.append_array(_o59ccacbc(1))
	cost.append_array(_od530ce23("boardoak"))
	cost.append_array(_o39dc51f3(24))
	cost.append_array(_o39dc51f3(30))

	var quoted: Dictionary = HousingHandler.read(IncomingPacket.new(cost))

	assert_eq(quoted.name, "hut")
	assert_eq(quoted.pieces, 12)
	assert_eq(quoted.cost, [{"key": "boardoak", "count": 24, "available": 30}])

func _od231c498() -> void :
	var bytes: PackedByteArray = PackedByteArray([Packets.Crafting, Opcodes.Crafting.Select])

	bytes.append_array(_od530ce23("tablet_mudwich"))
	bytes.append_array(_o59ccacbc(10))
	bytes.append_array(_o59ccacbc(26))
	bytes.append_array(_o59ccacbc(1))
	bytes.append_array(PackedByteArray([0]))
	bytes.append_array(PackedByteArray([3, Modules.Skills.Magic]))
	bytes.append_array(_o59ccacbc(26))
	bytes.append_array(PackedByteArray([Modules.Skills.Alchemy]))
	bytes.append_array(_o59ccacbc(16))
	bytes.append_array(PackedByteArray([Modules.Skills.Crafting]))
	bytes.append_array(_o59ccacbc(16))

	var info: Dictionary = CraftingHandler.read(IncomingPacket.new(bytes))

	assert_eq(info.skills.size(), 3)
	assert_eq(info.skills[1], {"skill": Modules.Skills.Alchemy, "experience": 16})

func _o7ec3cc84() -> void :
	var bytes: PackedByteArray = PackedByteArray([Packets.Crafting, Opcodes.Crafting.Select])

	bytes.append_array(_od530ce23("arrow"))
	bytes.append_array(_o59ccacbc(1))
	bytes.append_array(_o59ccacbc(5))
	bytes.append_array(_o59ccacbc(1))
	bytes.append_array(PackedByteArray([0, 0]))

	assert_eq(CraftingHandler.read(IncomingPacket.new(bytes)).skills, [])

func _ofc1314c9() -> void :
	assert_eq(Enums.TeleportStyle.Plain, 0)
	assert_eq(Enums.TeleportStyle.Arcane, 1)
	assert_eq(Enums.PromptType.Portal, 7)



func _o14b27ac9() -> void :
	var prompt: Prompt = (load("res://scenes/gui/elements/prompt.tscn") as PackedScene).instantiate() as Prompt

	add_child_autofree(prompt)

	var options: Array = []

	for index in 11:
		options.append({"label": "warps:PORTAL_DESTINATION;name=Mudwich"})

	var base_height: float = prompt._ob1968b83

	prompt.display({"key": "portal", "type": Enums.PromptType.Portal, "text": "warps:PORTAL_CHOOSE", "options": options})

	assert_eq(prompt.option_buttons.size(), 11)
	assert_true(prompt.option_buttons[10].visible)
	assert_eq(prompt._o5c0c287a.offset_bottom - prompt._o5c0c287a.offset_top, base_height + 4 * Prompt._of2c0d942, "six rows, four past the base two")

	prompt.display({"key": "quest", "type": Enums.PromptType.Instance, "text": "misc:ARE_YOU_SURE"})

	assert_eq(prompt._o5c0c287a.offset_bottom - prompt._o5c0c287a.offset_top, base_height, "back to the scene height")

func _o3912c879() -> void :
	var hud: HousingHUD = HousingHUD.new()
	var comfort: Dictionary = {"total": 9, "cap": 8, "categories": [{"category": "bed", "comfort": 6}, {"category": "weird", "comfort": 3}]}
	var text: String = hud._o564f6ae4(comfort)

	assert_true(text.contains(tr("HOUSING_COMFORT_BED")))
	assert_true(text.contains("Weird"), "a kind no translation names is capitalised")
	assert_true(text.contains(tr("HOUSING_COMFORT_CAPPED")), "the cap held the total back")
	assert_eq(hud._o564f6ae4({"total": 0, "cap": 10, "categories": []}), tr("HOUSING_COMFORT_NONE"))

	hud.free()
