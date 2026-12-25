class_name SkillGuide

extends ListInterface





























@onready var scroll: ScrollContainer = $"Frame/Container/Content/Sub Frame/Content/Scroll"




@onready var title_label: Label = $"Frame/Container/Header/Elements/Skill Name/Inner/Name"
@onready var _ode4272d8: TextureRect = $"Frame/Container/Header/Elements/Skill Name/Inner/Skill Icon"


@onready var previous_button: TextureButton = $"Frame/Container/Header/Elements/Left"
@onready var _o1f18e288: TextureButton = $"Frame/Container/Header/Elements/Right"


@onready var _o756c454b: VBoxContainer = $"Frame/Container/Content/Sub Frame/Content/Scroll/Margin/List"





@onready var description_label: Label = $"Frame/Container/Content/Sub Frame/Content/Scroll/Margin/List/Description"


@onready var _o09949a5b: VBoxContainer = $"Frame/Container/Content/Categories/Scroll/List"


@onready var _o66a5d693: NinePatchRect = $"Frame/Container/Content/Categories"





@onready var item_info: MenuPopup = $"Frame/Item Info Popup"


@onready var _of04d8e5a: TextureRect = $"Frame/Item Info Popup/Frame/Container/Header/Elements/Icon"


@onready var _o071eae12: ScrollContainer = $"Frame/Item Info Popup/Frame/Container/Content/Body/Scroll"


@onready var _o718a3605: RichTextLabel = $"Frame/Item Info Popup/Frame/Container/Content/Body/Scroll/Details/List/Summary"



@onready var _ob61cff6f: GridContainer = $"Frame/Item Info Popup/Frame/Container/Content/Body/Scroll/Details/List/Grid"
@onready var _obac73113: RichTextLabel = $"Frame/Item Info Popup/Frame/Container/Content/Body/Scroll/Details/List/Grid/Attack"
@onready var _o832bedd1: RichTextLabel = $"Frame/Item Info Popup/Frame/Container/Content/Body/Scroll/Details/List/Grid/Defense"
@onready var _o0b4272a6: RichTextLabel = $"Frame/Item Info Popup/Frame/Container/Content/Body/Scroll/Details/List/Grid/Bonuses"
@onready var _o3b282f22: RichTextLabel = $"Frame/Item Info Popup/Frame/Container/Content/Body/Scroll/Details/List/Grid/Properties"
@onready var _o162f0495: RichTextLabel = $"Frame/Item Info Popup/Frame/Container/Content/Body/Scroll/Details/List/Grid/Set Bonus"


@onready var _o14cc4a4f: RichTextLabel = $"Frame/Item Info Popup/Frame/Container/Content/Body/Scroll/Details/List/Description"





@onready var _o4a90d752: MenuPopup = $"Frame/Skill Picker Popup"



@onready var _o6b079c7b: GridContainer = $"Frame/Skill Picker Popup/Frame/Container/Content/Body/Skills"






var selected_skill: String = ""



var _ob4abb396: int = -1



var _o2abe5154: Dictionary = {}


var teleport_element: PackedScene = preload("res://resources/teleport_element.tscn")







const _o75045d17: float = 0.25






func _ready() -> void :

	previous_button.pressed.connect(_ob58b510a.bind(-1))
	_o1f18e288.pressed.connect(_ob58b510a.bind(1))

	_o55fccf4a()


	register_popups([item_info, _o4a90d752])


	item_info.accepted.connect(item_info.close)
	_o4a90d752.accepted.connect(_o4a90d752.close)

	list_container = _o756c454b
	row_scene = preload("res://resources/guide_element.tscn")

	super._ready()






func _ob58b510a(_0: int) -> void :
	var _1: Array = Modules._occbfc01c.keys()
	var _2: int = 0


	for _3 in _1.size():
		if Modules._occbfc01c[_1[_3]].to_lower() == selected_skill:
			_2 = _3
			break




	for _4 in _1.size():
		_2 = wrapi(_2 + _0, 0, _1.size())

		if Modules._occbfc01c[_1[_2]].to_lower() in Utils.guides_definitions:
			display(_1[_2])
			return


func display(_5: Modules.Skills) -> void :
	selected_skill = Modules._occbfc01c[_5].to_lower()
	_ob4abb396 = _5



	item_info.close()
	_o4a90d752.close()

	title_label.text = tr(selected_skill.to_upper() + "_NAME")
	_ode4272d8.texture = Resources._o85e94027[_5]


	if not selected_skill in Utils.guides_definitions:
		Log.error("Skill guide not found for: " + selected_skill, "SkillGuide")
		return

	_o08d01e39()


	await get_tree().process_frame

	var _6 = Utils.guides_definitions[selected_skill]

	var _7 = "description" in _6
	var _8 = "categories" in _6


	if not _7 and not _8:
		Log.error("Skill guide has no description or categories: " + selected_skill, "SkillGuide")
		return


	var _9 = false


	if _7:
		var _10 = teleport_element.instantiate()
		_o09949a5b.add_child(_10)
		_10._o7bf6b2bd(tr("DESCRIPTION"))
		_10.pressed.connect(handle_category_pressed.bind("description"))

		handle_category_pressed("description")
		_9 = true


	if _8:
		for _11 in _6.categories:
			var _12 = teleport_element.instantiate()
			_o09949a5b.add_child(_12)
			_12._o7bf6b2bd(_11.capitalize())
			_12.pressed.connect(handle_category_pressed.bind(_11))

			if not _9:
				handle_category_pressed(_11)
				_9 = true

	show()




func populate_row(_13: Node, _14: Dictionary) -> void :
	var _15 = _14.type if "type" in _14 else "item"


	_o2abe5154[str(_14.key)] = _14

	var _16: int = Utils._oce70b18e(_ob4abb396, int(_14.level))

	if not "second_skill" in _14:
		(_13 as GuideElement).update(_14.key, _14.name, _14.level, _15)
	else:

		var _17: int = _o8ec0bf41(str(_14.second_skill))
		var _18: String = Utils._o830c29c2(_17)

		_16 = maxi(_16, Utils._oce70b18e(_17, int(_14.second_level)))

		(_13 as GuideElement).update(_14.key, _14.name, _14.level, _15, _18, _14.second_level)


	(_13 as GuideElement)._od899e758(Utils._oa2599323(_16))


func handle_category_pressed(_19: String) -> void :
	var _20 = Utils.guides_definitions[selected_skill]



	item_info.close()
	_o2abe5154.clear()

	clear()
	description_label.hide()


	await get_tree().process_frame


	if _19 == "description":
		description_label.text = _20.description
		description_label.show()
		return

	if not _19 in _20.categories:
		Log.error("Category not found in guide: " + _19, "SkillGuide")
		return


	set_items(_20.categories[_19])


func _o08d01e39() -> void :
	for _21 in _o09949a5b.get_children():
		_21.queue_free()








func _o4ad0108a(_22: String) -> void :
	var _23: Dictionary = _o2abe5154.get(_22, {})

	if _23.get("type", "item") != "item":
		return

	_o328e775b(_22, _23)





func _o328e775b(_24: String, _25: Dictionary) -> void :
	var _26: Dictionary = Utils._o18db31c8(_24)



	var _27: bool = _24 in Utils.item_definitions

	_of04d8e5a.texture = Resources.get_item_icon(_24)
	item_info.set_title(str(_26.name) if _27 else str(_25.name).capitalize())

	var _28: Dictionary = _26.attackStats if "attackStats" in _26 else Utils._o59605080()
	var _29: Dictionary = _26.defenseStats if "defenseStats" in _26 else Utils._o59605080()
	var _30: Dictionary = _26.bonuses if "bonuses" in _26 else Utils._o1851f924()

	var _31: String = Utils._o2bd740f4(_26)
	var _32: String = Utils._o175d55c9(Utils._oa8a8eaf8(_24))
	var _33: String = Utils._o21becd7d(_26.description) if "description" in _26 else ""



	_obac73113.visible = Utils._oaaa10845(_28)
	_o832bedd1.visible = Utils._oaaa10845(_29)
	_o0b4272a6.visible = Utils._oaaa10845(_30)
	_o3b282f22.visible = not _31.is_empty()
	_o162f0495.visible = not _32.is_empty()
	_o14cc4a4f.visible = not _33.is_empty()



	_obac73113.text = Utils._o0ec8d398(tr("ATTACK_STATS"), _28)
	_o832bedd1.text = Utils._o0ec8d398(tr("DEFENSE_STATS"), _29)
	_o0b4272a6.text = Utils._o51bbdcf8(_30)
	_o3b282f22.text = _31
	_o162f0495.text = _32
	_o14cc4a4f.text = _33

	_ob61cff6f.visible = _obac73113.visible or _o832bedd1.visible or _o0b4272a6.visible\
	or _o3b282f22.visible or _o162f0495.visible

	_o718a3605.text = _o748bf66f(_25, _26, _27)


	_o071eae12.scroll_vertical = 0

	item_info.open()








func _o748bf66f(_34: Dictionary, _35: Dictionary, _36: bool) -> String:
	var _37: PackedStringArray = []

	var _38: int = int(_35.rarity) if "rarity" in _35 else Modules.ItemRarity.Common


	if _38 != Modules.ItemRarity.Common and _38 in Modules._o37a56d1b:
		_37.append("[color=" + Modules._oe81e8a0e[_38] + "]" + tr(Modules._o37a56d1b[_38]) + "[/color]")


	_37.append(_oa9997451(_ob4abb396, int(_34.level)))

	if "second_skill" in _34:
		_37.append(_oa9997451(_o8ec0bf41(str(_34.second_skill)), int(_34.second_level)))


	if "requirements" in _35:
		var _39: Dictionary = Utils._o1e91d186(_35.requirements)

		_37.append(_oa9997451(_39.skill, _39.level))
		_37.append(_oa9997451(_39.second_skill, _39.second_level))

	if "price" in _35:
		_37.append(tr("PRICE") + ": " + Utils._o1d4231fd(int(_35.price)))

	var _40: PackedStringArray = []

	for _41 in _37:
		if not _41.is_empty() and not _41 in _40:
			_40.append(_41)

	if not _36:
		_40.append(tr("NO_ITEM_DETAILS"))

	return "\n".join(_40)






func _oa9997451(_42: int, _43: int) -> String:
	if _42 < 0 or _42 >= Modules.Skills.size():
		return ""

	var _44: String = Utils._o48767fa7(_42, _43)
	var _45: String = Utils._o830c29c2(_42)

	return "[color=" + _44 + "]" + tr("REQUIRES_LEVEL") % [_45, _43] + "[/color]"



func _o8ec0bf41(_46: String) -> int:
	for _47 in Modules._occbfc01c:
		if Modules._occbfc01c[_47].to_lower() == _46.to_lower():
			return _47

	return -1




func handle_skill_name_pressed() -> void :

	item_info.close()

	_o832accc2()

	_o4a90d752.open()







func _o55fccf4a() -> void :
	var _48: Array = Modules._occbfc01c.keys()

	for _49 in mini(_48.size(), _o6b079c7b.get_child_count()):
		var _50: AbilitySlotElement = _o6b079c7b.get_child(_49) as AbilitySlotElement
		var _51: int = _48[_49]


		_50.draggable = false

		if _51 in Resources._o85e94027:
			_50.icon.texture = Resources._o85e94027[_51]


			_50.icon.anchor_left = _o75045d17
			_50.icon.anchor_top = _o75045d17
			_50.icon.anchor_right = 1.0 - _o75045d17
			_50.icon.anchor_bottom = 1.0 - _o75045d17

		_50.pressed.connect(_oa24eb9c4.bind(_51))








func _o832accc2() -> void :
	var _52: Array = Modules._occbfc01c.keys()

	for _53 in mini(_52.size(), _o6b079c7b.get_child_count()):
		var _54: AbilitySlotElement = _o6b079c7b.get_child(_53) as AbilitySlotElement
		var _55: int = _52[_53]

		_54.visible = Modules._occbfc01c[_55].to_lower() in Utils.guides_definitions



		_54.set_tooltip(Utils._o830c29c2(_55))


		_54.set_pressed_no_signal(_55 == _ob4abb396)





func _oa24eb9c4(_56: Modules.Skills) -> void :
	display(_56)
