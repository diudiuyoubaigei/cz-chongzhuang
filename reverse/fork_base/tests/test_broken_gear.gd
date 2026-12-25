extends GutTest



















var gui: GUI


var saved_fade_duration: float = 0.0


var saved_slots: Array = []






const PIECE: String = "midaschestplate"


const _o0ee0584f: String = "daggerlight"








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_slots = StateHub.equipment.slots.duplicate()

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	gui.inventory._obb391281([])


func _o8d502f94() -> void :
	StateHub.equipment.set_slots(saved_slots)

	await wait_process_frames(1)








func _o88f5aacd(index: int, key: String, durability: int) -> Dictionary:
	return {"index": index, "key": key, "count": 1 if key != "" else -1, "tab": 0, "locked": false, 
		"durability": durability, "enchantments": {}}





func _oc4ccedcb(key: String, durability: int) -> Dictionary:
	return {
		"type": Modules.Equipment.Chestplate, "key": key, "count": 1, "enchantments": {}, "durability": durability, 
		"charges": 0, "attack_stats": Utils._o59605080(), "defense_stats": Utils._o59605080(), 
		"bonuses": Utils._o1851f924(), "transparent": false, "show_hair": false, "override_base": false, 
		"foreground": false, "background": false, "path_type": Utils._o143660f5(Modules.Equipment.Chestplate)
	}


func inventory_slot(index: int) -> SlotElement:
	return gui.inventory.grid.get_child(index) as SlotElement


func _o9f656cf2() -> Button:
	return gui.profile.equipment_page.equipments.get_node(Modules._o128a04ca[Modules.Equipment.Chestplate]) as Button





func _o67421e9b(tokens: int, pieces: Array) -> Dictionary:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Repair, Opcodes.Repair.List)

	outgoing.write_int(tokens)
	outgoing.write_unsigned_byte(pieces.size())

	for piece in pieces:
		outgoing.write_unsigned_byte(piece[0])
		outgoing.write_short(piece[1])
		outgoing.write_string(piece[2])
		outgoing.write_short(piece[3])
		outgoing.write_short(piece[4])
		outgoing.write_int(piece[5])

	return RepairHandler.read(IncomingPacket.new(outgoing.buffer))




func _oa6bf734a() -> void :
	var slot: SlotElement = inventory_slot(0)

	gui.inventory.set_slot(_o88f5aacd(0, PIECE, 0))

	assert_true(slot._o89c6edc6(), "durability 0 is broken")
	assert_true(slot.broken_tint.visible, "the red wash is up")
	assert_true(slot.broken_icon.visible, "the cracked badge is up")
	assert_false(slot.durability_bar.visible, "an empty bar is not drawn")
	assert_eq(slot.icon_texture.material, slot._o0201fd37, "the icon is greyed")

	gui.inventory.set_slot(_o88f5aacd(0, PIECE, 37))

	assert_false(slot._o89c6edc6(), "a repaired piece is whole again")
	assert_false(slot.broken_tint.visible, "the wash is gone")
	assert_false(slot.broken_icon.visible, "the badge is gone")
	assert_true(slot.durability_bar.visible, "the bar is back")
	assert_eq(int(slot.durability_bar.value), 37, "at the repaired percent")
	assert_null(slot.icon_texture.material, "the icon is in colour")

	gui.inventory.set_slot(_o88f5aacd(0, _o0ee0584f, -1))

	assert_false(slot.broken_icon.visible, "an item with no durability is never broken")

	gui.inventory.set_slot(_o88f5aacd(0, "", 0))

	assert_false(slot.broken_icon.visible, "an empty slot is never broken")



func _o6dddeeb7() -> void :
	StateHub.equipment.apply({"equipments": [_oc4ccedcb(PIECE, 1)]})
	gui.profile.rebuild_sheet()

	StateHub.equipment.apply({"equipments": [_oc4ccedcb("", -1)]})
	gui.profile.rebuild_sheet()

	gui.inventory.set_slot(_o88f5aacd(4, PIECE, 0))

	var icon: TextureRect = _o9f656cf2().get_node("Icon") as TextureRect

	assert_true(inventory_slot(4)._o89c6edc6(), "the bag slot carries the broken piece")
	assert_eq(icon.modulate, Color.WHITE, "the emptied worn slot is not washed red")
	assert_null(icon.material, "nor greyed")
	assert_false(_o9f656cf2().get_node("Durability").visible, "and has no bar")




func _o344eb233() -> void :
	var bar: TextureProgressBar = _o9f656cf2().get_node("Durability") as TextureProgressBar
	var icon: TextureRect = _o9f656cf2().get_node("Icon") as TextureRect

	StateHub.equipment.apply({"equipments": [_oc4ccedcb(PIECE, 90)]})
	gui.profile.rebuild_sheet()

	assert_true(bar.visible, "the bar shows")
	assert_eq(int(bar.value), 90, "at the worn percent")

	StateHub.equipment.apply({"equipments": [_oc4ccedcb(PIECE, 42)]})
	gui.profile.rebuild_sheet()

	assert_eq(int(bar.value), 42, "and follows the update")
	assert_eq(icon.modulate, Color.WHITE, "a worn piece is not washed red")

	StateHub.equipment.apply({"equipments": [_oc4ccedcb(PIECE, 0)]})
	gui.profile.rebuild_sheet()

	assert_false(bar.visible, "a broken piece has no bar")
	assert_eq(icon.modulate, EquipmentDisplay._o4209d053, "it is washed red")
	assert_not_null(icon.material, "and greyed")


func _o7494f96c() -> void :
	var equipment: Equipment = Equipment.new()

	equipment.equip({"key": PIECE, "count": 1, "durability": 80})
	equipment.durability = 0

	assert_eq(equipment._of7e17d14().durability, 0, "the serialized slot carries the new durability")

	equipment.free()




func _o217aa5c9() -> void :
	gui.bank.load(16, 1)
	gui.bank.display()
	gui.bank._obb391281([_o88f5aacd(0, _o0ee0584f, -1)])

	await wait_until( func() -> bool: return not gui.bank._o9b3a8c5d and not gui.bank._o4d9480b1, 5.0)

	gui.bank.set_slot(_o88f5aacd(1, PIECE, 0))

	await wait_until( func() -> bool: return not gui.bank._o4d9480b1, 5.0)
	await wait_process_frames(2)

	var node: SlotElement = gui.bank._o3e194868(1)

	assert_not_null(node, "the banked piece has a node")
	assert_true(node._o89c6edc6(), "it is marked broken")
	assert_true(node.broken_icon.visible, "with the badge")

	gui.bank.set_slot(_o88f5aacd(1, PIECE, 55))

	await wait_until( func() -> bool: return not gui.bank._o4d9480b1, 5.0)
	await wait_process_frames(2)

	node = gui.bank._o3e194868(1)

	assert_false(node._o89c6edc6(), "the update clears it")
	assert_true(node.durability_bar.visible, "and its bar is back")




func _of4a6bc9c() -> void :
	var slot: SlotElement = inventory_slot(2)
	var menu: ActionMenu = gui.inventory.action_menu

	gui.inventory.set_slot(_o88f5aacd(2, PIECE, 0))

	menu._o44bd966e = slot._o44bd966e
	menu.update(2, slot)

	assert_null(menu._obb6cc386(Modules._oa5ebe96e.Equip), "no Equip on a broken piece")
	assert_true(menu._oa0b16d1e.visible, "the reason shows")
	assert_eq(menu.name_label.text, tr("ITEM_BROKEN_NAME").replace("{{name}}", slot.display_name), "named broken")

	menu.close()

	gui.inventory.set_slot(_o88f5aacd(2, PIECE, 64))

	menu._o44bd966e = slot._o44bd966e
	menu.update(2, slot)

	assert_not_null(menu._obb6cc386(Modules._oa5ebe96e.Equip), "a repaired piece can be worn")
	assert_false(menu._oa0b16d1e.visible, "and has no reason line")




func _ob96b7423() -> void :
	var info: Dictionary = _o67421e9b(1234, [
		[Enums.RepairSource.Equipment, Modules.Equipment.Chestplate, PIECE, 8350, 3, 50], 
		[Enums.RepairSource.Inventory, 7, "midasboots", 0, 3, 300]
	])

	assert_eq(info.opcode, Opcodes.Repair.List, "a list")
	assert_eq(info.tokens, 1234, "the balance")
	assert_eq(info.pieces.size(), 2, "both pieces")
	assert_eq(info.pieces[0], {
		"source": Enums.RepairSource.Equipment, "index": Modules.Equipment.Chestplate, "key": PIECE, 
		"durability": 8350, "price": 3, "full": 50}, "the worn piece")
	assert_eq(info.pieces[1].durability, 0, "the broken bag piece")



func _o91a58b8d() -> void :
	var piece: Dictionary = {"source": 0, "index": 0, "key": PIECE, "durability": 8350, "price": 3, "full": 50}

	assert_almost_eq(ColosseumRepair._oebaae2d1(piece, 10), 10.0 / 3.0, 0.0001, "ten tokens at three a percent")
	assert_almost_eq(ColosseumRepair._oebaae2d1(piece, 50), 16.5, 0.0001, "capped at what is missing")

	var expected: String = tr("COLOSSEUM_REPAIR_PREVIEW").replace("{{restored}}", "3.3").replace("{{after}}", "86.8")

	assert_eq(gui.colosseum_repair._o8f45e801(piece, 10), expected, "restored and after to one decimal")
	assert_eq(gui.colosseum_repair._o8f45e801(piece, 50), tr("COLOSSEUM_REPAIR_FULL"), "full at the full cost")



func _of26b1810() -> void :
	var panel: ColosseumRepair = gui.colosseum_repair
	var first: Dictionary = _o67421e9b(100, [
		[Enums.RepairSource.Equipment, Modules.Equipment.Chestplate, PIECE, 8350, 3, 50], 
		[Enums.RepairSource.Inventory, 7, "midasboots", 0, 3, 300]
	])

	panel.handle_list(first.tokens, first.pieces)
	panel.select(1)

	assert_eq(panel.list.get_child_count(), 2, "a row per piece")
	assert_true((panel.list.get_child(1) as ColosseumRepairRow)._oa0b16d1e.visible, "the broken piece wears its badge")
	assert_false((panel.list.get_child(0) as ColosseumRepairRow)._oa0b16d1e.visible, "the worn one does not")
	assert_eq(int(panel.slider.max_value), 300, "the picker runs to the full cost")
	assert_eq(int(panel.slider.value), 100, "starting on what the balance covers")
	assert_false(panel._oec9aed58.disabled, "which can be spent")

	panel.slider.value = 101

	assert_true(panel._oec9aed58.disabled, "one token past the balance cannot")

	var second: Dictionary = _o67421e9b(10, [
		[Enums.RepairSource.Inventory, 7, "midasboots", 3000, 3, 210]
	])

	panel.handle_list(second.tokens, second.pieces)

	assert_eq(panel.selected, 0, "the same piece stays selected once the worn one is gone")
	assert_false((panel.list.get_child(0) as ColosseumRepairRow)._oa0b16d1e.visible, "repaired, no badge")

	panel.handle_list(0, [] as Array[Dictionary])

	assert_true(panel.empty_label.visible, "nothing to repair says so")
	assert_false(panel.detail.visible, "and hides the picker")
