extends GutTest



























var profile: Profile


var saved_fade_duration: float = 0.0


var saved_definitions: Dictionary = {}


var _o26fdac4a: int = 0


var grey: int = 0
var teal: int = 0






const _o11c8df74: String = "res://scenes/gui/elements/profile.tscn"
const _ofe7583ab: String = "res://resources/profile/profile_mini_card.tscn"



const FAMILIES: Dictionary = {
	"test_ladder": {
		"name": "Test Angler", "description": "Lands fish for the test.", "category": "fishing", 
		"source": "stat", "slot": "chosen", 
		"tiers": [
			{"icon": "interface/badges/wild_fishing_quantity/quantity_1", "milestone": {"stat": "wild_fish_caught", "minimum": 1}}, 
			{"icon": "interface/badges/wild_fishing_quantity/quantity_2", "milestone": {"stat": "wild_fish_caught", "minimum": 10}}, 
			{"icon": "interface/badges/wild_fishing_quantity/quantity_3", "milestone": {"stat": "wild_fish_caught", "minimum": 25}}
		]
	}, 
	"test_member": {
		"name": "Test Supporter", "description": "Supports the test.", "category": "community", 
		"source": "rank", "slot": "chosen", 
		"tiers": [
			{"icon": "sprites/crowns/tier1", "name": "Test Tier One", "value": ["TIER_ONE"]}, 
			{"icon": "sprites/crowns/tier2", "name": "Test Tier Two", "value": ["TIER_TWO"]}
		]
	}, 
	"test_given": {
		"name": "Test Artist", "description": "Draws for the test.", "category": "community", 
		"source": "rank", "slot": "chosen", 
		"tiers": [{"icon": "sprites/crowns/artist", "value": ["ARTIST"]}]
	}, 
	"test_account": {
		"name": "Test Account", "description": "Plays a test mode.", "category": "identity", 
		"source": "account_type", "slot": "account", 
		"tiers": [{"icon": "sprites/crowns/ironman", "name": "Test Ironman", "value": ["IRONMAN"]}]
	}, 
	"test_staff": {
		"name": "Test Staff", "description": "Runs the test.", "category": "identity", 
		"source": "rank", "slot": "staff", 
		"tiers": [{"icon": "sprites/crowns/moderator", "name": "Test Moderator", "value": ["MODERATOR"]}]
	}, 
	"test_quiet": {
		"name": "Test Quiet", "description": "Kept off chat.", "category": "events", 
		"source": "grant", "slot": "chosen", "chat": false, 
		"tiers": [{"icon": "interface/badges/one-offs/valentines_2026"}]
	}
}


const FRAMES: Dictionary = {
	"default": {
		"name": "Test Classic", "source": "default", "texture": "slices/dialog_normal.png", 
		"patchMargin": [8, 8, 8, 8], "inset": [6, 6, 6, 6], "stretch": "tile", "tint": "none"
	}, 
	"test_gilded": {
		"name": "Test Gilded", "source": "stat", "milestone": {"stat": "total_level", "minimum": 1000}, 
		"texture": "slices/dialog_bright.png", "patchMargin": [26, 26, 26, 26], "inset": [7, 11, 7, 9], 
		"stretch": "stretch", "tint": "banner"
	}
}


const _o9c9f7db5: Dictionary = {
	"default": {"name": "Test Plain", "source": "default", "tint": "gradient"}, 
	"test_ribbon": {"name": "Test Ribbon", "source": "grant", "texture": "slices/text-container-special.png", "tint": "none"}
}


const CUSTOM: int = 2148676694








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration



func _o7594f807() -> void :
	saved_definitions = Utils.profile_definitions.duplicate(true)
	Utils.profile_definitions["badges"] = FAMILIES.duplicate(true)
	Utils.profile_definitions["frames"] = FRAMES.duplicate(true)
	Utils.profile_definitions["banners"] = _o9c9f7db5.duplicate(true)
	Utils._o778be3cb += 1

	_o26fdac4a = StateHub.player.account_type
	StateHub.player.account_type = Enums.AccountType.Ironman
	StateHub.profile.clear()

	grey = ProfileLook._ob01b1325(ProfileLook._oe32934c8)
	teal = Utils._o7b2b31b3(Modules._o09c07747[7])

	var host: Control = Control.new()

	host.size = Vector2(800, 450)

	add_child_autofree(host)

	profile = (load(_o11c8df74) as PackedScene).instantiate() as Profile

	host.add_child(profile)


func _o8d502f94() -> void :
	Utils.profile_definitions.clear()
	Utils.profile_definitions.merge(saved_definitions)
	Utils._o778be3cb += 1

	StateHub.profile.clear()
	StateHub.player.account_type = _o26fdac4a


	await wait_process_frames(1)




func receive_state(state: Dictionary) -> void :
	StateHub.profile.apply_state(state)




func set_account_type(type: int) -> void :
	StateHub.player.apply({"account_type": type})





func held(family: String, tier: int) -> Dictionary:
	return {"family": family, "tier": tier, "completed": 0}





func _o6f333eea(tier: int = 2) -> Dictionary:
	return {
		"badges": [
			held("test_ladder", 2), held("test_member", 1), held("test_given", 0), held("test_account", 0), 
			held("test_staff", 0), held("test_quiet", 0)
		], 
		"progress": {}, 
		"frames": ["default"], 
		"banners": ["default", "test_ribbon"], 
		"loadout": {
			"icons": ["test_member", "test_ladder", "test_given"], "accountIcon": true, "featured": ["test_ladder"], 
			"frame": "default", "banner": "default", "primary": grey, "accent": teal, "board": [0, 2, 4, 5], 
			"privacy": Enums.ProfilePrivacy.Everyone, "askedIcons": false
		}, 
		"caps": {"icons": tier, "storedIcons": 3, "featured": 3, "board": 4}, 
		"tier": tier
	}


func _o5a670098() -> Dictionary:
	return get_signal_parameters(profile, "loadout_submitted")[0]




func _o2ab1f0b2(key: String) -> BadgeSlotElement:
	for slot in profile.badge_picker.grid.get_children():

		if (slot as BadgeSlotElement).family == key:
			return slot

	return null




func get_board_row(block: int) -> ListStaticOrderedCheckboxElement:
	return profile.board_picker.get_row(block)


func _o1f9684fd() -> Array[int]:
	var blocks: Array[int] = []

	for row in profile.board_picker.list.get_children():
		blocks.append(int((row as ListStaticOrderedCheckboxElement).key))

	return blocks




func _ob33acbb6(place: int) -> BadgeSlotElement:
	return profile.badge_picker._o44aa75a4.get_child(place) as BadgeSlotElement


func _odef3218e() -> Array[String]:
	var families: Array[String] = []

	for slot in profile.badge_picker._o44aa75a4.get_children():
		families.append((slot as BadgeSlotElement).family)

	return families




func make_action(action: String) -> InputEventAction:
	var event: InputEventAction = InputEventAction.new()

	event.action = action
	event.pressed = true

	return event





func _oc7d99aaf() -> void :
	profile.select_page(Enums.ProfilePage.Customise)

	assert_true(profile.customise_page._oa86bfa5c.visible, "the plate stands in for the rows")
	assert_false(profile.customise_page.scroll.visible, "with no rows behind it")
	assert_ne(tr("PROFILE_CUSTOMISE_WAITING"), "PROFILE_CUSTOMISE_WAITING", "the plate is real copy")
	assert_eq(profile.focus_entry, profile.edit_button, "a pad lands on Back meanwhile, the stepper being away")

	receive_state(_o6f333eea())

	assert_false(profile.customise_page._oa86bfa5c.visible, "the plate goes once the state arrives")
	assert_true(profile.customise_page.scroll.visible, "and the rows show")
	assert_eq(profile.focus_entry, profile.customise_page.frame_button, "a pad lands on the first row")



func _ofc360514() -> void :
	var page: ProfileCustomise = profile.customise_page

	receive_state(_o6f333eea())

	assert_eq(page.frame_button.text, "Test Classic", "the frame worn")
	assert_eq(page.banner_button.text, "Test Plain", "the banner worn")
	assert_eq(page._o4968e7ca.text, "#" + Utils._o422308ac(grey).to_html(false).to_upper(), "the primary colour")
	assert_eq(page._oa1457252.text, "#11B8AC", "the accent colour")
	assert_false(page._o3d899991.disabled, "an ironman may switch the account badge")
	assert_true(page._o3d899991.button_pressed, "which is on")
	assert_eq(page._odaa64fd9.text, tr("PROFILE_ICONS_ACTIVE") % [2, 3], "two of the three stored picks show on tier two")
	assert_eq(page._oed4ecbe5.text, tr("PROFILE_PICKED") % [1, 3], "one featured badge of three")
	assert_eq(page.board_button.text, tr("PROFILE_PICKED") % [4, 4], "four board blocks of four")
	assert_eq(page.privacy_dropdown.get_selected_id(), Enums.ProfilePrivacy.Everyone, "open to everyone")


func _o304684df() -> void :
	set_account_type(Enums.AccountType.Normal)
	receive_state(_o6f333eea())

	assert_true(profile.customise_page._o3d899991.disabled, "the box is closed")
	assert_false(profile.customise_page._o3d899991.button_pressed, "and off")
	assert_eq(profile.customise_page._o5d075da4.text, "PROFILE_ACCOUNT_ICON_NORMAL_TOOLTIP", "the row says why")



func _o0f115467() -> void :
	var page: ProfileCustomise = profile.customise_page

	receive_state(_o6f333eea())
	set_account_type(Enums.AccountType.Normal)

	assert_true(page._o3d899991.disabled, "a normal account has no account badge, at once")

	profile.hide()
	set_account_type(Enums.AccountType.Ironman)

	assert_true(page._o3d899991.disabled, "a shut card draws nothing")
	assert_true(profile.pending_customise_refresh, "and waits to open")

	profile.open()

	assert_false(page._o3d899991.disabled, "opening draws the row for an ironman")

	profile.hide()
	StateHub.player.emit_changed()

	assert_false(profile.pending_customise_refresh, "a change such as a point of health draws nothing")


func _o743d77fb() -> void :
	receive_state(_o6f333eea())
	profile._o36e19c63("Thessaly", Modules.AccountType.Normal, Modules.Ranks.None, 41, [])

	assert_true(profile._o58a12287(Enums.ProfilePage.Customise).is_empty(), "their card leaves Customise out")




func _oa2d14d49() -> void :
	receive_state(_o6f333eea())
	watch_signals(profile)

	profile.customise_page._o3d899991.button_pressed = false

	assert_signal_emit_count(profile, "loadout_submitted", 1, "switching the account badge sends the loadout")
	assert_false(_o5a670098().accountIcon, "with the badge off")
	assert_eq(_o5a670098().frame, "default", "and every other field as it was")
	assert_false(profile.customise_page._o329bbeee.accountIcon, "the page holds the edit")

	profile.customise_page.privacy_dropdown.select(profile.customise_page.privacy_dropdown.get_item_index(Enums.ProfilePrivacy.Friends))
	profile.customise_page.privacy_dropdown.item_selected.emit(profile.customise_page.privacy_dropdown.selected)

	assert_signal_emit_count(profile, "loadout_submitted", 2, "picking who may see the card sends it again")
	assert_eq(_o5a670098().privacy, Enums.ProfilePrivacy.Friends, "friends only")
	assert_false(_o5a670098().accountIcon, "the earlier edit kept")


func _o153ea72e() -> void :
	var loadout: Dictionary = {"frame": "default"}

	watch_signals(profile)

	profile.submit_loadout(loadout)

	assert_signal_emitted(profile, "loadout_submitted", "the loadout leaves on the signal")
	assert_eq(_o5a670098(), loadout, "as it was handed over")


func _ob5f70d4f() -> void :
	receive_state(_o6f333eea())
	watch_signals(profile)

	assert_true(profile.customise_page.commit({"frame": "default"}), "the same frame is taken")
	assert_signal_not_emitted(profile, "loadout_submitted", "and nothing is sent for it")



func _o9547e357() -> void :
	var page: ProfileCustomise = profile.customise_page

	receive_state(_o6f333eea())
	page.commit({"privacy": Enums.ProfilePrivacy.Friends})

	StateHub.profile.apply({
		"opcode": Opcodes.Profile.Unlock, "kind": Enums.UnlockKind.Frame, "key": "test_gilded", "tier": 0
	})

	assert_eq(int(page._o329bbeee.privacy), Enums.ProfilePrivacy.Friends, "an unlock keeps the edit")
	assert_has(page._o5761b180("frames"), "test_gilded", "while what unlocked is yours at once")

	receive_state(_o6f333eea())

	assert_eq(int(page._o329bbeee.privacy), Enums.ProfilePrivacy.Everyone, "the next state replaces the edit")



func _oebff346b() -> void :
	var state: Dictionary = _o6f333eea()

	state.loadout.icons = ["test_member", "no_longer_held", "test_quiet"]
	state.loadout.featured = ["no_longer_held", "test_quiet"]

	receive_state(state)
	watch_signals(profile)

	profile.customise_page.commit({"privacy": Enums.ProfilePrivacy.OnlyMe})

	assert_eq(_o5a670098().icons, ["test_member"], "the lost pick and the chat-less one leave the icons")
	assert_eq(_o5a670098().featured, ["test_quiet"], "a held chat-less badge may still be featured")


func _oab9359ea() -> void :
	var page: ProfileCustomise = profile.customise_page

	receive_state(_o6f333eea())
	watch_signals(page)
	watch_signals(profile)

	assert_false(page.commit({"board": [0, 0]}), "a block named twice is refused")
	assert_eq(get_signal_parameters(page, "refused")[0], "PROFILE_SAVE_INVALID", "as a loadout that does not fit")

	assert_false(page.commit({"board": [0, 1, 2, 3, 4]}), "a board past the server's size is refused")
	assert_false(page.commit({"board": [Enums.ProfileBlock.size()]}), "a block past the enum is refused")
	assert_false(page.commit({"privacy": Enums.ProfilePrivacy.size()}), "a privacy past the enum is refused")
	assert_eq(page._of86840e3({"icons": ["test_staff"]}), "misc:PROFILE_BADGE_NOT_NAME_ICON", 
		"the staff badge never sits among the picks, in the server's own words")
	assert_eq(page._of86840e3({"featured": ["no_longer_held"]}), "PROFILE_SAVE_NOT_HELD", "nor a badge you do not hold")

	assert_false(page.commit({"frame": "test_gilded"}), "a frame not owned is refused")
	assert_eq(get_signal_parameters(page, "refused")[0], "PROFILE_SAVE_NOT_OWNED", "as not yours yet")

	assert_false(page.commit({"banner": "no_such_banner"}), "a banner not owned is refused too")
	assert_signal_not_emitted(profile, "loadout_submitted", "none of it was sent")
	assert_eq(page._o329bbeee.frame, "default", "and the loadout is as it was")



func _oc553de42() -> void :
	var page: ProfileCustomise = profile.customise_page
	var state: Dictionary = _o6f333eea(0)

	state.loadout.accent = CUSTOM

	receive_state(state)

	assert_true(page.commit({"primary": teal & 2164260863}), "a preset at any intensity is free to everyone")
	assert_true(page.commit({"accent": CUSTOM}), "a custom colour already worn stays")
	assert_false(page.commit({"primary": CUSTOM}), "a new custom colour needs membership")

	receive_state(_o6f333eea(2))

	assert_true(page.commit({"primary": CUSTOM}), "which a member has")

	set_account_type(Enums.AccountType.Normal)
	receive_state(_o6f333eea())
	watch_signals(profile)

	assert_eq(page._of86840e3({"accountIcon": true}), "PROFILE_SAVE_INVALID", "a normal account has no account badge to switch on")
	assert_true(page.commit({"privacy": Enums.ProfilePrivacy.Friends}), "so an edit on its card")
	assert_false(_o5a670098().accountIcon, "goes out with the badge off")


func _od978cf6b() -> void :
	var state: Dictionary = _o6f333eea()

	state.frames = ["default", "test_gilded"]

	receive_state(state)
	profile.customise_page.commit({"frame": "test_gilded"})

	assert_eq(profile.view.frame, "test_gilded", "your card is drawn with the new frame")
	assert_eq(profile.frame.texture, load("res://images/interface/slices/dialog_bright.png"), "and wears it")





func unlock_badge(key: String, tier: int) -> void :
	var info: Dictionary = {"opcode": Opcodes.Profile.Unlock, "kind": Enums.UnlockKind.Badge, "key": key, "tier": tier}

	StateHub.profile.apply(info)
	profile._offaca9fd(info)


func _o144cc4ef() -> Dictionary:
	var state: Dictionary = _o6f333eea(1)

	state.loadout.icons = []

	return state



func _ob62286e7() -> void :
	receive_state(_o144cc4ef())
	profile.show()
	watch_signals(profile)
	unlock_badge("test_ladder", 2)

	assert_true(profile.notification_popup.visible, "the first badge is asked about")

	profile.notification_popup.buttons.decline_button.pressed.emit()

	await wait_process_frames(2)

	assert_signal_emit_count(profile, "loadout_submitted", 1, "No thanks is saved")
	assert_true(_o5a670098().askedIcons, "as the question asked")
	assert_eq(_o5a670098().icons, [], "with nothing beside your name")

	receive_state(_o144cc4ef())
	unlock_badge("test_ladder", 2)

	assert_false(profile.notification_popup.visible, "a state that lost the answer does not ask again")


func _o28f5b20c() -> void :
	receive_state(_o144cc4ef())
	profile.hide()
	unlock_badge("test_ladder", 2)
	unlock_badge("test_given", 0)

	assert_eq(profile.icon_question, "test_given", "the newer unlock replaces the waiting one")

	profile.show()
	profile._ofe04de95()

	assert_true(profile.notification_popup.visible, "and it is asked as the card shows")
	assert_eq(profile.icon_question, "test_given", "about the latest badge")


func _oefff9a1b() -> void :
	receive_state(_o144cc4ef())
	profile.show()
	watch_signals(profile)
	unlock_badge("test_ladder", 2)
	profile.notification_popup.hide()

	await wait_process_frames(2)

	assert_signal_emit_count(profile, "loadout_submitted", 1, "the question put away is saved")
	assert_true(_o5a670098().askedIcons, "as asked")
	assert_eq(profile.icon_question, "", "and nothing waits to ask again")

	profile._o7421cd71()

	assert_false(profile.notification_popup.visible, "the next state does not bring it back")


func _ofaabb9a5() -> void :
	receive_state(_o144cc4ef())
	profile.show()
	watch_signals(profile)
	unlock_badge("test_ladder", 2)
	profile.notification_popup.buttons.accept_button.pressed.emit()

	await wait_process_frames(2)

	assert_signal_emit_count(profile, "loadout_submitted", 1, "the answer is sent once")
	assert_eq(_o5a670098().icons, ["test_ladder"], "with the badge beside your name")
	assert_true(_o5a670098().askedIcons, "and the question asked")





func _o4942a6b7() -> void :
	receive_state(_o6f333eea())
	profile.customise_page.frame_requested.emit()

	var picker: LookPickerPopup = profile._o5dc4e4aa
	var rows: Array[Node] = picker.list.get_children()

	assert_true(picker.visible, "the frame row opens the picker")
	assert_eq(rows.size(), 2, "one row a frame")
	assert_eq((rows[0] as LookEntryElement).key, "default", "yours first")
	assert_false((rows[0] as LookEntryElement).lock_icon.visible, "without a lock")
	assert_true((rows[1] as LookEntryElement).lock_icon.visible, "the one not yours wears a lock")
	assert_eq((rows[1] as LookEntryElement).container.text, BadgeText._o95939139("total_level", 1000), 
		"and says what unlocks it")
	assert_true((rows[0] as LookEntryElement).button_pressed, "the frame worn is the one chosen")
	assert_true(picker.buttons.accept_button.visible, "which can be saved")
	assert_eq(profile._o068b0d11[picker], rows[0], "a pad lands on it")

	picker._o4a538ec2("test_gilded")

	assert_eq(picker.get_selected(), "test_gilded", "a frame not yours can be looked at")
	assert_eq(picker.mini_card.texture, load("res://images/interface/slices/dialog_bright.png"), "on the miniature card")
	assert_eq(picker.detail_status.text, BadgeText._o95939139("total_level", 1000), "with what unlocks it")
	assert_false(picker.buttons.accept_button.visible, "but not saved")


func _o8eaba2b0() -> void :
	var state: Dictionary = _o6f333eea()

	state.frames = ["default", "test_gilded"]

	receive_state(state)
	watch_signals(profile)

	profile.customise_page.frame_requested.emit()
	profile._o5dc4e4aa._o4a538ec2("test_gilded")
	profile._o5dc4e4aa.buttons.accepted.emit()

	assert_eq(_o5a670098().frame, "test_gilded", "the frame is sent")
	assert_false(profile._o5dc4e4aa.visible, "and the picker closes")
	assert_eq(profile.customise_page.frame_button.text, "Test Gilded", "the row names it")


func _o6fb216dc() -> void :
	receive_state(_o6f333eea())
	watch_signals(profile)

	profile.customise_page.banner_requested.emit()

	var picker: LookPickerPopup = profile._o05c8a833

	assert_eq(picker.field, "banner", "the banner picker writes the banner")
	assert_eq(picker.get_kind(), "banners", "from the banners")
	assert_true((picker.list.get_child(1) as LookEntryElement)._o8577f53f.visible, "each row a strip of banner")

	picker._o4a538ec2("test_ribbon")

	assert_eq(picker._oec53590d.text, tr("PROFILE_TINT_NONE"), "a banner left as drawn says your colours leave it")

	picker.buttons.accepted.emit()

	assert_eq(_o5a670098().banner, "test_ribbon", "the banner is sent")





func _o7a3a6ba5() -> void :
	receive_state(_o6f333eea())
	profile.customise_page.icons_requested.emit()

	var picker: BadgePickerPopup = profile.badge_picker

	assert_true(picker.visible, "the icons row opens the picker")
	assert_eq(picker._o826d9d22(), ["test_ladder", "test_member", "test_given"], "the chosen families in case order, the file's")
	assert_null(_o2ab1f0b2("test_staff"), "the staff badge is never offered")
	assert_null(_o2ab1f0b2("test_account"), "nor the account badge")
	assert_null(_o2ab1f0b2("test_quiet"), "nor one kept off chat")
	assert_eq(_odef3218e(), ["test_member", "test_ladder", "test_given"], "the row holds the picks in order")
	assert_eq(picker._o44aa75a4.get_child_count(), 3, "a slot for every pick the server stores")
	assert_false(_ob33acbb6(1).lock_icon.visible, "a pick the tier shows is drawn plain")
	assert_true(_ob33acbb6(2).lock_icon.visible, "one past it waits under a lock")
	assert_eq(_o2ab1f0b2("test_member").texture_normal, _o2ab1f0b2("test_member").texture_pressed, 
		"a picked badge rests on the pressed bed in the grid")
	assert_eq(profile._o068b0d11[picker], picker.grid.get_child(0), "a pad lands on the first badge")



func _o600c8c9d() -> void :
	var state: Dictionary = _o6f333eea()

	state.loadout.icons = ["test_member", "test_ladder", "test_given"]

	receive_state(state)
	profile.customise_page.icons_requested.emit()

	var picker: BadgePickerPopup = profile.badge_picker

	assert_eq(picker.readout_title.text, tr("PROFILE_ICONS_READOUT") % [2, 3, 2], "2 of 3 active on tier 2")
	assert_true(picker.notes_label.visible, "the stored pick past the tier is explained")
	assert_true(picker.notes_label.text.contains(tr("PROFILE_ICON_WAITING") % "Test Artist"), "as waiting for an upgrade")

	state.badges = state.badges.filter( func(entry: Dictionary) -> bool: return entry.family != "test_ladder")
	state.loadout.icons = ["test_member", "test_ladder"]

	receive_state(state)
	profile.customise_page.icons_requested.emit()

	assert_true(picker.notes_label.text.contains(tr("PROFILE_ICON_NOT_HELD") % "Test Angler"), "a pick no longer held goes on save")
	assert_eq(picker._oe94f384b(), ["test_member"], "and is not handed back")


func _o63b54607() -> void :
	var state: Dictionary = _o6f333eea(3)

	state.loadout.icons = []

	receive_state(state)
	profile.customise_page.icons_requested.emit()

	var picker: BadgePickerPopup = profile.badge_picker

	assert_eq(picker.readout_title.text, tr("PROFILE_ICONS_READOUT_NONE") % [3, 3], "nothing picked says what the tier shows")
	assert_eq(_odef3218e(), ["", "", ""], "the row starts empty")

	_o2ab1f0b2("test_ladder").pressed.emit()
	_o2ab1f0b2("test_member").pressed.emit()

	assert_eq(picker._oe94f384b(), ["test_ladder", "test_member"], "each press takes the first empty slot")

	_o2ab1f0b2("test_ladder").pressed.emit()

	assert_eq(picker._oe94f384b(), ["test_member"], "pressed again, a pick comes out")
	assert_eq(_odef3218e(), ["test_member", "", ""], "and the row closes up")
	assert_ne(_o2ab1f0b2("test_ladder").texture_normal, _o2ab1f0b2("test_ladder").texture_pressed, 
		"a badge let go rests on the plain bed")

	state.caps.storedIcons = 1

	receive_state(state)
	profile.customise_page.icons_requested.emit()
	_o2ab1f0b2("test_ladder").pressed.emit()
	_o2ab1f0b2("test_member").pressed.emit()

	assert_eq(picker._oe94f384b(), ["test_ladder"], "a full row takes no more than the server stores")




func _o981903fc() -> void :
	receive_state(_o6f333eea(3))
	profile.customise_page.icons_requested.emit()

	var picker: BadgePickerPopup = profile.badge_picker

	assert_eq(_odef3218e(), ["test_member", "test_ladder", "test_given"], "the stored picks, in order")
	assert_true(_ob33acbb6(0).draggable, "a pick in the row drags")
	assert_true(_ob33acbb6(0)._oc854ee9a, "and a slot takes a drop")
	assert_false(_o2ab1f0b2("test_member")._oc854ee9a, "the grid takes none")

	_ob33acbb6(2).badge_dropped.emit(_ob33acbb6(0))

	assert_eq(picker._oe94f384b(), ["test_given", "test_ladder", "test_member"], "dragged onto another pick, the two swap")

	_ob33acbb6(1).drag_released.emit(false)

	assert_eq(picker._oe94f384b(), ["test_given", "test_member"], "dragged out of the row, a pick is cleared")

	_ob33acbb6(0).badge_dropped.emit(_o2ab1f0b2("test_ladder"))

	assert_eq(picker._oe94f384b(), ["test_ladder", "test_given", "test_member"], "a badge from the grid takes its slot")

	_ob33acbb6(1).drag_released.emit(true)

	assert_eq(picker._oe94f384b().size(), 3, "a pick dropped on a slot stays")

	picker.buttons.accepted.emit()

	assert_eq(profile.customise_page._o329bbeee.icons, ["test_ladder", "test_given", "test_member"], "Save keeps the slot order")



func _o4d288af1() -> void :
	receive_state(_o6f333eea(3))
	profile.customise_page.icons_requested.emit()

	var picker: BadgePickerPopup = profile.badge_picker

	picker._o3c9c1445(make_action("ui_pick_up"), _ob33acbb6(0))

	assert_eq(picker.carried_slot, _ob33acbb6(0), "pick up lifts the badge")
	assert_almost_eq(_ob33acbb6(0).modulate.a, SlotElement._oe6c8aab6, 0.01, "which dims where it came from")

	picker._o3c9c1445(make_action("ui_accept"), _ob33acbb6(2))

	assert_null(picker.carried_slot, "Accept puts it down while one is carried")
	assert_eq(picker._oe94f384b(), ["test_given", "test_ladder", "test_member"], "on the slot pressed")

	picker._o3c9c1445(make_action("ui_pick_up"), _ob33acbb6(1))
	picker._o3c9c1445(make_action("ui_pick_up"), _o2ab1f0b2("test_member"))

	assert_eq(picker._oe94f384b(), ["test_given", "test_member"], "put down on the grid, a pick leaves the row")

	picker._o3c9c1445(make_action("ui_pick_up"), _o2ab1f0b2("test_ladder"))
	picker._o3c9c1445(make_action("ui_pick_up"), _ob33acbb6(2))

	assert_eq(picker._oe94f384b(), ["test_given", "test_member", "test_ladder"], "a badge from the grid takes the slot")

	picker._o3c9c1445(make_action("ui_pick_up"), _ob33acbb6(0))
	picker._o3c9c1445(make_action("ui_pick_up"), _ob33acbb6(0))

	assert_null(picker.carried_slot, "pressed again, the carry goes back")

	picker._o3c9c1445(make_action("ui_pick_up"), _ob33acbb6(0))

	assert_true(profile._o18ba81da(), "Back puts the carry down")
	assert_null(picker.carried_slot, "with nothing moved")
	assert_true(picker.visible, "and leaves the picker up")
	assert_eq(picker._oe94f384b(), ["test_given", "test_member", "test_ladder"], "as it was")



func _o22e8779f() -> void :
	receive_state(_o6f333eea())
	watch_signals(profile)

	profile.customise_page.icons_requested.emit()

	var picker: BadgePickerPopup = profile.badge_picker
	var shown: int = 0

	for rect in picker._o4df9a887.get_children():

		if (rect as TextureRect).visible:
			shown += 1

	assert_eq(shown, 4, "staff, account and the two picks the tier shows")
	assert_eq(picker._o455fb4dc.text, Modules.DISPLAY_NAME, "before your name")

	_o2ab1f0b2("test_member").pressed.emit()
	_o2ab1f0b2("test_member").pressed.emit()
	picker.buttons.accepted.emit()

	assert_eq(_o5a670098().icons, ["test_ladder", "test_given", "test_member"], "Save sends every pick in order, waiting ones too")
	assert_false(picker.visible, "and the picker closes")



func _o855ccaa9() -> void :
	receive_state(_o6f333eea(0))
	profile.customise_page.icons_requested.emit()

	var picker: BadgePickerPopup = profile.badge_picker

	watch_signals(picker)

	assert_true(picker.is_locked(), "no membership, no name icons")
	assert_true(picker._o06bf0ddf.visible, "the way to the store is offered")
	assert_eq(picker.readout_title.text, tr("PROFILE_ICONS_MEMBERS"), "the plate says what name icons are")
	assert_false(picker.buttons.accept_button.visible, "there is nothing to save")
	assert_true(picker.buttons.decline_button.visible, "but a way out")
	assert_true(_o2ab1f0b2("test_member").disabled, "the grid only reads")
	assert_eq(profile._o068b0d11[picker], picker._o06bf0ddf, "a pad lands on the store route")

	picker._o06bf0ddf.pressed.emit()

	assert_signal_emitted(picker, "membership_requested", "the route asks for the store")
	assert_false(picker.visible, "having closed the picker first")



func _o369278f8() -> void :
	receive_state(_o6f333eea())
	watch_signals(profile)

	profile.customise_page.featured_requested.emit()

	var picker: BadgePickerPopup = profile.badge_picker

	assert_false(picker.for_icons, "the featured row opens the picker on featured badges")
	assert_eq(picker._o826d9d22().size(), 6, "every held family may be pinned")
	assert_not_null(_o2ab1f0b2("test_staff"), "staff included")
	assert_eq(picker.readout_title.text, tr("PROFILE_PICKED") % [1, 3], "one of three picked")
	assert_eq(_odef3218e(), ["test_ladder", "", ""], "the pin leads the row, the rest stand empty")
	assert_false(picker.preview.visible, "the row is the card's own row, with no name strip")

	_o2ab1f0b2("test_staff").pressed.emit()
	picker.buttons.accepted.emit()

	assert_eq(_o5a670098().featured, ["test_ladder", "test_staff"], "Save sends the pins in order")





func _o92c06b58() -> void :
	receive_state(_o6f333eea())
	watch_signals(profile)

	profile.customise_page.board_requested.emit()

	var board: BoardPickerPopup = profile.board_picker

	assert_eq(board.list.get_child_count(), Enums.ProfileBlock.size(), "one row a block")
	assert_eq(_o1f9684fd().slice(0, 4), [Enums.ProfileBlock.TotalLevel, Enums.ProfileBlock.Quests, 
		Enums.ProfileBlock.CollectionLog, Enums.ProfileBlock.Playtime], "the board first, in its order")
	assert_eq(_o1f9684fd()[4], Enums.ProfileBlock.CombatLevel, "then the rest in block order")
	assert_true(get_board_row(Enums.ProfileBlock.Quests)._o976519b6(), "a block on the board is ticked")
	assert_true(get_board_row(Enums.ProfileBlock.Quests).draggable, "and drags")
	assert_false(get_board_row(Enums.ProfileBlock.CombatLevel).draggable, "one off the board does not")
	assert_true(get_board_row(Enums.ProfileBlock.CombatLevel).checkmark.disabled, "a full board takes no more")
	assert_eq(board.readout.text, tr("PROFILE_BOARD_READOUT") % [4, 4], "the count against the board's size")
	assert_eq(board.help.text, tr("PROFILE_BOARD_DRAG_HELP"), "and how to move them")

	get_board_row(Enums.ProfileBlock.TotalLevel).dropped.emit(Enums.ProfileBlock.Playtime, Enums.ProfileBlock.TotalLevel)

	assert_eq(board._o91722125(), [Enums.ProfileBlock.Playtime, Enums.ProfileBlock.TotalLevel, Enums.ProfileBlock.Quests, 
		Enums.ProfileBlock.CollectionLog], "a row dropped on another takes its place")
	assert_eq(_o1f9684fd()[0], Enums.ProfileBlock.Playtime, "and the rows move with it")

	board._o44f95765(Enums.ProfileBlock.Playtime)

	assert_eq(board.carried, Enums.ProfileBlock.Playtime, "a pad lifts a block on the board")
	assert_true(get_board_row(Enums.ProfileBlock.Quests)._o91c56a7b, "and every row knows one is carried")

	board._o44f95765(Enums.ProfileBlock.CollectionLog)

	assert_eq(board._o91722125(), [Enums.ProfileBlock.TotalLevel, Enums.ProfileBlock.Quests, Enums.ProfileBlock.CollectionLog, 
		Enums.ProfileBlock.Playtime], "and puts it down in another's place")
	assert_eq(board.carried, -1, "ending the carry")

	board._o44f95765(Enums.ProfileBlock.CombatLevel)

	assert_eq(board.carried, -1, "a block off the board has no place to lift")

	board._o44f95765(Enums.ProfileBlock.Quests)

	assert_true(profile._o18ba81da(), "Back puts a carry down")
	assert_eq(board.carried, -1, "before it closes the picker")

	get_board_row(Enums.ProfileBlock.Playtime).checkmark.button_pressed = false

	assert_eq(_o1f9684fd()[3], Enums.ProfileBlock.CombatLevel, "unticked, a block joins the rest in block order")
	assert_false(get_board_row(Enums.ProfileBlock.CombatLevel).checkmark.disabled, "room again, the other blocks open")

	get_board_row(Enums.ProfileBlock.CombatLevel).checkmark.button_pressed = true

	assert_eq(board._o91722125().back(), Enums.ProfileBlock.CombatLevel, "a new block joins the end")

	board.buttons.accepted.emit()

	assert_eq(_o5a670098().board, [Enums.ProfileBlock.TotalLevel, Enums.ProfileBlock.Quests, 
		Enums.ProfileBlock.CollectionLog, Enums.ProfileBlock.CombatLevel], "Save sends the board in order")

	profile.customise_page.board_requested.emit()

	for block in board._o91722125():
		get_board_row(block).checkmark.button_pressed = false

	assert_false(board.buttons.accept_button.visible, "an empty board is never saved")





func _odf4a5376() -> void :
	receive_state(_o6f333eea())
	watch_signals(profile)

	var page: ProfileCustomise = profile.customise_page
	var badges: int = page.page_dropdown.get_item_index(Enums.ProfilePage.Badges)

	assert_eq(page.page_dropdown.get_selected_id(), Enums.ProfilePage.Equipment, "Equipment until the loadout names a page")
	assert_eq(page.page_dropdown.get_item_index(Enums.ProfilePage.Customise), -1, "Customise is not offered")
	assert_ne(page.page_dropdown.get_item_index(Enums.ProfilePage.Pets), -1, "Pets is offered")

	page.page_dropdown.select(badges)
	page.page_dropdown.item_selected.emit(badges)

	assert_eq(_o5a670098().page, Enums.ProfilePage.Badges, "picking a page saves it")
	assert_eq(profile._o1a8fe8bd(), Enums.ProfilePage.Badges, "and your card opens on it")
	assert_false(page.commit({"page": Enums.ProfilePage.Customise}), "a card never opens on Customise")
	assert_false(page.commit({"page": 9}), "nor on a page past the enum")




func _o0ddef341() -> void :
	receive_state(_o6f333eea(0))
	profile.customise_page.colour_requested.emit("primary")

	var picker: ColourPickerPopup = profile.colour_picker

	assert_true(picker.visible, "the colour row opens the shared picker")
	assert_eq(picker.title_label.text, "PROFILE_PRIMARY", "on the primary colour")
	assert_eq(picker.presets_grid.get_child_count(), Modules._o09c07747.size(), "the banner presets for everyone")
	assert_false(picker.channels.is_visible_in_tree(), "mixing needs membership")
	assert_true(picker._o06bf0ddf.is_visible_in_tree(), "so the way to the store is offered")
	assert_true(picker.buttons.is_visible_in_tree(), "while a preset can still be saved")
	assert_eq(profile._o068b0d11[picker], picker.presets_grid.get_child(0), "a pad lands on the presets")

	picker.close()
	receive_state(_o6f333eea(2))
	profile.customise_page.colour_requested.emit("accent")

	assert_eq(picker.title_label.text, "PROFILE_ACCENT", "the accent row opens it on the accent")
	assert_true(picker.channels.is_visible_in_tree(), "a member mixes their own")
	assert_true(picker.channels.intensity_row.is_visible_in_tree(), "intensity included")
	assert_false(picker._o06bf0ddf.is_visible_in_tree(), "and needs no store route")



func _ocec35c76() -> void :
	receive_state(_o6f333eea(2))
	watch_signals(profile)

	profile.customise_page.colour_requested.emit("primary")

	var picker: ColourPickerPopup = profile.colour_picker
	var mixed: Color = Utils._o422308ac(CUSTOM)

	picker.channels.set_colour(mixed)
	picker.channels.colour_changed.emit(mixed)

	var card: ShaderMaterial = profile.overview_page.banner.material as ShaderMaterial
	var mini_material: ShaderMaterial = profile._o8531cbe7.banner.material as ShaderMaterial
	var expected: Color = ProfileLook._oe25a28c5(Utils._o7b2b31b3(mixed))

	assert_true((mini_material.get_shader_parameter("color_left") as Color).is_equal_approx(expected), "the miniature takes the mix")
	assert_true((card.get_shader_parameter("color_left") as Color).is_equal_approx(expected), "and so does your card")

	picker.buttons.declined.emit()

	var restored: Color = ProfileLook._oe25a28c5(grey)

	assert_true(((profile.overview_page.banner.material as ShaderMaterial).get_shader_parameter("color_left") as Color).is_equal_approx(restored), 
		"Cancel puts your card back")
	assert_signal_not_emitted(profile, "loadout_submitted", "and sends nothing")

	profile.customise_page.colour_requested.emit("primary")
	picker._ob67f3f33(Modules._o09c07747[7])
	picker.buttons.accepted.emit()

	assert_eq(_o5a670098().primary, teal, "Save sends the preset, packed")
	assert_false(picker.visible, "and the picker closes")






func _o5476cf27() -> void :
	var state: Dictionary = _o6f333eea()

	receive_state(state)

	profile.customise_page.board_requested.emit()

	var block_row: Node = profile.board_picker.list.get_child(0)

	profile.board_picker.close()
	profile.customise_page.board_requested.emit()

	assert_same(profile.board_picker.list.get_child(0), block_row, "the board picker keeps its rows")
	assert_eq(profile.board_picker.list.get_child_count(), Enums.ProfileBlock.size(), "one a block")

	profile.board_picker.close()
	profile.customise_page.colour_requested.emit("primary")

	var chip: Node = profile.colour_picker.presets_grid.get_child(0)

	profile.colour_picker.close()
	profile.customise_page.colour_requested.emit("accent")

	assert_same(profile.colour_picker.presets_grid.get_child(0), chip, "the colour picker keeps its presets")

	profile.colour_picker.close()
	profile.customise_page.icons_requested.emit()

	var member: BadgeSlotElement = _o2ab1f0b2("test_member")

	profile.badge_picker.close()

	state.badges = state.badges.filter( func(entry: Dictionary) -> bool: return entry.family != "test_given")
	state.frames = ["test_gilded"]

	receive_state(state)

	profile.customise_page.icons_requested.emit()

	assert_same(_o2ab1f0b2("test_member"), member, "the badge picker keeps a slot for a family still held")
	assert_null(_o2ab1f0b2("test_given"), "and drops one no longer held")
	assert_eq(profile.badge_picker.grid.get_child_count(), 2, "leaving a slot a family on offer")

	profile.badge_picker.close()
	profile.customise_page.frame_requested.emit()

	var gilded: LookEntryElement = profile._o5dc4e4aa.list.get_child(0) as LookEntryElement

	assert_eq(gilded.key, "test_gilded", "yours first")

	profile._o5dc4e4aa.close()

	state.frames = ["default"]

	receive_state(state)

	profile.customise_page.frame_requested.emit()

	assert_same(profile._o5dc4e4aa.list.get_child(1), gilded, "the look picker keeps the row and moves it to its place")
	assert_true(gilded.lock_icon.visible, "redrawn as not yours")





func _o91bc482a() -> void :
	var mini_card: ProfileMiniCard = (load(_ofe7583ab) as PackedScene).instantiate() as ProfileMiniCard
	var loadout: Dictionary = {"frame": "test_gilded", "banner": "default", "primary": CUSTOM, "accent": teal}

	add_child_autofree(mini_card)

	mini_card.display(loadout, "Rowan")
	profile.look._o85a1bfe5(loadout)

	assert_eq(mini_card.texture, profile.frame.texture, "the same frame art")
	assert_eq([mini_card.patch_margin_left, mini_card.patch_margin_top, mini_card.patch_margin_right, mini_card.patch_margin_bottom], 
		[profile.frame.patch_margin_left, profile.frame.patch_margin_top, profile.frame.patch_margin_right, 
		profile.frame.patch_margin_bottom], "sliced alike")
	assert_eq(mini_card.axis_stretch_horizontal, profile.frame.axis_stretch_horizontal, "stretched alike")
	assert_eq([mini_card.container.offset_left, mini_card.container.offset_top, mini_card.container.offset_right, mini_card.container.offset_bottom], 
		[profile._oe811f60f.offset_left, profile._oe811f60f.offset_top, profile._oe811f60f.offset_right, 
		profile._oe811f60f.offset_bottom], "inset by the same border")
	assert_eq((mini_card.material as ShaderMaterial).shader, (profile.frame.material as ShaderMaterial).shader, "tinted by the same shader")
	assert_eq((mini_card.material as ShaderMaterial).get_shader_parameter("tint_colour"), 
		(profile.frame.material as ShaderMaterial).get_shader_parameter("tint_colour"), "in the same colour")
	assert_eq(mini_card.header.get_theme_stylebox("panel"), profile.header.get_theme_stylebox("panel"), "the same header strip")
	assert_eq(mini_card.banner.get_theme_stylebox("panel"), profile.overview_page.banner.get_theme_stylebox("panel"), "the same banner panel")
	assert_eq((mini_card.banner.material as ShaderMaterial).get_shader_parameter("color_left"), 
		(profile.overview_page.banner.material as ShaderMaterial).get_shader_parameter("color_left"), "fading from the same colour")
	assert_eq((mini_card.banner.material as ShaderMaterial).get_shader_parameter("color_right"), 
		(profile.overview_page.banner.material as ShaderMaterial).get_shader_parameter("color_right"), "to the same colour")

	var state: Dictionary = _o6f333eea()

	state.loadout.primary = CUSTOM

	receive_state(state)
	profile.customise_page.frame_requested.emit()

	var thumb: NinePatchRect = (profile._o5dc4e4aa.list.get_child(1) as LookEntryElement)._o5cfe2838

	assert_eq(thumb.texture, mini_card.texture, "a picker row draws the frame with the same art")
	assert_eq(thumb.patch_margin_left, mini_card.patch_margin_left, "and the same slice")
	assert_eq((thumb.material as ShaderMaterial).get_shader_parameter("tint_colour"), 
		(mini_card.material as ShaderMaterial).get_shader_parameter("tint_colour"), "in your colour")


func _o9f4d0863() -> void :
	var badges: Array = _o6f333eea().badges

	assert_eq(BadgeText._oad1647cd(badges, ["test_ladder", "test_quiet", "test_member"], true, 1), 
		["test_staff", "test_account", "test_ladder"], "staff, account, then the picks the cap shows, chat-less ones skipped")
	assert_eq(BadgeText._oad1647cd(badges, ["test_ladder"], false, 3), ["test_staff", "test_ladder"], 
		"the account badge switched off")
	assert_eq(BadgeText._o186926cd(badges, ["test_member", "nope"], 3), ["test_member", "test_ladder", "test_given"], 
		"the pins, then the rest, every one at its top, in file order")
