class_name Leaderboards

extends Control
























@onready var rail_buttons: Dictionary = {
	"overall": $"Sections/Scroll/Grid/Overall", 
	"skills": $"Sections/Scroll/Grid/Skills", 
	"mobs": $"Sections/Scroll/Grid/Mobs", 
	"adventuring": $"Sections/Scroll/Grid/Adventuring", 
	"colosseum": $"Sections/Scroll/Grid/Colosseum", 
	"streaks": $"Sections/Scroll/Grid/Streaks", 
	"fishing": $"Sections/Scroll/Grid/Fishing", 
	"guilds": $"Sections/Scroll/Grid/Guilds", 
	"player": $"Sections/Scroll/Grid/Player"
}




@onready var _o0b939cb9: HBoxContainer = $"Boards View"
@onready var _o1fa10dab: LineEdit = $"Boards View/Board Pane/Inner/Search"


@onready var _o2263a14a: ScrollContainer = $"Boards View/Board Pane/Inner/Body/Scroll"
@onready var board_list: VBoxContainer = $"Boards View/Board Pane/Inner/Body/Scroll/List"
@onready var _od39071a0: Label = $"Boards View/Board Pane/Inner/Body/Empty"


@onready var board_title: Label = $"Boards View/Results Column/Results Pane/Inner/Top/Board"
@onready var _o7cc7378c: OptionButton = $"Boards View/Results Column/Results Pane/Inner/Top/Account"
@onready var _o7c75b021: ScrollContainer = $"Boards View/Results Column/Results Pane/Inner/Body/Scroll"
@onready var _oee5c2a98: VBoxContainer = $"Boards View/Results Column/Results Pane/Inner/Body/Scroll/List"
@onready var result_empty: Label = $"Boards View/Results Column/Results Pane/Inner/Body/Empty"
@onready var result_loading: Control = $"Boards View/Results Column/Results Pane/Inner/Body/Loading"


@onready var _ofe62277c: Label = $"Boards View/Results Column/Navigation/Page"
@onready var _o1206860b: TextureButton = $"Boards View/Results Column/Navigation/Previous"
@onready var _o5e8e4f0b: TextureButton = $"Boards View/Results Column/Navigation/Next"




@onready var _oe9433921: NinePatchRect = $"Player View"
@onready var _o0dc7600c: LineEdit = $"Player View/Inner/Lookup/Search"


@onready var _o9324fa32: HBoxContainer = $"Player View/Inner/Identity"
@onready var _o5faf3713: Label = $"Player View/Inner/Identity/Name"
@onready var _o5c38380f: Label = $"Player View/Inner/Identity/Account"


@onready var _o7926267e: Button = $"Player View/Inner/Identity/Profile"



@onready var _o58d4dd74: VBoxContainer = $"Player View/Inner/Body/Table"
@onready var _o3fd541a1: ScrollContainer = $"Player View/Inner/Body/Table/Scroll"
@onready var _oab3e0018: VBoxContainer = $"Player View/Inner/Body/Table/Scroll/List"



@onready var _o602747f0: MarginContainer = $"Player View/Inner/Body/Table/Channel"
@onready var _o542691d2: Label = $"Player View/Inner/Body/Table/Channel/Columns/Row/Name"
@onready var _o71878851: Label = $"Player View/Inner/Body/Table/Channel/Columns/Row/Level"
@onready var _od73ebfc6: Label = $"Player View/Inner/Body/Table/Channel/Columns/Row/Value"
@onready var player_empty: Label = $"Player View/Inner/Body/Empty"
@onready var _o3af8b06c: Control = $"Player View/Inner/Body/Loading"


@onready var player_tab_buttons: Dictionary = {
	"skills": $"Player View/Inner/Tabs/Skills", 
	"mobs": $"Player View/Inner/Tabs/Mobs", 
	"misc": $"Player View/Inner/Tabs/Misc"
}






var _o60e08fa2: PackedScene = preload("res://resources/leaderboards/board_row.tscn")
var _oe7413f9e: PackedScene = preload("res://resources/leaderboards/player_stat_row.tscn")



var row_scene: PackedScene = preload("res://resources/leaderboards/rank_row.tscn")
var _o9e04b412: PackedScene = preload("res://resources/leaderboards/rank_plate_row.tscn")


var list_container: Container


var rows_by_key: Dictionary = {}


var _o0d41f804: Array[String] = []



var standing: Label


var category: String = "overall"


var board_key: String = ""
var _of2a29038: String = ""


var page: int = 0


var account_types: Array = []


var own_ranks: Dictionary = {}


var player_ranking: Dictionary = {}
var player_tab: String = "skills"


var api: LeaderboardApi


var built: bool = false






const _o76e4efd7: int = 50


const _o4c8afa76: int = 200



const _of81cd066: Array[String] = ["overall", "skills", "mobs", "adventuring", "colosseum", "streaks", 
	"fishing", "guilds"]



const _o83ac545a: String = "guilds"



const _o0bf04ce1: String = "fishing"








const _oe33f40fe: Dictionary = {
	"overall": [
		{"key": "total_experience", "name": "LB_BOARD_TOTAL_EXPERIENCE"}, 
		{"key": "total_level", "name": "SKILLS_TOTAL_LEVEL"}, 
		{"key": "collections_completed", "name": "LB_BOARD_COLLECTIONS"}, 
		{"key": "pvp_kills", "name": "STAT_PVP_KILLS"}, 
		{"key": "pvp_deaths", "name": "STAT_PVP_DEATHS"}, 
		{"key": "deaths", "name": "STAT_DEATHS"}, 
		{"key": "steps_taken", "name": "STAT_STEPS_TAKEN"}, 
		{"key": "total_time_played", "name": "STAT_TIME_PLAYED"}
	], 
	"adventuring": [
		{"key": "adventuring_tasks_completed", "name": "LB_BOARD_TASKS_COMPLETED"}, 
		{"key": "adventuring_featured_completed", "name": "LB_BOARD_FEATURED_COMPLETED"}, 
		{"key": "adventuring_timed_completed", "name": "LB_BOARD_TIMED_COMPLETED"}, 
		{"key": "adventuring_group_completed", "name": "LB_BOARD_GROUP_COMPLETED"}, 
		{"key": "adventuring_chains_completed", "name": "LB_BOARD_CHAINS_COMPLETED"}, 
		{"key": "adventuring_weekly_completed", "name": "LB_BOARD_WEEKLY_COMPLETED"}, 
		{"key": "adventuring_monthly_completed", "name": "LB_BOARD_MONTHLY_COMPLETED"}, 
		{"key": "adventuring_clues_completed", "name": "LB_BOARD_CLUES_COMPLETED"}, 
		{"key": "adventuring_tasks_cancelled", "name": "LB_BOARD_TASKS_CANCELLED"}
	], 
	"colosseum": [
		{"key": "colosseum_completions", "name": "LB_BOARD_COLOSSEUM_COMPLETIONS"}, 
		{"key": "colosseum_waves_completed", "name": "LB_BOARD_COLOSSEUM_WAVES"}, 
		{"key": "colosseum_total_kills", "name": "LB_BOARD_COLOSSEUM_KILLS"}, 
		{"key": "colosseum_best_laurels", "name": "LB_BOARD_COLOSSEUM_LAURELS"}, 
		{"key": "colosseum_best_party_laurels", "name": "LB_BOARD_COLOSSEUM_PARTY_LAURELS"}, 
		{"key": "colosseum_best_wave", "name": "LB_BOARD_COLOSSEUM_WAVE"}, 
		{"key": "colosseum_warrior_completions", "name": "LB_BOARD_COLOSSEUM_WARRIOR"}, 
		{"key": "colosseum_mage_completions", "name": "LB_BOARD_COLOSSEUM_MAGE"}, 
		{"key": "colosseum_ranger_completions", "name": "LB_BOARD_COLOSSEUM_RANGER"}
	], 
	"fishing": [
		{"key": "fish_caught", "name": "LB_BOARD_FISH_CAUGHT"}, 
		{"key": "heaviest_fish", "name": "LB_BOARD_HEAVIEST_FISH"}, 
		{"key": "total_weight", "name": "LB_BOARD_TOTAL_WEIGHT"}, 
		{"key": "trophy_tokens", "name": "LB_BOARD_TROPHY_TOKENS"}
	], 
	"guilds": [
		{"key": "guild_experience", "name": "LB_BOARD_GUILD_EXPERIENCE"}, 
		{"key": "guild_fish_caught", "api": "fish_caught", "name": "LB_BOARD_FISH_CAUGHT"}, 
		{"key": "guild_heaviest_fish", "api": "heaviest_fish", "name": "LB_BOARD_HEAVIEST_FISH"}, 
		{"key": "guild_total_weight", "api": "total_weight", "name": "LB_BOARD_TOTAL_WEIGHT"}, 
		{"key": "guild_trophy_tokens", "api": "trophy_tokens", "name": "LB_BOARD_TROPHY_TOKENS"}
	], 
	"streaks": [
		{"key": "daily_task_streak", "name": "LB_BOARD_STREAK_DAILY"}, 
		{"key": "weekly_task_streak", "name": "LB_BOARD_STREAK_WEEKLY"}, 
		{"key": "monthly_task_streak", "name": "LB_BOARD_STREAK_MONTHLY"}, 
		{"key": "combat_task_streak", "name": "LB_BOARD_STREAK_COMBAT"}, 
		{"key": "lumberjacking_task_streak", "name": "LB_BOARD_STREAK_LUMBERJACKING"}, 
		{"key": "mining_task_streak", "name": "LB_BOARD_STREAK_MINING"}, 
		{"key": "fishing_task_streak", "name": "LB_BOARD_STREAK_FISHING"}, 
		{"key": "exploration_task_streak", "name": "LB_BOARD_STREAK_EXPLORATION"}
	]
}


const _o9e427b74: Dictionary = {"skills": "skills", "mobs": "mobs", "misc": "misc"}


const _of5d87346: Dictionary = {
	"skills": {"name": "SKILL", "value": "LB_COLUMN_EXPERIENCE"}, 
	"mobs": {"name": "LB_COLUMN_MOB", "value": "LB_COLUMN_KILLS"}, 
	"misc": {"name": "LB_COLUMN_BOARD", "value": "LB_COLUMN_SCORE"}
}






signal profile_requested(target: String)






func _ready() -> void :
	list_container = _oee5c2a98

	api = LeaderboardApi.new()

	api.succeeded.connect(_o149a11ed)
	api.failed.connect(_o562ddfe4)

	for key in rail_buttons:
		rail_buttons[key].pressed.connect(select_category.bind(key))

	for key in player_tab_buttons:
		player_tab_buttons[key].pressed.connect(select_player_tab.bind(key))

	_o7926267e.pressed.connect(_oc16a607b)
	_o3fd541a1.get_v_scroll_bar().visibility_changed.connect(_of792d78c)

	_oa1f25de0()

	_o7cc7378c.item_selected.connect(_o9e48b22f)

	select_category("overall")




func _o0770482e(label: Label) -> void :
	standing = label

	_of60305e6()



func prepare() -> void :
	if built:
		return

	built = true

	_od79c0410()
	select_board_at(0)






func select_category(selected: String) -> void :


	if (selected == _o83ac545a) != (category == _o83ac545a):
		remove_absent_rows({})

	category = selected

	for key in rail_buttons:
		rail_buttons[key].set_pressed_no_signal(key == selected)

	_o0b939cb9.visible = selected != "player"
	_oe9433921.visible = selected == "player"




	_o7cc7378c.visible = selected != _o83ac545a and selected != _o0bf04ce1

	if selected == "player":
		TextEntry._o759175ee(_o0dc7600c, "SEARCH")
		return

	_o29f501de()
	select_board_at(0)


func _o29f501de() -> void :



	for child in board_list.get_children():
		board_list.remove_child(child)
		child.queue_free()

	for board in _o2a0bd645():
		var row: BoardRow = _o60e08fa2.instantiate() as BoardRow

		board_list.add_child(row)

		row.populate(board)
		row.pressed.connect(_od62e2b29.bind(board.key, board.name))

	apply_board_filter()





func _o2a0bd645() -> Array:
	var boards: Array = []

	match category:
		"skills":
			for skill in Modules._occbfc01c:
				if Utils._oae716bb4(skill):
					continue

				var skill_name: String = Modules._occbfc01c[skill]


				if LeaderboardApi._ocdb54b5e(LeaderboardApi._obd04781c + skill_name.to_lower(), _ob259a011()):
					continue

				boards.append({
					"key": "skill_" + skill_name.to_lower(), 
					"name": skill_name, 
					"icon": Resources._o85e94027.get(skill, null)
				})

		"mobs":
			for mob_key in Utils.mob_definitions:
				var definition: Dictionary = Utils.mob_definitions[mob_key]

				if "hideCollection" in definition:
					continue

				boards.append({
					"key": "mob_kills_" + mob_key, 
					"name": definition.get("name", mob_key), 
					"icon": Resources._of790dd8f(mob_key)
				})

			boards.sort_custom( func(a: Dictionary, b: Dictionary) -> bool:
				return String(a.name).naturalcasecmp_to(String(b.name)) < 0)

		_:
			for board in _oe33f40fe.get(category, []):
				boards.append({"key": board.key, "name": tr(board.name)})

	return boards






func select_board_at(index: int) -> void :
	var row: BoardRow = board_list.get_child(index) as BoardRow if board_list.get_child_count() > index else null

	if row == null:
		return

	_od62e2b29(row.key, row.name_label.text)





func _od62e2b29(key: String, display: String) -> void :
	board_key = key
	_of2a29038 = display
	page = 0

	board_title.text = display

	for child in board_list.get_children():
		var row: BoardRow = child as BoardRow

		if row != null:
			row.set_pressed_no_signal(row.key == key)

	_of60305e6()
	_o6b1cd8ff()


func apply_board_filter() -> void :
	var query: String = _o1fa10dab.text.strip_edges().to_lower()
	var matches: int = 0

	for child in board_list.get_children():
		var row: BoardRow = child as BoardRow

		if row == null:
			continue

		row.visible = query.is_empty() or query in row._od9b3e060

		if row.visible:
			matches += 1


	_od39071a0.visible = matches == 0
	_o2263a14a.visible = matches > 0






func set_items(items: Array) -> void :
	var incoming_keys: Dictionary = {}

	_o0d41f804.clear()

	for entry in items:
		var item_key: String = str(entry.key)

		incoming_keys[item_key] = true

		_o0d41f804.append(item_key)

		if rows_by_key.has(item_key):
			rows_by_key[item_key].populate(entry)
		else:
			instance_row(entry)

	remove_absent_rows(incoming_keys)
	apply_order()




func remove_absent_rows(keep_keys: Dictionary) -> void :
	for existing_key in rows_by_key.keys():
		if keep_keys.has(existing_key):
			continue

		var row: RankRow = rows_by_key[existing_key]

		if is_instance_valid(row):
			row.queue_free()

		rows_by_key.erase(existing_key)




func instance_row(data: Dictionary) -> void :
	var guild: bool = category == _o83ac545a
	var row: RankRow = (_o9e04b412 if guild else row_scene).instantiate() as RankRow
	var item_key: String = str(data.key)


	row.size_flags_vertical = Control.SIZE_EXPAND_FILL

	list_container.add_child(row)

	rows_by_key[item_key] = row


	if not guild:
		row.pressed.connect(_o4ad0108a.bind(item_key))

	row.populate(data)




	UIManager._ocede837d(owner)






func apply_order() -> void :
	var slot: int = 0

	for item_key in _o0d41f804:
		var row: RankRow = rows_by_key.get(item_key, null)

		if row == null or not is_instance_valid(row):
			continue

		list_container.move_child(row, slot)

		slot += 1




func _o7e45072e(item_key: String) -> RankRow:
	return rows_by_key.get(item_key, null) as RankRow




func _o6b1cd8ff() -> void :
	if board_key.is_empty():
		return

	if category == _o83ac545a:
		return _o3bbf6c17(LeaderboardApi._of6b6a565(_od72b7487(), page), "top")


	var account_type: String = "" if category == _o0bf04ce1 else _oc58ddb5f()

	_o3bbf6c17(LeaderboardApi._off6f7cb9(board_key, account_type, page), "top")





func _od72b7487() -> String:
	for board in _oe33f40fe.get(category, []):
		if board.key == board_key:
			return board.get("api", board_key)

	return board_key


func _od79c0410() -> void :
	var display_name: String = Modules.DISPLAY_NAME

	if display_name.is_empty():
		return

	_o3bbf6c17(LeaderboardApi._o0e8337a6(display_name), "own")




func request_player(display_name: String) -> void :
	if display_name.strip_edges().is_empty():
		return

	_o3af8b06c.visible = true

	_o3bbf6c17(LeaderboardApi._o0e8337a6(display_name), "player")





func _o3bbf6c17(path: String, kind: String) -> void :
	if kind == "top":
		set_result_state("loading")

	api.request(path, kind)





func _o149a11ed(kind: String, info: Dictionary) -> void :
	match kind:
		"top":
			handle_top(info)

		"own":
			handle_own_ranks(info)

		"player":
			handle_player(info)




func _o562ddfe4(kind: String) -> void :
	match kind:
		"top":
			set_items([])
			set_result_state("failed")

		"player":
			player_ranking = {}
			_o3af8b06c.visible = false
			_o9324fa32.visible = false
			_o7926267e.visible = false

			_offe0aef7()

			player_empty.text = tr("LB_PLAYER_NOT_FOUND")
			player_empty.visible = true







func handle_top(info: Dictionary) -> void :

	var own_name: String = StateHub.guild.name if category == _o83ac545a else Modules.DISPLAY_NAME
	var parsed: Dictionary = LeaderboardApi._oab7d39b5(info, page * _o76e4efd7, own_name)
	var items: Array = parsed.items

	set_items(items)

	_ofe62277c.text = str(page + 1)
	_o1206860b.disabled = page <= 0
	_o5e8e4f0b.disabled = items.size() < _o76e4efd7 or page >= _o4c8afa76

	set_result_state("empty" if items.is_empty() else "rows")




func handle_own_ranks(info: Dictionary) -> void :
	own_ranks = LeaderboardApi._odddc4669(info)

	_of60305e6()




func handle_player(info: Dictionary) -> void :
	player_ranking = info
	_o3af8b06c.visible = false

	_o5faf3713.text = info.get("displayName", "")
	_o5c38380f.text = tr(_o0cbcf30f(info.get("accountType", "normal")))


	_o9324fa32.visible = not _o5faf3713.text.is_empty()
	_o7926267e.visible = _o9324fa32.visible

	var hide_mobs: bool = _ob6abecd5(_o1612f99c())

	player_tab_buttons["mobs"].visible = not hide_mobs


	if hide_mobs and player_tab == "mobs":
		select_player_tab("skills")
		return

	_offe0aef7()


func _o1612f99c() -> int:
	return LeaderboardApi._oebbdabc7(String(player_ranking.get("accountType", "")))








func _o4ad0108a(row_key: String) -> void :
	var row: RankRow = _o7e45072e(row_key)

	if row == null or row._o5faf3713.is_empty():
		return

	_o0dc7600c.text = row._o5faf3713

	select_category("player")
	request_player(row._o5faf3713)


func _offe0aef7() -> void :
	for child in _oab3e0018.get_children():
		child.queue_free()

	var section: Dictionary = player_ranking.get(_o9e427b74[player_tab], {})
	var account_type: int = _o1612f99c()

	_o542691d2.text = tr(_of5d87346[player_tab].name)
	_od73ebfc6.text = tr(_of5d87346[player_tab].value)
	_o71878851.visible = player_tab == "skills"


	var keys: Array = section.keys().filter( func(key: String) -> bool:
		return not LeaderboardApi._ocdb54b5e(LeaderboardApi._o6805381b(_o9e427b74[player_tab], key), account_type))

	keys.sort_custom( func(a: String, b: String) -> bool:
		return int(section[a].get("rank", 0)) < int(section[b].get("rank", 0)))

	for key in keys:
		var entry: Dictionary = section[key]
		var row: PlayerStatRow = _oe7413f9e.instantiate() as PlayerStatRow

		_oab3e0018.add_child(row)

		row.populate({
			"key": key, 
			"name": resolve_board_name(key), 
			"rank": entry.get("rank", -1), 
			"value": entry.get("value", 0), 
			"level": entry.get("level", -1)
		})

	if not player_ranking.is_empty():
		player_empty.text = tr("LB_PLAYER_NO_BOARDS")


	player_empty.visible = keys.is_empty()
	_o58d4dd74.visible = not keys.is_empty()




func select_player_tab(tab: String) -> void :
	player_tab = tab

	for key in player_tab_buttons:
		player_tab_buttons[key].set_pressed_no_signal(key == tab)

	_offe0aef7()





func resolve_board_name(key: String) -> String:
	if player_tab == "skills":
		return tr("LB_BOARD_TOTAL_EXPERIENCE") if key == "overall" else String(key).capitalize()

	if player_tab == "mobs":
		return Utils._o70ed786d(key).get("name", String(key).capitalize())

	for family in _oe33f40fe:
		for board in _oe33f40fe[family]:
			if board.key == key:
				return tr(board.name)

	return String(key).capitalize()




func _oa1f25de0() -> void :
	account_types = []

	_o7cc7378c.clear()

	for type_name in Modules.AccountType.keys():
		var key: String = LeaderboardApi._of3c40ac4(type_name)
		var entry: Dictionary = {"key": key, "name": tr(_o0cbcf30f(key))}

		account_types.append(entry)
		_o7cc7378c.add_item(entry.name)

	_o7cc7378c.select(0)


func _oc58ddb5f() -> String:
	var index: int = maxi(_o7cc7378c.selected, 0)

	return account_types[index].key if index < account_types.size() else "normal"


func _ob259a011() -> int:
	return LeaderboardApi._oebbdabc7(_oc58ddb5f())





func _ob6abecd5(account_type: int) -> bool:
	return LeaderboardApi._ocdb54b5e(LeaderboardApi._o95b2c777, account_type)





func _o0cbcf30f(account_type: String) -> String:
	return "ACCOUNT_" + account_type.to_upper() + "_TITLE"





func _of60305e6() -> void :
	if standing == null:
		return



	if category == _o83ac545a:
		standing.text = ""
		return

	var rank: int = int(own_ranks.get(board_key, -1))

	standing.text = tr("LB_UNRANKED") if rank <= 0 else "#" + Utils._obad342f3(rank)




func set_result_state(state: String) -> void :
	result_loading.visible = state == "loading"
	result_empty.visible = state == "empty" or state == "failed"


	_o7c75b021.visible = not result_empty.visible

	if state == "failed":
		result_empty.text = tr("LB_REQUEST_FAILED")
	elif state == "empty":

		result_empty.text = tr("LB_GUILD_BOARD_EMPTY" if category == _o83ac545a else "LB_BOARD_EMPTY")






func handle_board_search_changed(_text: String) -> void :
	apply_board_filter()





func _o9e48b22f(_index: int) -> void :
	var hide_mobs: bool = _ob6abecd5(_ob259a011())

	rail_buttons["mobs"].visible = not hide_mobs


	if hide_mobs and category == "mobs":
		select_category("overall")
		return

	_o29f501de()


	if LeaderboardApi._ocdb54b5e(board_key, _ob259a011()):
		select_board_at(0)
		return


	_od62e2b29(board_key, _of2a29038)


func _of792d78c() -> void :
	var scrollbar: VScrollBar = _o3fd541a1.get_v_scroll_bar()
	var channel: int = int(scrollbar.get_combined_minimum_size().x) if scrollbar.visible else 0

	_o602747f0.add_theme_constant_override("margin_right", channel)


func handle_page_previous() -> void :
	if page <= 0:
		return

	page -= 1

	_o6b1cd8ff()


func handle_page_next() -> void :
	if page >= _o4c8afa76:
		return

	page += 1

	_o6b1cd8ff()


func handle_find_pressed() -> void :
	request_player(_o0dc7600c.text)



func _oc16a607b() -> void :
	profile_requested.emit(str(player_ranking.get("displayName", "")))




func handle_player_submitted(text: String) -> void :
	request_player(text)





func handle_visibility_changed() -> void :
	if not is_visible_in_tree() or _o1fa10dab == null:
		return

	prepare()

	if category != "player":
		TextEntry._o759175ee(_o1fa10dab, "SEARCH")
