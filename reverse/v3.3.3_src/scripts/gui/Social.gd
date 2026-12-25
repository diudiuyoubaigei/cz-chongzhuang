class_name Social

extends ListInterface

































@onready var frame: NinePatchRect = $"Frame"




@onready var _o6da73897: Label = $"Frame/Container/Header/Elements/Title"


@onready var pending_label: Label = $"Frame/Container/Header/Elements/Pending"




@onready var _o651658ca: HBoxContainer = $"Frame/Container/Content/Friends"
@onready var friend_list: VBoxContainer = $"Frame/Container/Content/Friends/Friend List/Frame/Scroll/List"
@onready var _o58e756f4: Button = $"Frame/Container/Content/Friends/Friend List/Buttons/Add"


@onready var _oc6569972: Button = $"Frame/Container/Content/Friends/Requests/Tabs/Incoming"
@onready var _o26cc1144: Button = $"Frame/Container/Content/Friends/Requests/Tabs/Outgoing"
@onready var _occb7ff9d: NinePatchRect = $"Frame/Container/Content/Friends/Requests/Body/Incoming"
@onready var _o77591d23: NinePatchRect = $"Frame/Container/Content/Friends/Requests/Body/Outgoing"
@onready var _oa6238393: VBoxContainer = $"Frame/Container/Content/Friends/Requests/Body/Incoming/Scroll/List"
@onready var _ob10fba49: VBoxContainer = $"Frame/Container/Content/Friends/Requests/Body/Outgoing/Scroll/List"


@onready var _o5a7a4924: Label = $"Frame/Container/Content/Friends/Requests/Actions/Count"
@onready var _ocdd77287: Button = $"Frame/Container/Content/Friends/Requests/Actions/Clear"


@onready var _o5c369cd9: HBoxContainer = $"Frame/Container/Content/Party"
@onready var _o4357c85f: VBoxContainer = $"Frame/Container/Content/Party/Roster/Members/Scroll/List"


@onready var _o49b1b7e9: VBoxContainer = $"Frame/Container/Content/Blocked"
@onready var _oaa70564f: VBoxContainer = $"Frame/Container/Content/Blocked/Frame/Scroll/List"




@onready var _o3d74beda: Label = $"Frame/Container/Content/Friends/Friend List/Frame/Empty"


@onready var _o70db86eb: Label = $"Frame/Container/Content/Friends/Requests/Body/Incoming/Empty"


@onready var _oc1fa367d: Label = $"Frame/Container/Content/Friends/Requests/Body/Outgoing/Empty"


@onready var _of2291317: Label = $"Frame/Container/Content/Party/Roster/Members/Empty"


@onready var no_blocked_label: Label = $"Frame/Container/Content/Blocked/Frame/Empty"





@onready var _o0788a308: Checkmark = $"Frame/Container/Content/Party/Options/Sharing Group/Body/List/Experience Row/CheckBox"
@onready var _o4fc6d6db: DropdownElement = $"Frame/Container/Content/Party/Options/Sharing Group/Body/List/Loot Row/Dropdown"
@onready var _o1fddd7ca: Label = $"Frame/Container/Content/Party/Options/Sharing Group/Body/List/Band Row/Value"





@onready var _o98d913d4: Button = $"Frame/Container/Content/Party/Options/Actions/Create"
@onready var _o7b4e4b97: Button = $"Frame/Container/Content/Party/Options/Actions/Invite"
@onready var _ocab5e4d7: Button = $"Frame/Container/Content/Party/Options/Actions/Leave"
@onready var _od09c8176: Button = $"Frame/Container/Content/Party/Options/Actions/Ready Check"



@onready var _o54b11c43: Button = $"Frame/Container/Content/Party/Options/Actions/Ready"
@onready var _oa794d3c5: Button = $"Frame/Container/Content/Party/Options/Actions/Not Ready"




@onready var party_loot_list: VBoxContainer = $"Frame/Container/Content/Party/Roster/Loot Log/Body/Scroll/List"
@onready var _o041d58cc: Label = $"Frame/Container/Content/Party/Roster/Loot Log/Body/Scroll/List/Line Template"
@onready var _o5ef572ff: Label = $"Frame/Container/Content/Party/Roster/Loot Log/Body/Empty"




@onready var username_prompt: MenuPopup = $"Frame/Username Prompt"
@onready var input_field: LineEdit = $"Frame/Username Prompt/Frame/Container/Content/Body/Field"


@onready var context_menu: PopupMenu = $"Frame/ContextMenu"


@onready var friend_action_popup: MenuPopup = $"Friend Action Popup"
@onready var _o174f1201: PopupRow = $"Friend Action Popup/Frame/Container/Content/Body/Former Names"
@onready var _o575a7213: Button = $"Friend Action Popup/Frame/Container/Content/Body/Buttons/Message"
@onready var _ocf3faba1: Button = $"Friend Action Popup/Frame/Container/Content/Body/Buttons/Profile"
@onready var _o935e3e97: Button = $"Friend Action Popup/Frame/Container/Content/Body/Buttons/Invite"
@onready var _o4ec87048: Button = $"Friend Action Popup/Frame/Container/Content/Body/Buttons/Remove"






var section_panes: Array[Control] = []


var selected_section: int = Section.FRIENDS


var request_tabs: Array[Button] = []
var _o3e282493: Array[Control] = []


var selected_request_tab: int = RequestTab.INCOMING


var context_username: String
var context_menu_position: Vector2


var friend_element: PackedScene = preload("res://resources/friend_element.tscn")


var _o43c88b24: PackedScene = preload("res://resources/friend_request_element.tscn")


var party_member_element: PackedScene = preload("res://resources/party_member_element.tscn")


var input_action: int = Opcodes.Social.Add
var input_action_type: int = Modules.SocialType.Friends


var input_target: int = InputTarget.SOCIAL


var _o77fdf5c2: Dictionary = {}



var _o28e1b0a6: Array[String] = []


var party_context_id: String = ""



var _o9c8ce75b: int = -1
var _o800ddac4: Variant = null


var friend_action_username: String = ""


var _o8eacb02b: int = ContextTarget.FRIEND




var awaiting_answers: Dictionary = {}






enum Section{FRIENDS, PARTY, BLOCKED}


enum InputTarget{SOCIAL, PARTY, REQUEST}


enum RequestTab{INCOMING, OUTGOING}



enum ContextTarget{FRIEND, PARTY, REQUEST}


const CONTEXT_MESSAGE: int = 0
const _oae058b4e: int = 1
const _o4dd0bfce: int = 2
const _o4b0e03f4: int = 3
const _o1a75a9c7: int = 4


const _o6ef69b43: Array[int] = [Section.FRIENDS, Section.PARTY, Section.BLOCKED]


const _oe14aae55: Array[String] = ["FRIENDS", "PARTY", "BLOCKED"]


const _ob35fa921: = 3


const _o603f1780: int = 322
const _o3d537757: int = 130



const _o9017ed9a: int = 26
const _o5cbcbc66: int = 42



const _o080bbe94: = 100
const _o2d80b072: = 50






signal friend_pressed(username: String)



signal whisper_requested(display_name: String)


signal profile_requested(target: String)





func _ready() -> void :


	list_container = friend_list
	row_scene = friend_element
	empty_state = _o3d74beda

	super._ready()


	section_panes = [_o651658ca, _o5c369cd9, _o49b1b7e9]

	request_tabs = [_oc6569972, _o26cc1144]
	_o3e282493 = [_occb7ff9d, _o77591d23]

	_oc6569972.pressed.connect(_oba7cd5d0.bind(RequestTab.INCOMING))
	_o26cc1144.pressed.connect(_oba7cd5d0.bind(RequestTab.OUTGOING))

	_oba7cd5d0(RequestTab.INCOMING)
	select_section(Section.FRIENDS)


	focus_entry = _o58e756f4

	context_menu.id_pressed.connect(_ocf937477)



	username_prompt.accepted.connect(handle_accept_pressed)
	input_field.text_submitted.connect(handle_accept_pressed)

	_o575a7213.pressed.connect(_o60473d4c)
	_ocf3faba1.pressed.connect(_od9305c6a)
	_o935e3e97.pressed.connect(_obbc84456)
	_o4ec87048.pressed.connect(_oe1adf617)

	_o0788a308.toggled.connect(_o9c7f17f2)
	_o4fc6d6db.item_selected.connect(_o5cad52fd)


	register_popups([username_prompt, friend_action_popup])




	StateHub.social.changed.connect(refresh_from_state)
	StateHub.party.changed.connect(_oac5f9f11)

	refresh_from_state()
	_oac5f9f11()




func open() -> void :
	super.open()

	username_prompt.close()
	friend_action_popup.close()
	retract_confirmation()


	_oac5f9f11()






func select_section(index: int) -> void :
	selected_section = index

	for pane_index in section_panes.size():
		section_panes[pane_index].visible = pane_index == index


	_o6da73897.text = _oe14aae55[index]


	username_prompt.close()
	retract_confirmation()


func handle_section_left() -> void :
	select_section(_ofdb41d29(-1))


func handle_section_right() -> void :
	select_section(_ofdb41d29(1))





func _ofdb41d29(delta: int) -> int:
	var section_index: int = _o6ef69b43.find(selected_section)

	return _o6ef69b43[(section_index + delta + _o6ef69b43.size()) % _o6ef69b43.size()]






func refresh_from_state() -> void :
	var state: SocialState = StateHub.social
	var items: Array = []

	for entry in state.friends.values():
		items.append({
			"key": entry.username.to_lower(), 
			"username": entry.username.to_lower(), 
			"server_id": entry.server_id, 
			"past_names": entry.get("past_names", []), 
			"display_name": entry.get("display_name", ""), 
		})

	set_items(items)
	_oc7bd0b24()

	clear_list(_oaa70564f)

	for entry in state.blocked.values():
		create_blocked_element(entry.username.to_lower(), entry.get("past_names", []), entry.get("display_name", ""))

	no_blocked_label.visible = state.blocked.is_empty()


	for answered in awaiting_answers.keys():
		if not _obad20fb4(answered):
			awaiting_answers.erase(answered)

	_ocbecff51(_oa6238393, state.incoming_requests.values(), _o70db86eb, false)
	_ocbecff51(_ob10fba49, state.outgoing_requests.values(), _oc1fa367d, true)

	_o3040e9c4(state.pending_count())
	_of89b5f5e()


	UIManager._ocede837d(self)


func clear_list(container: Container) -> void :
	for child in container.get_children():
		container.remove_child(child)
		child.queue_free()




func populate_row(row: Node, data: Dictionary) -> void :
	var element: FriendElement = row as FriendElement
	var username: String = str(data.username)

	element.name = username
	element.past_names = data.get("past_names", [])
	element.display_name = data.get("display_name", "")

	element.update(username, int(data.server_id))




	var handler: Callable = _o37c8b81f.bind(username)

	if not element.gui_input.is_connected(handler):
		element.gui_input.connect(handler)

	LongPress.watch(element, _o8605eddd.bind(username))


func create_blocked_element(username: String, past_names: Array = [], display_name: String = "") -> void :
	var element: FriendElement = friend_element.instantiate() as FriendElement

	_oaa70564f.add_child(element)

	if no_blocked_label.visible:
		no_blocked_label.hide()

	element.name = username
	element.past_names = past_names
	element.display_name = display_name

	element.update(username, -1)
	element._obcc1752d()

	element.gui_input.connect(_o37c8b81f.bind(username))

	LongPress.watch(element, _o8605eddd.bind(username))


func _o49a2be7f(username: String) -> FriendElement:
	return _o7e45072e(username.to_lower()) as FriendElement


func _o332e831c(username: String) -> FriendElement:
	for child in _oaa70564f.get_children():
		if child is FriendElement:
			if child.username == username.to_lower():
				return child

	return null


func _o38e34765(username: String) -> bool:
	return _o332e831c(username) != null



func _oc7bd0b24() -> void :
	var children: Array[Node] = friend_list.get_children()



	children.sort_custom( func(a: FriendElement, b: FriendElement):
		var a_local: bool = a.server_id == Modules._o883cb6b7
		var b_local: bool = b.server_id == Modules._o883cb6b7


		if a_local != b_local:
			return a_local


		return a.server_id > b.server_id
	)

	for index in range(children.size()):
		friend_list.move_child(children[index], index)


func _o4ad0108a(row_key: String) -> void :
	handle_friend_pressed(row_key)


func handle_friend_pressed(username: String) -> void :
	open_friend_action_popup(username)


func message_friend(username: String) -> void :
	friend_action_popup.close()
	hide()
	friend_pressed.emit(username)




func _o37c8b81f(event: InputEvent, username: String) -> void :
	if event.is_action_pressed("ui_context"):
		var element: FriendElement = _o49a2be7f(username) if selected_section == Section.FRIENDS else _o332e831c(username)


		if element == null or not element.has_focus():
			return


		context_menu_position = element.global_position + Vector2(element.size.x * 0.5, element.size.y)

		_o3599fa78(username)

		element.accept_event()

		return

	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			context_menu_position = event.global_position
			_o3599fa78(username)





func _o8605eddd(touch_position: Vector2, username: String) -> void :
	context_menu_position = touch_position

	_o3599fa78(username)



func handle_add_pressed() -> void :
	if selected_section == Section.FRIENDS:
		handle_send_request_pressed()
		return

	if selected_section != Section.BLOCKED:
		return

	input_action = Opcodes.Social.Add
	input_action_type = Modules.SocialType.Blocked

	open_input(InputTarget.SOCIAL, "BLOCK", "ENTER_USERNAME_BLOCK")


func handle_remove_pressed() -> void :
	input_action = Opcodes.Social.Remove

	if selected_section == Section.FRIENDS:
		input_action_type = Modules.SocialType.Friends
		open_input(InputTarget.SOCIAL, "REMOVE", "ENTER_USERNAME_REMOVE")
	elif selected_section == Section.BLOCKED:
		input_action_type = Modules.SocialType.Blocked
		open_input(InputTarget.SOCIAL, "UNBLOCK", "ENTER_USERNAME_UNBLOCK")






func open_input(target: int, title: String, placeholder: String) -> void :
	input_target = target

	username_prompt.set_title(title)

	input_field.placeholder_text = tr(placeholder)
	input_field.text = ""

	username_prompt.open()

	TextEntry.request(input_field, "ENTER_USERNAME")


func handle_accept_pressed(_value: String = "") -> void :
	if input_field.text == "":
		return

	username_prompt.close()

	match input_target:
		InputTarget.PARTY:

			Network.send(Packets.Party, Opcodes.Party.Invite, {
				"username_string": input_field.text
			})
		InputTarget.REQUEST:


			Network.send(Packets.Social, Opcodes.Social.Request, {
				"username_string": input_field.text
			})
		_:
			Network.send(Packets.Social, input_action, {
				"type_byte": input_action_type, 
				"username_string": input_field.text.to_lower()
			})

	input_field.text = ""







func _ob97a0d16(message: String, on_accept: Callable) -> void :
	friend_action_popup.close()

	ask_confirmation(message, on_accept, "CONFIRM")


func _o3599fa78(username: String) -> void :
	context_username = username.to_lower()
	_o8eacb02b = ContextTarget.FRIEND

	var on_friends: bool = selected_section == Section.FRIENDS

	input_action_type = Modules.SocialType.Friends if on_friends else Modules.SocialType.Blocked

	var element: FriendElement = _o49a2be7f(context_username) if on_friends else _o332e831c(context_username)
	var display_name: String = element._o9a0d7d08() if element else Utils._o8a5fe642(username)

	context_menu.clear()


	context_menu.add_item(tr("VIEW_PROFILE"), _o1a75a9c7)

	if on_friends:
		context_menu.add_item(tr("MESSAGE_PLAYER") % display_name, CONTEXT_MESSAGE)

	context_menu.add_item(tr("REMOVE_PLAYER" if on_friends else "UNBLOCK_PLAYER") % display_name, _oae058b4e)

	context_menu.position = context_menu_position
	context_menu.popup()


func _oe64d6fba(username: String) -> void :
	Network.send(Packets.Social, Opcodes.Social.Remove, {
		"type_byte": input_action_type, 
		"username_string": username
	})



func _ocf937477(id: int) -> void :
	match id:
		CONTEXT_MESSAGE:
			if _o8eacb02b == ContextTarget.PARTY:
				message_party_member()
			else:
				message_friend(context_username)
		_oae058b4e:

			open_remove_confirmation(context_username)
		_o4dd0bfce:
			if _o8eacb02b == ContextTarget.PARTY:
				handle_promote_member()
		_o4b0e03f4:
			if _o8eacb02b == ContextTarget.PARTY:
				handle_kick_member()
		_o1a75a9c7:
			view_context_profile()






func _oba7cd5d0(index: int) -> void :
	selected_request_tab = index

	for tab_index in request_tabs.size():

		request_tabs[tab_index].set_pressed_no_signal(tab_index == index)
		_o3e282493[tab_index].visible = tab_index == index


	retract_confirmation(_o895805ba)

	_of89b5f5e()







func _ocbecff51(container: VBoxContainer, entries: Array, empty_label: Label, outgoing: bool) -> void :
	clear_list(container)

	for entry in entries:
		var element: FriendRequestElement = _o43c88b24.instantiate() as FriendRequestElement

		container.add_child(element)

		var data: Dictionary = entry.duplicate()

		data["outgoing"] = outgoing

		element.populate(data)
		element.resolved.connect(_of9551337)
		element.answer_expired.connect(_o93a89069)
		element.context_requested.connect(_obbcb75ea)

		if awaiting_answers.has(element.key):
			element.mark_awaiting()

	empty_label.visible = entries.is_empty()






func _of9551337(character_id: String, action: int) -> void :
	awaiting_answers[character_id] = true

	_o05c3d876()

	Network.send(Packets.Social, Opcodes.Social.Resolve, {
		"action_byte": action, 
		"username_string": character_id
	})







func _obbcb75ea(character_id: String, menu_position: Vector2) -> void :
	context_username = character_id
	_o8eacb02b = ContextTarget.REQUEST

	context_menu.clear()
	context_menu.add_item(tr("VIEW_PROFILE"), _o1a75a9c7)

	context_menu.position = menu_position
	context_menu.popup()




func _o93a89069(character_id: String) -> void :
	awaiting_answers.erase(character_id)

	_of89b5f5e()


func handle_send_request_pressed() -> void :
	open_input(InputTarget.REQUEST, "ADD", "ENTER_USERNAME_REQUEST")



func selected_direction() -> int:
	if selected_request_tab == RequestTab.OUTGOING:
		return Modules.RequestDirection.Outgoing

	return Modules.RequestDirection.Incoming


func _o16473cf1() -> int:
	return StateHub.social.requests_for(selected_direction()).size()





func _obad20fb4(character_id: String) -> bool:
	var state: SocialState = StateHub.social

	return state.incoming_requests.has(character_id) or state.outgoing_requests.has(character_id)


func _o300b1110() -> int:
	var count: int = 0

	for character_id in StateHub.social.requests_for(selected_direction()):
		if not awaiting_answers.has(character_id):
			count += 1

	return count



func _o05c3d876() -> void :
	for container in [_oa6238393, _ob10fba49]:
		for row in container.get_children():
			var element: FriendRequestElement = row as FriendRequestElement

			if element and not element.awaiting and awaiting_answers.has(element.key):
				element.mark_awaiting()

	_of89b5f5e()




func _of89b5f5e() -> void :
	var outgoing: bool = selected_request_tab == RequestTab.OUTGOING
	var count: int = _o16473cf1()
	var cap: int = _o2d80b072 if outgoing else _o080bbe94

	_o5a7a4924.text = tr("REQUESTS_TALLY") % [count, cap]


	var unanswered: int = _o300b1110()

	_ocdd77287.disabled = unanswered == 0


	if unanswered == 0:
		retract_confirmation(_o895805ba)



func handle_clear_requests_pressed() -> void :
	var count: int = _o300b1110()

	if count == 0:
		return

	var key: String = "CONFIRM_CLEAR_OUTGOING" if selected_request_tab == RequestTab.OUTGOING else "CONFIRM_CLEAR_INCOMING"

	_ob97a0d16(tr(key) % count, _o895805ba)



func _o895805ba() -> void :

	for character_id in StateHub.social.requests_for(selected_direction()):
		awaiting_answers[character_id] = true

	Network.send(Packets.Social, Opcodes.Social.Clear, {
		"direction_byte": selected_direction()
	})

	_o05c3d876()





func _o3040e9c4(count: int) -> void :
	pending_label.visible = count > 0

	if pending_label.visible:
		pending_label.text = tr("PENDING_REQUESTS") % count






func _oac5f9f11() -> void :


	if not visible:
		return

	var state: PartyState = StateHub.party

	_o0a9240e2(state)
	_oe782c3de(state)
	_oe84c768a(state)
	_o262b1869(state)





func _o0a9240e2(state: PartyState) -> void :

	if _o28e1b0a6 != state.order:
		build_party_rows(state)

	var checking: bool = state._oc3b0dcdd()

	for member_id in _o28e1b0a6:
		var row: PartyMemberElement = _o77fdf5c2.get(member_id)


		if not row:
			continue

		var data: Dictionary = state._o52722c65(member_id).duplicate()

		data["is_leader"] = member_id == state.leader_id
		data["experience_share"] = state.experience_share
		data["failed_gate"] = state.failed_gate(member_id)
		data["ready_check"] = checking

		row.populate(data)

	_of2291317.visible = not state.in_party




func build_party_rows(state: PartyState) -> void :
	clear_list(_o4357c85f)

	_o77fdf5c2.clear()
	_o28e1b0a6 = state.order.duplicate()

	CrashReporter._o7c0a0cef("party_members", _o28e1b0a6.size())


	for member_id in _o28e1b0a6:
		var row: PartyMemberElement = party_member_element.instantiate() as PartyMemberElement

		_o4357c85f.add_child(row)

		row.name = member_id
		row.context_requested.connect(_o3a12650d)

		_o77fdf5c2[member_id] = row


	UIManager._ocede837d(self)





func _oe782c3de(state: PartyState) -> void :
	var leader: bool = state.is_leader()


	_o0788a308.set_pressed_no_signal(state.experience_share)
	_o0788a308.disabled = not leader

	_o4fc6d6db.disabled = not leader
	_o4fc6d6db.select(_o4fc6d6db.get_item_index(state.loot_mode))

	var band: Vector2i = state._o01934b97()

	_o1fddd7ca.text = tr("P_LEVEL_BAND_VALUE") % [band.x, band.y]




func _oe84c768a(state: PartyState) -> void :
	var leader: bool = state.is_leader()
	var checking: bool = state._oc3b0dcdd()

	_o98d913d4.disabled = state.in_party



	_o7b4e4b97.disabled = not (leader or not state.in_party)
	_ocab5e4d7.disabled = not state.in_party


	_od09c8176.disabled = not leader or checking



	var answered: int = int(state._o52722c65(Modules.USERNAME).get("ready", PartyState.READY_UNANSWERED))
	var answering: bool = checking and answered == PartyState.READY_UNANSWERED

	_o54b11c43.visible = answering
	_oa794d3c5.visible = answering
	_o54b11c43.disabled = not answering
	_oa794d3c5.disabled = not answering





func _o262b1869(state: PartyState) -> void :
	var newest: Variant = state.loot_log.back() if not state.loot_log.is_empty() else null



	if state.loot_log.size() == _o9c8ce75b and is_same(newest, _o800ddac4):
		return

	_o9c8ce75b = state.loot_log.size()
	_o800ddac4 = newest

	for child in party_loot_list.get_children():

		if child != _o041d58cc:
			party_loot_list.remove_child(child)
			child.queue_free()

	_o5ef572ff.visible = state.loot_log.is_empty()


	if _o5ef572ff.visible:
		return

	CrashReporter._o7c0a0cef("party_loot_log", state.loot_log.size())


	for entry in state.loot_log:
		add_loot_entry(entry)





func add_loot_entry(entry: Dictionary) -> void :
	var recipient: String = str(entry.get("recipient_name", ""))
	var mob_name: String = str(Utils._o70ed786d(str(entry.get("mob_key", ""))).get("name", ""))

	_ob08ce487(tr("P_LOOT_LINE") % [recipient, mob_name])


	for item in entry.get("items", []):
		var definition: Dictionary = Utils._o18db31c8(str(item.get("key", "")))
		var named: String = StateHub._obc59eb86(definition, int(item.get("count", 1)))

		_ob08ce487(tr("P_LOOT_ITEM_LINE") % [recipient, named])





func _ob08ce487(line: String) -> void :
	var label: Label = _o041d58cc.duplicate() as Label

	label.text = line
	label.show()

	party_loot_list.add_child(label)


func handle_create_pressed() -> void :
	Network.send(Packets.Party, Opcodes.Party.Create)


func handle_leave_pressed() -> void :
	Network.send(Packets.Party, Opcodes.Party.Leave)


func handle_invite_pressed() -> void :
	open_input(InputTarget.PARTY, "INVITE", "ENTER_USERNAME")










func _o9c7f17f2(pressed: bool) -> void :
	Network.send(Packets.Party, Opcodes.Party.Settings, {
		"field_byte": Modules.PartySetting.ExperienceShare, 
		"value_byte": 1 if pressed else 0
	})

	_oe782c3de(StateHub.party)









func _o5cad52fd(index: int) -> void :
	var mode: int = _o4fc6d6db.get_item_id(index)

	_oe782c3de(StateHub.party)


	if mode == StateHub.party.loot_mode:
		return

	_ob97a0d16(tr("P_CONFIRM_LOOT_MODE") % tr(PartyState._oda5e8c31(mode)), _oa49674ec.bind(mode))


func handle_ready_check_pressed() -> void :
	send_ready_state(Modules.PartyReadyState.Start)


func handle_ready_pressed() -> void :
	send_ready_state(Modules.PartyReadyState.Ready)


func handle_not_ready_pressed() -> void :
	send_ready_state(Modules.PartyReadyState.NotReady)




func send_ready_state(state: int) -> void :
	Network.send(Packets.Party, Opcodes.Party.Ready, {
		"state_byte": state
	})







func _o3a12650d(member_id: String, menu_position: Vector2) -> void :
	var member: Dictionary = StateHub.party._o52722c65(member_id)


	if member.is_empty():
		return

	var display_name: String = str(member.get("name", ""))
	var other: bool = member_id != Modules.USERNAME



	_o8eacb02b = ContextTarget.PARTY
	party_context_id = member_id

	context_menu.clear()


	if other:
		context_menu.add_item(tr("VIEW_PROFILE"), _o1a75a9c7)
		context_menu.add_item(tr("MESSAGE_PLAYER") % display_name, CONTEXT_MESSAGE)


	if other and StateHub.party.is_leader():
		context_menu.add_item(tr("P_PROMOTE"), _o4dd0bfce)
		context_menu.add_item(tr("P_KICK"), _o4b0e03f4)


	if context_menu.item_count == 0:
		return

	context_menu.position = menu_position
	context_menu.popup()






func message_party_member() -> void :
	var member: Dictionary = StateHub.party._o52722c65(party_context_id)


	if member.is_empty():
		return

	hide()

	whisper_requested.emit(str(member.get("name", "")))



func view_context_profile() -> void :

	profile_requested.emit(party_context_id if _o8eacb02b == ContextTarget.PARTY else context_username)


func handle_promote_member() -> void :
	Network.send(Packets.Party, Opcodes.Party.Promote, {
		"id_string": party_context_id
	})


func handle_kick_member() -> void :
	var member: Dictionary = StateHub.party._o52722c65(party_context_id)

	if member.is_empty():
		return

	_ob97a0d16(tr("P_CONFIRM_KICK") % str(member.get("name", "")), _o37367ad8.bind(party_context_id))





func _oa49674ec(mode: int) -> void :
	Network.send(Packets.Party, Opcodes.Party.Settings, {
		"field_byte": Modules.PartySetting.LootMode, 
		"value_byte": mode
	})




func _o37367ad8(member_id: String) -> void :
	Network.send(Packets.Party, Opcodes.Party.Remove, {
		"id_string": member_id
	})





func open_friend_action_popup(username: String) -> void :
	friend_action_username = username.to_lower()

	retract_confirmation(_ob841dac9)

	var element: FriendElement = _o49a2be7f(friend_action_username) as FriendElement
	var names: Array = element.past_names if element else []


	friend_action_popup.set_title(element._o9a0d7d08() if element else Utils._o8a5fe642(username))

	_o935e3e97.visible = _o716e1d19(element)

	_o864e90e8(names)
	_o88c8ace3()

	friend_action_popup.open()




func _o864e90e8(names: Array) -> void :

	var seen: Dictionary = {}
	var lineage: Array = []
	var previous: Array = names.duplicate()

	previous.reverse()

	for past_name in previous:
		var lowered: String = past_name.to_lower()

		if not seen.has(lowered):
			seen[lowered] = true
			lineage.append(past_name)

	while lineage.size() > _ob35fa921:
		lineage.remove_at(0)

	_o174f1201.visible = not lineage.is_empty()


	if not _o174f1201.visible:
		return

	var formatted: PackedStringArray = PackedStringArray()

	for entry in lineage:
		formatted.append(Utils._o8a5fe642(entry))

	_o174f1201.text = tr("PREVIOUS_NAME") % ", ".join(formatted)



func _o88c8ace3() -> void :
	var height: int = _o3d537757


	if _o935e3e97.visible:
		height += _o9017ed9a


	if _o174f1201.visible:
		height += _o5cbcbc66

	friend_action_popup.frame_size = Vector2(_o603f1780, height)

func _o60473d4c() -> void :
	message_friend(friend_action_username)



func _od9305c6a() -> void :
	friend_action_popup.close()

	profile_requested.emit(friend_action_username)






func _o716e1d19(element: FriendElement) -> bool:
	if not element or element.server_id != Modules._o883cb6b7:
		return false

	return StateHub.party.is_leader() or not StateHub.party.in_party


func _obbc84456() -> void :
	var element: FriendElement = _o49a2be7f(friend_action_username) as FriendElement

	friend_action_popup.close()

	Network.send(Packets.Party, Opcodes.Party.Invite, {
		"username_string": element._o9a0d7d08() if element else friend_action_username
	})


func _oe1adf617() -> void :
	open_remove_confirmation(friend_action_username)



func open_remove_confirmation(username: String) -> void :


	var blocked: FriendElement = _o332e831c(username)
	var element: FriendElement = blocked if blocked else _o49a2be7f(username) as FriendElement
	var list_type: int = Modules.SocialType.Blocked if blocked else Modules.SocialType.Friends

	var display: String = element._o9a0d7d08() if element else Utils._o8a5fe642(username)
	var message: String = tr("CONFIRM_UNBLOCK" if blocked else "CONFIRM_REMOVE_FRIEND") % display

	_ob97a0d16(message, _ob841dac9.bind(username, list_type))





func _ob841dac9(username: String, list_type: int) -> void :
	input_action_type = list_type
	_oe64d6fba(username)
