class_name Housing

extends Menu























@onready var frame: NinePatchRect = $"Frame"




@onready var portal_interface: Control = $"Frame/Container/Content/Portal Interface"


@onready var _oe726c4fc: Button = $"Frame/Container/Content/Portal Interface/Enter Pane/Content/Enter Group/Body/List/Enter Own"


@onready var _ofa9bae1d: LineEdit = $"Frame/Container/Content/Portal Interface/Enter Pane/Content/Enter Group/Body/List/Visit Row/Username"


@onready var _oafad7ffe: Button = $"Frame/Container/Content/Portal Interface/Enter Pane/Content/Enter Group/Body/List/Visit Row/Visit Button"


@onready var roommate_notice: Control = $"Frame/Container/Content/Portal Interface/Enter Pane/Content/Roommate Group"


@onready var _o9a41b198: Label = $"Frame/Container/Content/Portal Interface/Enter Pane/Content/Roommate Group/Body/List/Label"


@onready var _o0e2b82d5: Button = $"Frame/Container/Content/Portal Interface/Enter Pane/Content/Roommate Group/Body/List/Enter Roommate House"




@onready var tab_available: Button = $"Frame/Container/Content/Portal Interface/Browse Pane/Content/Tabs/Available"
@onready var tab_favorites: Button = $"Frame/Container/Content/Portal Interface/Browse Pane/Content/Tabs/Favorites"
@onready var tab_recent: Button = $"Frame/Container/Content/Portal Interface/Browse Pane/Content/Tabs/Recent"


@onready var search_input: LineEdit = $"Frame/Container/Content/Portal Interface/Browse Pane/Content/Search Row/Search Input"


@onready var _o052de183: Button = $"Frame/Container/Content/Portal Interface/Browse Pane/Content/Search Row/Search Button"


@onready var _o19ff536b: VBoxContainer = $"Frame/Container/Content/Portal Interface/Browse Pane/Content/Scroll/List"


@onready var loading_label: Label = $"Frame/Container/Content/Portal Interface/Browse Pane/Loading"


@onready var empty_label: Label = $"Frame/Container/Content/Portal Interface/Browse Pane/Empty"


@onready var search_empty_label: Label = $"Frame/Container/Content/Portal Interface/Browse Pane/Search Empty"


@onready var _o78ed4396: Label = $"Frame/Container/Content/Portal Interface/Browse Pane/Failed"




@onready var _oa8f4ffef: Control = $"Frame/Container/Content/House Info"


@onready var owner_label: Label = $"Frame/Container/Header/Elements/Owner Label"



@onready var info_button: TextureButton = $"Frame/Container/Header/Elements/Info Button"



@onready var _o89ea78c4: Button = $"Frame/Container/Header/Elements/Profile Button"


@onready var house_favourite_button: TextureButton = $"Frame/Container/Header/Elements/Favourite Button"


@onready var privacy_dropdown: OptionButton = $"Frame/Container/Content/House Info/Columns/Left/Privacy Row/Privacy Dropdown"


@onready var _ob1ca19dd: VBoxContainer = $"Frame/Container/Content/House Info/Columns/Right/Visitors Group/Body/Scroll/List"


@onready var visitor_count_label: Label = $"Frame/Container/Content/House Info/Columns/Right/Visitors Group/Header/Row/Count"


@onready var _o02743869: VBoxContainer = $"Frame/Container/Content/House Info/Columns/Left/Roommates Group/Body/Scroll/List"


@onready var _ob3eaa5d3: Label = $"Frame/Container/Content/House Info/Columns/Left/Roommates Group/Body/Empty"


@onready var _o8c73a321: Button = $"Frame/Container/Content/House Info/Columns/Left/Leave Button"


@onready var build_mode_button: Button = $"Frame/Container/Content/House Info/Action Buttons/Build Mode Button"


@onready var _o82ffa64e: Button = $"Frame/Container/Content/House Info/Action Buttons/Spawn Button"


@onready var _ob5747c26: Button = $"Frame/Container/Content/House Info/Action Buttons/Exit Button"




@onready var _odd623a43: MenuPopup = $"Statistics Popup"


@onready var stats_visitors_row: ListStaticValueElement = $"Statistics Popup/Frame/Container/Content/Body/Visitors"


@onready var _of093fb5d: ListStaticValueElement = $"Statistics Popup/Frame/Container/Content/Body/Favorited"


@onready var _o3121d8bc: ListStaticValueElement = $"Statistics Popup/Frame/Container/Content/Body/Rating"




@onready var _o43cf4755: Button = $"Frame/Container/Content/House Info/Action Buttons/Rate Button"


@onready var _oc414d94a: HouseRatingPopup = $"Rating Popup"





@onready var visitor_action_popup: MenuPopup = $"Visitor Action Popup"


@onready var _oe4560d97: Button = $"Visitor Action Popup/Frame/Container/Content/Body/Profile"


@onready var _o53279768: Button = $"Visitor Action Popup/Frame/Container/Content/Body/Kick"


@onready var _oe55139b7: Button = $"Visitor Action Popup/Frame/Container/Content/Body/Ban"


@onready var _obc287358: Button = $"Visitor Action Popup/Frame/Container/Content/Body/Invite Roommate"


@onready var _o6b8b85f5: Button = $"Visitor Action Popup/Frame/Container/Content/Body/Remove Roommate"








var _ob441f164: PackedScene = preload("res://resources/housing/house_person_element.tscn")


var house_preview_element: PackedScene = preload("res://resources/housing/house_preview_element.tscn")




var is_inside_house: bool = false


var is_owner: bool = false


var is_build_mode: bool = false


var _o474f1167: String = ""
var _ofcce77b6: String = ""


var current_privacy: int = Modules.HousePrivacy.Public


var _oc5e9498b: int = 1


var _o8dab98ac: String = ""




var spawn_position: Vector2i = Vector2i.ZERO




var total_visitors: int = 0


var times_favorited: int = 0


var house_average_rating: float = 0.0


var _ocad8c46e: int = 0


var current_player_rating: int = 0






var pieces: Array = []


var piece_slots: Dictionary = {}


var visitors: Array = []


var _o88b48cb4: Dictionary = {}


var _ob108a1d0: Dictionary = {}


var roommates: Array = []


var house_names: Dictionary = {}


var is_roommate: bool = false


var roommate_owner: String = ""
var _o5db312c1: String = ""




var current_portal_tab: String = "available"


var public_houses: Array = []


var favorite_houses: Array = []


var recent_visits: Array = []


var loaded_tabs: Dictionary = {}


var pending_tab: String = ""


var pending_since: int = 0


var _o9132665f: String = ""


var _oeb6e2fa9: int = - _oe9ae89a0


var search_query: String = ""



var _o7796d446: Array = []


var unlocked_recipes: Array = []


var built_unique_decorations: Array = []




var selected_visitor_username: String = ""








const _oe9ae89a0: int = 600


const _o935edd56: int = 4000


const _oce611f21: Dictionary = {
	"available": Opcodes.Housing.PublicHousesList, 
	"favorites": Opcodes.Housing.FavoriteList, 
	"recent": Opcodes.Housing.RecentVisits, 
	"search": Opcodes.Housing.SearchHouses
}




const _o2e4fa30d: Array[String] = ["ARCHITECTURE_TOO_LOW", "INVALID_RATING", "CANNOT_RATE_OWN", "NOT_IN_HOUSE"]


const _o11f2eb11: Array[String] = ["RATING_SUBMITTED", "RATING_UPDATED"]



const _o9179a86f: Dictionary = {
	"FAVORITE_ADDED": true, 
	"ALREADY_FAVORITED": true, 
	"FAVORITE_REMOVED": false, 
	"NOT_FAVORITED": false
}


const _o08d3ef9f: Array[String] = [
	"FAVORITE_ADDED", 
	"ALREADY_FAVORITED", 
	"FAVORITE_REMOVED", 
	"NOT_FAVORITED", 
	"MAX_FAVORITES", 
	"CANNOT_FAVORITE_OWN", 
	"HOUSE_NOT_FOUND", 
	"FAVORITE_VISIT_FIRST", 
	"TOO_FAST"
]


const _occebf7ff: String = "WELCOME"






signal house_entered(owner_display_name: String, is_owner: bool, is_roommate: bool)


signal house_exited()


signal build_mode_changed(enabled: bool)


signal build_mode_notify(enabled: bool)


signal cancel_placement_requested()


signal catalog_requested()


signal pieces_changed()



signal notice_heard(message: String)



signal profile_requested(target: String)


signal house_status_changed()


signal nightcaps_requested()







func _ready() -> void :

	for privacy in HousePreviewElement._oabaf2191:
		privacy_dropdown.add_icon_item(HousePreviewElement._odda6ae33[privacy], tr(HousePreviewElement._oabaf2191[privacy]), privacy)





	_oa8f4ffef.visibility_changed.connect(_o3ae04af5)



	register_popups([visitor_action_popup, _odd623a43, _oc414d94a])


	visitor_action_popup.declined.connect(_o87c14e8a)
	_oe4560d97.pressed.connect(_o62d49036)
	_o53279768.pressed.connect(_o6923ba69)
	_oe55139b7.pressed.connect(_o347ec94e)
	_obc287358.pressed.connect(_o9f27800f)
	_o6b8b85f5.pressed.connect(_o4d25c118)

	_oc414d94a.rated.connect(_o7461df4c)
	house_favourite_button.toggled.connect(_oe44558b8)


	_ofa9bae1d.max_length = TextConstants._o4343acb4
	search_input.max_length = TextConstants._o4343acb4



	focus_entry = _oe726c4fc
	tab_rail = tab_available.get_parent()

	_o3ae04af5()




func _o3ae04af5() -> void :
	owner_label.visible = _oa8f4ffef.visible
	info_button.visible = _oa8f4ffef.visible


	_o89ea78c4.visible = _oa8f4ffef.visible and not is_owner


	house_favourite_button.visible = _oa8f4ffef.visible and not is_owner and not is_roommate









func open() -> void :

	if is_inside_house and Modules._o5e6ea8bc and _oa699b917() and InputDeviceManager._ode4fd6e0():
		catalog_requested.emit()
		return

	if is_inside_house:
		portal_interface.hide()
		_oa8f4ffef.show()
		_oa550f71e()
	else:

		portal_interface.show()
		_oa8f4ffef.hide()


		_ofa9bae1d.text = ""


		if roommate_owner.is_empty():
			roommate_notice.hide()
		else:
			roommate_notice.show()
			_o9a41b198.text = tr("HOUSING_ROOMMATE_NOTICE") % [_o5db312c1]


		public_houses.clear()
		favorite_houses.clear()
		recent_visits.clear()
		loaded_tabs.clear()
		switch_portal_tab("available")

	show()





func close(_unused = null) -> void :

	cancel_placement_requested.emit()

	super.close()









func _o0233909f() -> void :
	open()







func _o877f1f91() -> void :
	portal_interface.hide()
	_oa8f4ffef.show()
	show()




func _oa550f71e() -> void :
	build_mode_button.text = "EXIT_BUILD_MODE" if is_build_mode else "ENTER_BUILD_MODE"
	_o82ffa64e.visible = is_owner



func _o6a59e417() -> void :
	for child in _ob1ca19dd.get_children():
		child.queue_free()

	_o88b48cb4.clear()

	CrashReporter._o7c0a0cef("house_visitors", visitors.size())

	var ordered: Array = visitors.duplicate()


	ordered.sort_custom( func(first: String, second: String) -> bool: return _ob37c4f0d(first) and not _ob37c4f0d(second))

	for visitor_name in ordered:
		add_visitor_row(visitor_name, false)

	_ob01412f8()


	UIManager._ocede837d(self)





func add_visitor_row(username: String, animate: bool) -> void :
	if _o88b48cb4.has(username):
		return

	var element: HousePersonElement = _ob441f164.instantiate() as HousePersonElement

	_ob1ca19dd.add_child(element)

	element.update(username, str(house_names.get(username, "")), _oc469f8db(username))
	element._of6adfca1(is_owner)
	element.pressed.connect(_of1eaeab8.bind(username))
	element.kick_requested.connect(_o48921c69)

	_o88b48cb4[username] = element

	if animate:
		element.arrive()




func _o599fc0dc(username: String) -> void :
	var element: HousePersonElement = _o88b48cb4.get(username) as HousePersonElement

	_o88b48cb4.erase(username)

	if element != null:
		element.leave()


func _of62dc97b() -> void :
	for child in _o02743869.get_children():
		child.queue_free()

	_ob108a1d0.clear()

	CrashReporter._o7c0a0cef("house_roommates", roommates.size())

	for roommate_name in roommates:
		add_roommate_row(roommate_name, false)

	_ob3eaa5d3.visible = roommates.is_empty()


	UIManager._ocede837d(self)





func add_roommate_row(username: String, animate: bool) -> void :
	if _ob108a1d0.has(username):
		return

	var element: HousePersonElement = _ob441f164.instantiate() as HousePersonElement

	_o02743869.add_child(element)

	element.update(username, str(house_names.get(username, "")), HousePersonElement._o91d62db1)
	element.pressed.connect(_o22603986.bind(username))

	_ob108a1d0[username] = element

	if animate:
		element.arrive()




func remove_roommate_row(username: String) -> void :
	var element: HousePersonElement = _ob108a1d0.get(username) as HousePersonElement

	_ob108a1d0.erase(username)

	if element != null:
		element.leave()


func _oe512df7a() -> void :
	for username in _o88b48cb4:
		(_o88b48cb4[username] as HousePersonElement)._oa0a52ab7(_oc469f8db(username))


func _ob01412f8() -> void :
	visitor_count_label.text = Utils._o1d4231fd(visitors.size())





func _oc469f8db(username: String) -> String:
	if _ob37c4f0d(username):
		return HousePersonElement._o0abdfb56

	if roommates.has(username):
		return HousePersonElement._o91d62db1

	return HousePersonElement.ROLE_VISITOR




func _ob37c4f0d(username: String) -> bool:
	return not _o474f1167.is_empty() and username.to_lower() == _o474f1167.to_lower()






func _of2eda2ad(privacy: int) -> void :
	current_privacy = privacy

	privacy_dropdown.select(privacy_dropdown.get_item_index(privacy))

	house_status_changed.emit()














func _o1505f0a4(info: Dictionary) -> void :

	is_inside_house = true
	_o474f1167 = info.owner
	_ofcce77b6 = info.owner_display_name if "owner_display_name" in info else Utils._o8a5fe642(info.owner)
	is_owner = info.is_owner if "is_owner" in info else info.owner.to_lower() == Modules.USERNAME
	is_roommate = info.is_roommate if "is_roommate" in info else false
	current_privacy = info.privacy
	_ofafc6960(info.pieces if "pieces" in info else [])
	visitors = info.visitors if "visitors" in info else []
	roommates = info.roommates if "roommates" in info else []
	house_names = info.names if "names" in info else {}


	if "spawn_position_x" in info and "spawn_position_y" in info:
		spawn_position = Vector2i(info.spawn_position_x, info.spawn_position_y)


	owner_label.text = tr("HOUSING_OWNER_HOUSE") % [_ofcce77b6]


	house_average_rating = info.average_rating if "average_rating" in info else 0.0
	_ocad8c46e = info.total_ratings if "total_ratings" in info else 0
	total_visitors = info.total_visitors if "total_visitors" in info else 0
	times_favorited = info.times_favorited if "times_favorited" in info else 0


	privacy_dropdown.disabled = not is_owner

	_of2eda2ad(current_privacy)

	build_mode_button.visible = is_owner or is_roommate

	_oa550f71e()

	_o43cf4755.visible = not is_owner and not is_roommate


	current_player_rating = 0

	if not is_owner and not is_roommate:
		Network.send(Packets.Housing, Opcodes.Housing.GetRating)


		house_favourite_button.set_pressed_no_signal(false)
		request_list("favorites")

	_o8c73a321.visible = is_roommate and not is_owner

	if not is_owner:
		is_build_mode = false
		Modules._o5e6ea8bc = false


	_o6a59e417()
	_of62dc97b()


	hide()
	portal_interface.hide()
	_oa8f4ffef.hide()


	house_entered.emit(_ofcce77b6, is_owner, is_roommate)





func _o7bdd5628() -> void :

	is_inside_house = false
	is_owner = false
	is_build_mode = false
	_o474f1167 = ""
	_ofafc6960([])
	visitors.clear()
	_o88b48cb4.clear()
	_ob108a1d0.clear()


	Modules._o5e6ea8bc = false


	build_mode_notify.emit(false)
	house_exited.emit()

	hide()








func _oea59520f(enabled: bool) -> void :
	is_build_mode = enabled
	Modules._o5e6ea8bc = enabled


	build_mode_notify.emit(enabled)
	build_mode_changed.emit(enabled)

	_oa550f71e()

	if enabled:
		hide()







func _odd985a65(info: Dictionary) -> void :
	var removed: Dictionary = {}

	for piece_id in info.get("removed", []):
		removed[int(piece_id)] = true

	for piece in info.get("added", []):
		removed[int(piece.id)] = true

	if removed.is_empty():
		return

	for piece_id in removed:
		remove_piece(piece_id)

	for piece in info.get("added", []):
		piece_slots[int(piece.id)] = pieces.size()
		pieces.append(piece)

	pieces_changed.emit()




func _ofafc6960(list: Array) -> void :
	pieces = list
	piece_slots.clear()

	for index in pieces.size():
		piece_slots[int(pieces[index].id)] = index




func remove_piece(piece_id: int) -> void :
	var slot: int = int(piece_slots.get(piece_id, -1))

	if slot == -1:
		return

	var last: Dictionary = pieces.pop_back()

	piece_slots.erase(piece_id)

	if slot < pieces.size():
		pieces[slot] = last
		piece_slots[int(last.id)] = slot









func _o40de09fd(info: Dictionary) -> void :
	var action: int = info.action if "action" in info else 0
	var instance: String = info.instance if "instance" in info else ""

	match action:
		0:
			Log.debug("Decoration placed: " + str(instance), "Housing")
		1:
			Log.debug("Decoration removed: " + str(instance), "Housing")
		2:
			Log.debug("Decoration moved: " + str(instance) + " to " + str(info.get("x", 0)) + "," + str(info.get("y", 0)), "Housing")
		3:
			Log.debug("Decoration flipped: " + str(instance) + " -> " + str(info.get("flipped", false)), "Housing")







func _ob42a797b(info: Dictionary) -> void :
	var username: String = str(info.username)

	if info.joined:

		if username in visitors:
			return

		visitors.append(username)
		house_names[username] = info.get("display_name", "")

		add_visitor_row(username, true)
	else:
		visitors.erase(username)

		_o599fc0dc(username)

	_ob01412f8()

	house_status_changed.emit()


	UIManager._ocede837d(self)






func handle_enter_own_pressed() -> void :
	Network.send(Packets.Housing, Opcodes.Housing.Enter, {
		"target_username_string": ""
	})
	hide()





func handle_visit_friend_pressed() -> void :
	var username: String = _ofa9bae1d.text.strip_edges()

	if username.is_empty():
		return

	Network.send(Packets.Housing, Opcodes.Housing.Enter, {
		"username_string": username
	})
	hide()




func handle_visit_friend_input_submitted(_text: String) -> void :
	handle_visit_friend_pressed()




func handle_toggle_build_mode() -> void :
	if not is_owner and not is_roommate:
		return

	_oea59520f( not is_build_mode)




func handle_exit_house_pressed() -> void :
	Network.send(Packets.Housing, Opcodes.Housing.Leave)
	_o13c8079d()



func handle_stats_info_pressed() -> void :

	stats_visitors_row.set_value(str(total_visitors))
	_of093fb5d.set_value(str(times_favorited))
	_o3121d8bc.set_value(_oe16506e4())

	_odd623a43.open()
	focus_overlay(_odd623a43)


func handle_owner_profile_pressed() -> void :
	profile_requested.emit(_o474f1167)





func _oe16506e4() -> String:

	if _ocad8c46e > 0:
		return "%.1f/5 (%d)" % [house_average_rating, _ocad8c46e]

	return tr("NO_RATINGS_YET")



func handle_rate_button_pressed() -> void :
	if is_owner or is_roommate:
		return

	_oc414d94a._oabc4109e(house_average_rating, _ocad8c46e, current_player_rating)
	focus_overlay(_oc414d94a)




func _o7461df4c(rating: int) -> void :
	Network.send(Packets.Housing, Opcodes.Housing.RateHouse, {
		"rating_byte": rating
	})








func _o979b2f2f(info: Dictionary) -> void :
	house_average_rating = info.get("averageRating", house_average_rating)
	_ocad8c46e = info.get("totalRatings", _ocad8c46e)

	var rating: int = int(info.get("playerRating", 0))


	if rating > 0:
		current_player_rating = rating

	_oc414d94a._o258a4426(house_average_rating, _ocad8c46e, rating)

	house_status_changed.emit()


func handle_set_spawn_point_pressed() -> void :
	Network.send(Packets.Housing, Opcodes.Housing.SpawnPoint)


func handle_nightcap_pressed() -> void :
	close()

	nightcaps_requested.emit()






func handle_privacy_selected(index: int) -> void :
	var privacy: int = privacy_dropdown.get_item_id(index)

	Network.send(Packets.Housing, Opcodes.Housing.SetPrivacy, {
		"privacy_byte": privacy
	})





func _of1eaeab8(username: String) -> void :

	if username.to_lower() == Modules.USERNAME:
		return


	if not is_owner:
		profile_requested.emit(username)

		return

	_ocbbc6203(username, false)





func _o22603986(username: String) -> void :

	if username.to_lower() == Modules.USERNAME:
		return


	if not is_owner:
		profile_requested.emit(username)

		return

	_ocbbc6203(username, true)






func _ocbbc6203(username: String, roommate_row: bool) -> void :
	selected_visitor_username = username

	visitor_action_popup.set_title(house_names.get(username, Utils._o8a5fe642(username)))

	_o53279768.visible = not roommate_row
	_oe55139b7.visible = not roommate_row


	_obc287358.visible = not roommate_row and not roommates.has(username.to_lower())
	_o6b8b85f5.visible = roommate_row

	visitor_action_popup.open()
	focus_overlay(visitor_action_popup)



func _o62d49036() -> void :
	var username: String = selected_visitor_username

	_o87c14e8a()

	profile_requested.emit(username)


func _o4d25c118() -> void :

	var username: String = selected_visitor_username


	_o87c14e8a()

	_o4b5bc4e5(username)




func _o6923ba69() -> void :
	if selected_visitor_username.is_empty():
		return

	_oc9cfe2b6(Opcodes.Housing.Kick, selected_visitor_username)


	_o87c14e8a()



func _o347ec94e() -> void :

	var username: String = selected_visitor_username


	if username.is_empty():
		return


	_o87c14e8a()

	var message: String = tr("HOUSING_BAN_CONFIRM") % [house_names.get(username, Utils._o8a5fe642(username))]

	ask_confirmation(message, _oc9cfe2b6.bind(Opcodes.Housing.Ban, username), "HOUSING_BAN")




func _o48921c69(username: String) -> void :
	var message: String = tr("HOUSING_KICK_CONFIRM") % [house_names.get(username, Utils._o8a5fe642(username))]

	ask_confirmation(message, _oc9cfe2b6.bind(Opcodes.Housing.Kick, username), "HOUSING_KICK")





func _oc9cfe2b6(opcode: Opcodes.Housing, username: String) -> void :
	Network.send(Packets.Housing, opcode, {
		"username_string": username
	})




func _o9f27800f() -> void :
	if selected_visitor_username.is_empty():
		return


	var username: String = selected_visitor_username


	_o87c14e8a()

	ask_confirmation(tr("housing:ROOMMATE_INVITE_DISCLAIMER"), _o4d049985.bind(username), "INVITE")


func _o87c14e8a() -> void :
	visitor_action_popup.close()
	selected_visitor_username = ""




func handle_enter_roommate_house_pressed() -> void :
	if roommate_owner.is_empty():
		return

	Network.send(Packets.Housing, Opcodes.Housing.Enter, {
		"target_username_string": roommate_owner
	})
	hide()




func _o4b5bc4e5(username: String) -> void :
	if not is_owner:
		return

	var message: String = tr("HOUSING_ROOMMATE_REMOVE_CONFIRM") % [house_names.get(username, Utils._o8a5fe642(username))]


	ask_confirmation(message, _obaf607f5.bind(username), "REMOVE")




func handle_roommate_leave_pressed() -> void :
	if not is_roommate or is_owner:
		return

	_obaf607f5(Modules.USERNAME)










func _o5236a734(enabled: bool) -> void :
	is_build_mode = enabled


	build_mode_changed.emit(enabled)
	build_mode_notify.emit(enabled)

	if not enabled:
		cancel_placement_requested.emit()

	_oa550f71e()









func _o309ebea4(ops: Array) -> void :
	if ops.is_empty():
		return

	Network.send(Packets.Housing, Opcodes.Housing.Batch, {
		"ops_bytes": HousingBuildQueue.encode(ops)
	})





func _o7f491bf5(blueprint_name: String, box: Rect2i) -> void :
	Network.send(Packets.Housing, Opcodes.Housing.BlueprintSave, {
		"name_string": blueprint_name, 
		"x_short": box.position.x, 
		"y_short": box.position.y, 
		"width_short": box.size.x, 
		"height_short": box.size.y
	})


func _o15ae0b60() -> void :
	Network.send(Packets.Housing, Opcodes.Housing.BlueprintList)




func _ofa3dd703(blueprint_name: String) -> void :
	Network.send(Packets.Housing, Opcodes.Housing.BlueprintDelete, {
		"name_string": blueprint_name
	})




func _o8aa3bfdd(blueprint_name: String) -> void :
	Network.send(Packets.Housing, Opcodes.Housing.BlueprintCost, {
		"name_string": blueprint_name
	})






func _o51ffc3d3(blueprint_name: String, tile: Vector2i, mirrored: bool) -> void :
	Network.send(Packets.Housing, Opcodes.Housing.BlueprintPaste, {
		"name_string": blueprint_name, 
		"x_short": tile.x, 
		"y_short": tile.y, 
		"mirrored_boolean": mirrored
	})

















func _o99bfcfd6(key: String, grid_position: Vector2i, flipped: bool = false, piece_rotation: int = 0) -> void :
	if key.is_empty():
		Log.debug("request_add_decoration: No decoration key provided, aborting", "Housing")
		return

	Network.send(Packets.Housing, Opcodes.Housing.Place, {
		"key_string": key, 
		"pos_x_short": grid_position.x, 
		"pos_y_short": grid_position.y, 
		"flipped_bool": flipped, 
		"rotation_short": piece_rotation
	})










func _ob2d483e7(decoration: Decoration) -> void :
	if decoration == null:
		Log.debug("request_remove_decoration: No decoration provided, aborting", "Housing")
		return

	Network.send(Packets.Housing, Opcodes.Housing.Remove, {
		"instance_string": decoration.instance
	})

















func _oad1e1544(instance: String, grid_position: Vector2i, flipped: bool = false, piece_rotation: int = 0) -> void :
	if instance.is_empty():
		Log.debug("request_move_decoration: No decoration instance provided, aborting", "Housing")
		return

	Network.send(Packets.Housing, Opcodes.Housing.Update, {
		"instance_string": instance, 
		"pos_x_short": grid_position.x, 
		"pos_y_short": grid_position.y, 
		"flipped_bool": flipped, 
		"rotation_short": piece_rotation
	})







func _o13c8079d() -> void :

	is_inside_house = false
	is_owner = false
	is_roommate = false
	is_build_mode = false
	Modules._o5e6ea8bc = false
	_o474f1167 = ""
	spawn_position = Vector2i.ZERO
	_ofafc6960([])
	visitors = []
	roommates = []
	_o88b48cb4.clear()
	_ob108a1d0.clear()


	house_exited.emit()
	cancel_placement_requested.emit()

	hide()











func _od82b5f91(info: Dictionary) -> void :
	var updated: Array = info.roommates if "roommates" in info else []

	if "names" in info:
		house_names.merge(info.names, true)


	for username in roommates:
		if not updated.has(username):
			remove_roommate_row(username)

	roommates = updated

	for username in roommates:
		add_roommate_row(username, true)

	_ob3eaa5d3.visible = roommates.is_empty()

	_oe512df7a()

	UIManager._ocede837d(self)








func _oe353ea05(owner_username: String, owner_display_name: String = "") -> void :
	roommate_owner = owner_username
	_o5db312c1 = owner_display_name if owner_display_name != "" else Utils._o8a5fe642(owner_username)







func _o461852a8(recipes: Array, unique_decorations: Array) -> void :
	unlocked_recipes = recipes
	built_unique_decorations = unique_decorations


	if Modules._o5e6ea8bc and is_inside_house:
		var hud: HousingHUD = get_node_or_null("../Housing HUD")

		if hud != null:


			hud._o76058fed()
			hud.load_housing_list()




func _o4d049985(target_username: String) -> void :
	if target_username.is_empty():
		return

	Network.send(Packets.Housing, Opcodes.Housing.RoommateInvite, {
		"username_string": target_username
	})




func _obaf607f5(target_username: String) -> void :
	if target_username.is_empty():
		return

	Network.send(Packets.Housing, Opcodes.Housing.RoommateRemove, {
		"username_string": target_username
	})


func _oa699b917() -> bool:
	return is_owner or is_roommate





func _of6460134(decoration: Decoration) -> bool:

	if not is_inside_house:
		return false

	return is_owner or (is_roommate and decoration._o3f0519de(Modules.USERNAME))






func switch_portal_tab(tab_name: String) -> void :
	current_portal_tab = tab_name



	if tab_available:
		tab_available.set_pressed_no_signal(tab_name == "available")
	if tab_favorites:
		tab_favorites.set_pressed_no_signal(tab_name == "favorites")
	if tab_recent:
		tab_recent.set_pressed_no_signal(tab_name == "recent")

	show_tab(tab_name)




func show_tab(tab_name: String) -> void :
	if not loaded_tabs.has(tab_name):
		request_list(tab_name)

		return

	populate_house_list(_oe8cd06ea(tab_name), tab_name == "search")




func _oe8cd06ea(tab_name: String) -> Array:
	match tab_name:
		"favorites":
			return favorite_houses
		"recent":
			return recent_visits

	return public_houses






func request_list(tab_name: String) -> void :
	var now: int = Time.get_ticks_msec()
	var wait: int = _o5396ae11(now)


	if tab_name == current_portal_tab or tab_name == "search":
		show_list_state(true, false)

	if wait > 0:

		var already_held: bool = not _o9132665f.is_empty()

		_o9132665f = tab_name

		if not already_held:
			get_tree().create_timer(wait / 1000.0).timeout.connect(_oabaa6779)

		return

	_o5aea7a05(tab_name, now)




func _o5396ae11(now: int) -> int:
	return maxi(0, _oeb6e2fa9 + _oe9ae89a0 - now)


func _oabaa6779() -> void :
	var tab_name: String = _o9132665f

	_o9132665f = ""

	if tab_name.is_empty():
		return

	request_list(tab_name)





func _o5aea7a05(tab_name: String, now: int) -> void :
	var payload: Dictionary = {"username_string": search_query} if tab_name == "search" else {}

	_oeb6e2fa9 = now
	pending_tab = tab_name
	pending_since = now

	Network.send(Packets.Housing, _oce611f21[tab_name], payload)

	get_tree().create_timer(_o935edd56 / 1000.0).timeout.connect(_o3342010f.bind(tab_name, now))






func _o3342010f(tab_name: String, sent_at: int) -> bool:
	if pending_tab != tab_name or pending_since != sent_at:
		return false

	Log.warning("No answer to the %s house list after %d ms." % [tab_name, _o935edd56], "Housing")

	pending_tab = ""

	if tab_name == current_portal_tab or tab_name == "search":
		show_list_state(false, true)

	return true






func receive_list(tab_name: String, houses: Array) -> void :
	if pending_tab == tab_name:
		pending_tab = ""

	loaded_tabs[tab_name] = true

	match tab_name:
		"available":
			public_houses = houses
		"favorites":
			favorite_houses = houses
			_o8b5ff40e()
		"recent":
			recent_visits = houses


	if tab_name == "search" or (tab_name == current_portal_tab and portal_interface.visible):
		populate_house_list(houses, tab_name == "search")





func show_list_state(loading: bool, failed: bool) -> void :
	loading_label.visible = loading
	_o78ed4396.visible = failed


	if loading or failed:
		empty_label.hide()
		search_empty_label.hide()

		for child in _o19ff536b.get_children():
			child.queue_free()





func populate_house_list(houses: Array, from_search: bool = false) -> void :
	for child in _o19ff536b.get_children():
		child.queue_free()

	show_list_state(false, false)

	var empty: bool = houses.is_empty()




	empty_label.visible = empty and not from_search
	search_empty_label.visible = empty and from_search

	if empty:
		return

	for house_data in houses:
		var element: HousePreviewElement = house_preview_element.instantiate() as HousePreviewElement

		_o19ff536b.add_child(element)

		element.update(house_data)


		if current_portal_tab == "recent" and not from_search:
			element._o79c7cbf0()

		element.visit_requested.connect(_o813fb350)
		element.favorite_toggled.connect(_o0453c4f3)


	UIManager._ocede837d(self)


func _o813fb350(owner_username: String) -> void :
	if owner_username.is_empty():
		return
	Network.send(Packets.Housing, Opcodes.Housing.Enter, {
		"username_string": owner_username
	})


func _o0453c4f3(owner_username: String, favorited: bool) -> void :
	request_toggle_favorite(owner_username, favorited)




func _oe44558b8(favorited: bool) -> void :
	if favorited:
		pop_house_heart()

	request_toggle_favorite(_o474f1167, favorited)


func pop_house_heart() -> void :
	if Modules.GameSettings.reduced_effects:
		return

	house_favourite_button.pivot_offset = house_favourite_button.size / 2.0

	var pop: Tween = house_favourite_button.create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	pop.tween_property(house_favourite_button, "scale", Vector2.ONE * HousePreviewElement._od200bfcf, HousePreviewElement._ofe32c05e)
	pop.tween_property(house_favourite_button, "scale", Vector2.ONE, HousePreviewElement._of184d79c)


func _o8b5ff40e() -> void :
	if _o474f1167.is_empty():
		return

	var favourited: bool = favorite_houses.any( func(house: Dictionary) -> bool: return str(house.get("username", "")).to_lower() == _o474f1167.to_lower())

	house_favourite_button.set_pressed_no_signal(favourited)





func request_toggle_favorite(owner_username: String, favorited: bool) -> void :
	var opcode: int = Opcodes.Housing.FavoriteAdd if favorited else Opcodes.Housing.FavoriteRemove

	_o7796d446.append({"username": owner_username.to_lower(), "favorited": favorited})


	loaded_tabs.erase("favorites")

	Network.send(Packets.Housing, opcode, {
		"username_string": owner_username
	})





func settle_favourite(key: String) -> void :
	if _o7796d446.is_empty():
		return

	var asked: Dictionary = _o7796d446.pop_front()
	var favourited: bool = bool(_o9179a86f.get(key, not bool(asked.favorited)))
	var username: String = str(asked.username)

	for child in _o19ff536b.get_children():
		var element: HousePreviewElement = child as HousePreviewElement

		if element != null and element.owner_username == username:
			element._oe0f1f96d(favourited)

	if _ob37c4f0d(username):
		house_favourite_button.set_pressed_no_signal(favourited)






func _oc65b6d46(message: String) -> bool:
	var key: String = message.get_slice(";", 0).trim_prefix("housing:")

	if _o08d3ef9f.has(key):
		settle_favourite(key)

	if _o2e4fa30d.has(key) and _oc414d94a.visible:
		return _oc414d94a._oe13acf27(message)


	return _o11f2eb11.has(key) and _oc414d94a.visible






func show_notification(message: String, colour: String = "") -> void :
	var key: String = message.get_slice(";", 0).trim_prefix("housing:")

	if _o2e4fa30d.has(key) and _oc414d94a.visible and _oc414d94a._oe13acf27(message):
		return

	super.show_notification(message, colour)






func _o204365d0(message: String) -> String:
	if message.get_slice(";", 0).trim_prefix("housing:") != _occebf7ff:
		return message

	var rating: String = str(Utils._o56132f10(message).get("rating", ""))

	if not rating.is_valid_float():
		return message

	return "%s\n%s" % [message, RatingStars._o37493b7d(rating.to_float())]




func request_search_houses(query: String) -> void :
	if query.is_empty():
		return

	search_query = query

	request_list("search")




func _o2877ee51(info: Dictionary) -> void :
	receive_list("available", info.get("houses", []))




func _o5e97dcca(info: Dictionary) -> void :
	receive_list("favorites", info.get("houses", []))




func _oad96bb38(info: Dictionary) -> void :
	receive_list("recent", info.get("houses", []))




func _oe7f9edb0(info: Dictionary) -> void :
	receive_list("search", info.get("houses", []))




func handle_tab_available_pressed() -> void :
	switch_portal_tab("available")


func handle_tab_favorites_pressed() -> void :
	switch_portal_tab("favorites")


func handle_tab_recent_pressed() -> void :
	switch_portal_tab("recent")


func handle_refresh_pressed() -> void :
	loaded_tabs.erase(current_portal_tab)

	request_list(current_portal_tab)


func handle_search_pressed() -> void :
	if search_input and not search_input.text.strip_edges().is_empty():
		request_search_houses(search_input.text.strip_edges())


func handle_search_submitted(_text: String) -> void :
	handle_search_pressed()
