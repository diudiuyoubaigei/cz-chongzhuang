class_name BadgeText

extends RefCounted













static var _o87ca559e: Dictionary = {}


static var section_index: Dictionary = {}


static var _odafbd891: int = -1


static var paid_ranks: Array[String] = []







const _oa5704fd6: String = "PROFILE_NEED_"



const _o79c2620f: String = "skill_level_"


const _od0cb775f: Array[String] = ["stat", "achievement"]



const _ocf7d8630: Array[String] = ["rank", "account_type", "default", "discord_boost"]



const _o4acb4964: String = "_DESC"








static func _o988b3fa5(_0: String) -> String:
	return TranslationServer.translate(_0)






static func _o64a901df(_1: String) -> Dictionary:
	return Utils.profile_definitions.get("badges", {}).get(_1, {})





static func get_position(_2: String) -> int:
	refresh_index()


	return _o87ca559e.get(_2, _o87ca559e.size())



static func refresh_index() -> void :

	if _odafbd891 != Utils._o778be3cb:
		build_position_index()



static func build_position_index() -> void :
	var _3: Dictionary = Utils.profile_definitions.get("badges", {})
	var _4: Array = _3.keys()

	_o87ca559e.clear()
	section_index.clear()

	for _5 in _4.size():
		var _6: String = str(_3[_4[_5]].get("section", ""))

		_o87ca559e[_4[_5]] = _5


		if _6.is_empty():
			continue


		if not section_index.has(_6):
			section_index[_6] = []
			_o87ca559e[_6] = _5

		section_index[_6].append(_4[_5])

	_odafbd891 = Utils._o778be3cb




static func _o28dcbb0c(_7: Dictionary) -> Array:
	return _7.get("tiers", [])





static func _od6a47037(_8: Dictionary, _9: int) -> Dictionary:
	var _10: Array = _o28dcbb0c(_8)


	if _9 < 0 or _9 >= _10.size():
		return {}

	return _10[_9]






static func _o5e1bed2e(_11: Dictionary, _12: int) -> int:
	return clampi(_12, 0, maxi(_o28dcbb0c(_11).size() - 1, 0))







static func _o5cdbf949(_13: Dictionary, _14: int) -> Texture2D:
	var _15: Dictionary = _od6a47037(_13, _o5e1bed2e(_13, _14))

	return Resources._o6ab17fca(str(_15.get("icon", "")), int(_15.get("frames", 1)))





static func _o55425607(_16: Dictionary, _17: int) -> Dictionary:
	return _od6a47037(_16, _17).get("milestone", {})





static func _o51138117(_18: Dictionary) -> bool:
	return _o28dcbb0c(_18).size() > 1 and str(_18.get("slot", "chosen")) == "chosen"




static func _o61965ab9(_19: Dictionary) -> bool:
	return str(_19.get("source", "achievement")) in _od0cb775f





static func _oc2b2f710(_20: Dictionary) -> bool:
	return not str(_20.get("source", "achievement")) in _ocf7d8630





static func _oc98e1f64(_21: Dictionary) -> bool:
	return not _21.is_empty() and str(_21.get("slot", "chosen")) == "chosen" and _21.get("chat", true)




static func _ofaf4e327(_22: Dictionary) -> bool:
	var _23: Array[String] = _o4138829d()

	for _24 in _o28dcbb0c(_22):
		var _25: Variant = _24.get("value", [])


		if _25 is String:
			_25 = [_25]

		for _26 in _25:

			if str(_26) in _23:
				return true

	return false


static func _o4138829d() -> Array[String]:

	if paid_ranks.is_empty():
		for _27 in Utils._ode9a5c9c:
			paid_ranks.append(str(Enums.Ranks.find_key(_27)).to_snake_case().to_upper())

	return paid_ranks





static func _oc82a004c(_28: Dictionary) -> int:
	var _29: String = str(_o55425607(_28, 0).get("stat", ""))
	var _30: String = _29.trim_prefix(_o79c2620f).to_pascal_case()


	if not _29.begins_with(_o79c2620f) or not _30 in Enums.Skills:
		return -1

	return Enums.Skills[_30]






static func _o8f66ee3d(_31: Dictionary, _32: int) -> bool:
	return Utils._o90c9778b(_32) and Utils._o86271237(_oc82a004c(_31))







static func _o3968c4c1(_33: Array, _34: String) -> Dictionary:
	for _35 in _33:

		if _35 is Dictionary and str(_35.get("family", "")) == _34:
			return _35

	return {}







static func _o40a426a3(_36: Dictionary, _37: Dictionary, _38: int) -> bool:

	if _37.is_empty():
		return false

	var _39: int = _o5e1bed2e(_36, int(_37.get("tier", 0)))



	if _o51138117(_36) or str(_36.get("source", "")) == "rank":
		return _38 <= _39

	return _38 == _39






static func _o0d2d9029(_40: Dictionary, _41: Dictionary) -> int:
	var _42: int = 0

	for _43 in _o28dcbb0c(_40).size():
		_42 += 1 if _o40a426a3(_40, _41, _43) else 0

	return _42







static func _o0453c579(_44: Dictionary, _45: Dictionary) -> bool:
	var _46: float = _o7c347a03(_44)
	var _47: float = _o7c347a03(_45)


	if not is_equal_approx(_46, _47):
		return _46 > _47

	return _o27a82fb4(str(_44.get("family", "")), str(_45.get("family", "")))





static func _o7c347a03(_48: Dictionary) -> float:
	var _49: Array = _o28dcbb0c(_o64a901df(str(_48.get("family", ""))))


	if _49.is_empty():
		return 0.0

	return float(int(_48.get("tier", 0)) + 1) / float(_49.size())








static func _o186926cd(_50: Array, _51: Array, _52: int) -> Array[String]:
	var _53: Array[String] = []
	var _54: Array = []

	for _55 in _51:
		var _56: String = str(_55)


		if _o3968c4c1(_50, _56).is_empty() or _56 in _53:
			continue

		_53.append(_56)

	for _57 in _50:

		if not _57 is Dictionary or str(_57.get("family", "")) in _53\
		or _o64a901df(str(_57.get("family", ""))).is_empty():
			continue

		_54.append(_57)

	_54.sort_custom(_o0453c579)

	for _58 in _54:

		if _53.size() >= _52:
			break

		_53.append(str(_58.get("family", "")))

	return _53.slice(0, _52)








static func _oad1647cd(_59: Array, _60: Array, _61: bool, _62: int) -> Array[String]:
	var _63: Array[String] = []
	var _64: String = _oc386a033(_59, "staff")
	var _65: String = _oc386a033(_59, "account")


	if not _64.is_empty():
		_63.append(_64)


	if not _65.is_empty() and _61:
		_63.append(_65)

	for _66 in _oa6c2bd90(_59, _60, _62):
		_63.append(_66)

	return _63







static func _o6ff4d53b(_67: Array, _68: Array) -> Array[Texture2D]:
	var _69: Array[Texture2D] = []

	for _70 in _67:

		var _71: Dictionary = _70 if _70 is Dictionary else _o3968c4c1(_68, str(_70))
		var _72: Dictionary = _o64a901df(str(_71.get("family", "")))


		if _72.is_empty():
			continue

		var _73: Texture2D = _o5cdbf949(_72, int(_71.get("tier", 0)))


		if _73 != null:
			_69.append(_73)

	return _69






static func _oa6c2bd90(_74: Array, _75: Array, _76: int) -> Array[String]:
	var _77: Array[String] = []

	for _78 in _75:
		var _79: String = str(_78)


		if _77.size() >= _76:
			break


		if _o3968c4c1(_74, _79).is_empty() or not _oc98e1f64(_o64a901df(_79)) or _79 in _77:
			continue

		_77.append(_79)

	return _77





static func _oc386a033(_80: Array, _81: String) -> String:
	for _82 in _80:
		var _83: String = str(_82.get("family", "")) if _82 is Dictionary else ""


		if not _83.is_empty() and str(_o64a901df(_83).get("slot", "chosen")) == _81:
			return _83

	return ""






static func _o15703203(_84: Dictionary) -> String:
	return _o988b3fa5(str(_84.get("name", "")))





static func _o0b1c691b(_85: Dictionary, _86: int) -> String:
	var _87: String = str(_od6a47037(_85, _86).get("name", ""))


	if not _87.is_empty():
		return _o988b3fa5(_87)


	if _o51138117(_85):
		return _o15703203(_85) + " " + _o8927ffcb(_85, _86)

	return _o15703203(_85)





static func _o8927ffcb(_88: Dictionary, _89: int) -> String:

	if not _o51138117(_88):
		return ""

	return Utils._ob0ec7944(_89 + 1)






static func _ob179949d(_90: Dictionary, _91: Dictionary) -> String:

	if _o51138117(_90):
		var _92: int = 0 if _91.is_empty() else _o5e1bed2e(_90, int(_91.get("tier", 0))) + 1

		return _o988b3fa5("PROFILE_BADGE_PROGRESS") % [Utils._ob0ec7944(_92), Utils._ob0ec7944(_o28dcbb0c(_90).size())]

	return _o988b3fa5("PROFILE_BADGE_NOT_EARNED" if _91.is_empty() else "PROFILE_BADGE_EARNED")





static func get_description(_93: Dictionary, _94: int) -> String:
	var _95: String = str(_od6a47037(_93, _94).get("description", ""))

	return _o988b3fa5(_95 if not _95.is_empty() else str(_93.get("description", "")))








static func _oe5cc7082(_96: Dictionary, _97: int) -> String:
	return _o4f77153d(_od6a47037(_96, _97))





static func _o4f77153d(_98: Dictionary) -> String:
	var _99: Dictionary = _98.get("milestone", {})


	if not _99.is_empty():
		return _o95939139(str(_99.get("stat", "")), int(_99.get("minimum", 0)))

	var _100: Dictionary = Utils._o8076586a(str(_98.get("achievement", "")))


	if not _100.is_empty():
		return _o988b3fa5(str(_100.get("description", "")))

	return ""





static func _o3029afb0(_101: Dictionary) -> String:
	var _102: String = _o4f77153d(_101)


	if not _102.is_empty():
		return _102

	match str(_101.get("source", "achievement")):

		"default":
			return _o988b3fa5("PROFILE_LOOK_DEFAULT")


		"grant":
			return _o988b3fa5("PROFILE_TIP_LOCKED_GIVEN")


		"purchase":
			return _o988b3fa5("PROFILE_TIP_LOCKED_PURCHASE")

	return ""







static func _o95939139(_103: String, _104: int) -> String:

	if not _103 in Utils._o83830bc0:
		return ""

	return _o988b3fa5(_oa5704fd6 + _103.to_upper()) % Utils._o81c2a15e(_103, _104)







static func _o043e1647(_105: Dictionary, _106: int) -> String:

	if str(_105.get("source", "achievement")) == "purchase":
		return _o988b3fa5("PROFILE_TIP_PURCHASE")

	var _107: Dictionary = Utils._o8076586a(str(_od6a47037(_105, _106).get("achievement", "")))


	if not _107.is_empty():
		return _o988b3fa5("PROFILE_TIP_ACHIEVEMENT") % [
			_o988b3fa5(str(_107.get("name", ""))), _o988b3fa5(str(_107.get("description", "")))
		]

	return _oe5cc7082(_105, _106)





static func _o9cfecd88(_108: Dictionary) -> String:
	match str(_108.get("source", "achievement")):

		"account_type":
			return _o988b3fa5("PROFILE_TIP_LOCKED_ACCOUNT")


		"rank":
			return _o988b3fa5("PROFILE_TIP_LOCKED_SUPPORTER" if _ofaf4e327(_108) else "PROFILE_TIP_LOCKED_GIVEN")


		"grant", "default":
			return _o988b3fa5("PROFILE_TIP_LOCKED_GIVEN")


		"purchase":
			return _o988b3fa5("PROFILE_TIP_LOCKED_PURCHASE")


		"discord_boost":
			return _o988b3fa5("PROFILE_TIP_LOCKED_DISCORD_BOOST")


	return (_o988b3fa5("PROFILE_TIP_LOCKED") % _oe5cc7082(_108, 0)).strip_edges()






static func _o8c2a0ab1(_109: Dictionary, _110: int) -> String:
	var _111: String = _oe5cc7082(_109, _110)


	if _111.is_empty():
		return _o988b3fa5("PROFILE_TIP_NEXT") % _o0b1c691b(_109, _110)

	return _o988b3fa5("PROFILE_TIP_NEXT_NEED") % [_o0b1c691b(_109, _110), _111]






static func _o6a41fea5(_112: Dictionary, _113: Dictionary) -> String:

	if _113.is_empty():
		return _o9cfecd88(_112)

	match str(_112.get("source", "achievement")):

		"rank":
			return _o988b3fa5("PROFILE_TIP_WHILE_RANK")


		"account_type":
			return _o988b3fa5("PROFILE_TIP_WHILE_ACCOUNT") % _o0b1c691b(_112, _o5e1bed2e(_112, int(_113.get("tier", 0))))


		"purchase":
			return _o988b3fa5("PROFILE_TIP_PURCHASE")


		"default":
			return _o988b3fa5("PROFILE_LOOK_DEFAULT")


		"discord_boost":
			return _o988b3fa5("PROFILE_TIP_WHILE_DISCORD_BOOST")


	return _o9cfecd88(_112)







static func _occ6c17f7(_114: Array) -> Array[String]:
	var _115: Array[String] = []

	for _116 in _114:
		_115.append(str(_116))

	_115.sort_custom(_o27a82fb4)

	return _115





static func _o27a82fb4(_117: String, _118: String) -> bool:
	var _119: int = get_position(_117)
	var _120: int = get_position(_118)


	if _119 == _120:
		return _117 < _118

	return _119 < _120






static func _o404feccb(_121: String) -> String:
	var _122: String = str(_o64a901df(_121).get("section", ""))


	return _121 if _122.is_empty() else _122




static func _o35eedaf7(_123: String) -> Array[String]:
	var _124: Array[String] = []

	refresh_index()
	_124.assign(section_index.get(_123, []))

	return _124





static func _oddccc855(_125: String) -> String:
	var _126: String = _125 + _o4acb4964
	var _127: String = _o988b3fa5(_126)


	return "" if _127 == _126 else _127
