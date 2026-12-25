extends GutTest










var gui: GUI


var saved_fade_duration: float = 0.0
var saved_packer: RefCounted
var saved_device: InputDeviceManager.Device = InputDeviceManager.Device.KEYBOARD_MOUSE
var _o9fad003a: String = ""
var _od6ab1592: String = ""






const PARTNER_ID: String = "019f35b5-b76e-7cc8-8bf5-850b2ac8f223"
const PARTNER_NAME: String = "Thessaly"


const ROOMMATE_ID: String = "019f35b5-c0de-7cc8-8bf5-850b2ac8f224"
const ROOMMATE_NAME: String = "Corvin"


const OWN_ID: String = "019f35b5-0000-7000-8000-000000000001"
const OWN_NAME: String = "Wren"


const _o1d8d1f45: int = 86400000


const _o22ccd225: Array[String] = ["housing", "wishing_well", "colosseum", "fishing_records"]


const _oeeca580d: Array[String] = ["party_invite", "request_prompt"]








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

	StateHub.social.clear()
	StateHub.colosseum.spectate_instances = []

	Network.send_queue.clear()
	Network.packer = saved_packer
	InputDeviceManager.device = saved_device
	Modules.USERNAME = _o9fad003a
	Modules.DISPLAY_NAME = _od6ab1592


	await wait_process_frames(2)


func _od25be620() -> Array[String]:
	var targets: Array[String] = []

	for sealed in Network.send_queue:
		var packet: IncomingPacket = IncomingPacket.new(sealed)


		if packet.id != Packets.Profile or packet.read_byte() != Opcodes.Profile.Request:
			continue

		targets.append(packet.read_string())

	return targets




func _oe5a92114(packet_id: int) -> int:
	var count: int = 0

	for sealed in Network.send_queue:

		if IncomingPacket.new(sealed).id == packet_id:
			count += 1

	return count


func _o7dafdd2d() -> String:
	return str(gui.profile_request.get("summoner", ""))


func _o84d9eaf8() -> void :
	gui.profile._occac88a3({"display_name": PARTNER_NAME})





func _oeba2a153(top: CanvasItem, bottom: CanvasItem) -> bool:

	if top.z_index != bottom.z_index:
		return top.z_index > bottom.z_index

	return top.get_index() > bottom.get_index()





func _oaa43657e(top: Node, bottom: Node) -> bool:
	return top.get_index() > bottom.get_index()


func _o8e4e81dc() -> InputEventAction:
	var event: InputEventAction = InputEventAction.new()

	event.action = "ui_context"
	event.pressed = true

	return event


func _o0efaa7aa() -> InputEventMouseButton:
	var click: InputEventMouseButton = InputEventMouseButton.new()

	click.button_index = MOUSE_BUTTON_RIGHT
	click.pressed = true
	click.global_position = Vector2(200, 200)

	return click


func _o6c046a97() -> void :
	StateHub.social.apply({
		"opcode": Opcodes.Social.Requests, 
		"incoming": [{"username": PARTNER_ID, "display_name": PARTNER_NAME, "past_names": []}], 
		"outgoing": [{"username": ROOMMATE_ID, "display_name": ROOMMATE_NAME, "past_names": []}]
	})




func _o1abd56e3(owned: bool) -> void :
	var housing: Housing = gui.housing

	housing.is_inside_house = true
	housing.is_owner = owned
	housing._o474f1167 = OWN_ID if owned else PARTNER_ID
	housing._ofcce77b6 = OWN_NAME if owned else PARTNER_NAME
	housing.visitors = [PARTNER_ID, OWN_ID]
	housing.roommates = [ROOMMATE_ID]
	housing.house_names = {PARTNER_ID: PARTNER_NAME, OWN_ID: OWN_NAME, ROOMMATE_ID: ROOMMATE_NAME}

	housing._o6a59e417()
	housing._of62dc97b()
	housing.open()





func _od4e733ed(list: Container, character_id: String) -> HousePersonElement:
	for child in list.get_children():

		if child is HousePersonElement and not child.is_queued_for_deletion() and child.username == character_id:
			return child

	return null





func _o65fd3733() -> void :
	gui.social.open()

	_o6c046a97()

	var rows: Dictionary = {
		PARTNER_ID: gui.social._oa6238393.get_child(0), 
		ROOMMATE_ID: gui.social._ob10fba49.get_child(0)
	}

	for character_id in rows:
		var row: FriendRequestElement = rows[character_id] as FriendRequestElement

		Network.send_queue.clear()

		row._gui_input(_o0efaa7aa())

		assert_true(gui.social.context_menu.visible, "a right click raises the menu")
		assert_eq(gui.social.context_menu.item_count, 1, "holding the one thing the row does not offer")
		assert_eq(gui.social.context_menu.get_item_id(0), Social._o1a75a9c7, "View profile")

		gui.social.context_menu.hide()
		gui.social._ocf937477(Social._o1a75a9c7)

		assert_eq(_od25be620(), [character_id] as Array[String], "for the player the row is keyed by")
		assert_eq(_o7dafdd2d(), "social", "over the social panel")
		assert_eq(_oe5a92114(Packets.Social), 0, "and the request is not answered")


func _o8c985d27() -> void :
	InputDeviceManager.device = InputDeviceManager.Device.PAD

	gui.social.open()

	_o6c046a97()

	await wait_process_frames(2)

	var row: FriendRequestElement = gui.social._oa6238393.get_child(0) as FriendRequestElement

	row.decline_button.focus_mode = Control.FOCUS_ALL
	row.decline_button.grab_focus()

	gui.get_viewport().push_input(_o8e4e81dc())

	await wait_process_frames(2)

	assert_true(gui.social.context_menu.visible, "the context button raises the menu")
	assert_eq(gui.social.context_menu.get_item_id(0), Social._o1a75a9c7, "led by View profile")
	assert_eq(_oe5a92114(Packets.Social), 0, "without pressing the button it landed on")

	gui.social.context_menu.hide()





func _o30a1e2b4() -> void :
	gui.party_invite.show_invite({
		"inviter_id": PARTNER_ID, 
		"inviter_name": PARTNER_NAME, 
		"inviter_level": 50, 
		"member_count": 2, 
		"capacity": 5, 
		"experience_share": true, 
		"loot_mode": Modules.PartyLootMode.Personal, 
		"expires_in_ms": 60000
	})

	var button: Button = gui.party_invite.get_node(^"Frame/Container/Buttons/Profile") as Button

	assert_true(button.is_visible_in_tree(), "the invite offers View profile")

	button.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "for the inviter, by id")
	assert_eq(_o7dafdd2d(), "party_invite", "asked from the invite")
	assert_eq(_oe5a92114(Packets.Party), 0, "and the invite is not answered")

	_o84d9eaf8()

	assert_true(gui.profile.visible, "the card opens")
	assert_true(gui.party_invite.visible, "and the invite stays up")
	assert_true(_oeba2a153(gui.party_invite, gui.profile), "drawn above the card")
	assert_true(_oaa43657e(gui.party_invite, gui.profile), "and answered before it")



func _oe02a9243() -> void :
	gui.request_prompt.show_request({
		"type": Enums.RequestType.Trade, 
		"instance": "1-4096", 
		"name": PARTNER_NAME, 
		"expires_in_ms": 30000
	})

	var button: Button = gui.request_prompt.get_node(^"Frame/Container/Buttons/Profile") as Button

	assert_true(button.is_visible_in_tree(), "the ask offers View profile")

	button.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_NAME] as Array[String], "for the asker, by name")
	assert_eq(_o7dafdd2d(), "request_prompt", "asked from the prompt")
	assert_eq(_oe5a92114(Packets.Request), 0, "and the ask is not answered")

	_o84d9eaf8()

	assert_true(gui.request_prompt.visible, "the ask stays up over the card")
	assert_true(_oeba2a153(gui.request_prompt, gui.profile), "drawn above it")

	gui.profile.close()
	gui.request_prompt.advance()

	Network.send_queue.clear()

	gui.request_prompt.show_request({
		"type": Enums.RequestType.Duel, 
		"instance": "1-4097", 
		"name": ROOMMATE_NAME, 
		"expires_in_ms": 30000, 
		"outgoing": true
	})

	assert_true(button.is_visible_in_tree(), "our own ask offers it too")

	button.pressed.emit()

	assert_eq(_od25be620(), [ROOMMATE_NAME] as Array[String], "for whoever it was put to")




func _oba929f37() -> void :
	var guilds: Guilds = gui.guilds
	var deadline: int = int(Time.get_unix_time_from_system() * 1000.0) + _o1d8d1f45

	guilds.build_application_rows(guilds._oec47dbfd, [{
		"key": PARTNER_ID, "name": PARTNER_NAME, "note": "", "created_at": 0, "expires_at": deadline, "approved": false
	}], guilds._o9ed89f7a, true)

	var row: GuildApplicationElement = guilds._oec47dbfd.get_child(0) as GuildApplicationElement

	assert_true(row._od700a7b8.visible, "an applicant row offers View profile")

	row._od700a7b8.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "for the applicant, by id")
	assert_eq(_o7dafdd2d(), "guilds", "over the guild panel")
	assert_eq(_oe5a92114(Packets.Guild), 0, "and the application is not answered")
	assert_false(row.awaiting, "so the row is not dimmed for it")

	guilds.build_application_rows(guilds._o0bece759, [{
		"key": "guild-1", "name": "Ravens", "note": "", "created_at": 0, "expires_at": deadline, "approved": false
	}], guilds._od6c5fef6, false)

	var mine: GuildApplicationElement = guilds._o0bece759.get_child(0) as GuildApplicationElement

	assert_false(mine._od700a7b8.visible, "a request of our own names a guild, which has no card")


func _ob6876196() -> void :
	var guilds: Guilds = gui.guilds
	var deadline: int = int(Time.get_unix_time_from_system() * 1000.0) + _o1d8d1f45

	guilds.build_invite_rows(guilds._o4d6a59a9, [{
		"identifier": PARTNER_ID, "name": PARTNER_NAME, "inviter": OWN_NAME, "expires_at": deadline
	}], guilds._o85f34206, true)

	var row: GuildInviteElement = guilds._o4d6a59a9.get_child(0) as GuildInviteElement

	assert_true(row._od700a7b8.visible, "an invitation the guild sent offers View profile")

	row._od700a7b8.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "for the invited player, by id")
	assert_eq(_o7dafdd2d(), "guilds", "over the guild panel")
	assert_eq(_oe5a92114(Packets.Guild), 0, "and the invitation is not revoked")

	guilds.build_invite_rows(guilds._o00f319fd, [{
		"identifier": "guild-1", "name": "Ravens", "members": 3, "decoration": {}, "expires_at": deadline
	}], guilds._o286b397a, false)

	var incoming: GuildInviteElement = guilds._o00f319fd.get_child(0) as GuildInviteElement

	assert_false(incoming._od700a7b8.visible, "an invitation to the player names a guild")





func _oe6fe7aea() -> void :
	var housing: Housing = gui.housing

	_o1abd56e3(true)

	_od4e733ed(housing._ob1ca19dd, PARTNER_ID).pressed.emit()

	assert_true(housing.visitor_action_popup.visible, "a visitor opens the owner popup")
	assert_true(housing._oe4560d97.visible, "with View profile")
	assert_true(housing._o53279768.visible, "beside the kick")
	assert_false(housing._o6b8b85f5.visible, "and nothing a roommate row offers")

	housing._oe4560d97.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "for the visitor, by id")
	assert_eq(_o7dafdd2d(), "housing", "over the housing panel")
	assert_false(housing.visitor_action_popup.visible, "and the popup goes away")

	Network.send_queue.clear()

	_od4e733ed(housing._o02743869, ROOMMATE_ID).pressed.emit()

	assert_true(housing.visitor_action_popup.visible, "a roommate opens it too")
	assert_true(housing._oe4560d97.visible, "with View profile")
	assert_true(housing._o6b8b85f5.visible, "and taking them off the house")
	assert_false(housing._o53279768.visible, "in place of the kick")
	assert_false(housing._obc287358.visible, "and the invite")

	housing._o6b8b85f5.pressed.emit()

	assert_false(housing.visitor_action_popup.visible, "the popup goes away")
	assert_true(housing.notification_popup.visible, "the removal is asked about first")
	assert_eq(_oe5a92114(Packets.Housing), 0, "and nothing is sent until it is answered")

	_od4e733ed(housing._ob1ca19dd, OWN_ID).pressed.emit()

	assert_false(housing.visitor_action_popup.visible, "your own row opens nothing")


func _o1fb77793() -> void :
	var housing: Housing = gui.housing

	_o1abd56e3(false)

	_od4e733ed(housing._ob1ca19dd, PARTNER_ID).pressed.emit()
	_od4e733ed(housing._o02743869, ROOMMATE_ID).pressed.emit()
	_od4e733ed(housing._ob1ca19dd, OWN_ID).pressed.emit()

	assert_eq(_od25be620(), [PARTNER_ID, ROOMMATE_ID] as Array[String], "the card of each, and none for you")
	assert_false(housing.visitor_action_popup.visible, "with no popup in the way")
	assert_eq(_o7dafdd2d(), "housing", "over the housing panel")


func _o930fd5c5() -> void :
	var housing: Housing = gui.housing

	_o1abd56e3(false)

	assert_true(housing._o89ea78c4.is_visible_in_tree(), "a guest is offered the owner card")

	housing._o89ea78c4.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "for the owner, by id")
	assert_eq(_o7dafdd2d(), "housing", "over the housing panel")

	housing.is_owner = true
	housing._o3ae04af5()

	assert_false(housing._o89ea78c4.visible, "your own house names you")




func _o96261513() -> void :
	var well: WishingWell = gui.wishing_well

	well.weekly_contributors = [{"character_id": PARTNER_ID, "display_name": PARTNER_NAME, "tokens": 45}]
	well._od289d3ef()

	(well._o7e45072e(PARTNER_ID) as LeaderboardElement).pressed.emit()

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "for the contributor, by id")
	assert_eq(_o7dafdd2d(), "wishing_well", "over the wishing well")


func _o92ee49fa() -> void :
	var colosseum: Colosseum = gui.colosseum

	colosseum.open()
	colosseum.select_page(Colosseum._oa022b0fd)

	StateHub.colosseum.spectate_instances = [{
		"owner": PARTNER_ID, "owner_display": PARTNER_NAME, "difficulty": 0, "wave": 3, "peril": 0, "party_size": 1
	}]

	colosseum.render_spectate()

	assert_true(colosseum._oaf5c14a8.disabled, "nothing picked, nobody to ask about")

	(colosseum._o7e45072e(PARTNER_ID) as Button).pressed.emit()

	assert_false(colosseum._oaf5c14a8.disabled, "a picked run has somebody behind it")

	Network.send_queue.clear()

	colosseum._oaf5c14a8.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "for the owner, by id")
	assert_eq(_o7dafdd2d(), "colosseum", "over the colosseum")

	StateHub.colosseum.spectate_instances = []

	colosseum.render_spectate()

	assert_true(colosseum._oaf5c14a8.disabled, "a run that ended takes its owner with it")



func _o652f4cf7() -> void :
	var records: FishingRecords = gui.fishing_records
	var placing: Dictionary = {
		"key": "1", "rank": 1, "name": PARTNER_NAME, "display": PARTNER_NAME, "value": 12, 
		"own": false, "memorial": false, "account_type": ""
	}

	records.tier = FishingRecords.Tier.PLAYER
	records.page = 0
	records.board_pages = {0: {"start": 0, "items": [placing.duplicate()]}}
	records.handle_top()

	(records.entries.get_child(0) as RankRow).pressed.emit()

	assert_eq(_od25be620(), [PARTNER_NAME] as Array[String], "for the angler, by name")
	assert_eq(_o7dafdd2d(), "fishing_records", "over the fishing records")

	Network.send_queue.clear()

	records.tier = FishingRecords.Tier.GUILD
	records.board_pages = {0: {"start": 0, "items": [placing.duplicate()]}}
	records.handle_top()

	(records.entries.get_child(0) as RankRow).pressed.emit()

	assert_eq(_od25be620().size(), 0, "a guild placing has no card")

	records.handle_winners("fish_caught", {"list": [{"displayName": ROOMMATE_NAME, "value": 5}]})

	(records.winners_list.get_child(0) as RankRow).pressed.emit()

	assert_eq(_od25be620(), [ROOMMATE_NAME] as Array[String], "a season winner, by name")


func _oae70ea27() -> void :
	var records: FishingRecords = gui.fishing_records

	records.select_tier(FishingRecords.Tier.PLAYER)

	Network.send_queue.clear()

	assert_false(records._o0dfa9a85.visible, "your own standing offers no card")

	records.handle_search({"displayName": PARTNER_NAME})

	assert_true(records._o0dfa9a85.visible, "a found angler does")

	records._o0dfa9a85.pressed.emit()

	assert_eq(_od25be620(), [PARTNER_NAME] as Array[String], "by the name the boards answered with")
	assert_eq(_o7dafdd2d(), "fishing_records", "over the fishing records")

	records._o9b39cd25(FishingRecords._of680b391)

	assert_false(records._o0dfa9a85.visible, "a search that found nobody takes it away")

	records.select_tier(FishingRecords.Tier.GUILD)
	records.handle_search({"displayName": "Ravens"})

	assert_false(records._o0dfa9a85.visible, "a found guild has no card")




func _oc3ad257b() -> void :
	for key in _o22ccd225 + _oeeca580d:
		Network.send_queue.clear()

		gui.interfaces[key].profile_requested.emit(PARTNER_ID)

		assert_eq(_od25be620(), [PARTNER_ID] as Array[String], "%s asks through the one request" % key)
		assert_eq(_o7dafdd2d(), key, "%s is where the card will open" % key)

		gui.profile_request = {}

	Network.send_queue.clear()

	gui.interfaces["wishing_well"].profile_requested.emit(OWN_ID)

	assert_eq(_od25be620(), [OWN_ID] as Array[String], "your own row opens your own card, asking only for its numbers")
	assert_true(gui.profile.visible, "at once")


func _ocbe81e81() -> void :
	for key in _o22ccd225:
		var summoner: Control = gui.interfaces[key]

		summoner.open()
		gui._o2858c3c9("profile", key)

		assert_true(gui.profile.visible, "the card opens over %s" % key)
		assert_true(gui.is_open(key), "%s stays open under it" % key)
		assert_true(gui._o6a810036("profile"), "the card knows it covers %s" % key)
		assert_true(_oeba2a153(gui.profile, summoner), "the card draws over %s (K5)" % key)
		assert_true(_oaa43657e(gui.profile, summoner), "the card takes a press before %s (K5)" % key)

		gui.profile.close()

		assert_true(gui.is_open(key), "%s is still there once the card closes" % key)

		gui.hide_interface(key)

	for key in _oeeca580d:
		assert_true(_oeba2a153(gui.interfaces[key], gui.profile), "%s still draws over the card" % key)
		assert_true(_oaa43657e(gui.interfaces[key], gui.profile), "%s is still answered before it" % key)


func _o3678c2a8() -> void :
	InputDeviceManager.device = InputDeviceManager.Device.PAD

	gui.party_invite.show_invite({
		"inviter_id": PARTNER_ID, 
		"inviter_name": PARTNER_NAME, 
		"inviter_level": 50, 
		"member_count": 2, 
		"capacity": 5, 
		"experience_share": false, 
		"loot_mode": Modules.PartyLootMode.Personal, 
		"expires_in_ms": 60000
	})

	await wait_process_frames(2)

	assert_eq(UIManager.focus_session_key, "party_invite", "the invite owns the pad")

	var button: Button = gui.party_invite.get_node(^"Frame/Container/Buttons/Profile") as Button

	button.grab_focus()
	button.pressed.emit()

	_o84d9eaf8()

	await wait_process_frames(2)

	assert_eq(UIManager.focus_session_key, "profile", "the card takes the pad")

	gui.profile.close()

	await wait_process_frames(2)

	assert_eq(UIManager.focus_session_key, "party_invite", "the invite gets it back")
	assert_eq(gui.get_viewport().gui_get_focus_owner(), button, "on the button the card was asked from")
	assert_eq(_oe5a92114(Packets.Party), 0, "and the invite was never answered")






class IdentityPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
