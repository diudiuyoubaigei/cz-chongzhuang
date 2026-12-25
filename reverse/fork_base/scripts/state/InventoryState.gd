class_name InventoryState

extends GameState
















var slots: Array[Dictionary] = []


var size: int = 0












func apply(_0: Dictionary) -> void :
	if _0.get("type", -1) != Modules.ContainerType.Inventory:
		return

	match _0.opcode:
		Opcodes.ContainerOpcode.Batch:
			set_slots(_0.slots)
		Opcodes.ContainerOpcode.Update:
			apply_updates(_0.updates)
		Opcodes.ContainerOpcode.SlotLock:
			set_slot_lock(_0.index, _0.locked)
		_:
			return

	emit_changed()



func set_slots(_1: Array) -> void :
	ensure_size()


	for _2 in range(slots.size()):
		slots[_2] = _oa2ee6510(_2)

	for _3 in _1:
		if "index" in _3 and _3.index >= 0 and _3.index < slots.size():
			slots[_3.index] = _3



func apply_updates(_4: Array) -> void :
	ensure_size()

	for _5 in _4:
		match _5.flag:

			Modules.ContainerUpdateFlag.Purge:
				for _6 in range(slots.size()):
					slots[_6] = _oa2ee6510(_6)
			Modules.ContainerUpdateFlag.Shift:
				shift_slot(_5.from, _5.to)
			_:
				set_slot(_5.slot)


func set_slot(_7: Dictionary) -> void :
	ensure_size()

	if "index" in _7 and _7.index >= 0 and _7.index < slots.size():
		slots[_7.index] = _7



func shift_slot(_8: int, _9: int) -> void :
	if _8 < 0 or _9 < 0 or _8 >= slots.size() or _9 >= slots.size():
		return

	slots[_9] = slots[_8]
	slots[_9].index = _9
	slots[_8] = _oa2ee6510(_8)


func set_slot_lock(_10: int, _11: bool) -> void :
	ensure_size()

	if _10 >= 0 and _10 < slots.size():
		slots[_10].locked = _11


func _o85a26e9e(_12: int) -> String:
	if _12 < 0 or _12 >= slots.size():
		return ""

	return slots[_12].get("key", "")


func _o74bdc216() -> int:
	var _13: int = 0

	for _14 in slots:
		if _14.get("key", "") != "":
			_13 += 1

	return _13



func ensure_size() -> void :
	if size == 0:
		size = Modules._o9e538697.INVENTORY_SIZE

	while slots.size() < size:
		slots.append(_oa2ee6510(slots.size()))


func clear() -> void :
	slots.clear()
	size = 0

	emit_changed()


func _oa2ee6510(_15: int) -> Dictionary:
	return {"index": _15, "key": "", "count": 0, "locked": false}
