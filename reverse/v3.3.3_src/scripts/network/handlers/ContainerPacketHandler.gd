class_name ContainerPacketHandler

extends RefCounted














static func read(packet: IncomingPacket) -> Dictionary:

	var info: Dictionary = {
		"opcode": packet.read_byte(), 
		"type": packet.read_byte(), 
	}


	match info.opcode:
		Opcodes.ContainerOpcode.Load:
			info["size"] = packet.read_short()
			info["tab_count"] = packet.read_byte()


			if info.type == Modules.ContainerType.Decoration or info.type == Modules.ContainerType.BoatHold:
				info["max_stack_size"] = packet.read_short()

		Opcodes.ContainerOpcode.Batch:
			info["slots"] = packet._oab23e3bc()

		Opcodes.ContainerOpcode.SlotLock:
			info["index"] = packet.read_short()
			info["locked"] = packet.read_boolean()

		Opcodes.ContainerOpcode.Token:
			info["gold_cost"] = packet.read_int()
			info["token_cost"] = packet.read_int()

		Opcodes.ContainerOpcode.Resize:
			info["size"] = packet.read_short()

		Opcodes.ContainerOpcode.Update:

			if info.type in Enums._o4c906f8f:
				info["item_key"] = packet.read_string()
				info["quantity"] = packet.read_int()
			else:
				var update_count: int = packet.read_short()
				info["updates"] = []

				for i in range(update_count):
					var update_info: Dictionary = {
						"flag": packet.read_byte()
					}

					if update_info.flag == Modules.ContainerUpdateFlag.Update:
						update_info["slot"] = packet._ocf119f93()
					elif update_info.flag == Modules.ContainerUpdateFlag.Clear:
						update_info["slot"] = {"index": packet.read_short()}
					elif update_info.flag == Modules.ContainerUpdateFlag.Shift:
						update_info["from"] = packet.read_short()
						update_info["to"] = packet.read_short()


					info["updates"].append(update_info)

		Opcodes.ContainerOpcode.Open:
			var count: int = packet.read_short()
			info["ownership"] = {}

			for i in range(count):
				var item_key: String = packet.read_string()
				var quantity: int = packet.read_int()
				info["ownership"][item_key] = quantity

		Opcodes.ContainerOpcode.Locks:
			info["locks"] = ContainerPacketHandler._oe54954e8(packet)

	return info







static func _oe54954e8(packet: IncomingPacket) -> Array[Dictionary]:
	var locks: Array[Dictionary] = []
	var tablet_count: int = packet.read_short()

	for i in range(tablet_count):
		var tablet_key: String = packet.read_string()
		var requirements: Array[Dictionary] = []
		var requirement_count: int = packet.read_byte()

		for j in range(requirement_count):
			var requirement: Dictionary = {"type": packet.read_byte(), "entries": []}
			var entry_count: int = packet.read_byte()

			for k in range(entry_count):
				requirement.entries.append({"key": packet.read_string(), "name": packet.read_string()})

			requirements.append(requirement)

		locks.append({"key": tablet_key, "requirements": requirements})

	return locks
