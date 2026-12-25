class_name ProfileCustomise

extends NinePatchRect













@onready var scroll: ScrollContainer = $"Scroll"
@onready var _oa86bfa5c: Label = $"Waiting"




@onready var frame_button: Button = $"Scroll/List/Look Group/Body/List/Frame/Button"
@onready var banner_button: Button = $"Scroll/List/Look Group/Body/List/Banner/Button"


@onready var _o4968e7ca: Label = $"Scroll/List/Look Group/Body/List/Primary Colour/Value"
@onready var _ofde6bd69: GuildColourButton = $"Scroll/List/Look Group/Body/List/Primary Colour/Swatch"
@onready var _oa1457252: Label = $"Scroll/List/Look Group/Body/List/Accent Colour/Value"
@onready var _o966d09a1: GuildColourButton = $"Scroll/List/Look Group/Body/List/Accent Colour/Swatch"




@onready var _o5d075da4: Tooltip = $"Scroll/List/Name Icons Group/Body/List/Account Icon"
@onready var _o3d899991: Checkmark = $"Scroll/List/Name Icons Group/Body/List/Account Icon/CheckBox"


@onready var _odaa64fd9: Button = $"Scroll/List/Name Icons Group/Body/List/Icons/Button"




@onready var _oed4ecbe5: Button = $"Scroll/List/Showcase Group/Body/List/Featured/Button"
@onready var board_button: Button = $"Scroll/List/Showcase Group/Body/List/Board/Button"


@onready var privacy_dropdown: OptionButton = $"Scroll/List/Showcase Group/Body/List/Privacy/Dropdown"


@onready var page_dropdown: OptionButton = $"Scroll/List/Showcase Group/Body/List/Opening Page/Dropdown"







var _o329bbeee: Dictionary = {}


var _oda1e182b: int = -1






const _oaaf5f284: Array[String] = ["icons", "featured"]



const _o64b657bb: int = 16777215







signal frame_requested
signal banner_requested
signal colour_requested(field: String)
signal icons_requested
signal featured_requested
signal board_requested


signal saved(loadout: Dictionary)




signal refused(message: String)






func _ready() -> void :
	frame_button.pressed.connect(frame_requested.emit)
	banner_button.pressed.connect(banner_requested.emit)
	_ofde6bd69.pressed.connect(colour_requested.emit.bind("primary"))
	_o966d09a1.pressed.connect(colour_requested.emit.bind("accent"))
	_o3d899991.toggled.connect(_o8465d867)
	_odaa64fd9.pressed.connect(icons_requested.emit)
	_oed4ecbe5.pressed.connect(featured_requested.emit)
	board_button.pressed.connect(board_requested.emit)
	privacy_dropdown.item_selected.connect(handle_privacy_selected)
	page_dropdown.item_selected.connect(_o645d2462)

	_o7ad098da()
	refresh()





func _o7ad098da() -> void :
	var state: ProfileState = StateHub.profile


	if _oda1e182b == state._o2119fd5e:
		return

	_oda1e182b = state._o2119fd5e
	_o329bbeee = state.loadout.duplicate(true)


func _o83a3a79c() -> bool:
	return StateHub.profile._o83a3a79c()


func _o06c5222f() -> Array:
	return StateHub.profile.badges


func _o58c5f2e2() -> Dictionary:
	return StateHub.profile.caps


func _od6a47037() -> int:
	return StateHub.profile.tier



func _o4513696d() -> bool:
	return _od6a47037() > 0




func _o5761b180(kind: String) -> Array:

	return StateHub.profile.frames if kind == "frames" else StateHub.profile.banners






func _o57111ce7(field: String) -> int:
	var preset: int = ProfileLook._oe32934c8 if field == "primary" else ProfileLook._o4d239920

	return int(_o329bbeee.get(field, ProfileLook._ob01b1325(preset)))


func _o2616622a() -> Control:
	return frame_button if _o83a3a79c() else null






func commit(changes: Dictionary) -> bool:
	var candidate: Dictionary = _o329bbeee.duplicate(true)

	candidate.merge(changes, true)
	candidate = _odbe4bb41(candidate)

	var message: String = _of86840e3(candidate)


	if not message.is_empty():
		refresh()
		refused.emit(message)

		return false


	if candidate == _o329bbeee:
		return true

	_o329bbeee = candidate

	refresh()
	saved.emit(_o329bbeee.duplicate(true))

	return true





func _odbe4bb41(loadout: Dictionary) -> Dictionary:
	var submittable: Dictionary = loadout.duplicate(true)
	var badges: Array = _o06c5222f()


	if submittable.has("accountIcon") and not Utils._o45465ffb(StateHub.player.account_type):
		submittable["accountIcon"] = false

	for field in _oaaf5f284:
		var kept: Array[String] = []

		for key in submittable.get(field, []):
			var held: bool = not BadgeText._o3968c4c1(badges, str(key)).is_empty()


			if held and (field != "icons" or BadgeText._oc98e1f64(BadgeText._o64a901df(str(key)))):
				kept.append(str(key))


		if submittable.has(field):
			submittable[field] = kept

	return submittable






func _of86840e3(loadout: Dictionary) -> String:
	var caps: Dictionary = _o58c5f2e2()
	var worn: Dictionary = StateHub.profile.loadout
	var icons: Array = loadout.get("icons", [])
	var featured: Array = loadout.get("featured", [])
	var board: Array = loadout.get("board", [])
	var privacy: int = int(loadout.get("privacy", Enums.ProfilePrivacy.Everyone))
	var page: int = int(loadout.get("page", ProfileState._o540a2fd7))


	if _o731b076d(icons) or _o731b076d(featured) or _o731b076d(board):
		return "PROFILE_SAVE_INVALID"


	if icons.size() > int(caps.get("storedIcons", 0)) or featured.size() > int(caps.get("featured", 0))\
	or board.size() > int(caps.get("board", 0)):
		return "PROFILE_SAVE_INVALID"


	if privacy < 0 or privacy >= Enums.ProfilePrivacy.size():
		return "PROFILE_SAVE_INVALID"


	if page < Enums.ProfilePage.Overview or page >= Enums.ProfilePage.size() or page == Enums.ProfilePage.Customise:
		return "PROFILE_SAVE_INVALID"

	for block in board:

		if int(block) < 0 or int(block) >= Enums.ProfileBlock.size():
			return "PROFILE_SAVE_INVALID"

	for key in icons + featured:

		if BadgeText._o3968c4c1(_o06c5222f(), str(key)).is_empty():
			return "PROFILE_SAVE_NOT_HELD"

	for key in icons:

		if not BadgeText._oc98e1f64(BadgeText._o64a901df(str(key))):
			return "misc:PROFILE_BADGE_NOT_NAME_ICON"


	if not str(loadout.get("frame", ProfileLook._o616c4e37)) in _o5761b180("frames")\
	or not str(loadout.get("banner", ProfileLook._o616c4e37)) in _o5761b180("banners"):
		return "PROFILE_SAVE_NOT_OWNED"

	for field in ["primary", "accent"]:

		if loadout.has(field) and not _oe21b7a12(int(loadout[field]), int(worn.get(field, loadout[field]))):
			return "PROFILE_COLOUR_MEMBERSHIP"


	if bool(loadout.get("accountIcon", false)) and not Utils._o45465ffb(StateHub.player.account_type):
		return "PROFILE_SAVE_INVALID"

	return ""






func _oe21b7a12(colour: int, worn: int) -> bool:
	return colour == worn or _o4513696d() or _oaf1be13d(colour)




static func _oaf1be13d(colour: int) -> bool:
	for preset in Modules._o09c07747:

		if Utils._o7b2b31b3(preset) & _o64b657bb == colour & _o64b657bb:
			return true

	return false




static func _o731b076d(values: Array) -> bool:
	var seen: Array = []

	for value in values:

		if value in seen:
			return true

		seen.append(value)

	return false


func refresh() -> void :

	scroll.visible = _o83a3a79c()
	_oa86bfa5c.visible = not _o83a3a79c()


	if not _o83a3a79c():
		return

	_od173c2ad()
	_o96383d98()
	_o9c5d5c17()


func _od173c2ad() -> void :
	var frame_key: String = str(_o329bbeee.get("frame", ProfileLook._o616c4e37))
	var banner_key: String = str(_o329bbeee.get("banner", ProfileLook._o616c4e37))

	frame_button.text = tr(str(ProfileLook._oa2d2261a("frames", frame_key).get("name", frame_key)))
	banner_button.text = tr(str(ProfileLook._oa2d2261a("banners", banner_key).get("name", banner_key)))

	refresh_colour(_o4968e7ca, _ofde6bd69, _o57111ce7("primary"))
	refresh_colour(_oa1457252, _o966d09a1, _o57111ce7("accent"))






func refresh_colour(value: Label, swatch: GuildColourButton, packed: int) -> void :
	var colour: Color = Utils._o422308ac(packed)

	value.text = "#" + colour.to_html(false).to_upper()
	swatch.set_colour(colour)


func _o96383d98() -> void :
	var ironman: bool = Utils._o45465ffb(StateHub.player.account_type)
	var caps: Dictionary = _o58c5f2e2()
	var active: Array[String] = BadgeText._oa6c2bd90(_o06c5222f(), _o329bbeee.get("icons", []), int(caps.get("icons", 0)))

	_o3d899991.disabled = not ironman
	_o3d899991.set_pressed_no_signal(ironman and bool(_o329bbeee.get("accountIcon", false)))
	_o3d899991.refresh_texture()


	_o5d075da4.set_text("PROFILE_ACCOUNT_ICON_TOOLTIP" if ironman else "PROFILE_ACCOUNT_ICON_NORMAL_TOOLTIP")

	_odaa64fd9.text = tr("PROFILE_ICONS_ACTIVE") % [active.size(), int(caps.get("storedIcons", 0))]



func _o9c5d5c17() -> void :
	var caps: Dictionary = _o58c5f2e2()
	var pinned: int = 0

	for key in _o329bbeee.get("featured", []):

		if not BadgeText._o3968c4c1(_o06c5222f(), str(key)).is_empty():
			pinned += 1

	_oed4ecbe5.text = tr("PROFILE_PICKED") % [pinned, int(caps.get("featured", 0))]
	board_button.text = tr("PROFILE_PICKED") % [_o329bbeee.get("board", []).size(), int(caps.get("board", 0))]

	privacy_dropdown.select(privacy_dropdown.get_item_index(int(_o329bbeee.get("privacy", Enums.ProfilePrivacy.Everyone))))
	page_dropdown.select(page_dropdown.get_item_index(int(_o329bbeee.get("page", ProfileState._o540a2fd7))))




func _o8465d867(shown: bool) -> void :
	commit({"accountIcon": shown})




func handle_privacy_selected(index: int) -> void :
	commit({"privacy": privacy_dropdown.get_item_id(index)})




func _o645d2462(index: int) -> void :
	commit({"page": page_dropdown.get_item_id(index)})
