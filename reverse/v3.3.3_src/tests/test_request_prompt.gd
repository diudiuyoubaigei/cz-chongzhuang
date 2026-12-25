extends GutTest




















var prompt: RequestPrompt


var saved_fade_duration: float = 0.0






const _o28d89762: int = 30000





func before_all() -> void :

	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration

func _o7594f807() -> void :
	var _0: PackedScene = load("res://scenes/gui/elements/request_prompt.tscn") as PackedScene
	prompt = _0.instantiate() as RequestPrompt


	add_child_autofree(prompt)







func _o6eee4306(_1: int, _2: String, _3: int = _o28d89762) -> Dictionary:
	return {
		"opcode": Opcodes.Request.Show, 
		"type": _1, 
		"instance": _2, 
		"name": "Requester " + _2, 
		"expires_in_ms": _3
	}


func _o9e39c447() -> void :
	prompt.show_request(_o6eee4306(Enums.RequestType.Trade, "player-1"))

	assert_true(prompt.visible, "the panel should open for the first ask")
	assert_eq(prompt.current.get("instance"), "player-1", "the first ask should be the one on screen")
	assert_gte(prompt.countdown.value, 0.99, "a fresh ask should draw a full countdown bar")
	assert_eq(prompt.title_label.text, tr("REQUEST_TRADE_TITLE") % "Requester player-1", 
		"a trade ask should name the requester in the trade title")


func _od8943502() -> void :
	prompt.show_request(_o6eee4306(Enums.RequestType.Trade, "player-1"))
	prompt.show_request(_o6eee4306(Enums.RequestType.Duel, "player-2"))

	assert_eq(prompt.current.get("instance"), "player-1", "the first ask should still be on screen")
	assert_eq(prompt.queue.size(), 1, "the second ask should be waiting behind it")
	assert_eq(prompt.queue[0].get("instance"), "player-2", "the queued ask should be the second one")


func _oceb3e4bb() -> void :
	prompt.show_request(_o6eee4306(Enums.RequestType.Trade, "player-1"))
	prompt.show_request(_o6eee4306(Enums.RequestType.Duel, "player-2"))

	prompt._o6dd25483({"opcode": Opcodes.Request.Cancel, "type": Enums.RequestType.Trade, "instance": "player-1"})

	assert_eq(prompt.current.get("instance"), "player-2", "the queued ask should take the screen")
	assert_true(prompt.queue.is_empty(), "nothing should be left waiting")
	assert_true(prompt.visible, "the panel should stay up for the ask that took over")
	assert_eq(prompt.title_label.text, tr("REQUEST_DUEL_TITLE") % "Requester player-2", 
		"a duel ask should redraw with the duel title")


func _o1db2c0c6() -> void :
	prompt.show_request(_o6eee4306(Enums.RequestType.Trade, "player-1"))
	prompt.show_request(_o6eee4306(Enums.RequestType.Duel, "player-2"))

	prompt._o6dd25483({"opcode": Opcodes.Request.Cancel, "type": Enums.RequestType.Duel, "instance": "player-2"})

	assert_eq(prompt.current.get("instance"), "player-1", "the ask on screen should be untouched")
	assert_true(prompt.queue.is_empty(), "the cancelled ask should be gone from the queue")



func _oeab620f6() -> void :
	prompt.show_request(_o6eee4306(Enums.RequestType.Trade, "player-1"))
	prompt.show_request(_o6eee4306(Enums.RequestType.Duel, "player-2", 1))


	prompt.queue[0].expires_at_ms = Time.get_ticks_msec() - 1

	prompt._o6dd25483({"opcode": Opcodes.Request.Cancel, "type": Enums.RequestType.Trade, "instance": "player-1"})

	assert_true(prompt.current.is_empty(), "an expired queued ask should not be drawn")
	assert_true(prompt.queue.is_empty(), "the queue should be emptied on the way past it")
	assert_false(prompt.visible, "the panel should close once nothing is left to answer")
