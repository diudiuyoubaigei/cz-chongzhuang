extends GutTest










var saved_definitions: Dictionary = {}






const _o8161dc6d: Dictionary = {
	"abilities": [
		{"key": "dash", "maxRank": 1, "freeRanks": 1, "cost": 1}, 
		{"key": "cleave", "maxRank": 5, "cost": 1}
	]
}






func _o7594f807() -> void :
	saved_definitions = Utils.ability_definitions.duplicate(true)

	Utils.ability_definitions.clear()
	Utils.ability_definitions.merge(_o8161dc6d.duplicate(true))


func _o8d502f94() -> void :
	Utils.ability_definitions.clear()
	Utils.ability_definitions.merge(saved_definitions)


func _ob39562a3(ranks: Dictionary, free: bool) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Ability, Opcodes.Ability.TalentState)

	outgoing.write_int(0)
	outgoing.write_long(0)
	outgoing.write_int(4)
	outgoing.write_int(1)
	outgoing.write_short(ranks.size())

	for key in ranks:
		outgoing.write_string(key)
		outgoing.write_byte(ranks[key])

	outgoing.write_byte(1 if free else 0)

	return IncomingPacket.new(outgoing.buffer)


func _of9845b4c() -> void :
	for free in [false, true]:
		var packet: IncomingPacket = _ob39562a3({"cleave": 2}, free)
		var info: Dictionary = AbilityHandler.read(packet)

		assert_eq(info.allocations, {"cleave": 2}, "the ranks decode")
		assert_eq(info.free, free, "the free flag decodes")
		assert_eq(packet.position, packet.buffer.size(), "the whole payload is read")


func _o5623c129() -> void :
	var held: Dictionary = AbilityCatalog._o1227e79c({"cleave": 2}, true)

	assert_eq(held, {"dash": 1, "cleave": 2}, "Dash comes from its free rank, cleave as allocated")


func _o99861d43() -> void :
	var held: Dictionary = AbilityCatalog._o1227e79c({"dash": 1}, true)

	assert_eq(held.dash, 1, "one allocated plus one free stays at the max of 1")



func _o3e27afe7() -> void :
	var held: Dictionary = AbilityCatalog._o1227e79c({"cleave": 3}, false)

	assert_eq(held, {"cleave": 3}, "the ranks are returned as sent, without Dash")
