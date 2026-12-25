extends GutTest










var gui: GUI


var guide: EventGuide


var saved_fade_duration: float = 0.0


var saved_seen: Variant = {}






const NOW: int = 1797595200000


const _o535947d4: int = 86400000








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_seen = Modules.GameSettings.get("event_guides_opened", {})

	StateHub.event.clear()

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	guide = gui.event_guide
	guide._o163e9563 = NOW

	Network.send_queue.clear()


func _o8d502f94() -> void :
	UIManager.end_focus_session()

	StateHub.event.clear()
	Modules.GameSettings.event_guides_opened = saved_seen
	Network.send_queue.clear()

	await wait_process_frames(2)




func _o4b7b69a7() -> Dictionary:
	return {
		"active": true, "key": "christmas", "type": "CHRISTMAS", "start": 1797379200000, "end": 1799625600000, 
		"store": {
			"key": "winterlight", "currency": "starlight", "level": 2, "maxLevel": 5, "points": 1750, 
			"thresholds": [0, 1000, 2500, 5000, 10000], 
			"unlocks": {"2": ["blueprint_winterlight_wreath"], "3": ["winterlight_wrapping_paper"]}, 
			"buffs": {"3": {"skillingExperience": 5, "dropRate": 5, "movement": 5}}, 
			"spawnsAt": {"2": ["winterlight_candle"], "3": ["snowfall"]}
		}, 
		"ornaments": [
			{"key": "ornament_tin_star", "points": 1, "skill": "smithing", "level": 1}, 
			{"key": "ornament_bauble_gold", "points": 3, "skill": "crafting", "level": 40}
		], 
		"tokenDrops": {"item": "ornament_pouch", "killChance": 0.1, "minMobLevel": 10, "gatherChance": 0.05}, 
		"tree": {"x": 200, "y": 159, "region": "Mudwich"}, 
		"sleigh": {
			"active": true, "region": "Aynor", "escortsFrom": 1797984000000, "hitTiers": [10, 40, 100], 
			"giftsToday": 37, "dailyGiftCap": 150, "doubleGifts": [{"from": 1798156800000, "to": 1798329600000}]
		}, 
		"finale": {
			"openings": [1798855200000, 1798884000000, 1798912800000], "x": 190, "y": 170, "playtimeHours": 10, 
			"createdBefore": 1797379200000, "eligible": false, "reason": "playtime", "claimed": false
		}, 
		"giftExchange": {"draw": 1797984000000, "reveal": 1798912800000, "stage": Enums.GiftExchangeStage.Signup}, 
		"houses": {"minimum": 5, "visits": 10, "visited": 4, "badge": "carol_singer"}, 
		"expires": ["starlight"]
	}




func apply_info(info: Dictionary) -> void :
	StateHub.event.apply({"opcode": Opcodes.Event.Info, "info": info})


func show_guide() -> void :
	guide.visible = true
	guide.draw()




func _of0515638(list: Container) -> Array[Control]:
	var rows: Array[Control] = []

	for child in list.get_children():

		if child.is_queued_for_deletion() or not (child is Control and child.visible):
			continue

		rows.append(child as Control)

	return rows




func _oe9c3fd0b() -> void :
	var json: String = JSON.stringify(_o4b7b69a7())
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Event, -1)

	outgoing.write_byte(Opcodes.Event.Info)
	outgoing.write_int(json.to_utf8_buffer().size())
	outgoing.write_bytes(json.to_utf8_buffer())

	var info: Dictionary = EventHandler.read(IncomingPacket.new(outgoing.buffer))

	assert_eq(info.opcode, Opcodes.Event.Info)
	assert_eq(info.info.key, "christmas")
	assert_eq(int(info.info.store.level), 2)

	var open: OutgoingPacket = OutgoingPacket.new(Packets.Event, -1)

	open.write_byte(Opcodes.Event.Open)

	assert_eq(EventHandler.read(IncomingPacket.new(open.buffer)), {"opcode": Opcodes.Event.Open})


func _o3ea5e2e4() -> void :
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Event, -1)

	outgoing.write_byte(Opcodes.Event.Info)
	outgoing.write_int(3)
	outgoing.write_bytes("nah".to_utf8_buffer())

	assert_false(EventHandler.read(IncomingPacket.new(outgoing.buffer)).info.active)


func _ocd987650() -> void :
	EventHandler._oca00a51e()

	assert_eq(Network.send_queue.size(), 1)




func _o7c84092f() -> void :
	apply_info(_o4b7b69a7())

	var state: EventState = StateHub.event

	assert_true(state.active)
	assert_eq(state.get_level(), 2)
	assert_eq(state._o55891bd6(), 5)
	assert_eq(state.get_threshold(3), 2500)
	assert_eq(state.get_threshold(6), -1)
	assert_almost_eq(state._o6f9503ab(), 0.5, 0.001)
	assert_eq(state._oa6f36ee4(2), ["blueprint_winterlight_wreath"])
	assert_eq(state.get_spawns(3), ["snowfall"])
	assert_eq(int(state._o5305343b(3).dropRate), 5)
	assert_true(state._o5305343b(4).is_empty())
	assert_true(state._o8afd4a9e())
	assert_eq(state._o0df5047a().size(), 3)
	assert_eq(state._o1cc0b250(), "christmas:1797379200000")


func _oca2eed27() -> void :
	apply_info(_o4b7b69a7())
	watch_signals(StateHub.event)

	StateHub.event.apply({"opcode": Opcodes.Event.Open})

	assert_signal_emitted(StateHub.event, "open_requested")
	assert_true(StateHub.event.active)


func _oa922fae8() -> void :
	apply_info(_o4b7b69a7())
	apply_info({"active": false})

	assert_false(StateHub.event.active)
	assert_true(StateHub.event.store.is_empty())
	assert_true(StateHub.event.sleigh.is_empty())




func _o1938ca5d() -> void :
	show_guide()

	assert_true(guide._o05a2da0a.visible)
	assert_false(guide._o9d4a7028.visible)


func _o475ddccf() -> void :
	apply_info(_o4b7b69a7())
	show_guide()

	for button in guide.rail_buttons:
		assert_true(button.visible, button.name)

	assert_eq(_of0515638(guide._o050bf07a).size(), 4)
	assert_true(guide._o436b129d.text.length() > 0)
	assert_eq(guide.section, EventGuide.Section.OVERVIEW)


func _o195892da() -> void :
	var info: Dictionary = _o4b7b69a7()

	info.erase("sleigh")
	info.erase("houses")

	apply_info(info)
	show_guide()
	guide.select_section(EventGuide.Section.SLEIGH)
	guide.draw()

	assert_false(guide.rail_buttons[EventGuide.Section.SLEIGH].visible)
	assert_false(guide.rail_buttons[EventGuide.Section.HOUSES].visible)
	assert_eq(guide.section, EventGuide.Section.OVERVIEW)
	assert_eq(_of0515638(guide._o050bf07a).size(), 3)


func _oaf702815() -> void :
	apply_info(_o4b7b69a7())
	show_guide()

	var tiers: Array[Control] = _of0515638(guide._o454cd5e0)

	assert_eq(tiers.size(), 5)
	assert_almost_eq(guide.tree_progress.value / guide.tree_progress.max_value, 0.5, 0.01)

	var second: EventGuideTier = tiers[1] as EventGuideTier
	var fourth: EventGuideTier = tiers[3] as EventGuideTier

	assert_true(second.get_node("Content/Store").visible)
	assert_false(fourth.get_node("Content/Store").visible)


func _o31e0e8d0() -> void :
	apply_info(_o4b7b69a7())
	show_guide()

	assert_eq(_of0515638(guide._o1764f804).size(), 2)
	assert_true(guide._od2ebc8f1.visible)


func _ofcbbf2e9() -> void :
	apply_info(_o4b7b69a7())
	show_guide()

	assert_almost_eq(guide._o68a9e591.value / guide._o68a9e591.max_value, 37.0 / 150.0, 0.01)
	assert_eq(_of0515638(guide._oc89a92ab).size(), 3)
	assert_true(guide._o3639c82f.visible)


func _o694808d5() -> void :
	apply_info(_o4b7b69a7())
	show_guide()

	var openings: Array[Control] = _of0515638(guide._of7b085b4)

	assert_eq(openings.size(), 3)

	var first: EventGuideLine = openings[0] as EventGuideLine
	var before: String = first.value_label.text

	guide._o163e9563 = 1798855200000 + 1000
	guide._o18db48af()

	assert_ne(first.value_label.text, before)


func _o35f2f500() -> void :
	apply_info(_o4b7b69a7())
	show_guide()

	assert_eq(_of0515638(guide._o7076a1cc).size(), 2)
	assert_true(guide._odf2488ef.visible)


func _o22653ed6() -> void :
	var info: Dictionary = _o4b7b69a7()

	info.giftExchange.stage = Enums.GiftExchangeStage.Letter
	apply_info(info)
	show_guide()

	var dates: Array[Control] = _of0515638(guide._o7076a1cc)

	guide._o163e9563 = 1797984000000 - 60000
	guide._o18db48af()

	assert_eq((dates[0] as EventGuideLine).value_label.text, tr("EVENT_GUIDE_SNOW_PASSED"))
	assert_ne((dates[1] as EventGuideLine).value_label.text, tr("EVENT_GUIDE_SNOW_PASSED"))


func _o63a79899() -> void :
	apply_info(_o4b7b69a7())
	show_guide()
	watch_signals(guide)

	guide._o85fef8a0.pressed.emit()
	guide._o66f54575.pressed.emit()

	assert_signal_emit_count(guide, "store_requested", 2)


func _o8c0bb62a() -> void :
	apply_info(_o4b7b69a7())
	show_guide()

	assert_almost_eq(guide._o0457b2e3.value / guide._o0457b2e3.max_value, 0.4, 0.01)


func _o6ae19acb() -> void :
	assert_eq(guide._of5b9f610(3723000), "01:02:03")
	assert_string_contains(guide._of5b9f610(2 * _o535947d4 + 60000), "00:01:00")




func _of2386eaf() -> void :
	assert_false(gui.event_button.visible)

	apply_info(_o4b7b69a7())

	assert_true(gui.event_button.visible)

	apply_info({"active": false})

	assert_false(gui.event_button.visible)


func _o3b5b3457() -> void :
	apply_info(_o4b7b69a7())

	Modules.GameSettings.event_guides_opened = {"christmas:1797379200000": true}

	assert_true(guide._o1028fb94())

	var next: Dictionary = _o4b7b69a7()

	next.start = 1828915200000

	apply_info(next)

	assert_false(guide._o1028fb94())
