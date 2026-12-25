class_name Profile

extends Menu

































@onready var frame: NinePatchRect = $"Frame"
@onready var _oe811f60f: VBoxContainer = $"Frame/Container"




@onready var header: PanelContainer = $"Frame/Container/Header"


@onready var _o3e185900: TextureButton = $"Frame/Container/Header/Elements/Left"
@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"
@onready var page_right_button: TextureButton = $"Frame/Container/Header/Elements/Right"


@onready var _o9e2ef78e: Label = $"Frame/Container/Header/Elements/Combat Level"


@onready var _o86b19ff4: Label = $"Frame/Container/Header/Elements/Badge Count"


@onready var _o34758ae6: Label = $"Frame/Container/Header/Elements/Pets Out"



@onready var _o27631c1e: TextureButton = $"Frame/Container/Header/Elements/Den"
@onready var _o5d07ff91: TextureButton = $"Frame/Container/Header/Elements/Rest All"


@onready var _o0ab7b966: TextureButton = $"Frame/Container/Header/Elements/Formation"


@onready var edit_button: Button = $"Frame/Container/Header/Elements/Edit"





@onready var overview_page: ProfileOverview = $"Frame/Container/Content/Overview"
@onready var badges_page: ProfileBadges = $"Frame/Container/Content/Badges"
@onready var equipment_page: ProfileEquipment = $"Frame/Container/Content/Equipment"
@onready var customise_page: ProfileCustomise = $"Frame/Container/Content/Customise"
@onready var pets_page: ProfilePets = $"Frame/Container/Content/Pets"





@onready var _o929f1e14: VBoxContainer = $"Frame/Container/Content/Loading"
@onready var _o755dcbd6: PanelContainer = $"Frame/Container/Content/Loading/Banner/Row/Avatar"
@onready var loading_name: Label = $"Frame/Container/Content/Loading/Banner/Row/Identity/Lines/Name"
@onready var loading_status: Label = $"Frame/Container/Content/Loading/Banner/Row/Identity/Lines/Status"
@onready var _o07b092e7: PanelContainer = $"Frame/Container/Content/Loading/Body"


@onready var close_button: Control = $"Frame/Container/Header/Elements/Close Button"





@onready var _o5dc4e4aa: LookPickerPopup = $"Frame Picker Popup"
@onready var _o05c8a833: LookPickerPopup = $"Banner Picker Popup"
@onready var badge_picker: BadgePickerPopup = $"Badge Picker Popup"
@onready var board_picker: BoardPickerPopup = $"Board Picker Popup"
@onready var colour_picker: ColourPickerPopup = $"Colour Picker Popup"
@onready var _o8531cbe7: ProfileMiniCard = $"Colour Picker Popup/Frame/Container/Content/Body/Preview/Mini Card"











var pages: Array[Dictionary] = []


var _o9370fe2b: int = Enums.ProfilePage.Overview



var _o8c2aadb2: int = Enums.ProfilePage.Overview




var view: Dictionary = {}


var statistics: Dictionary = {}



var own_values: Dictionary = {}



var awaiting_own_values: bool = false


var look: ProfileLook



var _o0091d5aa: Array = []




var icon_question: String = ""



var _o1e25dfe3: bool = false




var combat_level: int = 0


var inventory: ContainerNode = null



var _o2b2ab286: String = ""
var displaying_others: bool = false


var is_ready: bool = false




var _od440e6e4: bool = false


var _o739fd1d2: String = ""


var _oad2b13d0: int = 0


var loading_tween: Tween


var months: Array[String] = ["JANUARY", "FEBRUARY", "MARCH", "APRIL", "MAY", "JUNE", "JULY", "AUGUST", "SEPTEMBER", "OCTOBER", "NOVEMBER", "DECEMBER"]


var pending_refresh: bool = false




var colour_field: String = ""



var pending_customise_refresh: bool = false




var _o9324fa32: Array = []








const _oe789d236: Array[String] = ["featured", "frame", "banner", "primary", "accent", "board", "privacy"]




const _o3d73fad4: float = 10.0


const _of76eeaaa: float = 0.6
const _o7b9af2eb: float = 0.45


const _oecfaae3e: String = "STORE_ERROR_GENERIC"




const _o7df43ec2: int = -1




const _od018e2d4: Dictionary = {
	Enums.UnlockKind.Badge: "PROFILE_UNLOCKED_BADGE", 
	Enums.UnlockKind.Frame: "PROFILE_UNLOCKED_FRAME", 
	Enums.UnlockKind.Banner: "PROFILE_UNLOCKED_BANNER"
}






signal request_update



signal loadout_submitted(loadout: Dictionary)



signal other_card_shown


signal loading_abandoned







func _ready() -> void :
	is_ready = true



	pages = [
		{
			"page": Enums.ProfilePage.Overview, "pane": overview_page, "title": "PROFILE_PAGE_OVERVIEW", 
			"others": true, "stepped": true, "entry": page_right_button
		}, 
		{
			"page": Enums.ProfilePage.Badges, "pane": badges_page, "title": "PROFILE_PAGE_BADGES", 
			"others": true, "stepped": true, "entry": page_right_button
		}, 
		{
			"page": Enums.ProfilePage.Equipment, "pane": equipment_page, "title": "PROFILE_PAGE_EQUIPMENT", 
			"others": true, "stepped": true, "entry": equipment_page._o568fbe61
		}, 
		{
			"page": Enums.ProfilePage.Customise, "pane": customise_page, "title": "PROFILE_PAGE_CUSTOMISE", 
			"others": false, "stepped": false, "entry": edit_button
		}, 
		{
			"page": Enums.ProfilePage.Pets, "pane": pets_page, "title": "PROFILE_PAGE_PETS", 
			"others": true, "stepped": true, "entry": page_right_button
		}
	]

	look = ProfileLook.new(frame, _oe811f60f, header, overview_page.banner)

	_o27631c1e.pressed.connect(pets_page.open_den)
	_o5d07ff91.pressed.connect(_obc39b15a)
	_o0ab7b966.pressed.connect(pets_page._o3bb83833)

	Tooltip.attach(_o27631c1e, "Tooltip").set_text("PETS_DEN_TOOLTIP")
	Tooltip.attach(_o5d07ff91, "Tooltip").set_text("PETS_REST_ALL_TOOLTIP")
	Tooltip.attach(_o0ab7b966, "Tooltip").set_text("PETS_FORMATION_TOOLTIP")

	_o99071152()


	register_popups([_o5dc4e4aa, _o05c8a833, badge_picker, board_picker, colour_picker] + pets_page._ob7e2bc2c())

	select_page(_o1a8fe8bd())



	StateHub.equipment.changed.connect(refresh_from_state)
	refresh_from_state()




	StateHub.profile.changed.connect(_o7421cd71)
	StateHub.player.changed.connect(_of0d4bb4b)

	_o9324fa32 = _oe8b2afe5()

	_o7421cd71()


	if visible:
		display_view(_o256e267f())







func select_page(page: int) -> void :
	var entry: Dictionary = _o58a12287(page)


	if entry.is_empty():
		entry = _ob2b12a56()[0]

	_o9370fe2b = entry.page


	_o1b33a5f0()


	for candidate in pages:
		candidate.pane.visible = candidate.page == _o9370fe2b


	title_label.text = entry.title
	focus_entry = entry.entry

	_od03d5cb7()


	if not visible:
		return

	_o4244890f()


	docking_changed.emit()


	route_regions.call_deferred()


func handle_section_left() -> void :
	step_page(-1)


func handle_section_right() -> void :
	step_page(1)







func _o1b80f41c(direction: int) -> bool:


	if _od440e6e4 or _o9370fe2b == Enums.ProfilePage.Customise or _of6b86fa1().size() < 2:
		return false

	step_page(direction)


	if UIManager._o505c358b(focus_entry):
		focus_entry.grab_focus.call_deferred()

	return true




func step_page(delta: int) -> void :
	var stepped: Array[Dictionary] = _of6b86fa1()
	var current_index: int = 0

	for index in stepped.size():

		if stepped[index].page == _o9370fe2b:
			current_index = index

	select_page(stepped[posmod(current_index + delta, stepped.size())].page)



func _of6b86fa1() -> Array[Dictionary]:
	var stepped: Array[Dictionary] = []

	for entry in _ob2b12a56():

		if entry.stepped:
			stepped.append(entry)

	return stepped



func _ob2b12a56() -> Array[Dictionary]:
	var card_pages: Array[Dictionary] = []

	for entry in pages:

		if displaying_others and not entry.others:
			continue

		card_pages.append(entry)

	return card_pages




func _o58a12287(page: int) -> Dictionary:
	for entry in _ob2b12a56():

		if entry.page == page:
			return entry

	return {}



func _o1a8fe8bd() -> int:
	var page: int = int(customise_page._o329bbeee.get("page", ProfileState._o540a2fd7))


	if page < Enums.ProfilePage.Overview or page >= Enums.ProfilePage.size() or page == Enums.ProfilePage.Customise:
		return ProfileState._o540a2fd7

	return page







func _o5961ee23(page: int, control: Control) -> void :
	var header_landing: Control = (edit_button as Control) if page == Enums.ProfilePage.Customise else (page_right_button as Control)
	var landing: Control = control if control != null else header_landing

	for entry in pages:

		if entry.page == page:
			entry.entry = landing


	if _o9370fe2b != page:
		return

	focus_entry = landing


	if visible:
		route_regions.call_deferred()




func _o67871f8a() -> bool:
	return super._o67871f8a() and not displaying_others\
	and (_o9370fe2b == Enums.ProfilePage.Equipment or _o9370fe2b == Enums.ProfilePage.Pets)



func _od03d5cb7() -> void :
	var level: int = _od7b4275b()
	var customising: bool = _o9370fe2b == Enums.ProfilePage.Customise


	_o9e2ef78e.visible = _o9370fe2b == Enums.ProfilePage.Equipment and level > 0
	_o9e2ef78e.text = tr("COMBAT_LEVEL") % level


	_o86b19ff4.visible = _o9370fe2b == Enums.ProfilePage.Badges
	_o86b19ff4.text = tr("PROFILE_BADGE_COUNT") % [badges_page._oe4833ffa(), badges_page._o357f82e2()]

	_of3429dd8()



	_o3e185900.visible = not customising and not _od440e6e4
	page_right_button.visible = not customising and not _od440e6e4


	edit_button.visible = not displaying_others and (customising or _o9370fe2b == Enums.ProfilePage.Overview)
	edit_button.text = "BACK" if customising else "EDIT"



func _of3429dd8() -> void :
	var on_pets: bool = _o9370fe2b == Enums.ProfilePage.Pets and not _od440e6e4
	var own: bool = on_pets and not displaying_others

	_o34758ae6.visible = on_pets
	_o27631c1e.visible = own
	_o5d07ff91.visible = own
	_o0ab7b966.visible = own


	if not on_pets:
		return


	if displaying_others:
		var shown: int = view.get("pets", []).size()

		_o34758ae6.text = tr("PETS_OUT_OTHER_ONE") if shown == 1 else tr("PETS_OUT_OTHER") % shown

		return

	var out: int = ProfilePets._oe4d48b82(StateHub.pets)

	_o34758ae6.text = tr("PETS_OUT_OWN") % [out, StateHub._o1b5342b0]
	_o27631c1e.disabled = StateHub.pets.is_empty()
	_o5d07ff91.disabled = out == 0


func handle_edit_pressed() -> void :

	if _o9370fe2b == Enums.ProfilePage.Customise:
		select_page(Enums.ProfilePage.Overview)

		return

	select_page(Enums.ProfilePage.Customise)


func _obc39b15a() -> void :
	Network.send(Packets.Pet, Opcodes.Pet.Pickup)


func _od7b4275b() -> int:

	if displaying_others:
		return int(view.get("values", {}).get(Enums.ProfileBlock.CombatLevel, 0))

	return combat_level


































func display_view(new_view: Dictionary) -> void :
	view = new_view

	render_look()
	overview_page._oaf7eca61()
	overview_page._o566e8a0d()
	_o0de58b67()
	overview_page._o28f395b6()


	if pets_page.visible:
		pets_page.refresh()

	_od03d5cb7()



func redraw_own_profile() -> void :
	view = _o256e267f()

	render_look()
	overview_page.render_status()
	overview_page._o566e8a0d()
	_o0de58b67()
	_od03d5cb7()


func render_look() -> void :
	var worn: Array = [view.get("frame"), view.get("banner"), view.get("primary"), view.get("accent"), Utils._o778be3cb]


	if worn == _o0091d5aa:
		return

	_o0091d5aa = worn

	look._o85a1bfe5(view)


func _o0de58b67() -> void :
	overview_page._o3ae18b57()
	overview_page._ofa0e72f5()
	overview_page._o0c17a73c()
	badges_page._oeafbabd7()







func _o492fae69(target: String) -> void :
	var identifier: String = target.strip_edges()


	if identifier.is_empty():
		return

	Network.send(Packets.Profile, Opcodes.Profile.Request, {
		"target_string": identifier
	})







func show_loading(target_name: String) -> void :

	displaying_others = true
	_o2b2ab286 = ""
	_o9370fe2b = Enums.ProfilePage.Overview

	_od440e6e4 = true
	_o739fd1d2 = target_name
	_oad2b13d0 += 1

	for candidate in pages:
		candidate.pane.visible = false

	_o929f1e14.visible = true


	loading_name.text = target_name if not target_name.is_empty() else tr("LOADING")
	set_loading_status(tr("LOADING") if not target_name.is_empty() else "")

	title_label.text = "PROFILE_PAGE_OVERVIEW"
	focus_entry = close_button

	_od03d5cb7()
	_o649e76a7()


	if visible:
		docking_changed.emit()

	get_tree().create_timer(_o3d73fad4).timeout.connect(_ofced2643.bind(_oad2b13d0))





func _ofceaf949(message: String) -> void :

	if not _od440e6e4:
		return


	_oad2b13d0 += 1

	stop_loading_pulse()


	if _o739fd1d2.is_empty():
		loading_name.text = message
		set_loading_status("")
	else:
		set_loading_status(message)


func _o1b33a5f0() -> void :

	if not _od440e6e4:
		return

	_od440e6e4 = false
	_o739fd1d2 = ""
	_oad2b13d0 += 1
	_o929f1e14.visible = false

	stop_loading_pulse()
	_od03d5cb7()




func set_loading_status(text: String) -> void :
	loading_status.text = text
	loading_status.visible = not text.is_empty()


func _o649e76a7() -> void :
	stop_loading_pulse()

	loading_tween = create_tween().set_loops()
	loading_tween.tween_property(_o07b092e7, "modulate:a", _o7b9af2eb, _of76eeaaa)
	loading_tween.parallel().tween_property(_o755dcbd6, "modulate:a", _o7b9af2eb, _of76eeaaa)
	loading_tween.tween_property(_o07b092e7, "modulate:a", 1.0, _of76eeaaa)
	loading_tween.parallel().tween_property(_o755dcbd6, "modulate:a", 1.0, _of76eeaaa)


func stop_loading_pulse() -> void :

	if loading_tween:
		loading_tween.kill()
		loading_tween = null

	_o07b092e7.modulate.a = 1.0
	_o755dcbd6.modulate.a = 1.0




func _ofced2643(request: int) -> void :

	if request != _oad2b13d0 or not _od440e6e4:
		return

	Log.warning("No profile view arrived within %d seconds; showing the failure state." % int(_o3d73fad4), "Profile")

	_ofceaf949(tr(_oecfaae3e))






func _occac88a3(other_view: Dictionary) -> void :
	var slots: Array[Dictionary] = equipment_page._o8f7d8430(other_view.get("equipment", []))
	var skill_block: Dictionary = other_view.get("skills", {})


	pets_page.selected_id = PetHandler._o45c397c3

	equipment_page.update(slots, other_view.get("appearance", {}))
	_o36e19c63(str(other_view.get("display_name", "")), int(other_view.get("account_type", 0)), 
		int(other_view.get("rank", 0)), equipment_page._oeaf9d9fa(slots), skill_block.get("skills", []))
	display_view(other_view)

	other_card_shown.emit()




func _o6763a84f() -> void :

	if Modules.USERNAME.is_empty():
		return

	awaiting_own_values = true

	_o492fae69(Modules.USERNAME)






func _o55885839(own_view: Dictionary) -> bool:

	if not awaiting_own_values:
		return false

	awaiting_own_values = false
	own_values.merge(own_view.get("values", {}), true)


	if displaying_others:
		return true

	view = _o256e267f()

	overview_page._o566e8a0d()

	return true






func _od94d9015(own_view: Dictionary) -> void :
	own_values.merge(own_view.get("values", {}), true)


	if displaying_others:
		restore_own_view()

	select_page(Enums.ProfilePage.Overview)
	display_view(_o256e267f())



func _o256e267f() -> Dictionary:

	var values: Dictionary = own_values.duplicate()
	var skill_state: SkillsState = StateHub.skills
	var guild_state: GuildState = StateHub.guild


	if skill_state.total_level > 0:
		values[Enums.ProfileBlock.TotalLevel] = skill_state.total_level
		values[Enums.ProfileBlock.CombatLevel] = skill_state.combat_level


	values[Enums.ProfileBlock.Guild] = guild_state.name if guild_state.in_guild else ""


	if not statistics.is_empty():
		values[Enums.ProfileBlock.Playtime] = int(statistics.get("time_played", 0))
		values[Enums.ProfileBlock.MemberSince] = int(statistics.get("created_at", 0))
		values[Enums.ProfileBlock.PvpRecord] = [int(statistics.get("pvp_kills", 0)), int(statistics.get("pvp_deaths", 0))]

	var own_view: Dictionary = {
		"own": true, 
		"display_name": Modules.DISPLAY_NAME, 
		"online": true, 
		"world": Modules._o883cb6b7, 
		"account_type": StateHub.player.account_type, 
		"rank": StateHub.player.rank, 
		"guild": get_own_guild(), 
		"values": values, 
		"equipment": StateHub.equipment.slots, 
		"appearance": StateHub.player.appearance
	}


	if customise_page._o83a3a79c():
		own_view.merge(_o6c539f86(), true)

	return own_view



func _o6c539f86() -> Dictionary:
	var loadout: Dictionary = customise_page._o329bbeee
	var badges: Array = customise_page._o06c5222f()
	var fields: Dictionary = {
		"badges": badges, 
		"progress": StateHub.profile.progress, 
		"icons": BadgeText._oad1647cd(badges, loadout.get("icons", []), bool(loadout.get("accountIcon", false)), 
			int(customise_page._o58c5f2e2().get("icons", 0)))
	}

	for field in _oe789d236:

		if loadout.has(field):
			fields[field] = loadout[field]

	return fields





func _o7421cd71() -> void :
	customise_page._o7ad098da()

	_o5961ee23(Enums.ProfilePage.Customise, customise_page._o2616622a())


	if not visible:
		pending_customise_refresh = true

		select_page(_o1a8fe8bd())

		return

	refresh_customise()


	if not displaying_others:
		redraw_own_profile()


	_ofe04de95()





func _o57a69efe() -> void :

	if not visible:
		pending_customise_refresh = true

		return

	refresh_customise()


	if displaying_others:
		render_look()
		_o0de58b67()
		_od03d5cb7()

	else:
		redraw_own_profile()

	_oe5247f8e()




func _oe5247f8e() -> void :
	for picker in [_o5dc4e4aa, _o05c8a833]:

		if not picker.visible:
			continue

		picker._oe5c9c521()
		picker.refresh()

		_o068b0d11[picker] = picker._o2616622a()


	if badge_picker.visible:
		badge_picker.build_grid()
		badge_picker.refresh()

		_o275001b1()


	if colour_picker.visible:
		handle_colour_previewed(colour_picker.channels.colour)



func get_own_guild() -> Dictionary:
	var guild_state: GuildState = StateHub.guild


	if not guild_state.in_guild:
		return {}


	if not guild_state.members.has(Modules.USERNAME):
		return {"name": guild_state.name}

	var rank: int = guild_state.viewer_rank()

	return {"name": guild_state.name, "rank": rank, "rank_name": guild_state._o4a230be5(rank)}





func _o3dce6ff2(info: Dictionary) -> void :
	statistics = info


	if visible and not displaying_others:
		view = _o256e267f()

		overview_page._o566e8a0d()




func _o5283490a(epoch_seconds: int) -> String:
	var date: Dictionary = Time.get_datetime_dict_from_unix_time(epoch_seconds)

	return str(date.day) + " " + tr(months[date.month - 1]) + " " + str(date.year)







func _occfabd7e(info: Dictionary) -> String:
	var kind: int = int(info.get("kind", Enums.UnlockKind.Badge))
	var unlocked_name: String = _ob821bde3(kind, str(info.get("key", "")), int(info.get("tier", 0)))
	var banner_text: String = tr(_od018e2d4.get(kind, _od018e2d4[Enums.UnlockKind.Badge]))


	if not unlocked_name.is_empty():
		banner_text += "\n" + unlocked_name

	return banner_text






func _ob821bde3(kind: int, key: String, tier: int) -> String:
	match kind:

		Enums.UnlockKind.Badge:
			var family: Dictionary = BadgeText._o64a901df(key)


			if family.is_empty():
				return ""

			return BadgeText._o0b1c691b(family, BadgeText._o5e1bed2e(family, tier))


		Enums.UnlockKind.Frame:
			return tr(str(Utils.profile_definitions.get("frames", {}).get(key, {}).get("name", "")))


		Enums.UnlockKind.Banner:
			return tr(str(Utils.profile_definitions.get("banners", {}).get(key, {}).get("name", "")))

	return ""






func _offaca9fd(info: Dictionary) -> void :
	var key: String = str(info.get("key", ""))

	_o4244890f()



	if int(info.get("kind", -1)) != Enums.UnlockKind.Badge or _o1e25dfe3\
	or not _oa1c7b390() or not BadgeText._oc98e1f64(BadgeText._o64a901df(key)):
		return

	icon_question = key

	_ofe04de95()


func _o4244890f() -> void :

	if visible and not displaying_others and _o9370fe2b == Enums.ProfilePage.Badges:
		StateHub.profile._oaaf424f2()



func _oa1c7b390() -> bool:
	var loadout: Dictionary = customise_page._o329bbeee

	return customise_page._o83a3a79c() and not bool(loadout.get("askedIcons", false))\
	and loadout.get("icons", []).is_empty() and customise_page._od6a47037() >= Enums.SubscriptionTier.TierOne



func _ofe04de95() -> void :

	if icon_question.is_empty():
		return


	if not _oa1c7b390():
		icon_question = ""

		return


	if not visible or displaying_others or notification_popup.visible or _o1e25dfe3:
		return

	var entry: Dictionary = BadgeText._o3968c4c1(customise_page._o06c5222f(), icon_question)


	if entry.is_empty():
		return

	var family: Dictionary = BadgeText._o64a901df(icon_question)
	var tier_name: String = BadgeText._o0b1c691b(family, BadgeText._o5e1bed2e(family, int(entry.get("tier", 0))))

	ask_confirmation(tr("PROFILE_ASK_ICON") % tier_name, _o3e5e8c2f.bind(icon_question), 
		"PROFILE_ASK_ICON_YES", "PROFILE_ASK_ICON_NO")

	_o1e25dfe3 = true




func _o3e5e8c2f(family: String) -> void :
	answer_icon_question({"icons": [family]})




func _o806562b0() -> void :
	super._o806562b0()

	_o8193352c.call_deferred()


func _o8193352c() -> void :

	if icon_question.is_empty() or not _o1e25dfe3:
		return

	answer_icon_question({})





func answer_icon_question(changes: Dictionary) -> void :
	icon_question = ""

	changes["askedIcons"] = true

	customise_page.commit(changes)





func _o99071152() -> void :
	customise_page.frame_requested.connect(_obf59829d.bind(_o5dc4e4aa))
	customise_page.banner_requested.connect(_obf59829d.bind(_o05c8a833))
	customise_page.colour_requested.connect(_o5b6b8312)
	customise_page.icons_requested.connect(_o268b1036)
	customise_page.featured_requested.connect(_o8c9b9294)
	customise_page.board_requested.connect(_o4f7ee144)
	customise_page.saved.connect(_ode426d47)
	customise_page.refused.connect(_o038693a4)

	_o5dc4e4aa.accepted.connect(_o076ff2d6.bind(_o5dc4e4aa))
	_o05c8a833.accepted.connect(_o076ff2d6.bind(_o05c8a833))
	badge_picker.accepted.connect(_o8fbadc21)
	badge_picker.membership_requested.connect(_oc1b00fa0)
	board_picker.accepted.connect(_o7b2416a6)
	colour_picker.accepted.connect(_oa36ec66f)
	colour_picker.declined.connect(_of86cc228)
	colour_picker.previewed.connect(handle_colour_previewed)
	colour_picker.membership_requested.connect(_oc1b00fa0)


	for plate in colour_picker.channels.get_children():
		(plate as Control).size_flags_vertical = Control.SIZE_EXPAND_FILL




func _of0d4bb4b() -> void :
	var identity: Array = _oe8b2afe5()


	if identity == _o9324fa32:
		return

	_o9324fa32 = identity


	if not visible:
		pending_customise_refresh = true

		return

	refresh_customise()


	if displaying_others:
		return

	view = _o256e267f()

	overview_page._oaf7eca61()
	equipment_page.refresh_sheet_labels()


func _oe8b2afe5() -> Array:
	return [StateHub.player.account_type, StateHub.player.rank, StateHub.player.membership_expiration]


func refresh_customise() -> void :
	pending_customise_refresh = false

	customise_page.refresh()





func submit_loadout(loadout: Dictionary) -> void :
	loadout_submitted.emit(loadout)




func _ode426d47(loadout: Dictionary) -> void :
	submit_loadout(loadout)

	redraw_own_profile()




func _o038693a4(message: String) -> void :
	show_notification(tr(message))






func _o18ba81da() -> bool:
	for picker in [board_picker, badge_picker]:

		if picker.visible and picker._odf257bec():
			return true


	if pets_page.formation_popup.visible and pets_page.formation_popup._o66dfe59c():
		return true


	if super._o18ba81da():
		return true


	if _o9370fe2b == Enums.ProfilePage.Customise:
		select_page(Enums.ProfilePage.Overview)


		if UIManager._o505c358b(edit_button):
			edit_button.grab_focus.call_deferred()

		return true

	return false



func _oe7810e8c() -> void :
	for popup in popups:
		(popup as MenuPopup).close()




func _obf59829d(picker: LookPickerPopup) -> void :
	picker._o6796efb9(customise_page._o329bbeee, customise_page._o5761b180(picker.get_kind()), Modules.DISPLAY_NAME)


	_o068b0d11[picker] = picker._o2616622a()




func _o076ff2d6(picker: LookPickerPopup) -> void :

	if customise_page.commit({picker.field: picker.get_selected()}):
		picker.close()


func _o268b1036() -> void :
	badge_picker._o4f77221b(customise_page._o06c5222f(), customise_page._o329bbeee, customise_page._o58c5f2e2(), 
		customise_page._od6a47037(), Modules.DISPLAY_NAME)

	_o275001b1()


func _o8c9b9294() -> void :
	badge_picker._o936868f1(customise_page._o06c5222f(), customise_page._o329bbeee, customise_page._o58c5f2e2(), 
		Modules.DISPLAY_NAME)

	_o275001b1()


func _o275001b1() -> void :
	bind_grid_neighbours(badge_picker.grid.get_child_count(), badge_picker.grid)

	_o068b0d11[badge_picker] = badge_picker._o2616622a()


func _o8fbadc21() -> void :
	var field: String = "icons" if badge_picker.for_icons else "featured"


	if customise_page.commit({field: badge_picker._oe94f384b()}):
		badge_picker.close()


func _o4f7ee144() -> void :
	board_picker._of2188791(customise_page._o329bbeee.get("board", ProfileOverview._oe49dc0c4), 
		int(customise_page._o58c5f2e2().get("board", 0)), ProfileOverview._o588be57f)

	_o068b0d11[board_picker] = board_picker._o2616622a()


func _o7b2416a6() -> void :

	if customise_page.commit({"board": board_picker._o91722125()}):
		board_picker.close()





func _o5b6b8312(field: String) -> void :
	colour_field = field

	colour_picker.set_title("PROFILE_PRIMARY" if field == "primary" else "PROFILE_ACCENT")
	colour_picker._o1b55d365(Modules._o09c07747)
	colour_picker._od582a82b(customise_page._o4513696d())


	colour_picker.channels._o286b5a06(true, 1)

	_o8531cbe7.display(customise_page._o329bbeee, Modules.DISPLAY_NAME)
	colour_picker._oe7e49a83(Utils._o422308ac(customise_page._o57111ce7(field)))


	bind_grid_neighbours(colour_picker.presets_grid.get_child_count(), colour_picker.presets_grid)

	_o068b0d11[colour_picker] = colour_picker.presets_grid.get_child(0)




func handle_colour_previewed(colour: Color) -> void :
	var loadout: Dictionary = customise_page._o329bbeee
	var frame_key: String = str(loadout.get("frame", ProfileLook._o616c4e37))
	var banner_key: String = str(loadout.get("banner", ProfileLook._o616c4e37))
	var mixed: int = Utils._o7b2b31b3(colour)


	var primary: int = mixed if colour_field == "primary" else customise_page._o57111ce7("primary")
	var accent: int = mixed if colour_field == "accent" else customise_page._o57111ce7("accent")

	_o8531cbe7._o5d4b1c5a(frame_key, banner_key, primary, accent)
	look.apply(frame_key, banner_key, primary, accent)


	_o0091d5aa.clear()


func _oa36ec66f() -> void :

	if customise_page.commit({colour_field: Utils._o7b2b31b3(colour_picker.channels.colour)}):
		colour_picker.close()


func _of86cc228() -> void :
	render_look()



func _oc1b00fa0() -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	game.interface.toggle("in_app_store")






func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory









func _ob80d8660(index: int, _count: int = 1) -> void :


	if displaying_others:
		return


	if _o9370fe2b == Enums.ProfilePage.Pets:
		pets_page._ob80d8660(index)

		return


	if inventory == null or index < 0 or index >= inventory.grid.get_child_count():
		return

	var slot: SlotElement = inventory.grid.get_child(index) as SlotElement


	if slot == null or not slot._o44bd966e:
		return

	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Select, {
		"type_byte" = Modules.ContainerType.Inventory, 
		"fromContainer_byte" = Modules.ContainerType.Inventory, 
		"toContainer_byte" = Modules.ContainerType.Inventory, 
		"fromIndex_short" = index, 
		"toIndex_short" = -1, 
		"action_string" = Modules._oa5ebe96e.Equip
	})




func _oaa186ab5(new_combat_level: int) -> void :
	combat_level = new_combat_level

	_od03d5cb7()





func refresh_from_state() -> void :

	if displaying_others:
		return




	if not visible:
		pending_refresh = true

		return

	rebuild_sheet()

	view = _o256e267f()

	overview_page._o28f395b6()


func rebuild_sheet() -> void :
	pending_refresh = false

	equipment_page.update(StateHub.equipment.slots, StateHub.player.appearance)
	equipment_page._oa772af1c(StateHub.equipment.active_sets)



func _o4703e286() -> void :
	equipment_page._o17f3ef87()


	if pending_refresh:
		rebuild_sheet()

	equipment_page.refresh_sheet_labels()
	display_view(_o256e267f())
	_o6763a84f()





func _o6724214b(id: int) -> void :
	show_own_card()

	pets_page.select_pet(id)

	select_page(Enums.ProfilePage.Pets)



func show_own_card() -> void :

	if not displaying_others:
		return

	restore_own_view()
	select_page(_o1a8fe8bd())
	_o4703e286()




func restore_own_view() -> void :

	if displaying_others:
		request_update.emit()
		pending_refresh = true

	_o2b2ab286 = ""
	displaying_others = false
	_o8c2aadb2 = Enums.ProfilePage.Overview

	equipment_page._o108db5bc()
	_od03d5cb7()





func _o36e19c63(player_name: String, other_account_type: int, other_rank: int, other_total_weight: float, skills_list: Array) -> void :
	displaying_others = true


	select_page(_o8c2aadb2)

	_o8c2aadb2 = Enums.ProfilePage.Overview

	equipment_page._obe24d645(player_name, other_account_type, other_rank, other_total_weight, skills_list)


	_od03d5cb7()



func handle_visibility_changed() -> void :

	if not is_ready:
		return



	if not visible:
		awaiting_own_values = false


		if _od440e6e4:
			loading_abandoned.emit()

		_oe7810e8c()
		restore_own_view()
		select_page(_o1a8fe8bd())

		return



	if pending_customise_refresh:
		refresh_customise()


	if displaying_others:
		return

	_o4703e286()


	_o4244890f()
	_ofe04de95()
