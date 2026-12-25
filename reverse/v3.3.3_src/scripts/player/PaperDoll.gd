class_name PaperDoll

extends RefCounted










const _o1c027fd7: Texture2D = preload("res://images/sprites/player/bases/skin_2.png")
const _oe6833872: Texture2D = preload("res://images/sprites/player/bases_headless/skin_2.png")




const _o90af0134: Array[String] = [
	"Eyes", "Hair", "Legs", "Chest", "Legplates", "Chestplate", "Helmet", "Boots", "Skin", "HelmetSkin", "Cape", 
	"CapeSkin", "Shield", "ShieldSkin", "Weapon", "WeaponSkin"
]


const _o6d064bac: Array[String] = ["Cape", "CapeSkin"]
const _o4e7cd215: Array[String] = ["Weapon", "WeaponSkin"]


const _oe487600d: String = "Chest"











static func build(_0: Sprite2D, _1: Array, _2: Dictionary, _3: bool = false) -> void :
	clear_layers(_0)


	if "eyes_type" in _2:
		add_appearance_layer(_0, "Eyes", int(_2.eyes_type), Resources._offdc30a4, int(_2.eyes_colour))

	if "hair_type" in _2 and "hair_colour" in _2:
		add_appearance_layer(_0, "Hair", int(_2.hair_type), Resources._o50284d46, int(_2.hair_colour))

	if "legs_type" in _2:
		add_appearance_layer(_0, "Legs", int(_2.legs_type), Resources._o5aa8c843)

	if "chest_type" in _2:
		add_appearance_layer(_0, "Chest", int(_2.chest_type), Resources._o761a1d5f, int(_2.chest_colour))

	for _4 in _1:
		add_equipment_layer(_0, _4)

	var _5: Dictionary = _o39c9aa0a(_1)

	update_visibility(_0, _5, int(_2.get("skin_type", 0)), int(_2.get("skin_colour", 0)))
	_o2cee01a8(_0, _5, _3)





static func clear_layers(_6: Sprite2D) -> void :
	for _7 in _6.get_children():
		_6.remove_child(_7)
		_7.queue_free()








static func add_appearance_layer(_8: Sprite2D, _9: String, _10: int, _11: Dictionary, _12: int = -1) -> void :

	if not _10 in _11:
		return



	var _13: Texture2D = Resources._o3b24dc59(_11, _10, _12)


	if _13 == null:
		return

	add_layer(_8, _9, _13)





static func add_equipment_layer(_14: Sprite2D, _15: Dictionary) -> void :

	if not "key" in _15 or _15.key == "" or _15.path_type == "" or _15.path_type == "mounts":
		return



	var _16: Texture2D = Utils._oe7274a75(_15.type, _15.key)


	if _16 == null:
		return

	add_layer(_14, str(_15.type), _16)






static func add_layer(_17: Sprite2D, _18: String, _19: Texture2D) -> void :
	var _20: Sprite2D = Sprite2D.new()

	_20.name = _18
	_20.texture = _19
	_20.hframes = _17.hframes
	_20.vframes = _17.vframes

	_17.add_child(_20)






static func _o39c9aa0a(_21: Array) -> Dictionary:
	var _22: Dictionary = {
		"transparent": false, "show_hair_helmet": false, "show_hair_helmet_skin": false, "show_hair_skin": false, 
		"override_base": false, "foreground": false, "background": false
	}

	for _23 in _21:

		if not "type" in _23:
			continue



		if _23.type == Modules.Equipment.Helmet and _23.transparent:
			_22.transparent = true


		if _23.type == Modules.Equipment.Helmet and _23.show_hair:
			_22.show_hair_helmet = true

		if _23.type == Modules.Equipment.HelmetSkin and _23.show_hair:
			_22.show_hair_helmet_skin = true


		if _23.type == Modules.Equipment.Skin and _23.show_hair:
			_22.show_hair_skin = true


		if _23.override_base:
			_22.override_base = true


		if _23.foreground:
			_22.foreground = true

		if _23.background:
			_22.background = true

	return _22








static func update_visibility(_24: Sprite2D, _25: Dictionary, _26: int, _27: int) -> void :
	var _28: Sprite2D = _24.get_node_or_null(str(Modules.Equipment.HelmetSkin)) as Sprite2D
	var _29: Sprite2D = _24.get_node_or_null(str(Modules.Equipment.Skin)) as Sprite2D
	var _30: Sprite2D = _24.get_node_or_null(str(Modules.Equipment.WeaponSkin)) as Sprite2D
	var _31: Sprite2D = _24.get_node_or_null(str(Modules.Equipment.ShieldSkin)) as Sprite2D
	var _32: Sprite2D = _24.get_node_or_null(str(Modules.Equipment.CapeSkin)) as Sprite2D

	var _33: Sprite2D = _24.get_node_or_null(str(Modules.Equipment.Helmet)) as Sprite2D
	var _34: Sprite2D = _24.get_node_or_null(str(Modules.Equipment.Chestplate)) as Sprite2D
	var _35: Sprite2D = _24.get_node_or_null(str(Modules.Equipment.Legplates)) as Sprite2D
	var _36: Sprite2D = _24.get_node_or_null(str(Modules.Equipment.Weapon)) as Sprite2D
	var _37: Sprite2D = _24.get_node_or_null(str(Modules.Equipment.Shield)) as Sprite2D
	var _38: Sprite2D = _24.get_node_or_null(str(Modules.Equipment.Cape)) as Sprite2D

	var _39: Sprite2D = _24.get_node_or_null("Hair") as Sprite2D
	var _40: Sprite2D = _24.get_node_or_null("Eyes") as Sprite2D
	var _41: Sprite2D = _24.get_node_or_null("Legs") as Sprite2D
	var _42: Sprite2D = _24.get_node_or_null("Chest") as Sprite2D


	if _26 in Resources._o4d5f6938 and _27 in Resources._o4d5f6938[_26]:
		_24.texture = Resources._o3b24dc59(Resources._o4d5f6938, _26, _27)
	else:
		_24.texture = _o1c027fd7


	if _25.transparent and not _28:

		if _26 in Resources._o13860ab5 and _27 in Resources._o13860ab5[_26]:
			_24.texture = Resources._o3b24dc59(Resources._o13860ab5, _26, _27)
		else:
			_24.texture = _oe6833872


	if _31 and _37:
		_37.visible = false


	if _29:

		if _25.override_base:
			_24.texture = _29.texture



		for _43 in [_33, _34, _35, _41, _42]:
			if _43:
				_43.visible = false

	else:

		if _28 and _33:
			_33.visible = false


		if _41:
			_41.visible = not _35

		if _42:
			_42.visible = not _34




	if _39:
		if _29 and not _25.show_hair_skin:
			_39.visible = false
		elif _28:
			_39.visible = _25.show_hair_helmet_skin
		elif _29:
			_39.visible = _25.show_hair_skin
		elif _33:
			_39.visible = _25.show_hair_helmet
		else:
			_39.visible = true



	if _40:
		_40.visible = ( not _25.transparent and not _25.override_base) or (_25.transparent and _28 != null)


	if _30 and _36:
		_36.visible = false

	if _32 and _38:
		_38.visible = false






static func _o2cee01a8(_44: Sprite2D, _45: Dictionary, _46: bool) -> void :
	_44.frame = 0
	_44.flip_h = _46

	for _47 in _44.get_children():
		(_47 as Sprite2D).frame = 0
		(_47 as Sprite2D).flip_h = _46

	_ob915665d(_44, _45.foreground, _45.background)








static func _ob915665d(_48: Sprite2D, _49: bool, _50: bool, _51: bool = false) -> void :
	var _52: Array[Node] = _48.get_children()


	_52.sort_custom( func(_56: Node, _57: Node) -> bool:
		var _58: float = _o29d3636c(_56, _49, _50, _51)
		var _59: float = _o29d3636c(_57, _49, _50, _51)

		return _58 < _59 or (_58 == _59 and _oe01da1b7(_56) < _oe01da1b7(_57)))

	for _60 in _52.size():
		_48.move_child(_52[_60], _60)







static func _o29d3636c(_61: Node, _62: bool, _63: bool, _64: bool) -> float:
	var _65: String = _o71ac1913(_61)


	if _65 in _o6d064bac and (_63 or ( not _64 and not _62)):
		return -1.0


	if _65 in _o6d064bac and _64:
		return _o90af0134.size()


	if _65 in _o4e7cd215 and _64:
		return _o90af0134.find(_oe487600d) - 0.5

	return _oe01da1b7(_61)




static func _oe01da1b7(_66: Node) -> int:
	var _67: int = _o90af0134.find(_o71ac1913(_66))

	return _67 if _67 >= 0 else _o90af0134.size()




static func _o71ac1913(_68: Node) -> String:
	var _69: String = String(_68.name)

	return Modules._o128a04ca.get(int(_69), _69) if _69.is_valid_int() else _69
