class_name NetworkParser

extends Node








func _o1a051dca(packet: IncomingPacket) -> Dictionary:

	match packet.id:
		Packets.Entity:
			return _o2ed8c2ec(packet)

		Packets.Chat:
			return _of81a694d(packet)

		Packets.ContainerPacket:
			return _o3da8555e(packet)

		Packets.Points:
			return _oe7e842d8(packet)

		Packets.Poison:
			return _o7f4d8adf(packet)

		Packets.Hit:
			return _o196790c4(packet)

		Packets.Equipment:
			return _ofc517b5d(packet)

		Packets.Skill:
			return _oe68d10e0(packet)

		Packets.Appearance:
			return _o2a3e2041(packet)

		Packets.Store:
			return _o6477122c(packet)

		Packets.NPC:
			return _of9ad88c2(packet)

		Packets.Billboard:
			return _of2ddb4a6(packet)

		Packets.Effect:
			return _o97676d36(packet)

		Packets.Diurnal:
			return _od35c3b3a(packet)

		Packets.Command:
			return _o48e3ba20(packet)

		Packets.Crafting:
			return _o44b457c1(packet)

		Packets.LootBag:
			return _o8677af20(packet)

		Packets.Interface:
			return _oab461a62(packet)

		Packets.AnimationPacket:
			return _o4182836b(packet)

		Packets.Prompt:
			return _o7e611771(packet)

		Packets.CollectionLog:
			return _o0864d71e(packet)

		Packets.Heal:
			return _o19cc20a1(packet)

		Packets.Hotbar:
			return _o3ce6b71b(packet)

		Packets.ExperienceLamp:
			return _o16155b66(packet)

		Packets.Social:
			return _o2330ae3c(packet)

		Packets.Area:
			return _o0db0685e(packet)

		Packets.SpellBook:
			return _oe683b595(packet)

		Packets.Ability:
			return _o8202f20f(packet)

		Packets.Divinity:
			return _oe75f73df(packet)

		Packets.Achievement:
			return _o5706ae0e(packet)

		Packets.Rank:
			return _o56b429b9(packet)

		Packets.Tasks:
			return _o4ed59e13(packet)

		Packets.Bubble:
			return _o08391361(packet)

		Packets.Enchant:
			return _o4f9fe370(packet)

		Packets.Trade:
			return _of319c8d7(packet)

		Packets.Teleport:
			return _o4e75e88c(packet)

		Packets.Teleporter:
			return _ob52d753b(packet)

		Packets.TotalWeight:
			return _o3fe546d4(packet)

		Packets.Warp:
			return _o0c9f9c7d(packet)

		Packets.ATM:
			return _o30cba511(packet)

		Packets.DisplayNamePrompt:
			return _ocd855e86(packet)

		Packets.GlobalChat:
			return _o8919f1c5(packet)

		Packets.Dialogue:
			return _o94d4fdc1(packet)

		Packets.Adventuring:
			return _o2286a5da(packet)

		Packets.Emoji:
			return _oc6ae00a7(packet)

		Packets.Sound:
			return _o6eae3e32(packet)

		Packets.Minigame:
			return _o334cd0ee(packet)

		Packets.Error:
			return _oda2664fb(packet)

		Packets.Handshake:
			return _o7b3ef404(packet)

		Packets.Welcome:
			return _o24e6c861(packet)

		Packets.Network:
			return _obc3c209b(packet)

		Packets.Notification:
			return _ob621b56c(packet)

		_:

			return {}



func _o2ed8c2ec(packet: IncomingPacket) -> Dictionary:
	var entity_data: Dictionary = {
		"spawns": [], 
		"despawns": [], 
		"interact_enters": [], 
		"interact_exits": []
	}


	var flag_count: int = packet.read_byte()


	for flag in range(flag_count):

		var type: int = packet.read_byte()


		var count: int = packet.read_short()

		for i in range(count):
			match type:
				Modules.UpdateFlag.Spawn:
					entity_data["spawns"].append(packet._oc57aaf64())

				Modules.UpdateFlag.Despawn:
					entity_data["despawns"].append(packet._ofc594955())

				Modules.UpdateFlag.InteractEnter:
					entity_data["interact_enters"].append({
						"id": packet.read_int(), 
						"x": packet.read_short(), 
						"y": packet.read_short(), 
						"width": packet.read_short(), 
						"height": packet.read_short(), 
						"type": packet.read_byte()
					})

				Modules.UpdateFlag.InteractExit:
					entity_data["interact_exits"].append({
						"id": packet.read_int()
					})

	return entity_data


func _of81a694d(packet: IncomingPacket) -> Dictionary:

	var info: Dictionary = {
		"chat_type": packet.read_byte(), 
		"source": packet.read_string(), 
		"username": packet.read_string()
	}


	if info.chat_type == Modules.ChatType.PrivateMessage:
		info["display_name"] = packet.read_string()

	info["message"] = packet.read_string()
	info["colour"] = packet.read_string()

	return info


func _o3da8555e(packet: IncomingPacket) -> Dictionary:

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


func _oe7e842d8(packet: IncomingPacket) -> Dictionary:

	var info: Dictionary = {
		"opcode": packet.read_byte()
	}


	match info.opcode:
		Opcodes.Points.Batch:

			info["points"] = []

			var points_count: int = packet.read_byte()

			for i in range(points_count):
				info.points.append({
					"type": packet.read_byte(), 
					"value": packet.read_int(), 
					"max_value": packet.read_int(), 
				})

		Opcodes.Points.Update:

			info["type"] = packet.read_byte()
			info["value"] = packet.read_int()
			info["max_value"] = packet.read_int()

	return info


func _o7f4d8adf(packet: IncomingPacket) -> Dictionary:
	return {
		"type": packet.read_byte()
	}


func _o196790c4(packet: IncomingPacket) -> Dictionary:
	return {
		"instance": packet.read_string(), 
		"target_instance": packet.read_string(), 
		"health": packet.read_int(), 
		"type": packet.read_byte(), 
		"damage": packet.read_int(), 
		"is_aoe": packet.read_boolean(), 
		"projectile": packet.read_boolean(), 
		"effect_hit": packet.read_boolean(), 
		"combat_style": packet.read_byte(), 
		"skills": packet.read_string_array()
	}


func _ofc517b5d(packet: IncomingPacket) -> Dictionary:

	var info: Dictionary = {
		"opcode": packet.read_byte()
	}


	match info.opcode:
		Opcodes.Equipment.Equip:


			info["type"] = packet.read_byte()
			info["key"] = packet.read_string()
			info["count"] = packet.read_int()
			info["durability"] = packet.read_byte()
			info["enchantments"] = packet.read_enchantments()


			info["charges"] = packet.read_short()




			if info.type == Modules.Equipment.Mount and packet.remaining() >= 1:
				info["mounted"] = packet.read_boolean()

		Opcodes.Equipment.Unequip:
			info["type"] = packet.read_byte()
			info["count"] = packet.read_int()

		Opcodes.Equipment.Style:
			info["attack_style"] = packet.read_byte()
			info["attack_range"] = packet.read_double()



			info["attack_speed"] = packet.read_int() if packet.remaining() >= 4 else 1000

		Opcodes.Equipment.Mount:
			info["instance"] = packet.read_string()
			info["state"] = packet.read_boolean()

		Opcodes.Equipment.Durability:
			info["type"] = packet.read_byte()
			info["durability"] = packet.read_byte()

		Opcodes.Equipment.SetBonus:
			var set_count: int = packet.read_byte()
			var active_sets: Array = []

			for _i in range(set_count):
				active_sets.append(packet.read_string())

			info["active_sets"] = active_sets

	return info


func _oe68d10e0(packet: IncomingPacket) -> Dictionary:

	var info: Dictionary = {
		"opcode": packet.read_byte()
	}


	match info.opcode:
		Opcodes.Skill.Batch:
			info["total_experience"] = packet.read_long()
			info["combat_level"] = packet.read_short()
			info["total_level"] = packet.read_short()
			info["skills"] = []


			var skill_count: int = packet.read_byte()

			for i in range(skill_count):
				info.skills.append({
					"type": packet.read_byte(), 
					"level": packet.read_short(), 
					"experience": packet.read_int(), 
					"next_experience": packet.read_int(), 
					"percentage": packet.read_double(), 
					"drain": packet.read_short()
				})


		Opcodes.Skill.Update:
			info["type"] = packet.read_byte()
			info["level"] = packet.read_short()
			info["experience"] = packet.read_int()
			info["next_experience"] = packet.read_int()
			info["percentage"] = packet.read_double()
			info["drain"] = packet.read_short()
			info["with_hitsplat"] = packet.read_boolean()

	return info


func _o2a3e2041(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}



	match info.opcode:
		Opcodes.Appearance.Update:
			info.merge(packet._o4da1c6e9())

	return info


func _o6477122c(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}


	match info.opcode:
		Opcodes.Store.Open:
			info["key"] = packet.read_string()
			info["currency"] = packet.read_string()
			info["restricted"] = packet.read_boolean()
			info["global"] = packet.read_boolean()
			info["items"] = packet._o38ded5ef()


			info["virtual"] = packet.read_boolean()

			if info.virtual:
				info["tokens"] = packet.read_int()


			if info.global:
				info["global_points"] = packet.read_long()
				info["global_level"] = packet.read_int()
				info["next_level_points"] = packet.read_long()
				info["prev_level_points"] = packet.read_long()


				var contributor_count: int = packet.read_short()
				var contributors: Array = []

				for i in range(contributor_count):
					contributors.append({
						"name": packet.read_string(), 
						"count": packet.read_int()
					})

				info["contributors"] = contributors


			var allowed_count: int = packet.read_short()
			var allowed_items: Array = []

			for i in range(allowed_count):
				allowed_items.append(packet.read_string())

			info["allowed_items"] = allowed_items


			info["restock_at"] = packet.read_long() if packet.remaining() >= 8 else 0

		Opcodes.Store.Buy:
			info["currency"] = packet.read_string()
			info["tokens"] = packet.read_int()

		Opcodes.Store.Select:
			info["key"] = packet.read_string()
			info["index"] = packet.read_short()
			info["total_cost"] = packet.read_int()
			info["count"] = packet.read_int()


			var explained: bool = packet.remaining() >= 12

			info["held"] = packet.read_int() if explained else -1
			info["rate"] = packet.read_int() if explained else -1
			info["last_rate"] = packet.read_int() if explained else -1

		Opcodes.Store.Update:
			info["items"] = packet._o38ded5ef()

		Opcodes.Store.Global:
			info["key"] = packet.read_string()
			info["global_points"] = packet.read_long()
			info["global_level"] = packet.read_int()
			info["next_level_points"] = packet.read_long()
			info["prev_level_points"] = packet.read_long()


			var contributor_count: int = packet.read_short()
			var contributors: Array = []

			for i in range(contributor_count):
				contributors.append({
					"name": packet.read_string(), 
					"count": packet.read_int()
				})

			info["contributors"] = contributors

		Opcodes.Store.Restrictions:
			var tab_count: int = packet.read_short()
			var restricted_tabs: Array = []

			for i in range(tab_count):
				restricted_tabs.append(packet.read_string())

			info["restricted_tabs"] = restricted_tabs


		Opcodes.Store.Featured:
			info["items"] = packet._oae1fbb0a()

	return info


func _of9ad88c2(packet: IncomingPacket) -> Dictionary:
	return {
		"instance": packet.read_string(), 
		"text": packet.read_string(), 
		"is_last": packet.read_boolean()
	}


func _of2ddb4a6(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}


	match info.opcode:
		Opcodes.Billboard.Open:
			info["titles"] = packet.read_string_array()

		Opcodes.Billboard.Select:
			info["title"] = packet.read_string()
			info["date"] = packet.read_string()
			info["text"] = packet.read_string_array()

	return info


func _o97676d36(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Effect.Add, Opcodes.Effect.Remove:
			info["type"] = packet.read_byte()

		Opcodes.Effect.Update:
			info["effects"] = packet._o11e709e0()

	return info


func _od35c3b3a(packet: IncomingPacket) -> Dictionary:
	return {
		"progress": packet.read_double()
	}


func _o48e3ba20(packet: IncomingPacket) -> Dictionary:
	return {
		"opcode": packet.read_byte()
	}



func _o44b457c1(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Crafting.Open:
			info["type"] = packet.read_byte()
			info["previews"] = packet._oc617b3b3()

		Opcodes.Crafting.Select:
			info["key"] = packet.read_string()
			info["level"] = packet.read_short()
			info["experience"] = packet.read_short()
			info["result"] = packet.read_short()
			info["requirements"] = packet._ob7798497()

		Opcodes.Crafting.Craft:
			info["type"] = packet.read_byte()
			info["instance"] = packet.read_string()
			info["key"] = packet.read_string()
			info["count"] = packet.read_short()
			info["total"] = packet.read_short()
			info["duration"] = packet.read_int()

	return info



func _o8677af20(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}


	match info.opcode:
		Opcodes.LootBag.Open:
			info["items"] = packet._o9b99ec9b()

		Opcodes.LootBag.Take:
			info["index"] = packet.read_short()

	return info



func _oab461a62(packet: IncomingPacket) -> Dictionary:
	return {
		"opcode": packet.read_byte(), 
		"identifier": packet.read_string()
	}


func _o4182836b(packet: IncomingPacket) -> Dictionary:
	return {
		"instance": packet.read_string(), 
		"action": packet.read_byte(), 
		"other_instance": packet.read_string(), 
		"item_key": packet.read_string()
	}



func _o7e611771(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"type": packet.read_byte(), 
		"key": packet.read_string(), 
		"text": packet.read_string(), 
		"accept_text": packet.read_string(), 
		"decline_text": packet.read_string(), 
		"hide_accept": packet.read_boolean(), 
		"hide_decline": packet.read_boolean()
	}


	var options_count: int = packet.read_byte()
	var options: Array = []

	for i in range(options_count):
		options.append({"label": packet.read_string()})

	info["options"] = options

	return info


func _o0864d71e(packet: IncomingPacket) -> Dictionary:

	return CollectionLogHandler.read(packet)


func _o19cc20a1(packet: IncomingPacket) -> Dictionary:
	return {
		"type": packet.read_byte(), 
		"instance": packet.read_string(), 
		"amount": packet.read_int()
	}


func _o3ce6b71b(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Hotbar.Update:
			info["slot"] = packet._odbff5fd0()

		Opcodes.Hotbar.Sync:
			info["slots"] = packet._o929efad1()

	return info


func _o16155b66(packet: IncomingPacket) -> Dictionary:
	return {
		"type": packet.read_byte()
	}


func _o2330ae3c(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Social.List:
			info["friends"] = packet._od0815024()
			info["blocked"] = packet._o99b9419d()

		Opcodes.Social.Add:
			info["type"] = packet.read_byte()
			info["username"] = packet.read_string()
			info["display_name"] = packet.read_string()
			info["server_id"] = packet.read_short()

		Opcodes.Social.Remove:
			info["type"] = packet.read_byte()
			info["username"] = packet.read_string()

		Opcodes.Social.Status:
			info["username"] = packet.read_string()
			info["server_id"] = packet.read_short()

		Opcodes.Social.Rename:
			var rename_username: String = packet.read_string()
			var rename_display_name: String = packet.read_string()
			info.merge({
				"username": rename_username, 
				"display_name": rename_display_name
			})

		Opcodes.Social.Request:
			info["direction"] = packet.read_byte()
			info.merge(packet._o82016ea4())

		Opcodes.Social.Resolve:
			info["direction"] = packet.read_byte()
			info["username"] = packet.read_string()

		Opcodes.Social.Requests:
			info["incoming"] = packet._o5542258d()
			info["outgoing"] = packet._o5542258d()

	return info


func _o0db0685e(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Area.PVP:
			info["instance"] = packet.read_string()
			info["state"] = packet.read_boolean()

		Opcodes.Area.Overlay:
			info["type"] = packet.read_byte()

			if info.type == Opcodes.Overlay.Set:
				info["darkness"] = packet.read_double()
				info["filter"] = packet.read_string()
				info["sub_type"] = packet.read_string()
				info["shader"] = packet.read_string()
			elif info.type == Opcodes.Overlay.Remove:
				info["ids"] = packet._o156c9189()
			elif info.type == Opcodes.Overlay.Lamp:
				info["id"] = packet.read_short()
				info["x"] = packet.read_short()
				info["y"] = packet.read_short()
				info["colour"] = packet.read_string()
				info["distance"] = packet.read_int()
				info["flicker_speed"] = packet.read_int()
				info["diffuse"] = packet.read_double()
				info["cone"] = packet.read_boolean()
				info["height"] = packet.read_int()

		Opcodes.Area.Music:
			info["song"] = packet.read_string()

		Opcodes.Area.Wastelands:
			info["level"] = packet.read_int()

		Opcodes.Area.Minigame:
			info["minigame"] = packet.read_byte()

		Opcodes.Area.Soundscape:
			info["area_id"] = packet.read_short()
			info["soundscape"] = packet.read_string()


			if not info.soundscape.is_empty():
				info["day_soundscape"] = packet.read_string()
				info["night_soundscape"] = packet.read_string()
				info["dawn_soundscape"] = packet.read_string()
				info["dusk_soundscape"] = packet.read_string()
				info["radius"] = packet.read_short()
				info["directional"] = packet.read_boolean()


				if info.radius > 0:
					info["source_x"] = packet.read_short()
					info["source_y"] = packet.read_short()

		_:
			info["state"] = packet.read_boolean()

	return info







func _o8202f20f(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Ability.TalentState:

			info["respecs_remaining"] = packet.read_int()
			info["last_respec_at_ms"] = packet.read_long()
			info["total_points"] = packet.read_int()
			info["unspent_points"] = packet.read_int()

			var allocation_count: int = packet.read_short()
			var allocations: Dictionary = {}

			for i in range(allocation_count):
				var key: String = packet.read_string()
				var rank: int = packet.read_byte()

				allocations[key] = rank

			info["allocations"] = allocations

		Opcodes.Ability.TalentUpdate:

			info["key"] = packet.read_string()
			info["new_rank"] = packet.read_byte()
			info["unspent_points"] = packet.read_int()

		Opcodes.Ability.PointEarned:

			info["total_points"] = packet.read_int()
			info["unspent_points"] = packet.read_int()

		Opcodes.Ability.WorkbenchOpen:



			info["workbench_instance"] = packet.read_string()
			info["respecs_remaining"] = packet.read_int()
			info["last_respec_at_ms"] = packet.read_long()
			info["total_points"] = packet.read_int()
			info["unspent_points"] = packet.read_int()

			var open_allocation_count: int = packet.read_short()
			var open_allocations: Dictionary = {}

			for i in range(open_allocation_count):
				var key: String = packet.read_string()
				var rank: int = packet.read_byte()

				open_allocations[key] = rank

			info["allocations"] = open_allocations

		Opcodes.Ability.Cooldown:
			info["key"] = packet.read_string()
			info["remaining_ms"] = packet.read_int()

		Opcodes.Ability.Active:

			info["key"] = packet.read_string()
			info["duration_ms"] = packet.read_int()

		Opcodes.Ability.Channel:


			info["instance"] = packet.read_string()
			info["key"] = packet.read_string()
			info["duration"] = packet.read_int()

		Opcodes.Ability.Vfx:


			info["x"] = packet.read_int()
			info["y"] = packet.read_int()
			info["radius"] = packet.read_int()
			info["color"] = packet.read_string()
			info["style"] = packet.read_string()

		Opcodes.Ability.Telegraph:


			info["shape"] = packet.read_byte()
			info["x_centi"] = packet.read_int()
			info["y_centi"] = packet.read_int()
			info["size_a_centi"] = packet.read_int()
			info["size_b_centi"] = packet.read_int()
			info["rotation_milli"] = packet.read_int()
			info["half_angle_milli"] = packet.read_int()
			info["duration_ms"] = packet.read_int()
			info["color"] = packet.read_string()



			info["impact_time"] = packet.read_long() if packet.remaining() >= 8 else 0

	return info



func _oe683b595(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.SpellBook.Select:
			info["key"] = packet.read_string()

		Opcodes.SpellBook.Cooldown:
			info["key"] = packet.read_string()
			info["duration"] = packet.read_short()

	return info


func _oe75f73df(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Divinity.Toggle:
			info["key"] = packet.read_string()
			info["status"] = packet.read_boolean()
			info["depleted"] = packet.read_boolean()

		Opcodes.Divinity.Select:
			info["index"] = packet.read_short()

	return info


func _o5706ae0e(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Achievement.Batch:
			info["achievements"] = packet._o4247907b()

		Opcodes.Achievement.Progress:
			info["key"] = packet.read_string()
			info["stage"] = packet.read_short()

	return info


func _o56b429b9(packet: IncomingPacket) -> Dictionary:
	return {
		"rank": packet.read_byte(), 
		"active_subscription": packet.read_boolean(), 
		"membership_expiration": packet.read_long()
	}


func _o4ed59e13(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Tasks.Sync:
			info["type"] = packet.read_byte()
			info["key"] = packet.read_string()
			info["remaining_time"] = packet.read_string()
			info["difficulty"] = packet.read_string()
			info["amount"] = packet.read_short()
			info["current_amount"] = packet.read_short()
			info["streak"] = packet.read_short()
			info["completed"] = packet.read_boolean()
			info["reward_claimed"] = packet.read_boolean()
			info["task_notifications"] = packet.read_boolean()

	return info


func _o08391361(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Bubble.Entity:
			info["instance"] = packet.read_string()

		Opcodes.Bubble.Position:
			info["x"] = packet.read_short()
			info["y"] = packet.read_short()


	info["message"] = packet.read_string()

	return info


func _o4f9fe370(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Enchant.Select:
			info["index"] = packet.read_short()
			info["is_shard"] = packet.read_boolean()
			info["is_disenchant"] = packet.read_boolean()

	return info


func _of319c8d7(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Trade.Open:
			info["instance"] = packet.read_string()

		Opcodes.Trade.Accept:
			info["message"] = packet.read_string()

		Opcodes.Trade.Select:
			info["index"] = packet.read_short()
			info["count"] = packet.read_int()

		Opcodes.Trade.Add:
			info["instance"] = packet.read_string()
			info["index"] = packet.read_short()
			info["key"] = packet.read_string()
			info["count"] = packet.read_int()
			info["enchantments"] = packet.read_enchantments()
			info["trophy"] = packet._o01a187c5()

		Opcodes.Trade.Remove:
			info["instance"] = packet.read_string()
			info["index"] = packet.read_short()

	return info


func _o4e75e88c(packet: IncomingPacket) -> Dictionary:
	return {
		"instance": packet.read_string(), 
		"x": packet.read_short(), 
		"y": packet.read_short(), 
		"with_animation": packet.read_boolean()
	}


func _ob52d753b(packet: IncomingPacket) -> Dictionary:
	return {
		"teleports": packet.read_string_array()
	}


func _o3fe546d4(packet: IncomingPacket) -> Dictionary:
	return {
		"total_weight": packet.read_double()
	}


func _o0c9f9c7d(packet: IncomingPacket) -> Dictionary:
	return {
		"opcode": packet.read_byte(), 
		"time": packet.read_int()
	}


func _o8919f1c5(packet: IncomingPacket) -> Dictionary:
	return {
		"opcode": packet.read_byte(), 
		"time": packet.read_int()
	}


func _o30cba511(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.ATM.Select:
			info["index"] = packet.read_short()
			info["count"] = packet.read_int()

	return info


func _ocd855e86(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.DisplayName.Accepted:
			info["name"] = packet.read_string()
		Opcodes.DisplayName.Rejected:
			info["message"] = packet.read_string()

	return info


func _o94d4fdc1(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}


	info["source"] = packet.read_string()


	match info.opcode:
		Opcodes.Dialogue.Open, Opcodes.Dialogue.Continue, Opcodes.Dialogue.Choice:

			info["speaker"] = packet.read_string()
			info["text"] = packet.read_string()
			info["node_id"] = packet.read_string()


			var has_choices: bool = packet.read_boolean()

			if has_choices:
				var choice_count: int = packet.read_byte()
				var choices: Array[String] = []

				for i in range(choice_count):
					choices.append(packet.read_string())

				info["choices"] = choices

	return info



func _o2286a5da(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte()
	}

	match info.opcode:
		Opcodes.Adventuring.Open:

			info["tokens"] = packet.read_int()


			info["refresh_cost"] = packet.read_short()


			info["difficulty"] = packet.read_byte()


			var offer_count: int = packet.read_byte()
			info["offers"] = []

			for i in range(offer_count):
				info.offers.append(_o4fa98593(packet))


			var has_task: bool = packet.read_boolean()

			if has_task:
				info["active_task"] = _o3b1fe696(packet)


			var favour_count: int = packet.read_byte()
			info["favours"] = []

			for i in range(favour_count):
				info.favours.append(_oc370bb26(packet))


			info["weekly_challenge_done"] = packet.read_boolean()
			info["weekly_challenge_reset_ms"] = packet.read_long()


			info["monthly_challenge_done"] = packet.read_boolean()
			info["monthly_challenge_reset_ms"] = packet.read_long()


			info["member"] = packet.read_boolean()
			info["daily_tasks_used"] = packet.read_int()
			info["daily_task_limit"] = packet.read_int()

		Opcodes.Adventuring.Accept:

			info["task"] = _o3b1fe696(packet)


			info["daily_tasks_used"] = packet.read_int()

		Opcodes.Adventuring.Progress:
			info["current_count"] = packet.read_int()
			info["required_count"] = packet.read_int()
			info["completed"] = packet.read_boolean()
			info["personal_contribution"] = packet.read_int()

		Opcodes.Adventuring.Complete:

			pass

		Opcodes.Adventuring.Claim:

			info["experience"] = packet.read_int()
			info["tokens"] = packet.read_int()
			info["favour"] = packet.read_int()


			var offer_count: int = packet.read_byte()
			info["offers"] = []

			for i in range(offer_count):
				info.offers.append(_o4fa98593(packet))

		Opcodes.Adventuring.Cancel:

			info["favour_penalty"] = packet.read_int()


			var offer_count: int = packet.read_byte()
			info["offers"] = []

			for i in range(offer_count):
				info.offers.append(_o4fa98593(packet))

		Opcodes.Adventuring.Refresh:

			info["tokens"] = packet.read_int()


			var offer_count: int = packet.read_byte()
			info["offers"] = []

			for i in range(offer_count):
				info.offers.append(_o4fa98593(packet))

		Opcodes.Adventuring.FavourInfo:
			info["category"] = packet.read_byte()
			info["favour_amount"] = packet.read_int()
			info["tasks_completed"] = packet.read_int()
			info["tier"] = packet.read_byte()
			info["experience_bonus"] = packet.read_int()

		Opcodes.Adventuring.Timer:
			info["remaining_ms"] = packet.read_long()

		Opcodes.Adventuring.ToggleGroup:
			info["success"] = packet.read_boolean()

			if info.success:
				info["group_mode"] = packet.read_boolean()
				info["tokens"] = packet.read_int()

				var toggle_offer_count: int = packet.read_byte()
				info["offers"] = []

				for i in range(toggle_offer_count):
					info.offers.append(_o4fa98593(packet))
			else:
				info["reason"] = packet.read_string()

	return info


func _o4fa98593(packet: IncomingPacket) -> Dictionary:
	var offer: Dictionary = {
		"task_key": packet.read_string(), 
		"category": packet.read_byte(), 
		"target_key": packet.read_string(), 
		"required_count": packet.read_int(), 
		"featured": packet.read_boolean(), 
		"timed": packet.read_boolean(), 
		"group_task": packet.read_boolean(), 
		"weekly_challenge": packet.read_boolean(), 
		"monthly_challenge": packet.read_boolean(), 
		"bonus_multiplier": packet.read_float(), 
		"preview_experience": packet.read_int(), 
		"preview_tokens": packet.read_int(), 
		"preview_favour": packet.read_int(), 
		"time_limit": packet.read_long()
	}


	var is_chain: bool = packet.read_boolean()

	if is_chain:
		offer["chain_key"] = packet.read_string()
		offer["chain_step"] = packet.read_byte()
		offer["chain_length"] = packet.read_byte()
	else:
		offer["chain_key"] = ""
		offer["chain_step"] = 0
		offer["chain_length"] = 0

	return offer


func _o3b1fe696(packet: IncomingPacket) -> Dictionary:
	var task: Dictionary = {
		"task_key": packet.read_string(), 
		"category": packet.read_byte(), 
		"target_key": packet.read_string(), 
		"required_count": packet.read_int(), 
		"current_count": packet.read_int(), 
		"completed": packet.read_boolean(), 
		"featured": packet.read_boolean(), 
		"timed": packet.read_boolean(), 
		"group_task": packet.read_boolean(), 
		"personal_contribution": packet.read_int(), 
		"bonus_multiplier": packet.read_float()
	}


	if task.timed:
		task["remaining_ms"] = packet.read_long()


	var is_retrieval: bool = packet.read_boolean()

	if is_retrieval:
		task["target_x"] = packet.read_short()
		task["target_y"] = packet.read_short()
		task["hint"] = packet.read_string()


	var is_chain: bool = packet.read_boolean()

	if is_chain:
		task["chain_key"] = packet.read_string()
		task["chain_step"] = packet.read_byte()
		task["chain_length"] = packet.read_byte()
	else:
		task["chain_key"] = ""
		task["chain_step"] = 0
		task["chain_length"] = 0

	return task


func _oc370bb26(packet: IncomingPacket) -> Dictionary:
	return {
		"category": packet.read_byte(), 
		"favour_amount": packet.read_int(), 
		"tasks_completed": packet.read_int(), 
		"tier": packet.read_byte(), 
		"experience_bonus": packet.read_int()
	}


func _oc6ae00a7(packet: IncomingPacket) -> Dictionary:
	return {
		"rank": packet.read_byte(), 
		"emojis": packet.read_string_array()
	}


func _o6eae3e32(packet: IncomingPacket) -> Dictionary:
	return {
		"opcode": packet.read_byte(), 
		"key": packet.read_string(), 
		"instance": packet.read_string()
	}


func _oda2664fb(packet: IncomingPacket) -> Dictionary:
	return {"error_code": packet.read_string()}


func _o7b3ef404(packet: IncomingPacket) -> Dictionary:
	return {
		"instance": packet.read_string(), 
		"server_id": packet.read_short(), 
		"server_time": packet.read_long()
	}


func _o24e6c861(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = packet._o6103b542()

	info["membership_expiration_time"] = packet.read_long()

	info["username"] = packet.read_string()


	info["map_version"] = packet.read_long()


	info["email_verified"] = packet.read_boolean()


	info["bug_points"] = packet.read_int()
	info["bug_report_unread"] = packet.read_byte()
	info["bug_report_ban_expiry"] = packet.read_long()

	return info


func _obc3c209b(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {
		"opcode": packet.read_byte(), 
		"value": packet.read_short()
	}


	if info.opcode == Opcodes.Network.Ping or info.opcode == Opcodes.Network.Sync:
		info["server_time"] = packet.read_long()

	return info


func _ob621b56c(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {"opcode": packet.read_byte()}

	match info.opcode:
		Opcodes.Notification.Text:
			info["chat_type"] = packet.read_byte()
			info["message"] = packet.read_string()
			info["colour"] = packet.read_string()
			info["source"] = packet.read_string()
			info["target"] = packet.read_string()

		Opcodes.Notification.Banner:
			info["message"] = packet.read_string()
			info["colour"] = packet.read_string()
			info["sound_effect"] = packet.read_string()
			info["duration"] = packet.read_int()

		Opcodes.Notification.VolatileBanner:
			info["message"] = packet.read_string()
			info["colour"] = packet.read_string()
			info["duration"] = packet.read_int()

	return info


func _o334cd0ee(packet: IncomingPacket) -> Dictionary:
	var info: Dictionary = {"opcode": packet.read_byte()}

	match info.opcode:
		Opcodes.Minigame.Spectate:
			var count: int = packet.read_short()
			var instances: Array = []

			for i in range(count):
				var owner_username: String = packet.read_string()
				var owner_display_name: String = packet.read_string()
				instances.append({
					"owner": owner_username, 
					"owner_display": owner_display_name, 
					"wave": packet.read_int(), 
					"party_size": packet.read_int()
				})

			info["instances"] = instances

	return info
