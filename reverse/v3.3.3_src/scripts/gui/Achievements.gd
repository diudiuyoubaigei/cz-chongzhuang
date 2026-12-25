class_name Achievements

extends Control




















@onready var list_container: VBoxContainer = $"Sub Frame/Scroll/List"


@onready var _o300c09af: VBoxContainer = $"Regions/Inner/Scroll/List"
@onready var _o93007da5: Button = $"Regions/Inner/Scroll/List/Region Template"






var row_scene: PackedScene = preload("res://resources/achievement_element.tscn")


var rows_by_key: Dictionary = {}


var loaded: bool = false


var selected_region: String = ""


var regions: Array[String] = []


var buttons_by_region: Dictionary = {}







const _oaac42a70: String = "Mudwich"






signal has_loaded


signal has_upated(key: String)









func _od2f5c703(_0: Array) -> void :
	var _1: String = selected_region

	loaded = true
	regions.clear()

	set_items(_0)
	build_region_list()


	select_region(_1 if regions.has(_1) else _o3deb1b05())
	has_loaded.emit()


func _oecc1abbe(_2: Dictionary) -> void :
	if not "key" in _2:
		return

	var _3: AchievementElement = _o7e45072e(_2.key)
	var _4: Dictionary = Utils._o8076586a(_2.key)


	if "secret" in _4 and _4.secret and not _3:
		return _o082cbdf2(_2)

	if not _3:
		return Log.warning("Could not find achievement with key: " + _2.key, "Achievements")

	populate_row(_3, _2)
	has_upated.emit(_2.key)




func set_items(_5: Array) -> void :
	var _6: Dictionary = {}

	for _7 in _5:
		if typeof(_7) != TYPE_DICTIONARY or not "key" in _7:
			Log.warning("Achievements: skipping a row payload without a key.", "Achievements")
			continue

		var _8: String = str(_7.key)

		_6[_8] = true

		if rows_by_key.has(_8):
			populate_row(rows_by_key[_8], _7)
		else:
			instance_row(_7)

	remove_absent_rows(_6)


func remove_absent_rows(_9: Dictionary) -> void :
	for _10 in rows_by_key.keys():
		if _9.has(_10):
			continue

		var _11: AchievementElement = rows_by_key[_10]

		if is_instance_valid(_11):
			_11.queue_free()

		rows_by_key.erase(_10)




func instance_row(_12: Dictionary) -> AchievementElement:
	var _13: AchievementElement = row_scene.instantiate() as AchievementElement

	list_container.add_child(_13)

	rows_by_key[str(_12.key)] = _13

	populate_row(_13, _12)

	return _13


func populate_row(_14: AchievementElement, _15: Dictionary) -> void :
	_14.update(_15)


	if _14.region == "":
		_14.region = "Miscellaneous"

	if not regions.has(_14.region):
		regions.append(_14.region)


func _o7e45072e(_16: String) -> AchievementElement:
	return rows_by_key.get(_16, null) as AchievementElement






func _o082cbdf2(_17: Dictionary) -> void :
	var _18: int = regions.size()
	var _19: AchievementElement = instance_row(_17)

	if regions.size() != _18:
		build_region_list()

	_19.visible = _19.region == selected_region

	_oe8bcee90()





func build_region_list() -> void :
	for _20 in buttons_by_region.values():
		_20.queue_free()

	buttons_by_region.clear()

	for _21 in regions:
		var _22: Button = _o93007da5.duplicate() as Button

		_o300c09af.add_child(_22)

		_22.visible = true
		_22.get_node("Name").text = _21
		_22.pressed.connect(select_region.bind(_21))

		buttons_by_region[_21] = _22


func _o3deb1b05() -> String:
	if regions.has(_oaac42a70):
		return _oaac42a70

	return regions[0] if not regions.is_empty() else ""


func select_region(_23: String) -> void :
	selected_region = _23

	_oe8bcee90()

	for _24 in list_container.get_children():
		_24.visible = _23 == _24.region





func _oe8bcee90() -> void :
	for _25 in buttons_by_region:
		buttons_by_region[_25].set_pressed_no_signal(_25 == selected_region)


func _o2d74e2b5() -> AchievementElement:
	for _26 in list_container.get_children():
		if _26.beginner and not _26.is_finished():
			return _26

	return null
