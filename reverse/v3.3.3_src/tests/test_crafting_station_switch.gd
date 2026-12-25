extends GutTest










var gui: GUI


var saved_packer: RefCounted


var saved_fade_duration: float = 0.0






const _o448235cf: String = "copperhelmet"
const _o2eb84f05: String = "copperbar"






func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_packer = Network.packer
	Network.packer = IdentityPacker.new()

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	await wait_process_frames(2)

	Network.send_queue.clear()


func _o8d502f94() -> void :
	Network.send_queue.clear()
	Network.packer = saved_packer

	await wait_process_frames(2)




func preview(key: String) -> Dictionary:
	return {"key": key, "level": 1, "category": "Misc"}


func _o33ab77c3() -> Array[String]:
	var keys: Array[String] = []

	for sealed in Network.send_queue:
		var packet: IncomingPacket = IncomingPacket.new(sealed)


		if packet.id == Packets.Crafting and packet.read_byte() == Opcodes.Crafting.Select:
			keys.append(packet.read_string())

	return keys


func _o4d2ae6f5() -> void :
	var crafting: Crafting = gui.crafting

	crafting.display(Modules.Skills.Smithing, [preview(_o448235cf)])

	await wait_process_frames(5)

	assert_true(crafting.has_key(_o448235cf), "the anvil lists its recipe")

	Network.send_queue.clear()

	crafting.display(Modules.Skills.Smelting, [preview(_o2eb84f05)])

	assert_eq(crafting.crafting_type, Modules.Skills.Smelting, "the window is the furnace's at once")
	assert_false(crafting.has_key(_o448235cf), "and the anvil's rows are gone from it")

	await wait_process_frames(5)

	assert_false(_o448235cf in _o33ab77c3(), "the anvil's recipe is never asked of the furnace")


func _o2abd50be() -> void :
	var crafting: Crafting = gui.crafting

	crafting.display(Modules.Skills.Smelting, [preview(_o2eb84f05)])

	await wait_process_frames(5)

	Network.send_queue.clear()

	crafting._of3cff5f3(null, _o448235cf)

	assert_eq(_o33ab77c3(), [] as Array[String], "nothing is asked for a recipe the window does not list")






class IdentityPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
