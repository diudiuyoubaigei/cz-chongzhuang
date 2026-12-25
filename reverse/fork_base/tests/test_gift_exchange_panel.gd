extends GutTest











var gui: GUI


var panel: GiftExchange


var saved_fade_duration: float = 0.0


var saved_packer: RefCounted






const _o9f00d4d3 = preload("res://tests/fixtures/ShowcaseWire.gd")


const CLUES: Array[String] = ["warm", "sparkly", "tasty", "blue", "cute"]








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

	panel = gui.gift_exchange

	Network.send_queue.clear()


func _o8d502f94() -> void :
	UIManager.end_focus_session()

	Network.send_queue.clear()
	Network.packer = saved_packer

	await wait_process_frames(2)







func _of7d909a4(stage: int, fields: Dictionary = {}) -> Dictionary:
	var state: Dictionary = {
		"opcode": Opcodes.GiftExchange.State, "stage": stage, "draw": 1797984000000, "reveal": 1799517600000, "clues": CLUES, 
		"own_a": "", "own_b": "", "wish_a": "", "wish_b": "", "wrapped_key": "", "wrapped_count": 0, 
		"received": Enums.GiftExchangeGift.None, "giver": "", "gift_key": "", "gift_count": 0, "matched": false, 
		"can_match": false, "elsewhere": ""
	}

	state.merge(fields, true)

	return state




func show_state(state: Dictionary) -> void :
	panel._o3285d6ae(state)
	panel.open()




func _o1d5b0441(opcode: int) -> Array[IncomingPacket]:
	var sent: Array[IncomingPacket] = []

	for sealed in Network.send_queue:
		var packet: IncomingPacket = IncomingPacket.new(sealed)


		if packet.id == Packets.GiftExchange and packet.read_byte() == opcode:
			sent.append(packet)

	return sent


func _o2774c2f8() -> Array[Button]:
	var buttons: Array[Button] = []

	for child in panel.clue_grid.get_children():
		buttons.append(child as Button)

	return buttons




func _o3255b8f1() -> void :
	var bytes: PackedByteArray = _o9f00d4d3.join([
		_o9f00d4d3.u8(Packets.GiftExchange), _o9f00d4d3.u8(Opcodes.GiftExchange.State), _o9f00d4d3.u8(Enums.GiftExchangeStage.Reveal), 
		_o9f00d4d3._o35a593dd(1797984000000), _o9f00d4d3._o35a593dd(1799517600000), _o9f00d4d3.u8(2), _o9f00d4d3.text("warm"), _o9f00d4d3.text("blue"), 
		_o9f00d4d3.text("warm"), _o9f00d4d3.text("blue"), _o9f00d4d3.text("tasty"), _o9f00d4d3.text("cute"), _o9f00d4d3.text("bronzesword"), _o9f00d4d3._oa5acfff2(1), 
		_o9f00d4d3.u8(Enums.GiftExchangeGift.Gift), _o9f00d4d3.text("Holly"), _o9f00d4d3.text("ironaxe"), _o9f00d4d3._oa5acfff2(1), _o9f00d4d3.u8(0), _o9f00d4d3.u8(1), 
		_o9f00d4d3.text("")
	])

	var packet: IncomingPacket = IncomingPacket.new(bytes)
	var info: Dictionary = GiftExchangeHandler.read(packet)

	assert_eq(info.stage, Enums.GiftExchangeStage.Reveal, "the stage")
	assert_eq(info.reveal, 1799517600000, "the reveal date")
	assert_eq(info.clues, ["warm", "blue"] as Array[String], "the wish list")
	assert_eq([info.wish_a, info.wish_b], ["tasty", "cute"], "the letter carries the other player's wishes")
	assert_eq(info.wrapped_key, "bronzesword", "what the player wrapped")
	assert_eq(info.received, Enums.GiftExchangeGift.Gift, "what the reveal handed over")
	assert_eq([info.giver, info.gift_key], ["Holly", "ironaxe"], "who gave what")
	assert_false(info.matched, "not matched yet")
	assert_true(info.can_match, "the recipient can tick the match")


func _o4bf5d248() -> void :
	var bytes: PackedByteArray = _o9f00d4d3.join([
		_o9f00d4d3.u8(Packets.ContainerPacket), _o9f00d4d3._o5746915a(3), _o9f00d4d3.text("ironaxe"), _o9f00d4d3._oa5acfff2(1), _o9f00d4d3.u8(0), _o9f00d4d3.u8(0), _o9f00d4d3.u8(100), 
		_o9f00d4d3.u8(0), _o9f00d4d3.u8(0), _o9f00d4d3._o5746915a(0), _o9f00d4d3.u8(0), _o9f00d4d3.u8(1), _o9f00d4d3.text("Holly"), _o9f00d4d3._o5746915a(2026)
	])

	var slot: Dictionary = IncomingPacket.new(bytes)._ocf119f93()

	assert_eq(slot.gift, {"from": "Holly", "year": 2026}, "the gift names its giver and year")
	assert_eq(Utils._o97c085d9(slot.gift), tr("GIFT_EXCHANGE_GIFT_LINE").replace("{{name}}", "Holly").replace("{{year}}", "2026"))
	assert_eq(Utils._o97c085d9({}), "", "an item that was never a gift says nothing")




func _o50220777() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Signup))

	var buttons: Array[Button] = _o2774c2f8()

	assert_eq(buttons.size(), CLUES.size(), "one button per wish")
	assert_true(panel.action_button.visible, "the sign-up button shows")
	assert_true(panel.action_button.disabled, "and waits for two wishes")

	buttons[0].button_pressed = true

	assert_true(panel.action_button.disabled, "one is not enough")

	buttons[3].button_pressed = true

	assert_false(panel.action_button.disabled, "two are")
	assert_false(panel._o67871f8a(), "the bag stays put while signing up")


func _ob0e653ca() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Signup))

	var buttons: Array[Button] = _o2774c2f8()

	buttons[0].button_pressed = true
	buttons[1].button_pressed = true
	buttons[2].button_pressed = true

	assert_eq(panel.picked, ["sparkly", "tasty"] as Array[String], "the oldest pick went")
	assert_false(buttons[0].button_pressed, "and its button popped back up")

	panel.action_button.pressed.emit()

	var sent: Array[IncomingPacket] = _o1d5b0441(Opcodes.GiftExchange.Signup)

	assert_eq(sent.size(), 1, "one sign-up went out")
	assert_eq([sent[0].read_string(), sent[0].read_string()], ["sparkly", "tasty"], "with the two wishes")


func _o95c5e812() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Signed, {"own_a": "warm", "own_b": "cute"}))

	assert_false(panel.clue_grid.visible, "no picker")
	assert_false(panel.action_button.visible, "no button")
	assert_string_contains(panel._o37118c50.text, tr("GIFT_EXCHANGE_CLUE_WARM"))
	assert_string_contains(panel._o37118c50.text, tr("GIFT_EXCHANGE_CLUE_CUTE"))
	assert_false(panel.date_label.text.is_empty(), "the draw date")


func _o72ec00e5() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Elsewhere, {"elsewhere": "Holly"}))

	assert_string_contains(panel._o7c4a7c75.text, "Holly")




func _o0b05f609() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Letter, {"wish_a": "tasty", "wish_b": "blue"}))

	assert_true(panel._o67871f8a(), "the bag docks beside the letter")
	assert_string_contains(panel._o37118c50.text, tr("GIFT_EXCHANGE_CLUE_TASTY"))
	assert_string_contains(panel._o37118c50.text, tr("GIFT_EXCHANGE_CLUE_BLUE"))
	assert_false(panel._oa874f4df.visible, "nothing wrapped yet")
	assert_false(panel.action_button.visible, "the bag is the button")


func _o6feb3a83() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Letter, {"wish_a": "tasty", "wish_b": "blue"}))

	var slot: SlotElement = panel.inventory.grid.get_child(4) as SlotElement

	slot._o68835b94("ironaxe", 1)
	panel._ob80d8660(4)

	assert_true(panel.wrap_confirm.visible, "the confirmation is up")
	assert_eq(_o1d5b0441(Opcodes.GiftExchange.Wrap).size(), 0, "nothing went out yet")

	panel.wrap_confirm.accepted.emit()

	var sent: Array[IncomingPacket] = _o1d5b0441(Opcodes.GiftExchange.Wrap)

	assert_eq(sent.size(), 1, "one wrap went out")
	assert_eq(sent[0].read_short(), 4, "for the picked slot")


func _o0c84dab8() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Letter))

	var slot: SlotElement = panel.inventory.grid.get_child(2) as SlotElement

	slot._o68835b94(GiftExchange._o8674783c, 3)
	panel.refresh_reservations()
	panel._ob80d8660(2)

	assert_true(slot.reserved, "the paper is dimmed")
	assert_false(panel.wrap_confirm.visible, "and cannot be picked")


func _ob779f9ed() -> void :
	var shown: bool = Modules.GameSettings.slot_locking

	Modules.GameSettings.slot_locking = false
	show_state(_of7d909a4(Enums.GiftExchangeStage.Letter))

	var slot: SlotElement = panel.inventory.grid.get_child(3) as SlotElement


	slot._o68835b94("bronzesword", 1, {}, false, true)
	slot.update()
	panel.refresh_reservations()
	panel._ob80d8660(3)
	Modules.GameSettings.slot_locking = shown

	assert_true(slot.reserved, "the locked slot is dimmed")
	assert_false(panel.wrap_confirm.visible, "and cannot be picked")


func _oa80830f6() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Wrapped, {"wrapped_key": "ironaxe", "wrapped_count": 1}))

	assert_true(panel._oa874f4df.visible, "the gift row shows")
	assert_false(panel._o67871f8a(), "the bag is not needed any more")




func _o8c01b60b() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Reveal, {
		"received": Enums.GiftExchangeGift.Gift, "giver": "Holly", "gift_key": "ironaxe", "gift_count": 1, "can_match": true
	}))

	assert_string_contains(panel._o7c4a7c75.text, "Holly")
	assert_true(panel.match_button.visible, "the match tick is offered")

	panel.match_button.pressed.emit()

	assert_eq(_o1d5b0441(Opcodes.GiftExchange.Match).size(), 1, "one match went out")
	assert_true(panel.match_button.disabled, "and the button waits for the answer")


func _oe477e30b() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Reveal, {
		"received": Enums.GiftExchangeGift.Gift, "giver": "Holly", "gift_key": "ironaxe", "gift_count": 1, "matched": true
	}))

	assert_false(panel.match_button.visible)
	assert_string_contains(panel._o7c4a7c75.text, tr("GIFT_EXCHANGE_MATCHED"))


func _oabdb320c() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Reveal, {"received": Enums.GiftExchangeGift.Keepsake, "giver": "Holly", "gift_key": "ironaxe"}))

	assert_string_contains(panel._o7c4a7c75.text, "Holly")

	panel._o3285d6ae(_of7d909a4(Enums.GiftExchangeStage.Reveal, {"received": Enums.GiftExchangeGift.Present}))

	assert_eq(panel._o7c4a7c75.text, tr("GIFT_EXCHANGE_REVEAL_PRESENT"))
	assert_false(panel._oa874f4df.visible, "a present names no wrapped gift")


func _oce0ce449() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Missed))

	assert_eq(panel._o7c4a7c75.text, tr("GIFT_EXCHANGE_MISSED_INTRO"))
	assert_false(panel.action_button.visible)

	panel._o3285d6ae(_of7d909a4(Enums.GiftExchangeStage.None))

	assert_eq(panel._o7c4a7c75.text, tr("GIFT_EXCHANGE_NONE_INTRO"))


func _ocb91862b() -> void :
	show_state(_of7d909a4(Enums.GiftExchangeStage.Signup))

	watch_signals(panel)

	panel.back_button.pressed.emit()

	assert_signal_emitted(panel, "guide_requested")
	assert_false(panel.visible)
	assert_true(gui.event_guide.visible)
	assert_eq(gui.event_guide.section, EventGuide.Section.SNOWFRIEND)






class IdentityPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
