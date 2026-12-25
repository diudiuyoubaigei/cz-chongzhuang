extends GutTest






















var gui: GUI


var saved_fade_duration: float = 0.0
var saved_packer: RefCounted
var saved_device: InputDeviceManager.Device = InputDeviceManager.Device.KEYBOARD_MOUSE
var _o9fad003a: String = ""
var _od6ab1592: String = ""






const PARTNER_ID: String = "019f35b5-b76e-7cc8-8bf5-850b2ac8f223"
const PARTNER_NAME: String = "Thessaly"


const OWN_ID: String = "019f35b5-0000-7000-8000-000000000001"
const OWN_NAME: String = "Wren"


const _o2d2e127f: Array[String] = ["social", "guilds", "collection_log", "trade", "duel", "chatbox", "party_tracker"]


const _odb3812a8: Array[String] = ["party_invite", "request_prompt", "colosseum_draft"]








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_packer = Network.packer
	saved_device = InputDeviceManager.device
	_o9fad003a = Modules.USERNAME
	_od6ab1592 = Modules.DISPLAY_NAME

	Network.packer = IdentityPacker.new()
	InputDeviceManager.device = InputDeviceManager.Device.KEYBOARD_MOUSE
	Modules.USERNAME = OWN_ID
	Modules.DISPLAY_NAME = OWN_NAME

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	Network.send_queue.clear()


func _o8d502f94() -> void :
	UIManager.end_focus_session()

	StateHub.party.clear()

	Network.send_queue.clear()
	Network.packer = saved_packer
	InputDeviceManager.device = saved_device
	Modules.USERNAME = _o9fad003a
	Modules.DISPLAY_NAME = _od6ab1592



	await wait_process_frames(4)


func _od25be620() -> Array[String]:
	var targets: Array[String] = []

	for sealed in Network.send_queue:
		var packet: IncomingPacket = IncomingPacket.new(sealed)


		if packet.id != Packets.Profile or packet.read_byte() != Opcodes.Profile.Request:
			continue

		targets.append(packet.read_string())

	return targets




func _o8efd0353(key: String) -> void :

	if key == "chatbox":
		gui.chatbox.display()

		return

	gui.interfaces[key].open()





func _oeba2a153(top: CanvasItem, bottom: CanvasItem) -> bool:

	if top.z_index != bottom.z_index:
		return top.z_index > bottom.z_index

	return top.get_index() > bottom.get_index()





func _oaa43657e(top: Node, bottom: Node) -> bool:
	return top.get_index() > bottom.get_index()






func _of8ca61ef(game_layer: CanvasLayer) -> Array[CanvasLayer]:
	var hidden: Array[CanvasLayer] = []

	for node in get_tree().root.find_children("*", "CanvasLayer", true, false):
		var layer: CanvasLayer = node as CanvasLayer


		if layer == game_layer or not layer.visible or layer.layer < game_layer.layer:
			continue

		layer.visible = false
		hidden.append(layer)

	return hidden






func _o9f666833(chat_type: int, source: String, character_id: String) -> Dictionary:
	return {
		"chat_type": chat_type, 
		"source": source, 
		"username": character_id, 
		"message": "well met", 
		"colour": "#ffffff"
	}


func _oef88bcd8() -> ChatElement:
	return gui.chatbox.chat_log.get_child(gui.chatbox.chat_log.get_child_count() - 1) as ChatElement




func _o67275ecd(quests: int) -> Dictionary:
	return {
		"reason": Enums.ProfileRefusal.None, "own": true, "display_name": OWN_NAME, 
		"values": {Enums.ProfileBlock.Quests: quests}
	}


func _o8e4e81dc() -> InputEventAction:
	var event: InputEventAction = InputEventAction.new()

	event.action = "ui_context"
	event.pressed = true

	return event




func _o6aade251() -> void :
	gui.profile._o492fae69(PARTNER_ID)

	assert_eq(Network.send_queue.size(), 1, "one packet")

	var packet: IncomingPacket = IncomingPacket.new(Network.send_queue[0])

	assert_eq(packet.id, Packets.Profile, "the profile family")
	assert_eq(packet.read_byte(), Opcodes.Profile.Request, "asking for a card")
	assert_eq(packet.read_string(), PARTNER_ID, "the target, as asked for")
	assert_eq(packet.position, packet.buffer.size(), "and nothing after it")

	Network.send_queue.clear()

	gui.profile._o492fae69(" " + PARTNER_NAME + " ")

	assert_eq(_od25be620(), [PARTNER_NAME] as Array[String], "a display name goes the same way, trimmed")

	Network.send_queue.clear()

	gui.profile._o492fae69("  ")

	assert_eq(Network.send_queue.size(), 0, "nobody named, nothing sent")




func _oa67cfab5() -> void :
	for key in _o2d2e127f:
		var summoner: Control = gui.interfaces[key]

		_o8efd0353(key)

		gui._o2858c3c9("profile", key)

		assert_true(gui.profile.visible, "the card opens over %s" % key)
		assert_true(gui.is_open(key), "%s stays open under the card" % key)
		assert_true(gui._o6a810036("profile"), "the card knows it covers %s" % key)
		assert_true(_oeba2a153(gui.profile, summoner), "the card draws over %s (K5)" % key)
		assert_true(_oaa43657e(gui.profile, summoner), "the card takes a press before %s (K5)" % key)

		gui.profile.close()

		assert_false(gui.profile.visible, "the card closes")
		assert_true(gui.is_open(key), "%s is still there once the card closes" % key)
		assert_false(gui._o6a810036("profile"), "and the card covers nothing any more")

		gui.hide_interface(key)



func _oa7e674f4() -> void :
	assert_eq(gui.profile.z_index, 6, "the card carries z_index 6")
	assert_gt(gui.profile.z_index, gui.guilds.z_index, "above the guild panel")

	for key in _odb3812a8:
		var prompt: Control = gui.interfaces[key]

		assert_true(_oeba2a153(prompt, gui.profile), "%s draws over the card" % key)
		assert_true(_oaa43657e(prompt, gui.profile), "%s takes a press before the card" % key)



func _o21fb9ff7() -> void :
	for key in ["social", "guilds", "collection_log", "trade", "duel"]:
		var summoner: Menu = gui.interfaces[key]

		summoner.open()
		gui._o2858c3c9("profile", key)

		await wait_process_frames(2)

		var centre: Vector2 = gui.profile.frame.get_global_rect().get_center()

		assert_true(gui._o9e98b970(summoner).get_global_rect().has_point(centre), "%s lies under the card there" % key)

		var motion: InputEventMouseMotion = InputEventMouseMotion.new()
		var runner_layers: Array[CanvasLayer] = _of8ca61ef(gui)

		motion.position = centre
		motion.global_position = centre

		gui.get_viewport().push_input(motion)

		var hovered: Control = gui.get_viewport().gui_get_hovered_control()

		for layer in runner_layers:
			layer.visible = true

		assert_true(hovered != null and gui.profile.is_ancestor_of(hovered), "a press over %s lands on the card" % key)

		gui.profile.close()
		gui.hide_interface(key)


func _obf854583() -> void :
	gui.guilds.open()
	gui._o2858c3c9("profile", "guilds")

	assert_true(gui.close_open_over_panels(), "Escape reaches the card first")
	assert_false(gui.profile.visible, "the card closes")
	assert_true(gui.guilds.visible, "the guild panel stays")
	assert_false(gui.close_open_over_panels(), "with nothing over anything, Escape goes on as before")

	gui._o2858c3c9("profile", "guilds")
	gui.toggle("profile")

	assert_false(gui.profile.visible, "the card toggles shut")
	assert_true(gui.guilds.visible, "without forcing the guild panel shut with it")



func _o974c692e() -> void :
	gui.toggle("profile")

	assert_true(gui.profile.visible, "the key opens the card")
	assert_false(gui._o6a810036("profile"), "over nothing")

	gui.toggle("profile")

	assert_false(gui.profile.visible, "and closes it")

	gui._o2858c3c9("profile", "")

	assert_true(gui.profile.visible, "opened over nothing, it opens")
	assert_false(gui._o6a810036("profile"), "and covers nothing")

	gui.profile.close()
	gui.social.open()
	gui.toggle("profile")

	assert_true(gui.profile.visible, "the key still opens the card")
	assert_false(gui.social.visible, "and still closes the panel that was open, as it always has")





func _oce5c0fdd() -> void :
	InputDeviceManager.device = InputDeviceManager.Device.PAD

	gui.social.open()

	await wait_process_frames(2)

	assert_eq(UIManager.focus_session_key, "social", "the panel owns the pad")

	var asker: Button = gui.social._o26cc1144

	asker.grab_focus()

	gui._o2858c3c9("profile", "social")

	await wait_process_frames(2)

	assert_eq(UIManager.focus_session_key, "profile", "the card takes the pad")

	gui.profile.close()

	await wait_process_frames(2)

	assert_eq(UIManager.focus_session_key, "social", "the session goes back to the panel")
	assert_eq(gui.get_viewport().gui_get_focus_owner(), asker, "onto the control the card was asked from")
	assert_ne(asker, gui.social.focus_entry, "which is not where the panel would land anyway")


func _o76e00706() -> void :
	InputDeviceManager.device = InputDeviceManager.Device.PAD

	gui.chatbox.display()
	gui.chatbox._o469bd163(_o9f666833(Modules.ChatType.Game, PARTNER_NAME, PARTNER_ID))

	await wait_process_frames(4)

	var line: ChatElement = _oef88bcd8()

	line.grab_focus()

	gui.chatbox.request_sender_profile(PARTNER_ID, line)

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "the chat asks for the card")


	gui.profile._occac88a3({"display_name": PARTNER_NAME})

	await wait_process_frames(2)

	assert_eq(UIManager.focus_session_key, "profile", "the card takes the pad")
	assert_true(gui.chatbox.background.visible, "the chat stays open under it")

	gui.profile.close()

	await wait_process_frames(2)

	assert_eq(gui.get_viewport().gui_get_focus_owner(), line, "the pad is back on the line")




func _o48041e34() -> void :
	assert_eq(EntityListElement._off630529.get(Modules._oa5ebe96e.Inspect), "VIEW_PROFILE")
	assert_ne(tr("VIEW_PROFILE"), "VIEW_PROFILE", "and the key has a translation")


func _o0f639737() -> void :
	gui.guilds.open()
	gui.guilds._o900561ee(PARTNER_ID)
	gui.guilds._o5c196ead.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "the roster asks for the member by id")
	assert_false(gui.guilds.guild_info_member_actions.visible, "the member dialog goes away")
	assert_false(gui.profile.visible, "the card waits for its view")

	gui.profile._occac88a3({"display_name": PARTNER_NAME})

	assert_true(gui.profile.visible, "the view opens the card")
	assert_true(gui.guilds.visible, "over the guild panel, which stays")
	assert_eq(str(gui.open_over_panels.get("profile", {}).get("summoner", "")), "guilds", "recorded as covering it")
	assert_true(gui.profile_request.is_empty(), "and nothing is left waiting")


func _o51383e41() -> void :
	gui.guilds.open()
	gui.view_profile(OWN_ID, "guilds")

	assert_eq(_od25be620(), [OWN_ID] as Array[String], "nothing to wait for, only your numbers to ask for")
	assert_true(gui.profile.visible, "your card opens")
	assert_false(gui.profile.displaying_others, "and it is yours")
	assert_true(gui.guilds.visible, "over the guild panel")

	gui.profile.close()
	Network.send_queue.clear()
	gui.view_profile(OWN_NAME.to_lower(), "guilds")

	assert_true(gui.profile.visible, "your name, in any case, is you too")
	assert_eq(_od25be620(), [OWN_ID] as Array[String], "asking by your id")




func _o355f0f80() -> void :
	var authored: int = gui.darken_overlay.get_index()

	gui.guilds.open()
	gui.view_profile(OWN_ID, "guilds")

	assert_eq(gui.profile._o9370fe2b, Enums.ProfilePage.Equipment, "your own card opens on Equipment")
	assert_false(gui.inventory.visible, "with no inventory beside it over the guild panel")
	assert_true(_oeba2a153(gui.darken_overlay, gui.guilds), "the overlay dims the guild panel")
	assert_true(_oeba2a153(gui.profile, gui.darken_overlay), "under your card")

	gui.profile.close()
	gui.hide_interface("guilds")
	gui.toggle("profile")

	assert_true(gui.inventory.visible, "opened on its own, your Equipment page docks the inventory")

	gui.chatbox.display()
	gui.view_profile(OWN_NAME, "chatbox")

	assert_false(gui._o6a810036("profile"), "up already, your card stays over nothing")
	assert_true(gui.inventory.visible, "its inventory still docked")
	assert_eq(gui.darken_overlay.get_index(), authored, "and the overlay under every panel")

	gui.toggle("profile")



func _of0e52a31() -> void :
	gui.toggle("profile")

	assert_eq(_od25be620(), [OWN_ID] as Array[String], "opening your card asks for it")
	assert_true(gui.profile.awaiting_own_values, "and waits on the answer")

	gui.profile.select_page(Enums.ProfilePage.Badges)
	gui._o24b6273e(_o67275ecd(12))

	assert_eq(gui.profile._o9370fe2b, Enums.ProfilePage.Badges, "the answer turns no page")
	assert_eq(int(gui.profile.own_values.get(Enums.ProfileBlock.Quests, 0)), 12, "its numbers join your card")
	assert_eq(int(gui.profile.view.values.get(Enums.ProfileBlock.Quests, 0)), 12, "and the card draws them")
	assert_false(gui.profile.awaiting_own_values, "the wait is over")

	gui.toggle("profile")
	Network.send_queue.clear()
	gui.toggle("profile")

	assert_eq(_od25be620(), [OWN_ID] as Array[String], "every open asks again")

	gui.toggle("profile")
	gui._o24b6273e(_o67275ecd(40))

	assert_false(gui.profile.visible, "an answer after the card closed opens nothing")
	assert_eq(int(gui.profile.own_values.get(Enums.ProfileBlock.Quests, 0)), 12, "and is dropped")




func _oe97ec120() -> void :
	var overlay: ColorRect = gui.darken_overlay
	var authored: int = overlay.get_index()

	gui.guilds.open()
	gui._o2858c3c9("profile", "guilds")

	assert_true(overlay.visible, "the overlay is up")
	assert_true(_oeba2a153(overlay, gui.guilds), "over the guild panel")
	assert_true(_oaa43657e(overlay, gui.guilds), "and takes a press before it")
	assert_true(_oeba2a153(gui.profile, overlay), "under the card")
	assert_true(_oaa43657e(gui.profile, overlay), "which takes a press first")

	var click: InputEventMouseButton = InputEventMouseButton.new()

	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true

	gui._o934694ba(click)

	assert_false(gui.profile.visible, "a click on it closes the card")
	assert_true(gui.guilds.visible, "and the guild panel stays")
	assert_eq(overlay.get_index(), authored, "the overlay goes back under every panel")
	assert_eq(overlay.z_index, 0, "at its own z_index")
	assert_true(_oeba2a153(gui.guilds, overlay), "so the guild panel is bright again")

	gui.hide_interface("guilds")
	gui._o2858c3c9("profile", "")

	assert_eq(overlay.get_index(), authored, "over nothing, the overlay stays where it was")


func _o462a2ff6() -> void :
	gui.social.open()
	gui.social.open_friend_action_popup(PARTNER_ID)

	assert_true(gui.social._ocf3faba1.is_visible_in_tree(), "the popup offers View profile")

	gui.social._ocf3faba1.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "by the id the row is keyed by")
	assert_false(gui.social.friend_action_popup.visible, "and the popup goes away")
	assert_eq(str(gui.profile_request.get("summoner", "")), "social", "the card will open over the social panel")


func _oabed2146() -> void :
	gui.social.open()
	gui.social._o3599fa78(PARTNER_ID)

	assert_eq(gui.social.context_menu.get_item_id(0), Social._o1a75a9c7, "View profile comes first")

	gui.social.context_menu.hide()
	gui.social._ocf937477(Social._o1a75a9c7)

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "for the row it was raised on")


func _o5c2aeb5b() -> void :
	InputDeviceManager.device = InputDeviceManager.Device.PAD

	gui.social.open()
	gui.social.select_section(Social.Section.BLOCKED)
	gui.social.create_blocked_element(PARTNER_ID, [], PARTNER_NAME)

	var row: FriendElement = gui.social._o332e831c(PARTNER_ID)

	row.focus_mode = Control.FOCUS_ALL
	row.grab_focus()
	row.gui_input.emit(_o8e4e81dc())

	assert_true(gui.social.context_menu.visible, "the menu opens")
	assert_eq(gui.social.context_menu.get_item_id(0), Social._o1a75a9c7, "View profile first")

	gui.social.context_menu.hide()



func _oa8b87680() -> void :
	var touch: InputEventScreenTouch = InputEventScreenTouch.new()

	gui.social.open()
	gui.social.select_section(Social.Section.BLOCKED)
	gui.social.create_blocked_element(PARTNER_ID, [], PARTNER_NAME)

	var row: FriendElement = gui.social._o332e831c(PARTNER_ID)

	touch.pressed = true

	row.gui_input.emit(touch)
	(row.get_node(NodePath(LongPress._o5ee3c7d4)) as LongPress).timeout.emit()

	assert_true(gui.social.context_menu.visible, "the menu opens")
	assert_eq(gui.social.context_menu.get_item_id(0), Social._o1a75a9c7, "View profile first")

	gui.social.context_menu.hide()


func _o13cdea64() -> void :
	StateHub.party.apply({
		"opcode": Opcodes.Party.Roster, 
		"party_id": "party-1", 
		"leader_id": OWN_ID, 
		"experience_share": true, 
		"loot_mode": Modules.PartyLootMode.RoundRobin, 
		"members": [
			{"id": OWN_ID, "name": OWN_NAME, "level": 60, "joined_at": 1000}, 
			{"id": PARTNER_ID, "name": PARTNER_NAME, "level": 50, "joined_at": 2000}
		]
	})

	gui.social.open()
	gui.social._o3a12650d(PARTNER_ID, Vector2.ZERO)

	assert_eq(gui.social.context_menu.get_item_id(0), Social._o1a75a9c7, "View profile comes first")

	gui.social.context_menu.hide()
	gui.social._ocf937477(Social._o1a75a9c7)

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "for the member, by id")

	gui.social._o3a12650d(OWN_ID, Vector2.ZERO)

	assert_eq(gui.social.context_menu.get_item_index(Social._o1a75a9c7), -1, "your own row has none")

	gui.social.context_menu.hide()


func _odb170597() -> void :
	var pane: Leaderboards = gui.collection_log._o728077cd

	gui.collection_log.open()

	assert_false(pane._o7926267e.visible, "nobody looked up, no card to ask for")

	pane.handle_player({"displayName": PARTNER_NAME, "accountType": "normal"})

	assert_true(pane._o7926267e.visible, "somebody found")

	pane._o7926267e.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_NAME] as Array[String], "by display name")
	assert_eq(str(gui.profile_request.get("summoner", "")), "collection_log", "over the collection log")

	pane._o562ddfe4("player")

	assert_false(pane._o7926267e.visible, "a failed lookup takes the button away")


func _o014f6517() -> void :
	var trade_button: Button = gui.trade.get_node(^"Frame/Container/Header/Elements/Profile Button")
	var duel_button: Button = gui.duel.get_node(^"Frame/Container/Header/Elements/Profile Button")

	gui.trade._o6f037e2e = PARTNER_NAME
	trade_button.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_NAME] as Array[String], "the trade partner")
	assert_eq(str(gui.profile_request.get("summoner", "")), "trade", "over the trade")

	Network.send_queue.clear()

	gui.duel.opponent_name = PARTNER_NAME
	duel_button.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_NAME] as Array[String], "the duel opponent")
	assert_eq(str(gui.profile_request.get("summoner", "")), "duel", "over the duel")

	Network.send_queue.clear()

	gui.trade._o6f037e2e = ""
	trade_button.pressed.emit()

	assert_eq(_od25be620().size(), 0, "between trades there is nobody to ask for")


func _o8aad9e85() -> void :
	gui.party_tracker.handle_profile(PARTNER_ID)

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "by id")
	assert_eq(str(gui.profile_request.get("summoner", "")), "party_tracker", "from the tracker")




func _o16995bd3() -> void :
	gui.chatbox._o469bd163(_o9f666833(Modules.ChatType.Game, PARTNER_NAME, PARTNER_ID))

	var line: ChatElement = _oef88bcd8()

	assert_eq(line.profile_target, PARTNER_ID, "the line carries the sender id")
	assert_string_contains(line._od5964a6f(), "[url href=" + ChatElement._oe6498ccc)

	line.message_label.meta_clicked.emit(ChatElement._oe6498ccc)

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "pressing the name asks for the card")
	assert_eq(str(gui.profile_request.get("summoner", "")), "chatbox", "over the chat")

	gui.chatbox._o469bd163({
		"chat_type": Modules.ChatType.Game, 
		"source": "SERVER", 
		"message": "Welcome", 
		"colour": "white", 
		"target": ""
	})

	var notice: ChatElement = _oef88bcd8()

	assert_eq(notice.profile_target, "", "the game names nobody")
	assert_false(notice._od5964a6f().contains("[url"), "so nothing on its line is a link")



func _o46c07742() -> void :
	gui.chatbox._o469bd163(_o9f666833(Modules.ChatType.Global, "[Global W1]-" + PARTNER_NAME, PARTNER_ID))

	var global_line: ChatElement = _oef88bcd8()


	assert_string_contains(global_line._od5964a6f(), "Global W1] [url href=")

	gui.chatbox._o469bd163(_o9f666833(Modules.ChatType.Guild, PARTNER_NAME, ""))

	var guild_line: ChatElement = _oef88bcd8()

	assert_eq(guild_line.profile_target, PARTNER_NAME, "the name stands in for the id it lacks")



func _oa6d072ed() -> void :
	InputDeviceManager.device = InputDeviceManager.Device.PAD

	gui.chatbox.display()
	gui.chatbox._o469bd163(_o9f666833(Modules.ChatType.Game, PARTNER_NAME, PARTNER_ID))

	await wait_process_frames(4)

	var line: ChatElement = _oef88bcd8()

	assert_eq(line.focus_mode, Control.FOCUS_ALL, "a pad can land on a line naming somebody")

	line.grab_focus()

	assert_true(line._o61866de8, "the name lights while the pad is on it")

	gui.get_viewport().push_input(_o8e4e81dc())

	await wait_process_frames(2)

	var menu: OptionMenu = gui.option_menu

	assert_true(menu.visible, "the context button raises the menu")

	var first: EntityListElement = menu.action_list.get_child(0) as EntityListElement

	assert_eq(first.option_label.text, tr("VIEW_PROFILE"), "View profile comes first")
	assert_eq(gui.get_viewport().gui_get_focus_owner(), first, "with the pad on it, so Accept presses it")

	first.pressed.emit()

	await wait_process_frames(2)

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "it asks for the sender")
	assert_false(menu.visible, "the menu goes")
	assert_eq(gui.get_viewport().gui_get_focus_owner(), line, "and the pad is back on the line")


func _od6e99174() -> void :
	gui.chatbox.display()
	gui.chatbox._o469bd163(_o9f666833(Modules.ChatType.Game, PARTNER_NAME, PARTNER_ID))

	assert_eq(_oef88bcd8().focus_mode, Control.FOCUS_NONE, "a mouse never inherits click-to-focus")


func _o8f497d16() -> void :
	gui.chatbox.display()
	gui.chatbox._oed7a1b48(PARTNER_ID, PARTNER_NAME)

	var contact: ChatPlayerElement = gui.chatbox.get_player(PARTNER_ID)
	var click: InputEventMouseButton = InputEventMouseButton.new()

	click.button_index = MOUSE_BUTTON_RIGHT
	click.pressed = true

	contact._gui_input(click)

	await wait_process_frames(2)

	var menu: OptionMenu = gui.option_menu

	assert_true(menu.visible, "a right click raises the menu")
	assert_eq((menu.action_list.get_child(0) as EntityListElement).option_label.text, tr("VIEW_PROFILE"), "led by View profile")

	(menu.action_list.get_child(0) as EntityListElement).pressed.emit()

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "for the other side of the conversation")






class IdentityPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
