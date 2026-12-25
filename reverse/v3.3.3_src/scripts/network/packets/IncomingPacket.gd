class_name IncomingPacket

extends RefCounted













var buffer: PackedByteArray = []


var position: int = 0


var mark_position: int = 0


var id: int = -1



var live: bool = false



var _o9046cb65: int = -1











static var scratch: PackedByteArray = PackedByteArray([0, 0, 0, 0, 0, 0, 0, 0])






func _init(b: PackedByteArray) -> void :
	buffer = b
	position = 0


	id = read_unsigned_byte()





static func _odde04dd3(raw_bytes: PackedByteArray) -> IncomingPacket:
	var packet = IncomingPacket.new(PackedByteArray([0]) + raw_bytes)

	packet.position = 1

	return packet


func remaining() -> int:
	return buffer.size() - position


func mark() -> void :
	mark_position = position


func reset() -> void :
	position = mark_position



func compact(prepend: PackedByteArray) -> void :
	if prepend.size() > 0:
		buffer = prepend + buffer.slice(position, buffer.size())
	else:
		buffer = buffer.slice(position, buffer.size())

	position = 0


func read_byte() -> int:
	var val: int = buffer.decode_s8(position)
	position += 1
	return val


func read_bytes(length: int) -> PackedByteArray:
	var bytes = buffer.slice(position, position + length)

	position += length

	return bytes


func read_unsigned_byte() -> int:
	var val: int = buffer.decode_u8(position)
	position += 1
	return val


func read_short() -> int:
	var hi = buffer.decode_u8(position)
	var lo = buffer.decode_u8(position + 1)
	var val = (hi << 8) | lo

	position += 2


	if val & 32768 != 0:
		val -= 65536

	return val


func read_unsigned_short() -> int:
	var hi = buffer.decode_u8(position)
	var lo = buffer.decode_u8(position + 1)

	position += 2

	return (hi << 8) | lo


func read_int() -> int:
	var b0 = buffer.decode_u8(position + 0)
	var b1 = buffer.decode_u8(position + 1)
	var b2 = buffer.decode_u8(position + 2)
	var b3 = buffer.decode_u8(position + 3)
	var val = (b0 << 24) | (b1 << 16) | (b2 << 8) | b3

	position += 4


	if val & 2147483648 != 0:
		val -= 4294967296

	return val




func read_float() -> float:
	scratch.encode_u8(0, buffer.decode_u8(position + 3))
	scratch.encode_u8(1, buffer.decode_u8(position + 2))
	scratch.encode_u8(2, buffer.decode_u8(position + 1))
	scratch.encode_u8(3, buffer.decode_u8(position + 0))

	position += 4

	return scratch.decode_float(0)


func read_double() -> float:
	for i in range(8):
		scratch.encode_u8(i, buffer.decode_u8(position + 7 - i))

	position += 8

	return scratch.decode_double(0)



func read_long() -> int:
	var val: int = 0

	for i in range(8):
		val = (val << 8) | buffer.decode_u8(position + i)

	position += 8

	return val


func read_boolean() -> bool:
	return read_byte() != 0


func read_string() -> String:
	var length: int = read_short()


	if length < 1:
		return ""

	var bytes: PackedByteArray = buffer.slice(position, position + length)

	position += length

	return bytes.get_string_from_utf8()


func read_long_string() -> String:
	var length: int = read_int()


	if length < 1:
		return ""

	var bytes: PackedByteArray = buffer.slice(position, position + length)

	position += length

	return bytes.get_string_from_utf8()


func read_big_string() -> String:
	var length: int = read_long()


	if length < 1:
		return ""

	var bytes: PackedByteArray = buffer.slice(position, position + length)

	position += length

	return bytes.get_string_from_utf8()


func _oc59a9964() -> Array:
	var element_count: int = read_short()
	var array: Array = []

	for i in range(element_count):
		var inner_count: int = read_short()


		if inner_count < 1:
			array.append([])
			continue

		var inner_array: Array = []

		for j in range(inner_count):
			inner_array.append(read_short())

		array.append(inner_array)

	return array


func _od04cae8b() -> Array[int]:
	var arr: Array[int] = []
	var count: int = read_byte()

	for i in range(count):
		arr.append(read_byte())

	return arr


func _o156c9189() -> Array[int]:
	var arr: Array[int] = []
	var count: int = read_int()

	for i in range(count):
		arr.append(read_int())

	return arr


func read_string_array() -> Array:
	var count: int = read_short()
	var arr: Array = []

	for i in range(count):
		arr.append(read_string())

	return arr


func _o311da3d7() -> Array:
	var count: int = read_byte()
	var arr: Array = []

	for i in range(count):
		arr.append(read_string())

	return arr


func _o8e1ba83b() -> Dictionary:
	var count: int = read_short()
	var dict: Dictionary = {}

	for i in range(count):
		var key: String = read_string()
		dict[key] = read_byte()

	return dict



func _o11777ddd() -> Dictionary:
	return {
		"banner": Utils._o422308ac(read_int()), 
		"outline": read_byte(), 
		"outline_colour": Utils._o422308ac(read_int()), 
		"crest": read_byte(), 
		"crest_colour": Utils._o422308ac(read_int())
	}


func _o7047fc36() -> Array:
	var members: Array = []
	var count: int = read_short()


	for i in range(count):
		var member_username: String = read_string()
		var member_display_name: String = read_string()
		var member: Dictionary = {
			"username": member_username, 
			"display_name": member_display_name
		}
		member["past_names"] = read_string_array()
		member["rank"] = read_byte()
		member["join_date"] = read_long()
		member["last_online"] = read_long()
		member["server_id"] = read_short()
		members.append(member)

	return members


func read_enchantments() -> Dictionary:
	var enchantments: Dictionary = {}
	var count: int = read_byte()


	for i in range(count):
		var type: int = read_byte()
		var level: int = read_byte()

		enchantments[type] = {"level": level}

	return enchantments


func _oab23e3bc() -> Array:
	var slots: Array = []
	var count: int = read_short()


	if count == -1:
		slots.append(-1)
		return slots


	for i in range(count):
		slots.append(_ocf119f93())

	return slots


func _ocf119f93() -> Dictionary:
	var slot: Dictionary = {
		"index" = read_short(), 
		"key" = read_string(), 
		"count" = read_int(), 
		"tab" = read_byte(), 
		"locked" = read_boolean(), 
		"durability" = read_byte(), 
		"enchantments" = read_enchantments(), 
	}

	slot["trophy"] = _o01a187c5()


	slot["charges"] = read_short()

	slot["pet_stamp"] = _o251d004c()
	slot["gift"] = _o1f1977d5()

	return slot



func _o01a187c5() -> Dictionary:
	if not read_boolean():
		return {}


	var weight: int = read_int()
	var caught_at: int = read_long()
	var catcher: String = read_string()
	var variant: String = read_string()

	return {
		"weight": weight, 
		"caught_at": caught_at, 
		"catcher": catcher, 
		"variant": variant
	}




func _o251d004c() -> Dictionary:

	if not read_boolean():
		return {}

	var perks: Array[String] = []
	var count: int = read_unsigned_byte()

	for i in range(count):
		perks.append(read_string())

	return {
		"perks": perks, 
		"built_in": read_string()
	}



func _o1f1977d5() -> Dictionary:
	if not read_boolean():
		return {}

	return {
		"from": read_string(), 
		"year": read_short()
	}



func _o38ded5ef() -> Array:
	var item_count: int = read_short()
	var items: Array = []

	for i in range(item_count):
		items.append(_o6efde546())

	return items


func _o6efde546() -> Dictionary:
	return {
		"key": read_string(), 
		"count": read_int(), 
		"price": read_int(), 
		"original": read_boolean(), 
		"unlock_level": read_int()
	}



func _oae1fbb0a() -> Array:
	var entry_count: int = read_short()
	var entries: Array = []

	for i in range(entry_count):
		var entry: Dictionary = {
			"store_key": read_string(), 
			"currency": read_string()
		}


		entry.merge(_o6efde546())
		entry["description"] = read_string()

		entries.append(entry)

	return entries





func _o4d34a3ec() -> Dictionary:
	var moving: bool = read_boolean()

	if not moving:
		return {
			"timestamp": -1, 
			"path": []
		}

	var timestamp: int = read_long()
	var path: Array[Vector2i] = Utils._o7c75ddb5(_oc59a9964())

	return {
		"timestamp": timestamp, 
		"path": path
	}


func _o11e709e0() -> Array:
	var effect_count: int = read_byte()
	var effects: Array = []


	for i in range(effect_count):
		effects.append({
			"type": read_byte(), 
			"remaining_time": read_int(), 
			"total_time": read_int()
		})

	return effects


func _o104ca284() -> Array:
	var effect_count: int = read_byte()
	var effects: Array = []


	for i in range(effect_count):
		effects.append({
			"flag": read_byte(), 
			"type": read_byte()
		})

	return effects



func _o4804e7d4() -> Array:
	var status_count: int = read_byte()
	var statuses: Array = []

	for i in range(status_count):
		statuses.append({
			"element": read_byte(), 
			"stacks": read_byte(), 
			"remaining_time": read_int()
		})

	return statuses


func _oa7646e34() -> Array:
	var offers_count: int = read_short()
	var offers: Array = []

	for i in range(offers_count):
		offers.append(_odf8475db())

	return offers


func _ob83f328d() -> Array:
	var offers_count: int = read_short()
	var simple_offers: Array = []

	for i in range(offers_count):
		simple_offers.append({
			"key": read_string(), 
			"price": read_int(), 
			"count": read_int()
		})

	return simple_offers


func _o10adc092() -> Array:
	var level_count: int = read_short()
	var levels: Array = []

	for i in range(level_count):
		levels.append({
			"price": read_int(), 
			"count": read_int()
		})

	return levels


func _odf8475db() -> Dictionary:
	return {
		"type": read_byte(), 
		"id": read_long(), 
		"username": read_string(), 
		"key": read_string(), 
		"count": read_int(), 
		"price": read_int(), 
		"remaining": read_int(), 
		"cancelled": read_boolean(), 
		"timestamp": read_long(), 
		"items": read_offer_items_from_buffer()

	}


func read_offer_items_from_buffer() -> Dictionary:
	var item_count: int = read_short()
	var items: Dictionary = {}

	for i in range(item_count):
		var key: String = read_string()

		items[key] = read_int()

	return items


func _o4b8e9667() -> Array:
	var listing_count: int = read_short()
	var listings: Array = []

	for i in range(listing_count):
		listings.append({
			"key": read_string(), 
			"lowest_ask": read_int(), 
			"sell_quantity": read_int(), 
			"highest_bid": read_int(), 
			"buy_quantity": read_int(), 
			"sell_orders": read_unsigned_short(), 
			"buy_orders": read_unsigned_short()
		})

	return listings


func _ofe7e2242() -> Array:
	var order_count: int = read_short()
	var orders: Array = []

	for i in range(order_count):
		orders.append({
			"id": read_long(), 
			"type": read_byte(), 
			"key": read_string(), 
			"count": read_int(), 
			"price": read_int(), 
			"remaining": read_int(), 
			"timestamp": read_long(), 
			"completed": read_boolean()
		})

	return orders


func _oc6ffb710() -> Array:
	var trade_count: int = read_short()
	var trades: Array = []

	for i in range(trade_count):
		trades.append({
			"key": read_string(), 
			"timestamp": read_long(), 
			"price": read_int(), 
			"quantity": read_int(), 
			"gold": read_int(), 
			"tax": read_int(), 
			"sold": read_boolean()
		})

	return trades


func _o9f775f90() -> Array:
	var bucket_count: int = read_short()
	var buckets: Array = []

	for i in range(bucket_count):
		buckets.append({
			"timestamp": read_long(), 
			"price": read_int(), 
			"lowest": read_int(), 
			"highest": read_int(), 
			"quantity": read_int()
		})

	return buckets


func _oc617b3b3() -> Array:
	var previews_count: int = read_short()
	var previews: Array = []

	for i in range(previews_count):
		previews.append({
			"key": read_string(), 
			"category": read_string(), 
			"level": read_short()
		})

	return previews


func _ob7798497() -> Array:
	var item_count: int = read_byte()
	var items: Array = []

	for i in range(item_count):
		items.append({
			"key": read_string(), 
			"count": read_int()
		})

	return items



func _o9b99ec9b() -> Array:
	var item_count: int = read_short()
	var items: Array = []

	for i in range(item_count):
		items.append({
			"key": read_string(), 
			"index": read_short(), 
			"count": read_int(), 
			"enchantments": read_enchantments()
		})

	return items


func _o32502fb5() -> Dictionary:
	return {
		"state": read_byte(), 
		"x": read_short(), 
		"y": read_short()
	}


func _o2d78dda4() -> Array:

	var quest_count: int = read_short()
	var quests: Array = []

	for i in range(quest_count):
		quests.append(_o625b7d5f())

	return quests



func _o625b7d5f() -> Dictionary:
	var info: Dictionary = {
		"key": read_string(), 
		"finished": read_boolean()
	}


	if info.finished:
		return info

	info["stage"] = read_short()

	var progress: Array[int] = []
	var objective_count: int = read_unsigned_byte()

	for i in range(objective_count):
		progress.append(read_short())

	info["progress"] = progress

	var npc_keys: Array = []
	var npc_positions: Array = []
	var position_count: int = read_unsigned_byte()

	for i in range(position_count):
		npc_keys.append(read_string())
		npc_positions.append(Vector2i(read_short(), read_short()))

	info["npc_keys"] = npc_keys
	info["npc_positions"] = npc_positions

	return info


func _ob60155c7() -> Dictionary:
	var drops: Dictionary = {}
	var drops_count: int = read_int()


	for i in range(drops_count):
		var key: String = read_string()
		var count: int = read_long()


		if key.ends_with("_noted"):
			key = key.replace("_noted", "")


		if key in drops:
			drops[key] = drops[key] + count
		else:
			drops[key] = count

	return drops



func _o499b746d() -> Dictionary:
	var entry: Dictionary = {
		"key": read_string(), 
		"kills": read_int(), 
		"stage": read_unsigned_byte()
	}

	var task_count: int = read_unsigned_byte()

	entry["required_tasks"] = read_unsigned_byte()
	entry["requirements"] = _o81a828f7(task_count)

	entry.merge({
		"completed": read_boolean(), 
		"deaths": read_int(), 
		"best_streak": read_int(), 
		"damage_dealt": read_long(), 
		"damage_taken": read_long(), 
		"fastest_kill_ms": read_long(), 
		"first_kill": read_long(), 
		"last_update": read_long()
	})

	entry["drops"] = _ob60155c7()
	entry["table_drops"] = _ob60155c7()

	return entry



func _o81a828f7(count: int) -> Array:
	var requirements: Array = []

	for i in range(count):
		requirements.append({
			"task": read_unsigned_byte(), 
			"current": read_int(), 
			"target": read_int(), 
			"met": read_boolean()
		})

	return requirements


func _oe01f81c8() -> Dictionary:
	var counts: Dictionary = {}

	for i in range(read_int()):
		var key: String = read_string()

		counts[key] = read_int()

	return counts


func _oc80456dd() -> Dictionary:
	var levels: Dictionary = {}

	for i in range(read_int()):
		var ordinal: int = read_unsigned_byte()

		levels[ordinal] = read_unsigned_byte()

	return levels


func _o32414d94() -> Dictionary:
	var times: Dictionary = {}

	for i in range(read_int()):
		var key: String = read_string()

		times[key] = read_long()

	return times


func _ofad972c4() -> Dictionary:
	var records: Dictionary = {}

	for i in range(read_int()):
		var entry: Dictionary = _oea707e12()

		records[entry.key] = entry

	return records



func _oea707e12() -> Dictionary:

	var key: String = read_string()
	var catches: int = read_int()
	var heaviest: int = read_int()
	var first: int = read_long()
	var stage: int = read_unsigned_byte()
	var target: int = read_int()

	return {
		"key": key, 
		"catches": catches, 
		"heaviest": heaviest, 
		"first": first, 
		"stage": stage, 
		"target": target
	}


func _o929efad1() -> Array:
	var slots: Array = [];
	var slots_count: int = read_byte()

	for i in range(slots_count):
		slots.append(_odbff5fd0())

	return slots


func _odbff5fd0() -> Dictionary:
	return {
		"index": read_byte(), 
		"type": read_byte(), 
		"key": read_string(), 
		"greyed": read_boolean()
	}


func _od0815024() -> Array:
	var friends: Array = []
	var friends_count: int = read_short()

	for i in range(friends_count):
		var entry_username: String = read_string()
		var entry_display_name: String = read_string()
		var entry: Dictionary = {
			"username": entry_username, 
			"display_name": entry_display_name
		}
		var server_id: int = read_short()

		var past_names: Array = read_string_array()

		friends.append({
			"username": entry.username, 
			"display_name": entry.display_name, 
			"server_id": server_id, 
			"past_names": past_names
		})

	return friends


func _o99b9419d() -> Array:
	var blocked: Array = []
	var blocked_count: int = read_short()

	for i in range(blocked_count):
		var entry_username: String = read_string()
		var entry_display_name: String = read_string()
		var entry: Dictionary = {
			"username": entry_username, 
			"display_name": entry_display_name
		}
		var past_names: Array = read_string_array()

		blocked.append({
			"username": entry.username, 
			"display_name": entry.display_name, 
			"past_names": past_names
		})

	return blocked



func _o5542258d() -> Array:
	var requests: Array = []
	var request_count: int = read_short()

	for i in range(request_count):
		requests.append(_o82016ea4())

	return requests


func _o82016ea4() -> Dictionary:
	var request_username: String = read_string()
	var request_display_name: String = read_string()

	return {
		"username": request_username, 
		"display_name": request_display_name, 
		"past_names": read_string_array()
	}


func _o587f9cda() -> Dictionary:
	return {
		"key": read_string(), 
		"stage": read_short()
	}


func _o4247907b() -> Array:
	var achievements: Array = []
	var achievement_count: int = read_short()

	for i in range(achievement_count):
		achievements.append(_o587f9cda())

	return achievements


func _o83111769() -> Array:
	var skills: Array = []
	var skills_count: int = read_byte()

	for i in range(skills_count):
		skills.append({
			"type": read_byte(), 
			"level": read_short(), 
			"experience": read_int(), 
			"next_experience": read_int(), 
			"percentage": read_double()
		})

	return skills


func _o40dfd8c9() -> Array:
	var positions: Array = []
	var positions_count: int = read_byte()

	for i in range(positions_count):
		positions.append({
			"x": read_short(), 
			"y": read_short()
		})

	return positions


func _o2ed8c2ec() -> Dictionary:
	return {
		"type": read_byte(), 
		"instance": read_string(), 
		"key": read_string(), 
		"x": read_int() / 100.0, 
		"y": read_int() / 100.0, 
		"width": read_byte(), 
		"height": read_byte()
	}



func _oe4437a31() -> Dictionary:
	var entity_data: Dictionary = _o2ed8c2ec()

	entity_data["heading"] = read_unsigned_byte() * TAU / VehicleHandler._o3c157cd4
	entity_data["piloted"] = read_boolean()
	entity_data["movement_speed"] = read_short()


	entity_data["turn_rate"] = read_short() / VehicleHandler._o2d644b25

	entity_data["deck_width"] = read_byte()
	entity_data["deck_height"] = read_byte()


	entity_data["livery"] = VehicleHandler._o5507b900(self)

	entity_data["driver"] = read_string()
	entity_data["riders"] = []

	var rider_count: int = read_byte()

	for i in range(rider_count):
		entity_data.riders.append({
			"instance": read_string(), 
			"offset": Vector2(
				read_short() / VehicleHandler._odfe5dcce, 
				read_short() / VehicleHandler._odfe5dcce
			), 
			"orientation": read_byte()
		})

	return entity_data


func _o8981a552() -> Dictionary:
	var entity_data: Dictionary = _o2ed8c2ec()


	entity_data["blinking"] = read_boolean()

	return entity_data


func _o685df514() -> Dictionary:
	var entity_data: Dictionary = _o8981a552()

	entity_data["count"] = read_int()


	entity_data["toss_x"] = read_short()
	entity_data["toss_y"] = read_short()
	entity_data["toss_at"] = read_long()


	entity_data["owner"] = read_string()

	return entity_data


func _o98d86b14() -> Dictionary:
	var entity_data: Dictionary = _o2ed8c2ec()


	entity_data["frame_duration"] = read_double()


	entity_data["pressure"] = read_boolean()


	if entity_data["pressure"]:
		entity_data["spike_state"] = read_byte()


	var flip: int = read_byte()

	entity_data["flip_horizontal"] = (flip & 1) != 0
	entity_data["flip_vertical"] = (flip & 2) != 0



	entity_data["spawn_time"] = read_long()



	var has_phases: bool = read_boolean()

	entity_data["grow_duration"] = 0.0
	entity_data["dissolve_duration"] = 0.0
	entity_data["total_duration"] = 0.0

	if has_phases:
		entity_data["grow_duration"] = read_double()
		entity_data["dissolve_duration"] = read_double()
		entity_data["total_duration"] = read_double()

	return entity_data





func _of969ffad() -> Dictionary:
	var entity_data: Dictionary = _o2ed8c2ec()


	entity_data["flipped"] = read_boolean()
	entity_data["rotation"] = read_short()
	entity_data["display_key"] = read_string()
	entity_data["placed_by"] = read_string()
	entity_data["portal_destination"] = read_string()
	entity_data["portal_name"] = read_string()

	return entity_data


func _o0e060270() -> Dictionary:
	var entity_data: Dictionary = _o2ed8c2ec()


	entity_data["owner_instance"] = read_string()
	entity_data["hit_type"] = read_byte()
	entity_data["damage"] = read_int()
	entity_data["combat_style"] = read_byte()
	entity_data["rotates"] = read_boolean()
	entity_data["frames"] = read_byte()
	entity_data["frame_duration"] = read_float()

	var has_target_instance: bool = read_boolean()


	if has_target_instance:
		entity_data["target_instance"] = read_string()
	else:
		entity_data["target_position"] = {
			"x": read_short(), 
			"y": read_short()
		}



	entity_data["from_origin"] = read_boolean()






	entity_data["flight_blocked"] = false

	if remaining() >= 1:
		entity_data["flight_blocked"] = read_boolean()

		if entity_data["flight_blocked"] and remaining() >= 4:
			entity_data["block_position"] = {
				"x": read_short(), 
				"y": read_short()
			}
		elif entity_data["flight_blocked"]:

			entity_data["flight_blocked"] = false




	entity_data["projectile_style"] = ""

	if remaining() >= 2:
		entity_data["projectile_style"] = read_string()


	entity_data["speed"] = read_float()

	return entity_data


func _o4a4a761f() -> Dictionary:
	var entity_data: Dictionary = _o2ed8c2ec()

	entity_data["colliding"] = read_boolean()
	entity_data["state"] = read_byte()
	entity_data["variety_index"] = read_byte()

	return entity_data


func _ob15e6732() -> Dictionary:
	var entity_data: Dictionary = _o2ed8c2ec()

	entity_data["movement_speed"] = read_short()
	entity_data["orientation"] = read_byte()
	entity_data["level"] = read_short()
	entity_data["health"] = read_int()
	entity_data["max_health"] = read_int()
	entity_data["path"] = _o4d34a3ec()
	entity_data["status_effects"] = _o11e709e0()
	entity_data["element_statuses"] = _o4804e7d4()

	return entity_data





func _od31dcc80() -> Dictionary:
	var entity_data: Dictionary = _ob15e6732()

	entity_data["owner_instance"] = read_string()
	entity_data["boarded"] = read_boolean()
	entity_data["name"] = read_string()
	entity_data["slot"] = read_unsigned_byte()
	entity_data["formation"] = read_string()
	entity_data["claimant"] = read_string()
	entity_data["den_id"] = read_unsigned_short()

	return entity_data


func _o575efe77() -> Dictionary:
	var entity_data: Dictionary = _ob15e6732()

	entity_data["activated"] = read_boolean()
	entity_data["interactable"] = read_boolean()


	entity_data["variety_index"] = read_byte()

	entity_data["tier"] = read_byte()

	return entity_data


func _o6103b542() -> Dictionary:
	var entity_data: Dictionary = _ob15e6732()

	entity_data["name"] = read_string()
	entity_data["pvp"] = read_boolean()
	entity_data["rank"] = read_byte()
	entity_data["account_type"] = read_byte()
	entity_data["name_icons"] = _o663fed79()


	entity_data["mana"] = read_int()
	entity_data["max_mana"] = read_int()
	entity_data["divinity"] = read_int()
	entity_data["max_divinity"] = read_int()
	entity_data["stamina"] = read_int()
	entity_data["max_stamina"] = read_int()


	entity_data["pet"] = read_string()
	entity_data["map_version"] = read_long()


	entity_data["guild"] = _oeab0009a()
	entity_data["appearance"] = _o4da1c6e9()
	entity_data["equipments"] = _o259cef6e()



	entity_data["held_tool"] = read_string()

	return entity_data



func _o663fed79() -> Array:
	var icons: Array = []
	var count: int = read_unsigned_byte()

	for i in range(count):
		icons.append({
			"family": read_string(), 
			"tier": read_byte()
		})

	return icons



func _oeab0009a() -> Dictionary:
	var guild: Dictionary = {}

	var identifier = read_string()


	if identifier.is_empty():
		return {}


	guild["identifier"] = identifier
	guild["name"] = read_string()



	guild["decoration"] = _o11777ddd()



	guild["type"] = read_byte()

	return guild



func _o4da1c6e9() -> Dictionary:
	var appearance: Dictionary = {}

	appearance["skin_type"] = read_byte()
	appearance["skin_colour"] = read_byte()
	appearance["hair_type"] = read_byte()
	appearance["hair_colour"] = read_byte()
	appearance["eyes_type"] = read_byte()
	appearance["eyes_colour"] = read_byte()
	appearance["chest_type"] = read_byte()
	appearance["chest_colour"] = read_byte()
	appearance["legs_type"] = read_byte()



	appearance["nightcap"] = read_string()

	return appearance



func _o259cef6e() -> Dictionary:
	var equipments: Dictionary = {}


	var equipment_count: int = read_byte()


	if equipment_count < 1:
		return equipments


	for i in range(equipment_count):
		var equipment_type: int = read_byte()


		equipments[equipment_type] = {
			"key": read_string(), 
			"count": read_int(), 
			"durability": read_byte(), 
			"enchantments": {}
		}


		var enchantment_count: int = read_byte()


		if enchantment_count > 0:
			for j in range(enchantment_count):
				var enchantment_type: int = read_byte()
				var enchantment_level: int = read_byte()

				equipments[equipment_type].enchantments[enchantment_type] = {"level": enchantment_level}


		equipments[equipment_type]["charges"] = read_short()


		if equipment_type == Modules.Equipment.Mount:
			equipments[equipment_type]["mounted"] = read_boolean()
		elif equipment_type == Modules.Equipment.Weapon:
			equipments[equipment_type]["attack_style"] = read_byte()

	return equipments


func _ofc594955() -> Dictionary:
	var data: Dictionary = {
		"instance": read_string(), 
		"instant": read_boolean()
	}

	var metadata: int = read_byte()

	if metadata == Opcodes.DespawnMeta.ImpactPosition:
		data["impact_x"] = read_short()
		data["impact_y"] = read_short()
		data["hit_type"] = read_byte()
	elif metadata == Opcodes.DespawnMeta.Pickup:
		data["picker_instance"] = read_string()

	return data



func _oc57aaf64() -> Dictionary:

	mark()


	var type: int = read_byte()


	reset()


	match type:
		Modules.EntityType.Item:
			return _o685df514()

		Modules.EntityType.Chest, Modules.EntityType.LootBag:
			return _o8981a552()

		Modules.EntityType.Player:
			return _o6103b542()

		Modules.EntityType.Mob:
			return _o575efe77()

		Modules.EntityType.NPC:
			return _ob15e6732()

		Modules.EntityType.Pet:
			return _od31dcc80()

		Modules.EntityType.Projectile:
			return _o0e060270()

		Modules.EntityType.Foraging, Modules.EntityType.Rock, Modules.EntityType.Tree, Modules.EntityType.FishSpot:
			return _o4a4a761f()

		Modules.EntityType.Effect:
			return _o98d86b14()

		Modules.EntityType.Projectile:
			return _o0e060270()

		Modules.EntityType.Decoration:
			return _of969ffad()

		Modules.EntityType.Boat:
			return _oe4437a31()

		_:
			return _o2ed8c2ec()
