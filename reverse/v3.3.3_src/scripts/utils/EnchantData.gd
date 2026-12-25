class_name EnchantData

extends RefCounted















static var keys_by_id: Dictionary = {}


static var _o51ec6100: int = -1
static var _o1e0a7be5: int = -1






const _o29278e11: Array[String] = [
	"none", "melee", "bow", "staff", "rod", "pickaxe", "axe", "scythe", "helmet", "chestplate", "legplates", "boots", 
	"shield", "cape", "pendant", "ring"
]



const _o55ca0e12: Dictionary = {
	Enums.Equipment.ToolAxe: "axe", 
	Enums.Equipment.ToolPickaxe: "pickaxe", 
	Enums.Equipment.ToolFishingRod: "rod", 
	Enums.Equipment.ToolScythe: "scythe"
}


const _of00aad67: Dictionary = {
	"bow": "bow", 
	"staff": "staff"
}


const _o1ac8700f: Dictionary = {
	Enums.Equipment.Helmet: "helmet", 
	Enums.Equipment.Pendant: "pendant", 
	Enums.Equipment.Chestplate: "chestplate", 
	Enums.Equipment.Shield: "shield", 
	Enums.Equipment.Ring: "ring", 
	Enums.Equipment.Legplates: "legplates", 
	Enums.Equipment.Cape: "cape", 
	Enums.Equipment.Boots: "boots"
}


const _ofb23cfd7: Dictionary = {
	"water": Enums.Element.Water, 
	"earth": Enums.Element.Earth, 
	"air": Enums.Element.Air, 
	"fire": Enums.Element.Fire, 
	"lightning": Enums.Element.Lightning, 
	"void": Enums.Element.Void, 
	"holy": Enums.Element.Holy
}


const _oe6181322: Array[int] = [
	Enums.Element.Water, Enums.Element.Earth, Enums.Element.Air, Enums.Element.Fire, 
	Enums.Element.Lightning, Enums.Element.Void, Enums.Element.Holy
]





const _o125b4ace: Dictionary = {
	"maxStacks": ["stacks", 1.0], 
	"healthBelow": ["health", 1.0], 
	"healthCeiling": ["health", 1.0]
}


const _ob8c42674: String = "Ms"


const _o35d17ddb: Array[String] = ["", "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X"]


const _o628068d3: String = "{{_}}"


const _o1e890301: String = "ENCHANT_DESC_PRISMATIC"


const _oa5b3cec7: String = "#8d8d8d"
const _o827d4b42: String = "#ffd966"
const _o86cff617: String = "#ffffff"


const _o93a8a416: String = "res://images/sprites/enchantments/"


const _o355a7870: String = "res://images/interface/enchantments/"



const _oc9cee29d: Dictionary = {
	"executioner": "doubleedge", 
	"fishing_range": "splash", 
	"bait_saver": "magicquiver", 
	"double_catch": "oceansabundance", 
	"trophy_luck": "fishersgift"
}



const _oad75f122: String = "prismatic"
const _o9c151a47: String = "prismatic_mask"


const _o200c0107: int = 7
const _o3c6f1d8c: Color = Color("#9a9a9a")
const _o5cf04acb: Color = Color("#222222")
const _od133492f: Color = Color(0, 0, 0, 0)


const _oe985e81e: Array[int] = [0, 0, 1, 2, 2]






static func _ob9d2774b() -> Dictionary:
	return Utils.enchantment_definitions


static func ensure_index() -> void :
	var _0: Dictionary = _ob9d2774b()


	if _o51ec6100 == Utils._o778be3cb and _o1e0a7be5 == _0.size():
		return

	keys_by_id.clear()

	for _1 in _0:
		keys_by_id[int(_0[_1].get("id", -1))] = _1

	_o51ec6100 = Utils._o778be3cb
	_o1e0a7be5 = _0.size()




static func _o85a26e9e(_2: int) -> String:
	ensure_index()

	return keys_by_id.get(_2, "")




static func _oa2d2261a(_3: int) -> Dictionary:
	var _4: String = _o85a26e9e(_3)

	return _ob9d2774b().get(_4, {}) if not _4.is_empty() else {}




static func _o7b35eb6e(_5: int) -> bool:
	return not _o85a26e9e(_5).is_empty()


static func get_ids() -> Array[int]:
	ensure_index()

	var _6: Array[int] = []

	for _7 in keys_by_id:
		_6.append(int(_7))

	_6.sort()

	return _6




static func translate(_8: String) -> String:
	return String(TranslationServer.translate(_8))




static func get_display_name(_9: int) -> String:
	var _10: Dictionary = _oa2d2261a(_9)


	if _10.is_empty():
		return ""


	if _od7313965(_9):
		return translate("ENCHANT_NAME_PRISMATIC") + " " + _o35d17ddb[get_prismatic_count(_9)]

	var _11: String = "ENCHANT_NAME_" + _o85a26e9e(_9).to_upper()
	var _12: String = translate(_11)


	return str(_10.get("name", _11)) if _12 == _11 else _12





static func get_label(_13: int, _14: int) -> String:

	if not _o10021b4d(_13):
		return get_display_name(_13)

	return get_display_name(_13) + " " + _o8927ffcb(_14)




static func _o10021b4d(_15: int) -> bool:
	return int(_oa2d2261a(_15).get("maxLevel", 5)) > 1 and not _od7313965(_15)




static func _o8927ffcb(_16: int) -> String:
	return _o35d17ddb[_16] if _16 > 0 and _16 < _o35d17ddb.size() else str(_16)




static func _od7313965(_17: int) -> bool:
	return _oa2d2261a(_17).has("prismatic")




static func get_prismatic_count(_18: int) -> int:
	return int(_oa2d2261a(_18).get("prismatic", {}).get("elements", 0))




static func _o3348f0d7(_19: int) -> Array[int]:
	var _20: Array[int] = []

	for _21 in range(_oe6181322.size()):

		if (_19 & (1 << _21)) != 0:
			_20.append(_oe6181322[_21])

	return _20




static func is_retired(_22: int) -> bool:
	return bool(_oa2d2261a(_22).get("retired", false))




static func _o77ef79a9(_23: int) -> int:
	return int(_ofb23cfd7.get(str(_oa2d2261a(_23).get("element", "")), -1))




static func _o57111ce7(_24: int) -> String:
	var _25: int = _o77ef79a9(_24)

	return Modules._oeec23d33.get(_25, _o86cff617) if _25 >= 0 else _o86cff617




static func _o53578b07(_26: int) -> Array:
	return _oa2d2261a(_26).get("fits", [])




static func _o1901e0e5(_27: int) -> Array:
	return _oa2d2261a(_27).get("legacyFits", [])





static func get_category(_28: String) -> String:
	var _29: Dictionary = Utils._o18db31c8(_28)


	if not _29.has("equipmentType"):
		return "none"

	var _30: int = int(_29.equipmentType)


	if _30 != Enums.Equipment.Weapon:
		return _o1ac8700f.get(_30, "none")

	var _31: int = int(_29.get("toolbelt", -1))


	if _o55ca0e12.has(_31):
		return _o55ca0e12[_31]

	return _of00aad67.get(str(_29.get("weaponType", "")), "melee")





static func _oc27fca16(_32: int, _33: String) -> bool:
	return _o53578b07(_32).has(_33) or _o1901e0e5(_32).has(_33)






static func _oe9cc67e8(_34: int, _35: String) -> bool:
	return _o1901e0e5(_34).has(_35) and not _o53578b07(_34).has(_35)







static func _o9b6165be(_36: String) -> bool:
	return not _od2ad77c3(get_category(_36)).is_empty()




static func format_number(_37: float) -> String:

	if is_equal_approx(_37, roundf(_37)):
		return str(int(roundf(_37)))

	return String.num(_37, 2)






static func _o7d4a17a6(_38: Array, _39: int) -> String:

	if _38.is_empty():
		return ""


	if _39 > 0:
		return format_number(float(_38[clampi(_39 - 1, 0, _38.size() - 1)]))

	var _40: Array[String] = []
	var _41: bool = true

	for _42 in _38:
		_40.append(format_number(float(_42)))
		_41 = _41 and is_equal_approx(float(_42), float(_38[0]))

	return _40[0] if _41 else "/".join(_40)





static func _o466d381d(_43: int, _44: int) -> Dictionary:
	var _45: Dictionary = _oa2d2261a(_43)
	var _46: Dictionary = {}

	for _47 in _45:
		var _48: Variant = _45[_47]


		if _48 is Array and _o2da47d2b(_48):
			_46[_47] = _o7d4a17a6(_48, _44)

			continue


		if not (_48 is int or _48 is float):
			continue

		var _49: String = str(_47)
		var _50: float = 1.0


		if _o125b4ace.has(_47):
			_49 = _o125b4ace[_47][0]
			_50 = _o125b4ace[_47][1]
		elif _49.ends_with(_ob8c42674) and _49.length() > _ob8c42674.length():
			_49 = _49.trim_suffix(_ob8c42674)
			_50 = 1000.0

		_46[_49] = format_number(float(_48) / _50)

	return _46




static func _o2da47d2b(_51: Array) -> bool:
	if _51.is_empty():
		return false

	for _52 in _51:
		if not (_52 is int or _52 is float):
			return false

	return true







static func _o48f2247e(_53: Dictionary, _54: int, _55: String) -> float:
	var _56: int = _ocb2bb598(get_entry(_53, _54))
	var _57: Array = _oa2d2261a(_54).get("amount", [])


	if _56 <= 0 or _57.is_empty() or not _oc27fca16(_54, get_category(_55)):
		return 0.0

	var _58: float = float(_57[clampi(_56 - 1, 0, _57.size() - 1)])
	var _59: Dictionary = _oa2d2261a(_54)

	return minf(_58, float(_59.cap)) if _59.has("cap") else _58





static func _od05d54c2(_60: int, _61: int) -> String:

	if is_retired(_60):
		return translate("ENCHANT_RETIRED")

	var _62: String = _o1e890301 if _od7313965(_60) else "ENCHANT_DESC_" + _o85a26e9e(_60).to_upper()
	var _63: String = translate(_62)


	if _63 == _62:
		_63 = str(_oa2d2261a(_60).get("description", ""))

	return _63.format(_o466d381d(_60, _61), _o628068d3)




static func _o55035afb(_64: int) -> String:
	var _65: Array[String] = []

	for _66 in _o3348f0d7(_64):
		_65.append("[color=" + Modules._oeec23d33.get(_66, _o86cff617) + "]" + translate(Modules._oe3905b8a[_66]) + "[/color]")

	return translate(_o1e890301).format({"elements": join_list(_65)}, _o628068d3)




static func join_list(_67: Array[String]) -> String:
	match _67.size():
		0:
			return ""
		1:
			return _67[0]
		2:
			return translate("ENCHANT_JOIN_TWO").format({"first": _67[0], "last": _67[1]}, _o628068d3)


	var _68: String = ", ".join(_67.slice(0, _67.size() - 1))

	return translate("ENCHANT_JOIN_MANY").format({"first": _68, "last": _67[-1]}, _o628068d3)







static func get_line(_69: int, _70: int, _71: String = "") -> String:
	var _72: String = get_label(_69, _70)


	if is_retired(_69) or ( not _71.is_empty() and not _oc27fca16(_69, _71)):
		var _73: String = translate("ENCHANT_RETIRED") if is_retired(_69) else translate("ENCHANT_INERT")

		return "[color=" + _oa5b3cec7 + "]" + _72 + ": " + _73 + "[/color]"


	if _od7313965(_69):
		return _72 + ": " + _o55035afb(_70)

	var _74: String = _od05d54c2(_69, _70)


	if _74.is_empty():
		return "[color=" + _o57111ce7(_69) + "]" + _72 + "[/color]"

	return "[color=" + _o57111ce7(_69) + "]" + _72 + ": " + _74 + "[/color]"






static func _ofc7649b2(_75: Dictionary, _76: String = "") -> Array[String]:
	var _77: String = get_category(_76) if not _76.is_empty() else ""
	var _78: Array[String] = []
	var _79: bool = false

	for _80 in _o93a5fe67(_75):
		var _81: int = _ocb2bb598(get_entry(_75, _80))

		_78.append(get_line(_80, _81, _77))

		_79 = _79 or ( not _77.is_empty() and _oe9cc67e8(_80, _77))


	if _79:
		_78.append("[color=" + _o827d4b42 + "]" + translate("ENCHANT_LEGACY_RING") + "[/color]")

	return _78




static func _o93a5fe67(_82: Dictionary) -> Array[int]:
	var _83: Array[int] = []

	for _84 in _82:

		if _o7b35eb6e(int(_84)):
			_83.append(int(_84))

	_83.sort()

	return _83





static func get_entry(_85: Dictionary, _86: int) -> Variant:
	return _85.get(_86, _85.get(str(_86), {}))




static func _ocb2bb598(_87: Variant) -> int:
	return int(_87.get("level", 0)) if _87 is Dictionary else int(_87)




static func get_summary(_88: Dictionary) -> String:
	var _89: Array[String] = []

	for _90 in _o93a5fe67(_88):
		_89.append(get_label(_90, _ocb2bb598(get_entry(_88, _90))))

	return ", ".join(_89)




static func _o36322f67(_91: String) -> String:
	return translate("ENCHANT_FITS_" + _91.to_upper())


static func _o1fa4d813() -> Array[String]:
	return _o29278e11.slice(1)




static func _od2ad77c3(_92: String) -> Array[int]:
	var _93: Array[int] = []

	for _94 in get_ids():

		if _o53578b07(_94).has(_92) and not is_retired(_94):
			_93.append(_94)

	return _93





static func _o2ef65e3a(_95: int) -> String:

	if _od7313965(_95):
		var _96: int = get_prismatic_count(_95)
		var _97: String = "ENCHANT_CODEX_PRISMATIC_ONE" if _96 == 1 else "ENCHANT_CODEX_PRISMATIC"

		return translate(_97).format({"count": _96}, _o628068d3)

	return _od05d54c2(_95, 0)




static func _o6bd8a32f(_98: int) -> String:
	var _99: Array[String] = []

	for _100 in _o53578b07(_98):
		_99.append(_o36322f67(_100))

	var _101: String = translate("ENCHANT_CODEX_FITS").format({"gear": join_list(_99)}, _o628068d3)
	var _102: int = _o77ef79a9(_98)


	if _102 >= 0:
		_101 += " " + translate("ENCHANT_CODEX_ELEMENT").format({"element": translate(Modules._oe3905b8a[_102])}, 
			_o628068d3)


	if not _o1901e0e5(_98).is_empty():
		_101 += " " + translate("ENCHANT_CODEX_LEGACY")

	return _101








static func _o06142e06(_103: int, _104: int = 1) -> Texture2D:
	var _105: String = _o85a26e9e(_103)


	if _105.is_empty():
		return null


	if _od7313965(_103):
		return _o604febdd(_104)

	var _106: Texture2D = get_art(_105)


	if _106:
		return _106


	if _oc9cee29d.has(_105):
		_106 = get_art(_oc9cee29d[_105])

		if _106:
			return _106

	return _ocaefad0c("frame:" + _105, _o630bd4c6(_103))






static func get_art(_107: String, _108: String = _o93a8a416) -> Texture2D:
	var _109: String = _o54e4dd6c(_107, _108)


	if _108.begins_with(Resources._o4ee5c4bd):
		return Resources._o005afcda(_109.trim_prefix(Resources._o4ee5c4bd))

	var _110: Texture2D = Resources.SpriteOverrides.get(_109.trim_prefix(Resources._o83e635bb)) as Texture2D

	return _110 if _110 else Resources._o0c3a47ce(_109) as Texture2D





static func _o54e4dd6c(_111: String, _112: String = _o93a8a416) -> String:
	return _112 + _111.replace("_", "") + ".png"






static func get_icon(_113: int, _114: int = 1) -> Texture2D:
	var _115: String = _o85a26e9e(_113)


	if _115.is_empty():
		return null


	if _od7313965(_113):
		var _116: String = "prismatic_icon:" + str(_114)


		if Resources.resource_cache.has(_116):
			return Resources.resource_cache[_116]

		var _117: Image = _oae90a554(_oc7eed99b(_114), _o355a7870)


		if _117 == null:
			return _o06142e06(_113, _114)

		var _118: ImageTexture = ImageTexture.create_from_image(_117)

		Resources.resource_cache[_116] = _118

		return _118

	var _119: Texture2D = get_art(_115, _o355a7870)

	return _119 if _119 else _o06142e06(_113, _114)




static func _o630bd4c6(_120: int) -> Color:
	var _121: int = _o77ef79a9(_120)

	return Color(Modules._oeec23d33[_121]) if _121 >= 0 else _o3c6f1d8c





static func _ocaefad0c(_122: String, _123: Color) -> Texture2D:

	if Resources.resource_cache.has(_122):
		return Resources.resource_cache[_122]

	var _124: Image = Image.create(_o200c0107, _o200c0107, false, Image.FORMAT_RGBA8)

	for _125 in range(_o200c0107):
		for _126 in range(_o200c0107):
			var _127: bool = _125 == 0 or _126 == 0 or _125 == _o200c0107 - 1 or _126 == _o200c0107 - 1
			var _128: bool = (_125 == 0 or _125 == _o200c0107 - 1) and (_126 == 0 or _126 == _o200c0107 - 1)

			_124.set_pixel(_125, _126, _od133492f if _128 else _123 if _127 else _o5cf04acb)

	var _129: ImageTexture = ImageTexture.create_from_image(_124)

	Resources.resource_cache[_122] = _129

	return _129





static func _o604febdd(_130: int) -> Texture2D:
	var _131: String = "prismatic:" + str(_130)


	if Resources.resource_cache.has(_131):
		return Resources.resource_cache[_131]

	var _132: Array[Color] = _oc7eed99b(_130)
	var _133: Image = _oae90a554(_132)


	if _133 == null:
		_133 = _o9a747333(_132)

	var _134: ImageTexture = ImageTexture.create_from_image(_133)

	Resources.resource_cache[_131] = _134

	return _134




static func _oc7eed99b(_135: int) -> Array[Color]:
	var _136: Array[Color] = []

	for _137 in _o3348f0d7(_135):
		_136.append(Color(Modules._oeec23d33.get(_137, _o86cff617)))


	if _136.is_empty():
		_136.append(_o3c6f1d8c)

	return _136








static func _oae90a554(_138: Array[Color], _139: String = _o93a8a416) -> Image:
	var _140: Texture2D = Resources._o0c3a47ce(_139 + _oad75f122 + ".png") as Texture2D
	var _141: Texture2D = Resources._o0c3a47ce(_139 + _o9c151a47 + ".png") as Texture2D


	if _140 == null or _141 == null:
		return null

	var _142: Image = _140.get_image()
	var _143: Image = _141.get_image()


	if _142 == null or _143 == null or _142.get_size() != _143.get_size():
		return null

	_142 = _142.duplicate()


	if _142.is_compressed():
		_142.decompress()


	if _143.is_compressed():
		_143.decompress()

	_142.convert(Image.FORMAT_RGBA8)
	_143.convert(Image.FORMAT_RGBA8)

	for _144 in range(_142.get_width()):
		for _145 in range(_142.get_height()):
			var _146: Color = _143.get_pixel(_144, _145)


			if _146.a <= 0.0:
				continue


			var _147: Color = _138[0] * _146.r + _138[1 % _138.size()] * _146.g\
			+ _138[2 % _138.size()] * _146.b
			var _148: Color = _142.get_pixel(_144, _145)
			var _149: Color = Color(_148.r * _147.r, _148.g * _147.g, _148.b * _147.b, _148.a)

			_142.set_pixel(_144, _145, _148.lerp(_149, _146.a))

	return _142




static func _o9a747333(_150: Array[Color]) -> Image:
	var _151: Image = Image.create(_o200c0107, _o200c0107, false, Image.FORMAT_RGBA8)

	for _152 in range(_o200c0107):
		for _153 in range(_o200c0107):
			var _154: bool = _152 == 0 or _153 == 0 or _152 == _o200c0107 - 1 or _153 == _o200c0107 - 1
			var _155: bool = (_152 == 0 or _152 == _o200c0107 - 1) and (_153 == 0 or _153 == _o200c0107 - 1)


			if _154:
				_151.set_pixel(_152, _153, _od133492f if _155 else _o5cf04acb)
				continue

			var _156: int = _oe985e81e[_152 - 1]

			_151.set_pixel(_152, _153, _150[_156 % _150.size()])

	return _151
