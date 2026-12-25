extends GutTest













var gui: GUI


var saved_reduced: bool = false


var _o9fad003a: String = ""






const OWNER: String = "qahouse3"
const _o548b5680: String = "bramble"
const VISITOR: String = "mossy"






func _o7594f807() -> void :
	saved_reduced = Modules.GameSettings.reduced_effects
	_o9fad003a = Modules.USERNAME

	Modules.GameSettings.reduced_effects = false
	Modules.USERNAME = OWNER


func _o8d502f94() -> void :
	Modules.GameSettings.reduced_effects = saved_reduced
	Modules.USERNAME = _o9fad003a

	Network.send_queue.clear()


func open_house() -> Housing:
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	var housing: Housing = gui.housing

	housing.is_inside_house = true
	housing.is_owner = true
	housing._o474f1167 = OWNER
	housing.visitors = [VISITOR, OWNER]
	housing.roommates = [_o548b5680]

	housing._o6a59e417()
	housing._of62dc97b()

	return housing


func _o988d4312() -> HouseRatingPopup:
	var popup: HouseRatingPopup = (load("res://scenes/gui/popups/housing/rating.tscn") as PackedScene).instantiate() as HouseRatingPopup

	add_child_autofree(popup)

	popup._oabc4109e(3.0, 4, 0)

	return popup



func _o90628bf4() -> void :
	var popup: HouseRatingPopup = _o988d4312()

	popup._o79de9745(4)

	assert_eq(popup._od6701b60(), 4)
	assert_eq(popup.star_buttons[3].texture_normal, RatingStars._o28f15dea)
	assert_eq(popup.star_buttons[4].texture_normal, RatingStars._of361e225)

	popup._o02fc281f()

	assert_eq(popup._od6701b60(), 0)
	assert_eq(popup.star_buttons[0].texture_normal, RatingStars._of361e225)

func _obd69872b() -> void :
	var popup: HouseRatingPopup = _o988d4312()

	watch_signals(popup)

	popup._o7c35d6a8(4)

	assert_signal_emitted_with_parameters(popup, "rated", [4])
	assert_true(popup.pending)
	assert_eq(popup.locked, 4)


	popup._o79de9745(1)

	assert_eq(popup._od6701b60(), 4)

func _o8a587f8a() -> void :
	var popup: HouseRatingPopup = _o988d4312()

	popup._oabc4109e(3.0, 4, 2)

	watch_signals(popup)

	popup._o7c35d6a8(2)

	assert_signal_not_emitted(popup, "rated")
	assert_false(popup.pending)
	assert_eq(popup._od6701b60(), 2)

func _o0b9ed91d() -> void :
	var popup: HouseRatingPopup = _o988d4312()

	popup._o7c35d6a8(5)
	popup._o258a4426(3.4, 5, 5)

	assert_false(popup.pending)
	assert_eq(popup._of882a695, 5)
	assert_eq(popup.total, 5)
	assert_almost_eq(popup._oc216676d, 3.4, 0.001)


	assert_almost_eq(popup.average_shown, 3.0, 0.01)

func _ob87424cb() -> void :
	var popup: HouseRatingPopup = _o988d4312()

	popup._o7c35d6a8(3)

	assert_true(popup._oe13acf27("housing:ARCHITECTURE_TOO_LOW;level=45"))
	assert_false(popup.pending)
	assert_eq(popup._od6701b60(), 0)


	assert_false(popup._oe13acf27("housing:ARCHITECTURE_TOO_LOW;level=45"))

func _o024524cf() -> void :
	var popup: HouseRatingPopup = _o988d4312()

	popup._o7c35d6a8(3)

	assert_false(popup.check_timeout(popup._o35dbd4f5 + HouseRatingPopup._o54c7ccc7 - 1))
	assert_true(popup.check_timeout(popup._o35dbd4f5 + HouseRatingPopup._o54c7ccc7))
	assert_false(popup.pending)

func _od6ec30d9() -> void :
	assert_eq(RatingStars._o19fc920f(0.0), 0)
	assert_eq(RatingStars._o19fc920f(3.4), 3)
	assert_eq(RatingStars._o19fc920f(3.5), 4)
	assert_eq(RatingStars._o19fc920f(9.0), 5)
	assert_eq(RatingStars._o37493b7d(2.0).count(RatingStars._o4320df28), 2)
	assert_eq(RatingStars._o37493b7d(2.0).count(RatingStars._o65957365), 3)



func _o235462d1() -> void :
	var housing: Housing = open_house()
	var first: HousePersonElement = housing._ob1ca19dd.get_child(0) as HousePersonElement

	assert_eq(first.username, OWNER)
	assert_eq(first.role, HousePersonElement._o0abdfb56)
	assert_eq(housing.visitor_count_label.text, "2")

func _o99701a86() -> void :
	var housing: Housing = open_house()
	var before: HousePersonElement = housing._o88b48cb4[VISITOR]

	housing._ob42a797b({"username": "tide", "display_name": "Tide", "joined": true})

	assert_eq(housing._o88b48cb4.size(), 3)
	assert_same(housing._o88b48cb4[VISITOR], before)
	assert_eq(housing.visitor_count_label.text, "3")


	housing._ob42a797b({"username": "tide", "display_name": "Tide", "joined": true})

	assert_eq(housing._o88b48cb4.size(), 3)

func _o6ff3dcce() -> void :
	var housing: Housing = open_house()
	var owner_row: HousePersonElement = housing._o88b48cb4[OWNER]

	housing._ob42a797b({"username": VISITOR, "display_name": "", "joined": false})

	assert_false(housing._o88b48cb4.has(VISITOR))
	assert_same(housing._o88b48cb4[OWNER], owner_row)
	assert_eq(housing.visitor_count_label.text, "1")

func _o27858da1() -> void :
	var housing: Housing = open_house()

	assert_true((housing._o88b48cb4[VISITOR] as HousePersonElement).kick_button.visible)
	assert_false((housing._o88b48cb4[OWNER] as HousePersonElement).kick_button.visible)
	assert_eq((housing._o88b48cb4[OWNER] as HousePersonElement).tag_label.text, tr("HOUSING_ROLE_YOU"))

func _of0e8dd01() -> void :
	var housing: Housing = open_house()
	var row: HousePersonElement = housing._o88b48cb4[VISITOR]

	housing._od82b5f91({"roommates": [_o548b5680, VISITOR], "names": {}})

	assert_same(housing._o88b48cb4[VISITOR], row)
	assert_eq(row.role, HousePersonElement._o91d62db1)
	assert_false(row.kick_button.visible)
	assert_true(housing._ob108a1d0.has(VISITOR))
	assert_false(housing._ob3eaa5d3.visible)

func _o83c957f6() -> void :
	var housing: Housing = open_house()

	housing._od82b5f91({"roommates": [], "names": {}})

	assert_false(housing._ob108a1d0.has(_o548b5680))
	assert_true(housing._ob3eaa5d3.visible)



func _occdd8689() -> void :
	var housing: Housing = open_house()
	var message: String = housing._o204365d0("housing:WELCOME;username=Qahouse3;rating=4.3")

	assert_true(message.begins_with("housing:WELCOME;username=Qahouse3;rating=4.3\n"))
	assert_eq(message.count(RatingStars._o4320df28), 4)
	assert_eq(message.count(RatingStars._o65957365), 1)


	assert_eq(housing._o204365d0("housing:WELCOME_UNRATED;username=Qahouse3"), "housing:WELCOME_UNRATED;username=Qahouse3")
	assert_eq(housing._o204365d0("housing:ASKED_TO_LEAVE;username=Qahouse3"), "housing:ASKED_TO_LEAVE;username=Qahouse3")

func _o742beb58() -> void :
	var housing: Housing = open_house()

	gui.handle_banner(housing._o204365d0("housing:WELCOME;username=Qahouse3;rating=4.0"), "#f5d536", 4)
	gui.handle_banner("housing:ROOMMATE_MOVED_IN;username=Bramble", "#f5d536", 4)
	gui.handle_banner("housing:HOUSE_FRIENDS_ONLY;username=Qahouse3", "#f5d536", 4)


	assert_true(is_instance_valid(gui.active_banner))
	assert_eq(gui.banner_queue.size(), 2)
	assert_eq(gui.banner_queue[0][0], "housing:ROOMMATE_MOVED_IN;username=Bramble")

	gui.dismiss_banner()

	assert_eq(gui.banner_queue.size(), 1)

func _of0e77aa0() -> void :
	var housing: Housing = open_house()

	housing.is_owner = false
	housing._oc414d94a._oabc4109e(0.0, 0, 0)
	housing._oc414d94a._o7c35d6a8(4)

	housing.show_notification("housing:ARCHITECTURE_TOO_LOW;level=45")

	assert_false(housing._oc414d94a.pending)
	assert_false(housing.notification_popup.visible)



func _o5ce4a75b() -> void :
	var housing: Housing = open_house()
	var rows: Dictionary = housing._o88b48cb4.duplicate()

	watch_signals(housing)

	housing._of2eda2ad(Modules.HousePrivacy.Private)

	assert_eq(housing.current_privacy, Modules.HousePrivacy.Private)
	assert_eq(housing.privacy_dropdown.get_selected_id(), Modules.HousePrivacy.Private)
	assert_signal_emitted(housing, "house_status_changed")
	assert_eq(housing._o88b48cb4, rows)
	assert_eq(gui.housing_hud._o73d54c3b.text, tr("HOUSING_PRIVACY_PRIVATE"))

func _o91b1704a() -> void :
	var info: Dictionary = HousingHandler.read(IncomingPacket.new(PackedByteArray([Packets.Housing, Opcodes.Housing.Privacy, Modules.HousePrivacy.FriendsOnly])))

	assert_eq(info.opcode, Opcodes.Housing.Privacy)
	assert_eq(info.privacy, Modules.HousePrivacy.FriendsOnly)

func _od8dc204e() -> void :
	var housing: Housing = open_house()

	housing.populate_house_list([{"username": "oak", "privacy": Modules.HousePrivacy.FriendsOnly, "ownerHome": false, "activeTime": "5m", "decorationsCount": -1}])

	var card: HousePreviewElement = housing._o19ff536b.get_child(0) as HousePreviewElement

	assert_true(card.privacy_icon.visible)
	assert_eq(card.privacy_icon.texture, HousePreviewElement._odda6ae33[Modules.HousePrivacy.FriendsOnly])
	assert_false(card.home_dot.visible)


	assert_false(card._oc3e02ecc.text.contains("-1"))



func _oc61c8551() -> void :
	var housing: Housing = open_house()

	housing.portal_interface.show()
	housing.current_portal_tab = "favorites"
	housing._oeb6e2fa9 = Time.get_ticks_msec()

	housing.request_list("favorites")

	assert_eq(housing._o9132665f, "favorites")
	assert_true(housing.loading_label.visible)


	housing.receive_list("available", [])

	assert_true(housing.loaded_tabs.has("available"))
	assert_true(housing.loading_label.visible)
	assert_false(housing.empty_label.visible)

func _oac67c0b8() -> void :
	var housing: Housing = open_house()

	housing.portal_interface.show()
	housing.current_portal_tab = "recent"
	housing.show_list_state(true, false)

	housing.receive_list("recent", [])

	assert_false(housing.loading_label.visible)
	assert_true(housing.empty_label.visible)
	assert_true(housing.loaded_tabs.has("recent"))

func _oae9a908e() -> void :
	var housing: Housing = open_house()

	housing.portal_interface.show()
	housing.current_portal_tab = "available"
	housing.pending_tab = "available"
	housing.pending_since = 100
	housing.show_list_state(true, false)


	assert_false(housing._o3342010f("available", 50))
	assert_true(housing._o3342010f("available", 100))
	assert_false(housing.loading_label.visible)
	assert_true(housing._o78ed4396.visible)



func _o760b7273() -> void :
	var housing: Housing = open_house()

	housing.populate_house_list([{"username": "oak", "favoritedCount": 3, "favorited": false}])

	var card: HousePreviewElement = housing._o19ff536b.get_child(0) as HousePreviewElement

	card.favorite_button.button_pressed = true

	assert_eq(card.favorited_count, 4)
	assert_eq(housing._o7796d446.size(), 1)

	housing._oc65b6d46("housing:MAX_FAVORITES;max=50")

	assert_false(card.is_favorited)
	assert_false(card.favorite_button.button_pressed)
	assert_eq(card.favorited_count, 3)
	assert_true(housing._o7796d446.is_empty())

func _o0e23f17f() -> void :
	var housing: Housing = open_house()

	housing.populate_house_list([{"username": "oak", "favoritedCount": 0, "favorited": false}])

	var card: HousePreviewElement = housing._o19ff536b.get_child(0) as HousePreviewElement

	card.favorite_button.button_pressed = true

	housing._oc65b6d46("housing:FAVORITE_ADDED;username=Oak")

	assert_true(card.is_favorited)
	assert_eq(card.favorited_count, 1)



func _o7450f389() -> void :
	var element: EffectBarElement = (load("res://resources/effect_bar_element.tscn") as PackedScene).instantiate() as EffectBarElement

	add_child_autofree(element)

	var text: String = element.describe("WellRested", 95)

	assert_string_contains(text, tr("EFFECT_NAME_WELLRESTED"))
	assert_string_contains(text, tr("EFFECT_DESC_WELLRESTED"))
	assert_string_contains(text, "1:35")


	assert_eq(element.describe("NoSuchEffect", 10), "")
