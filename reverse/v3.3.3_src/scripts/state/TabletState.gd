class_name TabletState

extends GameState














var counts: Dictionary[String, int] = {}



var locks: Dictionary[String, Array] = {}



var catalogue: Array[Dictionary] = []


var _o58087358: bool = false









func apply(info: Dictionary) -> void :

	if info.get("type", -1) != Enums.ContainerType.TabletStore:
		return

	match info.get("opcode", -1):
		Opcodes.ContainerOpcode.Open:
			set_counts(info.get("ownership", {}))

		Opcodes.ContainerOpcode.Update:
			set_count(str(info.get("item_key", "")), int(info.get("quantity", 0)))

		Opcodes.ContainerOpcode.Locks:
			set_locks(info.get("locks", []))


		_:
			return

	emit_changed()




func set_counts(ownership: Dictionary) -> void :
	counts.clear()

	for key in ownership:
		set_count(str(key), int(ownership[key]))





func set_count(key: String, count: int) -> void :

	if key.is_empty():
		return


	if count <= 0:
		counts.erase(key)
		return

	counts[key] = count




func _o1f0101ac(key: String) -> int:
	return counts.get(key, 0)




func set_locks(list: Array) -> void :
	locks.clear()

	for lock in list:
		var requirements: Array = lock.get("requirements", [])


		if not requirements.is_empty():
			locks[str(lock.get("key", ""))] = requirements




func is_locked(key: String) -> bool:
	return locks.has(key)




func _o19af8b05(key: String) -> Array:
	return locks.get(key, [])


func _o735309f6() -> int:
	var stocked: int = 0

	for tablet in _o2e86fd08():

		if _o1f0101ac(tablet.key) > 0:
			stocked += 1

	return stocked




func _o2e86fd08() -> Array[Dictionary]:

	if _o58087358:
		return catalogue

	_o5d755dbc(Utils.item_definitions)

	return catalogue





func _o5d755dbc(definitions: Dictionary) -> void :
	catalogue.clear()

	for key in definitions:
		var definition: Variant = definitions[key]


		if not definition is Dictionary or not (definition as Dictionary).get("teleport") is Dictionary:
			continue

		catalogue.append(_oe3bfb56d(str(key), definition.teleport))

	catalogue.sort_custom(_o27a82fb4)

	_o58087358 = true





func _oe3bfb56d(key: String, teleport: Dictionary) -> Dictionary:
	var quests: Array[String] = []

	quests.assign(teleport.get("quests", []))

	return {
		"key": key, 
		"name": str(teleport.get("name", key)), 
		"x": int(teleport.get("x", 0)), 
		"y": int(teleport.get("y", 0)), 
		"quests": quests, 
		"origin": str(teleport.get("origin", "")), 
		"channel": int(teleport.get("channel", 0)), 
		"index": int(teleport.get("index", -1))
	}



func _o27a82fb4(a: Dictionary, b: Dictionary) -> bool:
	var a_index: int = a.index
	var b_index: int = b.index


	if a_index == b_index:
		return str(a.key) < str(b.key)


	if a_index < 0 or b_index < 0:
		return b_index < 0

	return a_index < b_index




func get_entry(key: String) -> Dictionary:
	for tablet in _o2e86fd08():

		if tablet.key == key:
			return tablet

	return {}




func _o37a72fef(key: String) -> bool:
	return not get_entry(key.trim_suffix(TabletConstants._o489a8f82)).is_empty()








static func _o65351f04(inventory: InventoryState, key: String, unlocked_only: bool = false) -> int:
	var total: int = 0

	for slot in _o581be0c5(inventory, key, unlocked_only):
		total += int(slot.get("count", 0))

	return total






static func _o581be0c5(inventory: InventoryState, key: String, unlocked_only: bool = false) -> Array[Dictionary]:
	var found: Array[Dictionary] = []

	for slot in inventory.slots:
		var slot_key: String = str(slot.get("key", ""))


		if slot_key != key and slot_key != key + TabletConstants._o489a8f82:
			continue


		if unlocked_only and bool(slot.get("locked", false)):
			continue

		found.append(slot)

	return found




func _oa8490292(inventory: InventoryState) -> int:
	var total: int = 0

	for tablet in _o2e86fd08():
		total += _o65351f04(inventory, tablet.key, true)

	return total




static func get_locked_slots(inventory: InventoryState) -> Array[int]:
	var locked: Array[int] = []

	for slot in inventory.slots:

		if bool(slot.get("locked", false)):
			locked.append(int(slot.get("index", -1)))

	return locked






static func _of73493b0(key: String) -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Use, {
		"type_byte": Enums.ContainerType.TabletStore, 
		"key_string": key
	})







static func _o545ad172(inventory: InventoryState, key: String, amount: int) -> void :
	var left: int = amount

	for slot in _o581be0c5(inventory, key):

		if left <= 0:
			return

		var taken: int = mini(left, int(slot.get("count", 0)))

		_oe45ec591(int(slot.get("index", -1)), taken)

		left -= taken





static func _oe45ec591(index: int, amount: int) -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Deposit, {
		"type_byte": Enums.ContainerType.TabletStore, 
		"slot_short": index, 
		"amount_int": amount
	})




static func _o008caab2(inventory: InventoryState) -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Deposit, {
		"type_byte": Enums.ContainerType.TabletStore, 
		"slot_short": -1, 
		"lockedSlots_short_array": get_locked_slots(inventory)
	})



func clear() -> void :
	counts.clear()
	locks.clear()
	catalogue.clear()

	_o58087358 = false

	emit_changed()
