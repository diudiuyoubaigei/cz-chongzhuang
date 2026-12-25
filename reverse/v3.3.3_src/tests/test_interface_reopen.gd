extends GutTest










var game: ReopenGame
var gui: GUI
var _o6520ec44: Node


var saved_fade_duration: float = 0.0


var saved_packer: RefCounted



var discord: Node








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_packer = Network.packer
	Network.packer = IdentityPacker.new()

	discord = get_tree().root.get_node_or_null(^"Discord")

	if discord != null:
		discord.set_process(false)

	game = ReopenGame.new()
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI
	game.interface = gui

	game.add_child(gui)
	get_tree().root.add_child(game)

	_o6520ec44 = get_tree().current_scene
	get_tree().current_scene = game

	await wait_process_frames(2)

	Network.send_queue.clear()


func _o8d502f94() -> void :
	get_tree().current_scene = _o6520ec44

	game.free()

	Network.send_queue.clear()
	Network.packer = saved_packer

	if discord != null:
		discord.set_process(true)

	await wait_process_frames(2)






func _o1edb3030(_0: String) -> Array[int]:
	var _1: Array[int] = []

	for _2 in Network.send_queue:
		var _3: IncomingPacket = IncomingPacket.new(_2)


		if _3.id != Packets.Interface:
			continue

		var _4: int = _3.read_byte()

		if _3.read_string() == _0:
			_1.append(_4)

	return _1




func receive_open(_5: String) -> void :
	StateHub._occ050942({"opcode" = Opcodes.Interface.Open, "identifier" = _5})



func _oeaabe84e() -> void :
	receive_open("gift_exchange")

	assert_true(gui.gift_exchange.visible)
	assert_eq(_o1edb3030("gift_exchange"), [Opcodes.Interface.Open] as Array[int])

func _o20e49ea7() -> void :

	gui.toggle("gift_exchange")

	Network.send_queue.clear()

	receive_open("gift_exchange")

	assert_true(gui.gift_exchange.visible)
	assert_eq(_o1edb3030("gift_exchange"), [Opcodes.Interface.Open] as Array[int], "Only an Open, never a Close the server would drop the reach on.")






class ReopenGame extends GameBase:

	var interface: GUI


class IdentityPacker extends RefCounted:



	func pack(_6: PackedByteArray) -> PackedByteArray:
		return _6
