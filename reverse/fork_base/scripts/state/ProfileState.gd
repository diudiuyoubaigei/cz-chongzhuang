class_name ProfileState

extends GameState















var badges: Array[Dictionary] = []


var progress: Dictionary = {}


var frames: Array[String] = []
var banners: Array[String] = []



var loadout: Dictionary = {}




var _o2119fd5e: int = 0


var tier: int = Enums.SubscriptionTier.None



var caps: Dictionary = {}



var _od1cac6e7: bool = false


var _o329bbeee: Dictionary = {}


var _of80ff9fa: int = _o347ae817


var sent_loadout: Dictionary = {}



var refused: bool = false


var resends: int = 0







const _o49ca8405: int = 300


const _o347ae817: int = -1





const _o4a6a4b0e: int = 2000




const _o820fd797: int = 1


const _o667acdb6: String = "profile"


const _o42fe23e4: int = -1


const _o540a2fd7: int = Enums.ProfilePage.Equipment









func apply(_0: Dictionary) -> void :
	match _0.opcode:

		Opcodes.Profile.State:
			apply_state(_0)


		Opcodes.Profile.Unlock:
			apply_unlock(_0)




func apply_state(_1: Dictionary) -> void :
	badges.assign(_1.badges)
	frames.assign(_1.frames)
	banners.assign(_1.banners)

	progress.clear()
	progress.merge(_1.progress)

	loadout.clear()
	loadout.merge(_1.loadout.duplicate(true))

	caps.clear()
	caps.merge(_1.caps)

	tier = _1.tier


	if _od84a4b75(_1.loadout):
		sent_loadout.clear()

		refused = false
		_o2119fd5e += 1

	emit_changed()




func apply_unlock(_2: Dictionary) -> void :
	match _2.kind:

		Enums.UnlockKind.Badge:
			unlock_badge(str(_2.key), int(_2.tier))


		Enums.UnlockKind.Frame:
			add_owned(frames, str(_2.key))


		Enums.UnlockKind.Banner:
			add_owned(banners, str(_2.key))

	emit_changed()






func unlock_badge(_3: String, _4: int) -> void :
	var _5: int = int(Time.get_unix_time_from_system() * 1000.0)

	_od1cac6e7 = true

	for _6 in badges:

		if str(_6.get("family", "")) == _3:
			_6["tier"] = maxi(int(_6.get("tier", 0)), _4)
			_6["completed"] = _5

			return

	badges.append({
		"family": _3, 
		"tier": _4, 
		"completed": _5
	})





func add_owned(_7: Array[String], _8: String) -> void :

	if _8 in _7:
		return

	_7.append(_8)


func _oaaf424f2() -> void :

	if not _od1cac6e7:
		return

	_od1cac6e7 = false

	emit_changed()


func _o83a3a79c() -> bool:
	return not loadout.is_empty()








func _o33dd510f(_9: Dictionary) -> void :
	var _10: bool = not _o329bbeee.is_empty()


	resends = 0

	_o329bbeee = _9.duplicate(true)


	if _10:
		return

	flush()



func flush() -> void :

	if _o329bbeee.is_empty():
		return

	var _11: int = Time.get_ticks_msec()
	var _12: int = _o47c7ba4f(_11)


	if _12 > 0:
		var _13: SceneTree = Engine.get_main_loop() as SceneTree

		_13.create_timer(_12 / 1000.0).timeout.connect(flush)

		return

	var _14: Dictionary = _of326c764(_o329bbeee)

	sent_loadout = _o329bbeee
	_o329bbeee = {}
	_of80ff9fa = _11

	_oac6d5992(_14)

	(Engine.get_main_loop() as SceneTree).create_timer(_o4a6a4b0e / 1000.0).timeout.connect(_o2b4cb834.bind(sent_loadout))






func _o2b4cb834(_15: Dictionary) -> void :


	if _15.is_empty() or not is_same(sent_loadout, _15) or not _o329bbeee.is_empty() or resends >= _o820fd797:
		return

	resends += 1
	_o329bbeee = _15.duplicate(true)

	flush()






func _od84a4b75(_16: Dictionary) -> bool:
	var _17: Dictionary = _o329bbeee if not _o329bbeee.is_empty() else sent_loadout


	if refused:
		return true


	if not _17.is_empty() and _16 == _17:
		return true

	return not _o70ca8ab4()



func _o70ca8ab4() -> bool:

	if not _o329bbeee.is_empty():
		return true

	return not sent_loadout.is_empty() and Time.get_ticks_msec() - _of80ff9fa < _o4a6a4b0e



func _o1fd39c30() -> void :
	refused = true





func _o47c7ba4f(_18: int) -> int:

	if _of80ff9fa == _o347ae817:
		return 0

	return maxi(_o49ca8405 - (_18 - _of80ff9fa), 0)




func _oac6d5992(_19: Dictionary) -> void :
	Network.send(Packets.Profile, Opcodes.Profile.Loadout, _19)









static func _of326c764(_20: Dictionary) -> Dictionary:
	var _21: Dictionary = {}
	var _22: Array = _20.get("board", [])

	_o005b4ae3(_21, "icons", _20.get("icons", []))

	_21["account_icon_boolean"] = bool(_20.get("accountIcon", false))

	_o005b4ae3(_21, "featured", _20.get("featured", []))

	_21["frame_string"] = str(_20.get("frame", ""))
	_21["banner_string"] = str(_20.get("banner", ""))
	_21["primary_int"] = int(_20.get("primary", 0))
	_21["accent_int"] = int(_20.get("accent", 0))
	_21["board_count_u8"] = _22.size()

	for _23 in _22.size():
		_21["board_%d_byte" % _23] = int(_22[_23])

	_21["privacy_byte"] = int(_20.get("privacy", Enums.ProfilePrivacy.Everyone))
	_21["asked_icons_boolean"] = bool(_20.get("askedIcons", false))
	_21["page_byte"] = int(_20.get("page", _o540a2fd7))

	return _21







static func _o005b4ae3(_24: Dictionary, _25: String, _26: Array) -> void :

	_24[_25 + "_count_short"] = _o42fe23e4 if _26.is_empty() else _26.size()

	for _27 in _26.size():
		_24["%s_%d_string" % [_25, _27]] = str(_26[_27])


func clear() -> void :
	badges.clear()
	progress.clear()
	frames.clear()
	banners.clear()
	loadout.clear()
	caps.clear()
	_o329bbeee.clear()
	sent_loadout.clear()

	tier = Enums.SubscriptionTier.None
	_od1cac6e7 = false
	refused = false
	resends = 0
	_of80ff9fa = _o347ae817
	_o2119fd5e += 1

	emit_changed()
