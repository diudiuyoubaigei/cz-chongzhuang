extends GutTest










var saved_packer: RefCounted


var saved_items: Dictionary = {}


var saved_touch: bool = false


var tablets: TabletState
var bag: InventoryState






const _o3d256e84: Dictionary = {
	"tablet_kingdom": {"teleport": {"name": "Kingdom of Kaetram", "x": 300, "y": 200, "index": 1}}, 
	"tablet_zeta": {"teleport": {"name": "Zeta", "x": 120, "y": 80, "index": 0}}, 
	"tablet_escape": {"teleport": {"name": "Home", "x": 50, "y": 60, "index": 2, "origin": "wastelands", "channel": 5}}
}


const KINGDOM_PIN: String = "tablet:tablet_kingdom"





func _o7594f807() -> void :
	saved_packer = Network.packer
	Network.packer = EchoPacker.new()
	Network.send_queue.clear()

	saved_touch = Modules._o8fc0f70e

	tablets = TabletState.new()
	tablets._o5d755dbc(_o3d256e84)

	bag = InventoryState.new()

func _o8d502f94() -> void :
	Network.send_queue.clear()
	Network.packer = saved_packer
	Modules._o8fc0f70e = saved_touch

	StateHub.markers._o576601d6(TabletConstants._obc770ff1, {})

	for key in saved_items:
		Utils.item_definitions[key] = saved_items[key]

	saved_items.clear()

	StateHub.tablets.clear()
	StateHub.inventory.clear()

	await wait_process_frames(1)






func _ob174c1ab(own_state: bool = true) -> WorldMap:
	var stage: Control = Control.new()

	stage.size = Vector2(800.0, 450.0)

	_o57cdab87(stage)

	var map: WorldMap = (load("res://scenes/gui/elements/world_map.tscn") as PackedScene).instantiate() as WorldMap

	stage.add_child(map)
	map.show()

	if own_state:
		map.rail.bind(tablets, bag)

	await wait_process_frames(4)

	return map




func fill_bag(slots: Array) -> void :
	for index in slots.size():
		bag.slots.append({"index": index, "key": slots[index][0], "count": slots[index][1], "locked": false})

	bag.emit_changed()


func sent() -> Array[IncomingPacket]:
	var packets: Array[IncomingPacket] = []

	for bytes in Network.send_queue:
		packets.append(IncomingPacket.new(bytes))

	return packets


func _oc1221237(packet: IncomingPacket) -> Array:
	return [packet.read_byte(), packet.read_byte(), packet.read_short(), packet.read_int()]



func _o1a2c0172() -> void :
	tablets.set_count("tablet_kingdom", 1200)
	fill_bag([["tablet_kingdom", 3], ["tablet_zeta_noted", 2]])

	var map: WorldMap = await _ob174c1ab()
	var keys: Array[String] = []

	for row in map.rail.list.get_children():
		keys.append((row as TabletRow).key)

	assert_eq(keys, ["tablet_zeta", "tablet_kingdom", "tablet_escape"] as Array[String], "by the file, not the key")

	var kingdom: TabletRow = map.rail.rows["tablet_kingdom"]
	var zeta: TabletRow = map.rail.rows["tablet_zeta"]
	var escape: TabletRow = map.rail.rows["tablet_escape"]

	assert_eq([kingdom._o876ae9b8.text, kingdom._o64c2ede5.text, kingdom._o64c2ede5.visible], ["1200", "+3", true])
	assert_eq([zeta._o876ae9b8.text, zeta._o64c2ede5.text], ["0", "+2"], "a noted stack counts as the bag")
	assert_false(escape._o64c2ede5.visible, "nothing in the bag, no green count")
	assert_eq(escape.name_label.text, tr("TABLETS_ESCAPE_TO").format({"name": "Home"}, "{{_}}"), "the escape says where it lands")
	assert_eq(map.rail._oa91fb5a0.text, tr("TABLETS_STOCKED").format({"count": 1, "total": 3}, "{{_}}"))
	assert_false(map.rail.store_all_button.disabled, "five in the bag to store")
	assert_false(map.rail.empty_state.visible)

func _obf7d086a() -> void :
	var map: WorldMap = await _ob174c1ab()

	assert_true(map.rail.empty_state.visible, "no tablet anywhere")
	assert_true(map.rail.list_scroll.visible, "every destination stays listed under the hint (D5)")
	assert_false(map.rail.rows["tablet_kingdom"].held, "and draws faded")
	assert_lt(map.rail.empty_state.get_index(), map.rail.list_scroll.get_index(), "the hint sits above the list")
	assert_true(map.rail.store_all_button.disabled)

func _o0751094e() -> void :
	var map: WorldMap = await _ob174c1ab()

	tablets.apply({"opcode": Opcodes.ContainerOpcode.Update, "type": Enums.ContainerType.TabletStore, "item_key": "tablet_zeta", "quantity": 4})

	await wait_process_frames(2)

	assert_eq(map.rail.rows["tablet_zeta"]._o876ae9b8.text, "4")
	assert_false(map.rail.empty_state.visible, "one stored is enough to list them")

func _oed96f1fe() -> void :
	tablets.set_count("tablet_kingdom", 2)

	var map: WorldMap = await _ob174c1ab()

	watch_signals(map.rail)

	map.rail.select("tablet_kingdom")

	assert_true(map.rail.rows["tablet_kingdom"].selected)
	assert_false(map.rail.rows["tablet_zeta"].selected)
	assert_eq(map.rail._o9c82b0bc["tablet_kingdom"].texture_normal, Resources._oa4eb3ce0("tablet_kingdom").hover, "the tile wears the lit pin")
	assert_eq(map.rail.rows["tablet_kingdom"].icon_rect.texture, Resources._oa4eb3ce0("tablet_kingdom").hover, "and so does the row")
	assert_signal_emitted_with_parameters(map.rail, "selection_changed", ["tablet_kingdom"])
	assert_eq(map.detail.name_label.text, "Kingdom of Kaetram")
	assert_eq(map.detail.status_label.text, tr("TABLETS_STORED").format({"count": 2}, "{{_}}"))
	assert_false(map.detail.store_button.visible, "nothing in the bag to store")
	assert_false(map.detail._oa4d992aa.disabled)






func _o534de536(index: int, key: String, count: int) -> Dictionary:
	var slot: Dictionary = {"index": index, "key": key, "count": count, "locked": false}

	return {"opcode": Opcodes.ContainerOpcode.Update, "type": Modules.ContainerType.Inventory, "updates": [{"flag": Modules.ContainerUpdateFlag.Update, "slot": slot}]}

func _o3ccb0ff5() -> void :
	var map: WorldMap = await _ob174c1ab()

	map.rail.select("tablet_kingdom")

	assert_false(map.detail.store_button.visible, "nothing in the bag yet")
	assert_true(map.detail._oa4d992aa.disabled, "and none to use")

	watch_signals(map.rail)


	bag.apply(_o534de536(4, "tablet_kingdom", 1))
	bag.apply(_o534de536(4, "tablet_kingdom", 3))

	await wait_process_frames(2)

	assert_signal_emit_count(map.rail, "refreshed", 1, "one redraw for the frame")
	assert_eq(map.rail.rows["tablet_kingdom"]._o64c2ede5.text, "+3")
	assert_true(map.detail.store_button.visible, "Store wakes without a reopen")
	assert_eq(map.detail.store_button.text, tr("TABLETS_STORE").format({"count": 3}, "{{_}}"))
	assert_false(map.detail._oa4d992aa.disabled)
	assert_false(map.rail.store_all_button.disabled)


	bag.apply(_o534de536(4, "", 0))

	await wait_process_frames(2)

	assert_false(map.rail.rows["tablet_kingdom"]._o64c2ede5.visible)
	assert_false(map.detail.store_button.visible, "and sleeps again when the bag empties")
	assert_true(map.rail.store_all_button.disabled)

func _o37a6eace() -> void :
	var map: WorldMap = await _ob174c1ab(false)
	var live_bag: InventoryState = StateHub.inventory


	StateHub.reset()
	StateHub.tablets._o5d755dbc(_o3d256e84)

	assert_same(StateHub.inventory, live_bag, "the bag is cleared in place, not replaced")

	StateHub.inventory.apply({"opcode": Opcodes.ContainerOpcode.Batch, "type": Modules.ContainerType.Inventory, "slots": [{"index": 0, "key": "tablet_zeta", "count": 2, "locked": false}]})

	await wait_process_frames(2)

	assert_eq(map.rail.rows["tablet_zeta"]._o64c2ede5.text, "+2", "the login batch reaches the rail")

	map.rail.select("tablet_zeta")

	assert_true(map.detail.store_button.visible)




func _o8e81eb7a(locks: Array) -> Dictionary:
	return {"opcode": Opcodes.ContainerOpcode.Locks, "type": Enums.ContainerType.TabletStore, "locks": locks}

func _o010adf94() -> void :
	var group: Array = []

	for achievement in ["Rat King", "Miner", "", "Fisher"]:
		group.append({"key": achievement.to_lower(), "name": achievement})

	tablets.set_count("tablet_kingdom", 2)
	fill_bag([["tablet_kingdom", 4], ["tablet_zeta", 1]])

	var map: WorldMap = await _ob174c1ab()

	tablets.apply(_o8e81eb7a([
		{"key": "tablet_kingdom", "requirements": [
			{"type": Enums.TabletRequirement.Quest, "entries": [{"key": "royaldrama", "name": "Royal Drama"}]}, 
			{"type": Enums.TabletRequirement.AnyAchievement, "entries": group}
		]}, 
		{"key": "tablet_zeta", "requirements": [
			{"type": Enums.TabletRequirement.Achievement, "entries": [{"key": "miner", "name": "Miner"}]}
		]}
	]))

	map.rail.select("tablet_kingdom")

	await wait_process_frames(3)

	var zeta_tile: TabletTile = map.rail._o9c82b0bc["tablet_zeta"]
	var kingdom_pin: TabletPin = map.marker_nodes[KINGDOM_PIN] as TabletPin
	var zeta_pin: TabletPin = map.marker_nodes["tablet:tablet_zeta"] as TabletPin
	var hidden: String = tr("TABLETS_LOCK_HIDDEN")
	var names: String = tr("TABLETS_LIST_MORE").format({"names": tr("TABLETS_LIST_SEPARATOR").join(PackedStringArray(["Rat King", "Miner", hidden])), "count": 1}, "{{_}}")

	assert_true(zeta_tile.lock.visible and zeta_tile.lock.badge.visible, "the tile is crossed, with a badge")
	assert_eq(zeta_tile.texture_normal, Resources._oa4eb3ce0("tablet_zeta").pressed, "on the dark row though it is held")
	assert_eq(zeta_pin.lock.badge.texture, zeta_pin.lock.achievement_texture, "an achievement wears the medal")
	assert_eq(kingdom_pin.lock.badge.texture, kingdom_pin.lock.quest_texture, "a quest first wears the Quests icon")
	assert_true(map.rail.rows["tablet_zeta"].lock.visible, "the row is crossed too")
	assert_false(map.rail.rows["tablet_zeta"].lock.badge.visible, "without a badge beside its words")
	assert_true(map.detail.lock.visible, "and so is the bar")

	assert_eq(map.detail.requirement_label.text, "\n".join(PackedStringArray([
		tr("TABLETS_LOCK_QUEST").format({"name": "Royal Drama"}, "{{_}}"), 
		tr("TABLETS_LOCK_ANY").format({"names": names}, "{{_}}")
	])), "exactly what is missing, a long group cut short")
	assert_true(map.detail._oa4d992aa.disabled, "Teleport waits")
	assert_true(map.detail.store_button.visible and not map.detail.store_button.disabled, "storing does not")


	tablets.apply(_o8e81eb7a([]))

	await wait_process_frames(3)

	assert_false(map.rail._o9c82b0bc["tablet_zeta"].lock.visible)
	assert_false(kingdom_pin.lock.visible)
	assert_false(map.detail.requirement_label.visible)
	assert_false(map.detail._oa4d992aa.disabled, "Teleport is back")

func _oca23df10() -> void :
	var map: WorldMap = await _ob174c1ab()
	var detail: TabletDetail = map.detail

	assert_eq(detail.join_names(["A"] as Array[String]), "A")
	assert_eq(detail.join_names(["A", "B"] as Array[String]), tr("TABLETS_LIST_OR_TWO").format({"first": "A", "last": "B"}, "{{_}}"))
	assert_eq(detail._o710ea975({"type": Enums.TabletRequirement.Achievement, "entries": [{"key": "x", "name": ""}]}), 
		tr("TABLETS_LOCK_ACHIEVEMENT").format({"name": tr("TABLETS_LOCK_HIDDEN")}, "{{_}}"), "a secret one is a hidden achievement")


	if TranslationServer.get_locale().begins_with("en"):
		assert_eq(detail.join_names(["A", "B", "C"] as Array[String]), "A, B, or C")
		assert_eq(detail._o710ea975({"type": Enums.TabletRequirement.Quest, "entries": [{"key": "q", "name": "Royal Drama"}]}), "Finish the quest: Royal Drama")



func _o753e4006() -> void :
	tablets.set_count("tablet_kingdom", 7)
	fill_bag([["tablet_zeta", 2]])

	var map: WorldMap = await _ob174c1ab()
	var kingdom: Dictionary = StateHub.markers._od7bd5d05(KINGDOM_PIN)

	assert_eq(int(kingdom.category), Enums.MarkerCategory.Tablet)
	assert_eq([kingdom.x, kingdom.y, kingdom.count, kingdom.bag], [300, 200, 7, 0])
	assert_eq(int(StateHub.markers._od7bd5d05("tablet:tablet_zeta").bag), 2)

	await wait_process_frames(2)

	var stored_pin: TabletPin = map.marker_nodes[KINGDOM_PIN] as TabletPin
	var bag_pin: TabletPin = map.marker_nodes["tablet:tablet_zeta"] as TabletPin
	var faded_pin: TabletPin = map.marker_nodes["tablet:tablet_escape"] as TabletPin

	assert_eq([stored_pin.badge.visible, stored_pin.badge_label.text], [true, "7"])
	assert_eq(bag_pin.badge_label.text, "+2", "a bag-only pin shows the bag in green")
	assert_false(faded_pin.badge.visible, "held none, no badge")
	assert_eq(faded_pin.texture_normal, Resources._oa4eb3ce0("tablet_escape").pressed, "and the pin wears the dark row")
	assert_eq(stored_pin.texture_normal, Resources._oa4eb3ce0("tablet_kingdom").normal)
	assert_eq((stored_pin.texture_normal as AtlasTexture).region, (load("res://resources/warps/kingdomofkaetram.tres") as AtlasTexture).region, "the kingdom wears its warp pin")


	var icon_scale: float = map.get_icon_scale()

	assert_eq(stored_pin.size, Vector2(WorldMap.WARP_ICON_SIZE, WorldMap.WARP_ICON_SIZE), "the warp pins' size")
	assert_eq(stored_pin.scale, Vector2(icon_scale, icon_scale), "scaled with the zoom as they were")
	assert_almost_eq(stored_pin.badge.get_global_transform().get_scale().x, map.elements_container.get_global_transform().get_scale().x, 0.001, "the badge keeps its own size")



func _o3ef1a5fb() -> void :
	var map: WorldMap = await _ob174c1ab()
	var holder: SubViewport = SubViewport.new()

	_o57cdab87(holder)
	map.get_parent().remove_child(map)
	holder.add_child(map)

	holder.size = Vector2i(400, 300)
	map.apply_layout()

	await wait_process_frames(2)

	assert_true(map.compact, "a small screen takes the compact layout")
	assert_eq(map.rail.custom_minimum_size.x, float(TabletRail._o0a0c5878))
	assert_false(map.rail.list_scroll.visible and map.rail._of5d4921d.visible, "rows or tiles, never both")

	holder.size = Vector2i(2400, 1400)
	map.apply_layout()

	await wait_process_frames(2)

	assert_false(map.compact, "a big screen takes the desktop layout")
	assert_eq(map.rail.custom_minimum_size.x, float(TabletRail._of9afacf5))



func _o92f2deda() -> void :
	var popup: TabletStorePopup = (load("res://scenes/gui/popups/world_map/tablet_store_popup.tscn") as PackedScene).instantiate() as TabletStorePopup

	_o57cdab87(popup)

	popup._oabc4109e("tablet_kingdom", "Kingdom of Kaetram", 3)

	assert_eq(popup.amount, 3, "All by default")

	popup._odf5b8040(TabletConstants._o5d4cf1ad)

	assert_eq(popup.amount, 1)
	assert_eq(popup.buttons.accept_text, tr("TABLETS_STORE").format({"count": 1}, "{{_}}"))

	popup._odf5b8040(TabletConstants._o7ab1493f)

	assert_eq(popup.amount, 3, "five held to the three in the bag")

	watch_signals(popup)

	popup._odf5b8040(TabletConstants._o041dede5)

	assert_signal_emitted_with_parameters(popup, "amount_requested", [3])



func _of608c471() -> void :
	fill_bag([["tablet_kingdom", 3]])

	var map: WorldMap = await _ob174c1ab()

	map._o68627eb1("tablet_kingdom")

	assert_true(map._o0e0acb8a.visible, "the popup opens on the bag's tablets")

	map._o3b66166e()

	assert_false(map._o0e0acb8a.visible, "the popup steps aside once the deposit is sent")
	assert_eq(_oc1221237(sent()[0]), [Opcodes.ContainerOpcode.Deposit, Enums.ContainerType.TabletStore, 0, 3])


	map.show_notification("misc:TABLET_STORE_DANGER")

	assert_true(map.notification_popup.visible, "the refusal shows in the map")
	assert_string_contains(map.notification_popup.message_label.text, tr("misc:TABLET_STORE_DANGER"))
	assert_ne(tr("misc:TABLET_STORE_DANGER"), "misc:TABLET_STORE_DANGER", "in words, not the key")



func _o48763616() -> void :
	saved_items["tablet_kingdom"] = Utils.item_definitions["tablet_kingdom"]

	var definition: Dictionary = (Utils.item_definitions["tablet_kingdom"] as Dictionary).duplicate(true)

	definition["teleport"] = _o3d256e84.tablet_kingdom.teleport
	Utils.item_definitions["tablet_kingdom"] = definition

	StateHub.tablets.clear()

	var menu: ActionMenu = _o75810f5b("tablet_kingdom", 1)
	var store: ActionButton = menu._obb6cc386(TabletConstants._o2b1826c2)

	assert_not_null(store, "a tablet offers Store")
	assert_eq(store.texture_normal, Resources._o7298761d.normal, "the folded map")
	assert_eq((store.get_node(ActionMenu._o3102f925) as Tooltip).text, "ACTION_STORE")
	assert_null(_o75810f5b("logs", 1)._obb6cc386(TabletConstants._o2b1826c2), "logs do not")

	store.pressed.emit()

	assert_eq(_oc1221237(sent()[0]), [Opcodes.ContainerOpcode.Deposit, Enums.ContainerType.TabletStore, 0, 1], "one, at once")

	Network.send_queue.clear()

	menu = _o75810f5b("tablet_kingdom", 6)

	watch_signals(menu)

	menu._obb6cc386(TabletConstants._o2b1826c2).pressed.emit()

	assert_signal_emitted_with_parameters(menu, "drop_amount_requested", [6])
	assert_true(Network.send_queue.is_empty(), "a stack asks first")

	menu._odd194e20(4)

	assert_eq(_oc1221237(sent()[0]), [Opcodes.ContainerOpcode.Deposit, Enums.ContainerType.TabletStore, 0, 4], "the answer is stored, not dropped")





func _o75810f5b(key: String, count: int) -> ActionMenu:
	var inventory: ContainerNode = (load("res://scenes/gui/elements/inventory.tscn") as PackedScene).instantiate() as ContainerNode

	_o57cdab87(inventory)
	inventory._obb391281([{
		"index": 0, "key": key, "count": count, "tab": 0, "locked": false, "durability": -1, "enchantments": {}, 
		"trophy": {}, "charges": 0, "pet_stamp": {}
	}])

	var slot: SlotElement = inventory.grid.get_child(0) as SlotElement
	var menu: ActionMenu = inventory.get_node("Action Menu") as ActionMenu

	inventory.set_action_menu_properties(slot)
	menu.update(0, slot)
	menu._oeb1ed3c5 = 0

	return menu



func _o1f2e6187() -> void :
	Modules._o8fc0f70e = true

	fill_bag([["tablet_kingdom", 2], ["tablet_kingdom", 5]])

	var map: WorldMap = await _ob174c1ab()

	await wait_process_frames(2)

	var pin: TabletPin = map.marker_nodes[KINGDOM_PIN] as TabletPin
	var hold: LongPress = pin.get_node(NodePath(LongPress._o5ee3c7d4)) as LongPress

	assert_not_null(hold, "a pin listens for a long press")

	hold.handle_timeout()

	assert_eq(map.rail.selected_key, "tablet_kingdom", "the hold picks the tablet")
	assert_true(pin.selected and pin._oca330956.visible, "and lights its pin")
	assert_true(map.detail.store_button.visible, "seven in the bag to store")

	map.detail.store_button.pressed.emit()

	assert_true(map._o0e0acb8a.visible, "Store asks how many")
	assert_eq(map._o0e0acb8a.amount, 7)

	map._o0e0acb8a.handle_accepted()

	var moves: Array = []

	for packet in sent():
		moves.append(_oc1221237(packet))

	var deposit: int = Opcodes.ContainerOpcode.Deposit
	var store: int = Enums.ContainerType.TabletStore

	assert_eq(moves, [[deposit, store, 0, 2], [deposit, store, 1, 5]], "both stacks")






class EchoPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
