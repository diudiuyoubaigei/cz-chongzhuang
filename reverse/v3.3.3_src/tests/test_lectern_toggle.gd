extends GutTest









var saved_packer: RefCounted


var crafting: Crafting





func _o7594f807() -> void :
	saved_packer = Network.packer
	Network.packer = EchoPacker.new()
	Network.send_queue.clear()

	crafting = (load("res://scenes/gui/elements/crafting.tscn") as PackedScene).instantiate() as Crafting

	_o57cdab87(crafting)

	await wait_process_frames(2)

func _o8d502f94() -> void :
	Network.send_queue.clear()
	Network.packer = saved_packer

	await wait_process_frames(1)




func _oe59d3185(overflow: int) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.Batch)

	outgoing.write_byte(0)
	outgoing.write_byte(overflow)


	outgoing.write_byte(0)
	outgoing.write_boolean(false)
	outgoing.write_byte(0)
	outgoing.write_byte(0)
	outgoing.write_boolean(false)
	outgoing.write_byte(0)


	outgoing.write_byte(0)

	return IncomingPacket.new(outgoing.buffer)

func _o394d61d0() -> void :
	var on: Dictionary = SettingsHandler.read(_oe59d3185(1 << 2))

	assert_true(on.lectern_to_map, "bit 2 set")
	assert_false(on.friend_requests, "and nothing else")
	assert_false(SettingsHandler.read(_oe59d3185(1 << 1)).lectern_to_map, "off by default")

func _ob0299483() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Settings, Opcodes.Settings.LecternToMap)

	outgoing.write_boolean(true)

	var info: Dictionary = SettingsHandler.read(IncomingPacket.new(outgoing.buffer))

	assert_eq([info.opcode, info.state], [Opcodes.Settings.LecternToMap, true])

func _o72031b8c() -> void :
	crafting.display(Modules.Skills.Magic, [])

	assert_true(crafting._o2efe725a.visible, "the lectern crafts with Magic")

	crafting.display(Modules.Skills.Smithing, [])

	assert_false(crafting._o2efe725a.visible, "an anvil does not offer it")

func _o471ccbd1() -> void :
	crafting.display(Modules.Skills.Magic, [])


	crafting.lectern_toggle.button_pressed = true

	assert_false(crafting.lectern_toggle.button_pressed, "the box waits for the server")
	assert_eq(Network.send_queue.size(), 1)

	var packet: IncomingPacket = IncomingPacket.new(Network.send_queue[0])

	assert_eq([packet.id, packet.read_byte()], [Packets.Settings, Opcodes.Settings.LecternToMap])
	assert_true(UIManager._o24f3a89a(crafting.lectern_toggle), "the pad walk reaches it")
	assert_false(UIManager._of7773aee(crafting.lectern_toggle), "and does not skip it")

	StateHub.sync_checkmark(crafting.lectern_toggle, true)

	assert_true(crafting.lectern_toggle.button_pressed, "the echo ticks it")






class EchoPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
