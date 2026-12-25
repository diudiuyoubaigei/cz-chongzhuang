extends GutTest











var game: HoldGame
var gui: GUI
var _o6520ec44: Node


var saved_fade_duration: float = 0.0


var saved_packer: RefCounted



var discord: Node






const _o348ee551: float = GUI._oed3d65ce + 0.2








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

	game = HoldGame.new()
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






func ask(text: String = "tutorial:OFFER") -> Dictionary:
	return {"key": "tutorial", "type": Modules.PromptType.Quest, "text": text, "accept_text": "tutorial:YES", 
		"decline_text": "tutorial:NO", "hide_accept": false, "hide_decline": false}


func _o0ea6c5ea() -> int:
	var count: int = 0

	for sealed in Network.send_queue:
		if IncomingPacket.new(sealed).id == Packets.Prompt:
			count += 1

	return count




func _o2e92b433() -> void :
	gui.disclaimer_prompt._ob43a8916()

	StateHub._o9c88c5d7(ask())

	assert_true(gui.disclaimer_prompt.visible, "the disclaimer stays up")
	assert_false(gui.prompt.visible, "the offer is not drawn under it, where it took the clicks")

	gui.disclaimer_prompt.handle_dismiss_pressed()

	assert_false(gui.prompt.visible, "not at once: closing one panel often brings the next")

	await wait_seconds(_o348ee551)

	assert_true(gui.prompt.visible, "the offer is asked once the disclaimer is gone")
	assert_eq(gui.prompt.info_label.text, tr("tutorial:OFFER"))
	assert_eq(gui.prompt.type, Modules.PromptType.Quest, "and it is answerable")


func _o5d3d5e5d() -> void :
	StateHub._o9c88c5d7(ask())

	assert_true(gui.prompt.visible, "the offer is up")

	gui.disclaimer_prompt._ob43a8916()

	assert_false(gui.prompt.visible, "it steps aside for the disclaimer")
	assert_eq(_o0ea6c5ea(), 0, "and the server is not told, so it still awaits the answer")

	gui.disclaimer_prompt.handle_dismiss_pressed()

	await wait_seconds(_o348ee551)

	assert_true(gui.prompt.visible, "the offer is back")

	gui.prompt.handle_accept()

	assert_eq(_o0ea6c5ea(), 1, "its answer goes out, once")


func _o4feffe6f() -> void :
	gui.movement_mode_selection.show()

	StateHub._o9c88c5d7(ask())

	gui.movement_mode_selection.hide()
	gui.disclaimer_prompt._ob43a8916()

	await wait_seconds(_o348ee551)

	assert_false(gui.prompt.visible, "still held behind the disclaimer")

	gui.disclaimer_prompt.handle_dismiss_pressed()

	await wait_seconds(_o348ee551)

	assert_true(gui.prompt.visible, "asked once the last panel closes")


func _o9475bd71() -> void :
	gui.disclaimer_prompt._ob43a8916()

	StateHub._o9c88c5d7(ask("tutorial:ALCOVE"))
	StateHub._o9c88c5d7(ask("tutorial:ARCH"))

	gui.disclaimer_prompt.handle_dismiss_pressed()

	await wait_seconds(_o348ee551)

	assert_eq(gui.prompt.info_label.text, tr("tutorial:ARCH"), "the later question is the one asked")


func _oa06e6b97() -> void :
	for key in ["character_customization", "account_type_selection", "movement_mode_selection", "display_name_prompt", 
			"disclaimer_prompt"]:
		assert_true((gui.interfaces[key] as Menu).holds_prompts, "%s holds questions back" % key)

	assert_false(gui.prompt.holds_prompts, "the prompt itself does not")






class HoldGame extends GameBase:

	var interface: GUI


class IdentityPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
