extends GutTest










var game: PromptGame
var _o6520ec44: Node






func _o7594f807() -> void :
	game = PromptGame.new()
	game.interface = PromptInterface.new()
	game.interface.prompt = (load("res://scenes/gui/elements/prompt.tscn") as PackedScene).instantiate() as Prompt

	game.add_child(game.interface)
	game.interface.add_child(game.interface.prompt)
	get_tree().root.add_child(game)

	_o6520ec44 = get_tree().current_scene
	get_tree().current_scene = game

	Network.send_queue.clear()


func _o8d502f94() -> void :
	get_tree().current_scene = _o6520ec44

	game.free()

	Network.send_queue.clear()




func ask(_0: String) -> Dictionary:
	return {"key": "tutorial", "type": Modules.PromptType.Quest, "text": _0 + ";title=ACCOUNT_TYPE", 
		"accept_text": "tutorial:YES", "decline_text": "tutorial:NO", "hide_accept": false, "hide_decline": false}


func _o8b29d5d2() -> void :
	var _1: Prompt = game.interface.prompt

	StateHub._o9c88c5d7(ask("tutorial:ALCOVE"))

	assert_true(_1.visible, "the standards' question is up")

	StateHub._o9c88c5d7(ask("tutorial:ARCH"))

	assert_eq(Network.send_queue.size(), 0, "no close went out for the replaced question")
	assert_true(_1.visible, "the arch's question is up")
	assert_eq(_1.info_label.text, tr("tutorial:ARCH"))
	assert_eq(_1.type, Modules.PromptType.Quest, "and it is answerable")

	_1.handle_accept()

	assert_eq(Network.send_queue.size(), 1, "the yes goes out, once")
	assert_false(_1.visible)


func _oc7e841d6() -> void :
	StateHub._o9c88c5d7(ask("tutorial:ARCH"))

	game.interface.hide_all()

	assert_eq(Network.send_queue.size(), 1, "the close went out")
	assert_eq(game.interface.prompt.type, Modules.PromptType.None)






class PromptGame extends GameBase:

	var interface: PromptInterface


class PromptInterface extends Node:

	var prompt: Prompt


	func hide_all() -> void :
		if prompt.visible:
			prompt.close()


	func _occcf7c12() -> bool:
		return false
