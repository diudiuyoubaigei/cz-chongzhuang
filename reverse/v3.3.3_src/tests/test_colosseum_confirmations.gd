extends GutTest











var gui: GUI


var saved_fade_duration: float = 0.0


var saved_packer: RefCounted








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

	Network.send_queue.clear()


func _o8d502f94() -> void :
	UIManager.end_focus_session()

	StateHub.colosseum.clear()

	Network.send_queue.clear()
	Network.packer = saved_packer

	await wait_process_frames(2)







func _ocd8e4c52(phase: int, wave_seconds: int = ColosseumState._oa66d025e) -> Dictionary:
	return {
		"opcode": Opcodes.Minigame.Update, "participant": true, "fallen": false, "draft_pending": false, 
		"practice": false, "phase": phase, "wave": 5, "max_waves": 40, "act": 2, "environment": "colosseum", 
		"difficulty": Modules.ColosseumDifficulty.Normal, "peril": 0, "tokens": 40, "laurels": 0, "streak": 0, 
		"intermission": 1800, "mutator": Modules.ColosseumMutator.None, "class": Modules.ColosseumClass.Warrior, 
		"points": 0, "modifiers": {}, "boons": [], "levels": {}, "axes": [], "wave_seconds": wave_seconds
	}




func _o11272eba(offered: bool) -> Dictionary:
	var offer: Array = [{"boon": 0, "rarity": 0, "peril": 0, "laurels": 10, "tokens": 0}] if offered else []

	return {
		"opcode": Opcodes.Minigame.Hub, "seconds": 1800, "tokens": 40, "points": 0, "ready": false, 
		"rerolled": false, "fallen": false, "ready_count": 0, "alive_count": 2, "levels": {}, "axes": [], 
		"offer": offer, "alchemist": [], "general": [], "point_price": 10, "revive_price": 50, "reroll_price": 25, 
		"point_levels": 4
	}




func enter_hub(offered: bool) -> void :
	StateHub.colosseum.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission))
	StateHub.colosseum.apply(_o11272eba(offered))

	Network.send_queue.clear()




func _oe5a92114(opcode: int) -> int:
	var count: int = 0

	for sealed in Network.send_queue:
		var packet: IncomingPacket = IncomingPacket.new(sealed)


		if packet.id == Packets.Minigame and packet.read_byte() == opcode:
			count += 1

	return count




func _od737071e(offered: bool) -> Dictionary:
	var offers: Array = [{"modifier": Modules.ColosseumModifier.Swift, "rank": 1, "peril": 10, "laurels": 5}] if offered else []

	return {"opcode": Opcodes.Minigame.Draft, "drafter": "me", "drafter_name": "me", "yours": true, "offers": offers}




func _ocbbf8e17() -> void :
	StateHub.colosseum.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission))
	StateHub.colosseum.apply(_od737071e(true))
	StateHub.colosseum.apply(_o11272eba(true))

	assert_true(gui.colosseum_draft.visible, "the popup is up")
	assert_false(gui.colosseum_hub.visible, "the hub is not")


func _ob40738e1() -> void :
	enter_hub(false)

	gui.colosseum_draft.handle_hub_button()

	assert_true(gui.colosseum_hub.visible, "the hub opens")
	assert_false(gui.colosseum_draft.visible, "the popup steps aside")

	gui.colosseum_hub.handle_close()

	assert_false(gui.colosseum_hub.visible, "the hub closes")
	assert_true(gui.colosseum_draft.visible, "the popup is back")


func _o72993ec1() -> void :
	var draft: ColosseumDraft = gui.colosseum_draft

	enter_hub(false)

	draft.handle_cash_out_button()

	assert_true(draft.notification_popup.visible, "the question is up")
	assert_eq(_oe5a92114(Opcodes.Minigame.Leave), 0, "nothing was sent")

	draft.notification_popup.buttons.accept_button.pressed.emit()

	assert_eq(_oe5a92114(Opcodes.Minigame.Leave), 1, "the bank went once")


func _o0a28d510() -> void :
	var hub: ColosseumHub = gui.colosseum_hub

	enter_hub(false)

	hub.handle_cash_out()

	assert_true(hub.notification_popup.visible, "the question is up")

	hub.notification_popup.buttons.decline_button.pressed.emit()

	assert_false(hub.notification_popup.visible, "the question came down")
	assert_eq(_oe5a92114(Opcodes.Minigame.Leave), 0, "nothing was sent")


func _oc899e245() -> void :
	var hub: ColosseumHub = gui.colosseum_hub

	enter_hub(false)

	hub.handle_cash_out()
	StateHub.colosseum.apply(_ocd8e4c52(Modules.ColosseumPhase.Combat))

	assert_false(hub.notification_popup.visible, "the question came down")




func _o97618295() -> void :
	var hub: ColosseumHub = gui.colosseum_hub

	enter_hub(true)

	hub.handle_ready()

	assert_true(hub.notification_popup.visible, "the question is up")
	assert_eq(_oe5a92114(Opcodes.Minigame.Ready), 0, "nothing was sent")

	hub.notification_popup.buttons.accept_button.pressed.emit()

	assert_eq(_oe5a92114(Opcodes.Minigame.Ready), 1, "the ready went once")


func _o073edcf0() -> void :
	var hub: ColosseumHub = gui.colosseum_hub

	enter_hub(false)

	hub.handle_ready()

	assert_false(hub.notification_popup.visible, "no question")
	assert_eq(_oe5a92114(Opcodes.Minigame.Ready), 1, "the ready went")


func _o9bd346b5() -> void :
	var draft: ColosseumDraft = gui.colosseum_draft

	enter_hub(false)

	draft._o94eae22e.pressed.emit()

	assert_false(draft.notification_popup.visible, "no question")
	assert_eq(_oe5a92114(Opcodes.Minigame.Ready), 1, "one ready went")


func _o04e4bc6a() -> void :
	var draft: ColosseumDraft = gui.colosseum_draft

	enter_hub(true)

	draft._o94eae22e.pressed.emit()

	assert_true(draft.notification_popup.visible, "the question is up")
	assert_eq(_oe5a92114(Opcodes.Minigame.Ready), 0, "nothing was sent")

	draft.notification_popup.buttons.accept_button.pressed.emit()

	assert_eq(_oe5a92114(Opcodes.Minigame.Ready), 1, "the ready went once")


func _ob8e180c4() -> void :
	var draft: ColosseumDraft = gui.colosseum_draft
	var hub: Dictionary = _o11272eba(false)

	enter_hub(false)
	draft.render(StateHub.colosseum)

	assert_false(draft._o94eae22e.disabled, "pressable before the ready")

	hub.ready = true

	StateHub.colosseum.apply(hub)
	draft.render(StateHub.colosseum)

	assert_true(draft._o94eae22e.disabled, "greyed once ready")
	assert_eq(draft._o94eae22e.text, "COLOSSEUM_HUB_READIED", "and says it waits")


func _oc325f059() -> void :
	var hub: ColosseumHub = gui.colosseum_hub

	enter_hub(false)


	StateHub.colosseum._o805e272b()

	for page in [ColosseumHub.PAGE_BOONS, ColosseumHub._o97657775, ColosseumHub._oe6a8b575, ColosseumHub._ofd34e222]:
		hub.select_page(page)

		assert_true(hub._o94eae22e.is_visible_in_tree(), "the ready-up shows on page %d" % page)


func _o2b36b79c() -> void :
	var draft: ColosseumDraft = gui.colosseum_draft

	enter_hub(false)
	StateHub.colosseum.apply(_od737071e(true))

	draft._o94eae22e.pressed.emit()

	assert_true(draft.notification_popup.visible, "the question is up")
	assert_string_contains(draft.notification_popup.message_label.text, tr("COLOSSEUM_READY_CONFIRM_MODIFIER"))
	assert_eq(_oe5a92114(Opcodes.Minigame.Ready), 0, "nothing was sent")

	draft.notification_popup.buttons.accept_button.pressed.emit()

	assert_eq(_oe5a92114(Opcodes.Minigame.Ready), 1, "the ready went once")


func _oe6a4983a() -> void :
	var hub: ColosseumHub = gui.colosseum_hub

	enter_hub(true)
	StateHub.colosseum.apply(_od737071e(true))

	hub.handle_ready()

	assert_string_contains(hub.notification_popup.message_label.text, tr("COLOSSEUM_READY_CONFIRM_BOTH"))


func _of4a0b4b3() -> void :
	var draft: ColosseumDraft = gui.colosseum_draft

	enter_hub(false)
	StateHub.colosseum.apply(_od737071e(false))

	draft._o94eae22e.pressed.emit()

	assert_false(draft.notification_popup.visible, "no question")
	assert_eq(_oe5a92114(Opcodes.Minigame.Ready), 1, "the ready went")





func _obcc80de8() -> void :
	var hud: ColosseumHud = gui.colosseum_hud

	StateHub.colosseum.apply(_ocd8e4c52(Modules.ColosseumPhase.Combat, 300))

	assert_true(hud._odc328afd.visible, "the clock shows")
	assert_eq(hud._odc328afd.text, tr("COLOSSEUM_HUD_WAVE_CLOCK") % [Utils._of3bb28bf(300000)], "at what is left")

	StateHub.colosseum.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission, 300))

	assert_false(hud._odc328afd.visible, "a break has no wave clock")
	assert_true(hud._oda47f51a.visible, "its own countdown shows instead")

	StateHub.colosseum.apply(_ocd8e4c52(Modules.ColosseumPhase.Combat))

	assert_false(hud._odc328afd.visible, "no clock reported, none shown")


func _o3d781c51() -> void :
	var hud: ColosseumHud = gui.colosseum_hud
	var update: Dictionary = _ocd8e4c52(Modules.ColosseumPhase.Combat)

	StateHub.colosseum.apply(update)

	assert_false(hud._o4125fce9.visible, "a standing member sees no revive line")

	update.fallen = true

	StateHub.colosseum.apply(update)

	assert_true(hud._o4125fce9.visible, "a fallen member does")






class IdentityPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
