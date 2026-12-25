class_name Skills

extends Menu












@onready var scroll: ScrollContainer = $"Frame/Container/Scroll"


@onready var container: GridContainer = $"Frame/Container/Scroll/Grid"


@onready var totals: PanelContainer = $"Frame/Container/Totals"


@onready var _o58c3c921: VBoxContainer = $"Frame/Container/Arena"


@onready var _o4f8d8a62: GridContainer = $"Frame/Container/Arena/Grid"


@onready var _occ1e93c4: Label = $"Frame/Container/Arena/Totals/Rows/Class/Value"


@onready var _od33eaf77: Label = $"Frame/Container/Arena/Totals/Rows/Points/Value"


@onready var skill_info: SkillInfo = $"Skill Info"


@onready var total_level_value: Label = $"Frame/Container/Totals/Rows/Total Level/Value"


@onready var _o36099e7b: Label = $"Frame/Container/Totals/Rows/Total Experience/Value"






var total_experience: int = 0


var total_level: int = 0


var skill_element: PackedScene = preload("res://resources/skill_element.tscn")


var _oee47e40f: Dictionary = {}






const _of5ae3763: String = "Hint"



const _o62bbf474: String = "skills:%s"
const _oa50f3d25: String = "skills:guide"






signal experience_update(type: Modules.Skills, level: int)
signal level_update


signal skill_pin_toggled(type: int)


signal skill_info_opened(type: int)






func _ready() -> void :
	create_skills()


	skill_info.track_pressed.connect(skill_pin_toggled.emit)

	LessonTargets.register(_oa50f3d25, skill_info.info_button)


	StateHub.skills.changed.connect(refresh_from_state)
	refresh_from_state()

	StateHub.colosseum.changed.connect(_odc473b91)
	_odc473b91()



func refresh_from_state() -> void :
	for _0 in StateHub.skills.skills.values():
		update_skill(_0)


func _odc473b91() -> void :
	var _1: bool = StateHub.colosseum._o2335fb9f()

	_o6c72f3d6(_1)

	if _1:
		render_arena()
	else:
		clear_arena()




func _o6c72f3d6(_2: bool) -> void :
	scroll.visible = not _2
	totals.visible = not _2
	_o58c3c921.visible = _2


	if _2:
		skill_info.hide()



func render_arena() -> void :
	var _3: ColosseumState = StateHub.colosseum
	var _4: Dictionary = _3._o73f50fb1
	var _5: int = _3._ocacde530()

	for _6 in Modules._occbfc01c:

		if not _4.has(_6):
			remove_arena_row(_6)
			continue

		var _7: SkillElement = _o0d950c01(_6)

		_7._o84dc3f9b(int(_4[_6]), int(_3._o1bbde3bb.get(_6, -1)))
		_7._od750b481(_5 > 0 and _6 in _3._o69b0fb4b)

	_occ1e93c4.text = tr(_3._ocea186e2(int(_3.run["class"])))
	_od33eaf77.text = _o40e63101(_5, _3._o5f300236)







func _o40e63101(_8: int, _9: int) -> String:

	if _8 <= 0 or _9 <= 0:
		return str(_8)

	return "%d  (%s)" % [_8, tr("COLOSSEUM_HUB_RAISE") % [_9]]





func _o0d950c01(_10: int) -> SkillElement:
	if _oee47e40f.has(_10):
		return _oee47e40f[_10]

	var _11: SkillElement = skill_element.instantiate() as SkillElement

	_o4f8d8a62.add_child(_11)

	_11.name = Modules._occbfc01c[_10]
	_11.type = _10 as Modules.Skills

	if _10 in Resources._o85e94027:
		_11._o388eb121.texture = Resources._o85e94027[_10]

	_o1cb35aaa(_11, _10 in StateHub.colosseum._o69b0fb4b)

	var _12: String = StateHub.colosseum._obfdf3e85(_10)


	if _12 != "":
		Tooltip.attach(_11, _of5ae3763).set_text(_12)

	_oee47e40f[_10] = _11

	return _11






func _o1cb35aaa(_13: SkillElement, _14: bool) -> void :
	if _14:
		_13.pressed.connect(_oeb04223b.bind(_13.type))
		return

	_13.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_13.add_to_group(UIManager._o3d81a6a8)





func _oeb04223b(_15: int) -> void :

	if StateHub.colosseum._ocacde530() <= 0 or _15 not in StateHub.colosseum._o69b0fb4b:
		return

	ColosseumHub.send_level_up(_15)




func remove_arena_row(_16: int) -> void :
	if not _oee47e40f.has(_16):
		return

	(_oee47e40f[_16] as SkillElement).queue_free()
	_oee47e40f.erase(_16)


func clear_arena() -> void :
	for _17 in _oee47e40f.values():
		(_17 as SkillElement).queue_free()

	_oee47e40f.clear()


func toggle() -> void :
	super.toggle()

	skill_info.hide()


	sync()


func close(_18 = null) -> void :
	super.close()

	skill_info.hide()


func create_skills() -> void :
	for _19 in Modules._occbfc01c:

		if Utils._oae716bb4(_19):
			continue

		var _20: SkillElement = skill_element.instantiate() as SkillElement

		container.add_child(_20)


		_20.name = Modules._occbfc01c[_19]
		_20.type = _19

		if _19 in Resources._o85e94027:
			_20._o388eb121.texture = Resources._o85e94027[_19]


		_20.pressed.connect(handle_skill_info.bind(_20))

		LessonTargets.register(_o62bbf474 % str(_20.name).to_lower(), _20)


func update_skill(_21: Dictionary) -> int:

	var _22 = _21.type
	var _23 = _21.experience
	var _24 = _21.level
	var _25 = _21.percentage
	var _26 = _21.next_experience
	var _27 = _21.get("drain", 0)

	var _28: SkillElement = container.get_node(Modules._occbfc01c[_22]) as SkillElement


	if not _28:
		return 0


	var _29 = _23 - _28.experience


	var _30 = _24 != _28.level


	if _28:
		_28.update(_24, _25, _23, _26, _27)



	if skill_info.visible and skill_info.type == _22:
		handle_skill_info(_28, true)


	sync()


	experience_update.emit(_22, _24)


	if _30:
		level_update.emit()

	return _29


func handle_skill_info(_31: SkillElement, _32 = false) -> void :

	if not _32:
		if skill_info.visible:


			if skill_info.type == _31.type:
				skill_info.hide()
		else:
			skill_info.show()

	skill_info.update(_31.type, _31.level, _31.experience, _31.next_experience, _31.percentage)


	skill_info_opened.emit(_31.type)


func _o0a2412f8(_33: bool) -> void :
	skill_info._o5bbb5763(_33)



func _oe4f9250b(_34: String) -> SkillElement:
	for _35 in container.get_children():
		if (_35 as SkillElement).name.to_lower() == _34.to_lower():
			return _35 as SkillElement

	return null




func sync() -> void :
	total_experience = 0
	total_level = 0

	var _36: bool = Utils._o821b3e4e()

	for _37 in container.get_children():
		var _38: bool = _36 and Utils._o86271237(_37.type)


		_37.visible = not _38


		if _38 or _37.type == Modules.Skills.Loitering:
			continue

		total_experience += _37.experience
		total_level += _37.level

	_o2ff26af1()



func _o2ff26af1() -> void :
	total_level_value.text = Utils._obad342f3(total_level)
	_o36099e7b.text = Utils._obad342f3(total_experience)
