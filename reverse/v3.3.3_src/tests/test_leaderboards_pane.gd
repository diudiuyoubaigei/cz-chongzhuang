extends GutTest
















var gui: GUI
var pane: Leaderboards


var saved_fade_duration: float = 0.0






const PARTNER_NAME: String = "Thessaly"


const _o0fd70c40: int = 2


const _oe8eaf62f: float = 1.0








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	pane = gui.collection_log._o728077cd

	pane.api.succeeded.disconnect(pane._o149a11ed)
	pane.api.failed.disconnect(pane._o562ddfe4)

	gui.collection_log.open()
	gui.collection_log.select_section(CollectionLog.Section.LEADERBOARDS)







func _oa4ae98aa(count: int, guild: bool = false) -> Dictionary:
	var list: Array = []

	for index in count:
		var entry: Dictionary = {"value": 1000 - index}

		entry["name" if guild else "displayName"] = "Entrant %d" % (index + 1)
		list.append(entry)

	return {"startIndex": 0, "list": list}


func make_player() -> Dictionary:
	return {
		"displayName": PARTNER_NAME, 
		"accountType": "normal", 
		"skills": {
			"mining": {"rank": 3, "value": 15000, "level": 20}, 
			"fishing": {"rank": 40, "value": 900, "level": 7}
		}
	}


func _od7245196() -> Array[Node]:
	var placings: Array[Node] = []

	for row in pane._oee5c2a98.get_children():

		if not row.is_queued_for_deletion():
			placings.append(row)

	return placings




func _o856bc869() -> void :
	pane.handle_top(_oa4ae98aa(3))

	await wait_process_frames(_o0fd70c40)

	var placings: Array[Node] = _od7245196()
	var last: Control = placings[-1] as Control

	assert_eq(placings.size(), 3, "a row a placing")
	assert_almost_eq(last.get_global_rect().end.y, pane._oee5c2a98.get_global_rect().end.y, _oe8eaf62f, 
		"the last row reaches the floor of the list")
	assert_almost_eq(pane._oee5c2a98.size.y, pane._o7c75b021.size.y, _oe8eaf62f, "the list fills its scroll")
	assert_gt(last.size.y, 24.0, "three rows share the height instead of stopping at their minimum")
	assert_almost_eq(pane.board_title.size.y, pane._o7cc7378c.size.y, _oe8eaf62f, 
		"the caption plate stands as tall as the filter beside it")


func _o62c27588() -> void :
	await wait_process_frames(_o0fd70c40)

	var last: Control = pane.board_list.get_child(pane.board_list.get_child_count() - 1) as Control

	assert_almost_eq(last.get_global_rect().end.y, pane.board_list.get_global_rect().end.y, _oe8eaf62f, 
		"the last board reaches the floor of the picker")

	pane._o1fa10dab.text = "no board is called this"
	pane.apply_board_filter()

	assert_true(pane._od39071a0.visible, "the plate says nothing matched")
	assert_false(pane._o2263a14a.visible, "in place of the list, not over it")

	pane._o1fa10dab.text = ""
	pane.apply_board_filter()

	assert_false(pane._od39071a0.visible, "clearing the filter takes the plate away")
	assert_true(pane._o2263a14a.visible, "and brings the list back")



func _o85b2ff4b() -> void :
	pane.handle_top({"list": []})

	await wait_process_frames(_o0fd70c40)

	var body: Control = pane.result_empty.get_parent() as Control

	assert_true(pane.result_empty.visible, "the plate says the board is empty")
	assert_false(pane._o7c75b021.visible, "in place of the list")
	assert_eq(pane.result_empty.get_theme_stylebox("normal"), load("res://styles/frames/text_plate.tres"), "on a text plate")
	assert_almost_eq(pane.result_empty.get_global_rect().end.y, body.get_global_rect().end.y - 4.0, _oe8eaf62f, 
		"which fills its bed")

	pane.set_result_state("loading")

	assert_true(pane.result_loading.visible, "loading raises the veil")
	assert_true(pane._o7c75b021.visible, "over the list")
	assert_false(pane.result_empty.visible, "and takes the plate away")





func _o042b87c8() -> void :
	pane.select_category(Leaderboards._o83ac545a)
	pane.handle_top(_oa4ae98aa(2, true))

	var plate: RankRow = pane._o7e45072e("1")


	var to_pane: Array = plate.pressed.get_connections().filter( func(connection: Dictionary) -> bool:
		return connection.callable.get_object() == pane)

	assert_eq(plate.mouse_filter, Control.MOUSE_FILTER_IGNORE, "the pointer passes through a guild placing")
	assert_true(UIManager._of7773aee(plate), "and the pad walk passes over it")
	assert_eq(to_pane.size(), 0, "it has nothing to open")

	pane.select_category("overall")
	pane.handle_top(_oa4ae98aa(2))

	var placing: RankRow = pane._o7e45072e("1")

	assert_ne(placing, plate, "a player board builds its own rows rather than reusing the plates")
	assert_false(UIManager._of7773aee(placing), "a player placing is a real button")

	placing.pressed.emit()

	assert_eq(pane.category, "player", "pressing it opens the lookup")
	assert_eq(pane._o0dc7600c.text, "Entrant 1", "for that player")


	await wait_process_frames(1)


func _o135a2148() -> void :
	pane.select_category("player")

	assert_false(pane._o9324fa32.visible, "nobody looked up, nobody named")
	assert_true(pane.player_empty.visible, "the prompt plate stands in for the list")
	assert_false(pane._o58d4dd74.visible, "with no table behind it")

	pane.handle_player(make_player())

	await wait_process_frames(_o0fd70c40)

	var row: Control = pane._oab3e0018.get_child(0) as Control

	assert_true(pane._o9324fa32.visible, "the found player is named")
	assert_almost_eq(pane._o5faf3713.size.y, pane._o7926267e.size.y, _oe8eaf62f, 
		"on a plate as tall as the button beside it")
	assert_true(pane._o58d4dd74.visible, "their standings show")
	assert_eq(pane._o542691d2.text, "Skill", "under captions naming the skill")
	assert_true(pane._o71878851.visible, "its level")
	assert_eq(pane._od73ebfc6.text, "Experience", "and what the figure counts")
	assert_almost_eq(pane._od73ebfc6.get_global_rect().end.x, (row as PlayerStatRow).value_label.get_global_rect().end.x, 
		_oe8eaf62f, "each caption over its column")
	assert_false(pane.player_empty.visible, "and the prompt goes")
	assert_true(row is PanelContainer, "a standing is a plate, not a button")
	assert_eq(row.mouse_filter, Control.MOUSE_FILTER_IGNORE, "which the pointer passes through")
	assert_almost_eq((pane._oab3e0018.get_child(1) as Control).get_global_rect().end.y, 
		pane._oab3e0018.get_global_rect().end.y, _oe8eaf62f, "and the two standings share the bed")

	pane.select_player_tab("mobs")

	assert_eq(pane._od73ebfc6.text, "Kills", "a mob board counts kills")
	assert_false(pane._o71878851.visible, "and has no level column")

	pane._o562ddfe4("player")

	assert_false(pane._o9324fa32.visible, "a failed lookup names nobody")
	assert_true(pane.player_empty.visible, "and says so on the plate")
	assert_false(pane._o58d4dd74.visible, "in place of the table")




func _o5bc92a55() -> void :
	var log_panel: CollectionLog = gui.collection_log

	assert_eq(UIManager._oe21e8b6b(pane._o5e8e4f0b, log_panel), pane._o7c75b021, "the pager pages the placings")
	assert_eq(UIManager._oe21e8b6b(pane._o7cc7378c, log_panel), pane._o7c75b021, 
		"and so does the filter over them")

	pane.select_category("player")
	pane.handle_player(make_player())

	assert_eq(UIManager._oe21e8b6b(pane.player_tab_buttons["skills"], log_panel), pane._o3fd541a1, 
		"the tabs page the standings under them")
	var rail_scroll: ScrollContainer = pane.rail_buttons["overall"].get_parent().get_parent() as ScrollContainer
	var outside: Button = Button.new()

	add_child_autofree(outside)

	assert_eq(UIManager._oe21e8b6b(pane.rail_buttons["overall"], log_panel), rail_scroll, 
		"a rail button still pages the rail it sits in")
	assert_eq(UIManager._oe21e8b6b(outside, log_panel), rail_scroll, 
		"and a control outside the panel still falls back to its first pane")
