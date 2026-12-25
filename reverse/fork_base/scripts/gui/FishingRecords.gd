class_name FishingRecords

extends Menu
















































@onready var _oc685ed3c: Button = $"Frame/Container/Content/Sections/Scroll/Grid/Records"
@onready var _o32e42b7a: Button = $"Frame/Container/Content/Sections/Scroll/Grid/Rewards"
@onready var _oe8f7f1a7: Button = $"Frame/Container/Content/Sections/Scroll/Grid/Season"
@onready var _oca1ab90d: Button = $"Frame/Container/Content/Sections/Scroll/Grid/Guild"


@onready var _ob054ac8e: HBoxContainer = $"Frame/Container/Content/Pane/Records Page"
@onready var _oca6efb58: NinePatchRect = $"Frame/Container/Content/Pane/Rewards Page"
@onready var season_page: VBoxContainer = $"Frame/Container/Content/Pane/Season Page"
@onready var _o1ba19189: VBoxContainer = $"Frame/Container/Content/Pane/Guild Page"



@onready var rewards_list: VBoxContainer = $"Frame/Container/Content/Pane/Rewards Page/Scroll/List"


@onready var _o84dc0e66: Label = $"Frame/Container/Content/Pane/Season Page/Winners/Scroll/List/Caption/Label"


@onready var winners_list: VBoxContainer = $"Frame/Container/Content/Pane/Season Page/Winners/Scroll/List/Winners Group/Body/List"
@onready var _o114e3b06: VBoxContainer = $"Frame/Container/Content/Pane/Season Page/Winners/Scroll/List/Winners Group"


@onready var season_status: PanelContainer = $"Frame/Container/Content/Pane/Season Page/Winners/Scroll/List/Status"
@onready var season_empty: Label = $"Frame/Container/Content/Pane/Season Page/Winners/Scroll/List/Status/Label"


@onready var _o9072c6ef: PanelContainer = $"Frame/Container/Content/Pane/Season Page/Winners/Scroll/List/Results"
@onready var results_label: Label = $"Frame/Container/Content/Pane/Season Page/Winners/Scroll/List/Results/Label"


@onready var _o1e365c89: PanelContainer = $"Frame/Container/Content/Pane/Season Page/Winners/Scroll/List/Placing"
@onready var _o08bdce27: Label = $"Frame/Container/Content/Pane/Season Page/Winners/Scroll/List/Placing/Label"



@onready var claim_block: VBoxContainer = $"Frame/Container/Content/Pane/Season Page/Claim"


@onready var claim_lines: VBoxContainer = $"Frame/Container/Content/Pane/Season Page/Claim/Body/List/Lines"
@onready var _o1c56e057: Label = $"Frame/Container/Content/Pane/Season Page/Claim/Body/List/Total"



@onready var guild_claim_block: VBoxContainer = $"Frame/Container/Content/Pane/Season Page/Guild Claim"


@onready var guild_claim_lines: VBoxContainer = $"Frame/Container/Content/Pane/Season Page/Guild Claim/Body/List/Lines"
@onready var _od9adb163: Label = $"Frame/Container/Content/Pane/Season Page/Guild Claim/Body/List/Note"


@onready var _o10069e81: MenuPopup = $"Guild Payout Popup"
@onready var _o2eccfa70: PopupRow = $"Guild Payout Popup/Frame/Container/Content/Body/Pot"
@onready var _oa6543dff: PopupRow = $"Guild Payout Popup/Frame/Container/Content/Body/Remaining"
@onready var _o5c68c9cd: PopupRow = $"Guild Payout Popup/Frame/Container/Content/Body/Estimated"
@onready var payout_list: VBoxContainer = $"Guild Payout Popup/Frame/Container/Content/Body/Scroll/List"
@onready var _od140ca2a: PopupRow = $"Guild Payout Popup/Frame/Container/Content/Body/Empty"
@onready var _o7a72e0ac: PopupRow = $"Guild Payout Popup/Frame/Container/Content/Body/Rules"



@onready var share_amount_popup: AmountPopup = $"Share Amount"


@onready var _o842c1ad7: Label = $"Frame/Container/Content/Pane/Records Page/Records/Scroll/List/Records Group/Header/Label"


@onready var _o1e2fe7be: VBoxContainer = $"Frame/Container/Content/Pane/Records Page/Records/Scroll/List/Records Group/Body/List"


@onready var _od2433e4c: Label = $"Frame/Container/Content/Pane/Records Page/Records/Scroll/List/Records Group/Body/List/Caught/Elements/Value"


@onready var _o4531a8a1: Label = $"Frame/Container/Content/Pane/Records Page/Records/Scroll/List/Records Group/Body/List/Heaviest/Elements/Value"


@onready var _o4838a6e0: Label = $"Frame/Container/Content/Pane/Records Page/Records/Scroll/List/Records Group/Body/List/Weight/Elements/Value"


@onready var _oe92c59b2: Label = $"Frame/Container/Content/Pane/Records Page/Records/Scroll/List/Records Group/Body/List/Tokens/Elements/Value"


@onready var _o514ea63b: Label = $"Frame/Container/Content/Pane/Records Page/Records/Scroll/List/Standing Group/Header/Label"


@onready var _o1c873272: Label = $"Frame/Container/Content/Pane/Records Page/Records/Scroll/List/Standing Group/Body/List/Rank/Value"


@onready var _o0dfa9a85: Button = $"Frame/Container/Content/Pane/Records Page/Records/Scroll/List/Standing Group/Body/List/Profile"


@onready var caption_label: Label = $"Frame/Container/Content/Pane/Records Page/Board/Pane/Inner/Header/Label"


@onready var _o7eb9fda7: Button = $"Frame/Container/Content/Pane/Records Page/Board/Pane/Inner/Tabs/Player"
@onready var _o184d4831: Button = $"Frame/Container/Content/Pane/Records Page/Board/Pane/Inner/Tabs/Guild"


@onready var search_field: LineEdit = $"Frame/Container/Content/Pane/Records Page/Board/Pane/Inner/Search"


@onready var entries: VBoxContainer = $"Frame/Container/Content/Pane/Records Page/Board/Pane/Inner/Scroll/List"


@onready var empty_label: Label = $"Frame/Container/Content/Pane/Records Page/Board/Pane/Empty"


@onready var _ofe62277c: Label = $"Frame/Container/Content/Pane/Records Page/Board/Navigation/Page"


@onready var _o1206860b: TextureButton = $"Frame/Container/Content/Pane/Records Page/Board/Navigation/Previous"


@onready var _o5e8e4f0b: TextureButton = $"Frame/Container/Content/Pane/Records Page/Board/Navigation/Next"



@onready var _o59e876f6: Label = $"Frame/Container/Content/Pane/Guild Page/Season/Title"
@onready var _o95c86b4d: TextureButton = $"Frame/Container/Content/Pane/Guild Page/Season/Left"
@onready var _o8b1844d9: TextureButton = $"Frame/Container/Content/Pane/Guild Page/Season/Right"


@onready var _o4fa734ac: Label = $"Frame/Container/Content/Pane/Guild Page/Body/Boards/Scroll/List/Boards Group/Header/Label"



@onready var _o132c6e52: VBoxContainer = $"Frame/Container/Content/Pane/Guild Page/Body/Boards/Scroll/List/Boards Group/Body/List"


@onready var _oc1282fd9: Label = $"Frame/Container/Content/Pane/Guild Page/Body/Boards/Scroll/List/Paying/Label"


@onready var _o6fef04db: Label = $"Frame/Container/Content/Pane/Guild Page/Body/Members/Inner/Header/Label"


@onready var _o7b7aa6a3: PanelContainer = $"Frame/Container/Content/Pane/Guild Page/Body/Members/Inner/Estimated"
@onready var _o7f4c029d: Label = $"Frame/Container/Content/Pane/Guild Page/Body/Members/Inner/Estimated/Label"


@onready var guild_entries: VBoxContainer = $"Frame/Container/Content/Pane/Guild Page/Body/Members/Inner/Scroll/List"


@onready var _o84c7a41e: PanelContainer = $"Frame/Container/Content/Pane/Guild Page/Body/Members/Inner/Freshness"


@onready var guild_empty_label: Label = $"Frame/Container/Content/Pane/Guild Page/Body/Members/Empty"







var row_scene: PackedScene = preload("res://resources/leaderboards/rank_row.tscn")
var _o9e04b412: PackedScene = preload("res://resources/leaderboards/rank_plate_row.tscn")


var _odd4b4f5c: PackedScene = preload("res://resources/leaderboards/rank_share_row.tscn")


var _o28b2c240: PackedScene = preload("res://resources/collection_log/group_block.tscn")
var _oaa3078c0: PackedScene = preload("res://resources/collection_log/stat_row.tscn")
var _o6bc4a565: PackedScene = preload("res://resources/collection_log/heading_label.tscn")


var _oc9652e2d: PackedScene = preload("res://resources/lists/list_static_value_stepper_element.tscn")


var api: LeaderboardApi


var selected_board: String = _o28501ef7[0]


var _of2a29038: String = ""


var page: int = 0



var board_pages: Dictionary = {}


var own_ranks: Dictionary = {}


var tier: int = Tier.PLAYER


var tab_buttons: Array = []


var section_buttons: Array = []
var section_pages: Array = []


var section: int = Section.RECORDS


var last_season: String = ""



var winners_pending: int = 0
var _o2de2d829: int = 0


var _o07da744a: bool = false



var winners_requested: bool = false



var _occ0088c2: int = FishingState._o37731527


var _o076e21ae: float = 0.0



var season_ranks: Dictionary = {}
var _oa39f03d0: bool = false



var _o0acfa970: Dictionary = {}


var searched: Dictionary = {}


var editing_pot: Dictionary = {}



var shares: Dictionary = {}


var _ocab9b74d: String = ""


var guild_board: String = _o28501ef7[0]


var _o812e1847: String = ""



var guild_running_season: String = ""


var guild_asked: String = ""



var _o5d838f14: Dictionary = {}



var _oc2f50de1: bool = false
var _oed24e133: bool = false


var _o2276f494: int = 0


var _of6727c76: int = 0






const _o86bfd4dd: float = 1000.0




const _oee94dd66: Array = [
	[86400, "F_RECORDS_DAYS"], 
	[3600, "F_RECORDS_HOURS"], 
	[60, "F_RECORDS_MINUTES"], 
	[1, "F_RECORDS_SECONDS"]
]


const _ocae58bab: float = 1.0


const _o28501ef7: Array[String] = ["fish_caught", "heaviest_fish", "total_weight", "trophy_tokens"]



const _o5435cc91: Array[String] = [
	"F_RECORDS_CAUGHT", 
	"F_RECORDS_HEAVIEST", 
	"F_RECORDS_TOTAL", 
	"F_RECORDS_TOKENS"
]


const _o87de551e: Array[String] = ["heaviest_fish", "total_weight"]


const _o6d4bba6b: int = 7


enum Tier{PLAYER, GUILD}


enum Section{RECORDS, REWARDS, SEASON, GUILD}


const _oa8378b7a: int = 3



const _ob6cf5975: String = "winners_"



const _o8fb1e4d5: String = "placing_"



const _oa5731d5a: int = 4





const _o52d9b984: int = 5



const _of680b391: String = "search"



const _o76e4efd7: int = 50


const _o4c8afa76: int = 200


const _o8b460a75: int = _o4c8afa76 * _o76e4efd7 / _o6d4bba6b - 1



const RANKING_KIND: String = "ranking"



const _o6c52f1d9: String = "board_"



const _o759bdaec: float = 5.0






signal profile_requested(target: String)






func _ready() -> void :
	NetEvents.fishing_received.connect(_o53175e65)

	api = LeaderboardApi.new()

	api.succeeded.connect(_o149a11ed)
	api.failed.connect(_o9b39cd25)

	_o5c004c56(_o1e2fe7be, _od62e2b29)
	_o5c004c56(_o132c6e52, _o79a892d9)

	tab_buttons = [_o7eb9fda7, _o184d4831]

	for index in tab_buttons.size():
		tab_buttons[index].pressed.connect(select_tier.bind(index))

	section_buttons = [_oc685ed3c, _o32e42b7a, _oe8f7f1a7, _oca1ab90d]
	section_pages = [_ob054ac8e, _oca6efb58, season_page, _o1ba19189]

	for index in section_buttons.size():
		section_buttons[index].pressed.connect(select_section.bind(index))


	_o95c86b4d.pressed.connect(_o1c1e695c.bind(1))
	_o8b1844d9.pressed.connect(_o1c1e695c.bind(-1))

	search_field.text_submitted.connect(handle_search_submitted)
	_o0dfa9a85.pressed.connect(_ob26e2b12)



	search_field.focus_entered.connect(TextEntry.request.bind(search_field, "SEARCH"))

	select_tier(Tier.PLAYER)
	select_section(Section.RECORDS)



	StateHub.guild.changed.connect(_o51a7885e)


	StateHub.guild.changed.connect(_o0fe9c99b)

	_o10069e81.accepted.connect(_ofda1e505)
	share_amount_popup.accepted.connect(_ocff2fa7b)

	register_popups([_o10069e81, share_amount_popup])

	_odde1c53e()
	_o6089c2ba()
	_o51a7885e()
	refresh_guild_section()
	_o15023c99()



func open() -> void :
	super.open()

	request_ranking()
	_oe8d30e84()



	winners_requested = false

	_o6089c2ba()


	StateHub.guild._obef2f981()

	_o51a7885e()



	_o812e1847 = guild_running_season
	_oc2f50de1 = false
	_oed24e133 = false

	if section == Section.SEASON:
		request_winners()

	elif section == Section.GUILD:
		request_guild_contributions()





func _o53175e65(info: Dictionary) -> void :
	if info.opcode != Opcodes.Fishing.Records:
		return

	_o0acfa970 = info

	_o4042e660()


	_o6089c2ba()


	if winners_requested and _o52e0fc81() != last_season:
		winners_requested = false


		if visible and section == Section.SEASON:
			request_winners()


	refresh_results()
	_o58e500ea()


	refresh_guild_stepper()



func _o4042e660() -> void :
	if _o0acfa970.is_empty():
		return

	_od2433e4c.text = Utils._obad342f3(_o0acfa970.season_caught)
	_o4531a8a1.text = _o36f59a86(_o0acfa970.season_heaviest)
	_o4838a6e0.text = _o36f59a86(_o0acfa970.season_weight)
	_oe92c59b2.text = Utils._obad342f3(_o0acfa970.season_tokens)

	_o842c1ad7.text = tr("F_RECORDS_SEASON") % [_o0acfa970.season, _o9ddc987e(_o0acfa970.season_ends)]





func _o9ddc987e(closes_at: int) -> String:
	if closes_at <= 0:
		return "-"

	var seconds: int = int(closes_at / 1000.0 - Time.get_unix_time_from_system())

	if seconds <= 0:
		return tr("F_RECORDS_ENDING")

	return _o98225cc6(seconds)






func _o98225cc6(seconds: int) -> String:

	for unit in _oee94dd66:
		if seconds >= unit[0]:
			return tr(unit[1]) % int(seconds / unit[0])

	return tr("F_RECORDS_ENDING")







func select_section(index: int) -> void :
	section = index


	for slot in section_buttons.size():
		section_buttons[slot].set_pressed_no_signal(slot == section)

	for slot in section_pages.size():
		section_pages[slot].visible = slot == section



	if section == Section.SEASON and not winners_requested:
		request_winners()

	elif section == Section.SEASON:
		refresh_results()

	elif section == Section.GUILD:
		request_guild_contributions()






func _od62e2b29(board: String) -> void :
	selected_board = board
	page = 0

	_o32921e68()
	_oe8d30e84()





func select_tier(index: int) -> void :
	tier = index
	page = 0
	own_ranks = {}
	searched = {}

	search_field.text = ""


	for slot in tab_buttons.size():
		tab_buttons[slot].set_pressed_no_signal(slot == tier)

	_o32921e68()

	if is_inside_tree() and visible:
		request_ranking()
		_oe8d30e84()




func _o32921e68() -> void :
	var index: int = _o28501ef7.find(selected_board)

	_of2a29038 = tr(_o5435cc91[index]) if index >= 0 else ""

	_o689483d8(_o1e2fe7be, selected_board)

	_o514ea63b.text = _of2a29038

	_of60305e6()



func _of60305e6() -> void :
	var ranks: Dictionary = searched.get("ranks", own_ranks)
	var rank: int = int(ranks.get(selected_board, -1))
	var placing: String = "#" + Utils._obad342f3(rank) if rank > 0 else tr("LB_UNRANKED")

	_o1c873272.text = placing if searched.is_empty() else "%s  %s" % [searched.name, placing]


	_o0dfa9a85.visible = not searched.is_empty() and tier != Tier.GUILD






func _o5c004c56(rows: VBoxContainer, picked: Callable) -> void :
	for index in range(mini(rows.get_child_count(), _o28501ef7.size())):
		var row: Button = rows.get_child(index) as Button

		if row:
			row.pressed.connect(picked.bind(_o28501ef7[index]))





func _o689483d8(rows: VBoxContainer, board: String) -> void :
	for slot in range(mini(rows.get_child_count(), _o28501ef7.size())):
		var row: Button = rows.get_child(slot) as Button

		if row:
			row.set_pressed_no_signal(_o28501ef7[slot] == board)





func _oe8d30e84() -> void :
	clear_entries()
	show_state("LOADING")

	_o1206860b.disabled = true
	_o5e8e4f0b.disabled = true

	board_pages = {}


	for api_page in range(page * _o6d4bba6b / _o76e4efd7, ((page + 1) * _o6d4bba6b - 1) / _o76e4efd7 + 1):
		board_pages[api_page] = {}

		api.request(_o287e6aa5(api_page), "%s%d_%d_%s" % [_o6c52f1d9, tier, api_page, selected_board])



func request_ranking() -> void :
	var entrant_name: String = StateHub.guild.name if tier == Tier.GUILD else Modules.DISPLAY_NAME

	if entrant_name.is_empty():
		return

	api.request(_obfb41cab(entrant_name), RANKING_KIND)




func handle_search_submitted(search_name: String) -> void :
	if search_name.strip_edges().is_empty():
		searched = {}

		_of60305e6()

		return

	api.request(_obfb41cab(search_name), _of680b391)







func _o287e6aa5(api_page: int) -> String:
	if tier == Tier.GUILD:
		return LeaderboardApi._of6b6a565(selected_board, api_page)

	return LeaderboardApi._off6f7cb9(selected_board, "", api_page)





func _obfb41cab(entrant_name: String) -> String:
	if tier == Tier.GUILD:
		return LeaderboardApi._o9ef6785a(entrant_name)

	return LeaderboardApi._o0e8337a6(entrant_name)








func _o149a11ed(kind: String, info: Dictionary) -> void :

	if kind.begins_with(_ob6cf5975):
		handle_winners(kind.substr(_ob6cf5975.length()), info)

		return


	if kind.begins_with(_o8fb1e4d5):
		handle_placing(kind.substr(_o8fb1e4d5.length()), info)

		return

	if kind.begins_with(_o6c52f1d9):
		handle_board_page(kind, info)

		return

	match kind:
		RANKING_KIND:
			handle_ranking(info)
		_of680b391:
			handle_search(info)





func handle_board_page(kind: String, info: Dictionary) -> void :
	var parts: PackedStringArray = kind.substr(_o6c52f1d9.length()).split("_", true, 2)

	if parts.size() < 3:
		return

	var api_page: int = int(parts[1])


	if int(parts[0]) != tier or parts[2] != selected_board or not board_pages.has(api_page):
		return

	board_pages[api_page] = LeaderboardApi._oab7d39b5(info, api_page * _o76e4efd7)


	for held in board_pages.values():
		if held.is_empty():
			return

	handle_top()


func handle_top() -> void :
	var pages: Array = board_pages.keys()

	pages.sort()

	var list: Array = []

	for api_page in pages:
		list.append_array(board_pages[api_page].items)

	var start: int = board_pages[pages[0]].start
	var offset: int = page * _o6d4bba6b - start

	clear_entries()


	var last_full: bool = board_pages[pages[-1]].items.size() >= _o76e4efd7
	var more: bool = start + list.size() > (page + 1) * _o6d4bba6b or last_full

	_ofe62277c.text = Utils._obad342f3(page + 1)
	_o1206860b.disabled = page <= 0
	_o5e8e4f0b.disabled = page >= _o8b460a75 or not more

	if offset < 0 or offset >= list.size():


		if page > 0:
			handle_page_previous()
		else:
			show_state("F_RECORDS_EMPTY")

		return

	show_state("")


	var own_name: String = StateHub.guild.name if tier == Tier.GUILD else Modules.DISPLAY_NAME

	for index in range(offset, mini(offset + _o6d4bba6b, list.size())):
		var item: Dictionary = list[index]
		var row: RankRow = (_o9e04b412 if tier == Tier.GUILD else row_scene).instantiate() as RankRow

		item.own = item.name == own_name
		item.value_text = format_value(selected_board, item.value)

		entries.add_child(row)

		row.populate(item)


		if tier != Tier.GUILD:
			row.pressed.connect(_o2e974ebe.bind(row._o5faf3713))



		if item.own:
			own_ranks[selected_board] = item.rank

			_of60305e6()







func handle_ranking(info: Dictionary) -> void :
	own_ranks.merge(LeaderboardApi._odddc4669(info), true)

	_of60305e6()




func handle_search(info: Dictionary) -> void :
	searched = {"name": info.get("displayName", ""), "ranks": LeaderboardApi._odddc4669(info)}

	_of60305e6()





func _o9b39cd25(kind: String) -> void :

	if kind.begins_with(_ob6cf5975):
		winners_pending = maxi(winners_pending - 1, 0)
		_o07da744a = true

		_o9bdcd089()

		return


	if kind.begins_with(_o8fb1e4d5):
		return


	if kind == _of680b391:
		searched = {}
		_o1c873272.text = tr("LB_GUILD_NOT_FOUND" if tier == Tier.GUILD else "LB_PLAYER_NOT_FOUND")
		_o0dfa9a85.visible = false

		return


	if not kind.begins_with(_o6c52f1d9) or not kind.ends_with("_" + selected_board):
		return

	clear_entries()

	show_state("LB_REQUEST_FAILED")

	_o1206860b.disabled = page <= 0
	_o5e8e4f0b.disabled = true




func show_state(key: String) -> void :
	empty_label.visible = not key.is_empty()

	if key == "F_RECORDS_EMPTY":


		empty_label.text = tr("F_RECORDS_GUILD_EMPTY" if tier == Tier.GUILD else key) % _of2a29038
	elif not key.is_empty():
		empty_label.text = tr(key)


func clear_entries() -> void :
	for child in entries.get_children():
		entries.remove_child(child)
		child.queue_free()





func _o2e974ebe(player_name: String) -> void :
	profile_requested.emit(player_name)


func _ob26e2b12() -> void :
	profile_requested.emit(str(searched.get("name", "")))




func handle_page_previous() -> void :
	if page <= 0:
		return

	page -= 1

	_oe8d30e84()


func handle_page_next() -> void :
	if page >= _o8b460a75:
		return

	page += 1

	_oe8d30e84()





func _odde1c53e() -> void :
	for child in rewards_list.get_children():
		rewards_list.remove_child(child)
		child.queue_free()


	var paying: VBoxContainer = _od77a5f11(rewards_list, tr("F_RECORDS_PAYING"))

	add_note(paying, _o9b32a8e0())


	add_note(paying, tr("F_RECORDS_POSTING"))

	var bonus: int = int(round((FishingConstants._od5ecf335 - 1.0) * 100.0))

	add_note(_od77a5f11(rewards_list, tr("ACCOUNT_IRONMAN_TITLE")), tr("F_RECORDS_IRONMAN_BONUS") % bonus)

	var bands: VBoxContainer = _od77a5f11(rewards_list, tr("F_RECORDS_BANDS"))


	add_stat(bands, tr("F_RECORDS_PLACING"), tr("F_RECORDS_PAYOUT"))
	add_stat(bands, tr("F_RECORDS_BAND_RANGE") % [1, FishingConstants._oab73c918], 
		Utils._obad342f3(FishingConstants._oc3606548))
	add_stat(bands, tr("F_RECORDS_BAND_RANGE") % [FishingConstants._oab73c918 + 1, 
		FishingConstants._o0bc40eb3], Utils._obad342f3(FishingConstants._o375ca5d7))
	add_stat(bands, tr("F_RECORDS_BAND_RANGE") % [FishingConstants._o0bc40eb3 + 1, 
		FishingConstants._oddd5e470], Utils._obad342f3(FishingConstants._o75491c90))
	add_stat(bands, tr("F_RECORDS_BAND_RANKED"), Utils._obad342f3(FishingConstants._o3f96e7b5))

	_o002fa02a()




func _o002fa02a() -> void :
	var guild_bands: VBoxContainer = _od77a5f11(rewards_list, tr("F_RECORDS_GUILD_BANDS"))

	add_stat(guild_bands, tr("F_RECORDS_PLACING"), tr("F_RECORDS_PAYOUT"))
	add_stat(guild_bands, tr("F_RECORDS_GUILD_PLACE") % 1, Utils._obad342f3(FishingConstants._oeb809043))
	add_stat(guild_bands, tr("F_RECORDS_GUILD_PLACE") % 2, Utils._obad342f3(FishingConstants._o0d9acca9))
	add_stat(guild_bands, tr("F_RECORDS_GUILD_PLACE") % 3, Utils._obad342f3(FishingConstants._obeb0bf96))

	add_note(guild_bands, tr("F_RECORDS_GUILD_COMPETITIVE"))
	add_note(guild_bands, tr("F_RECORDS_GUILD_HANDOUT_RULE"))







func _od77a5f11(container: VBoxContainer, caption: String) -> VBoxContainer:
	var group: GroupBlock = _o28b2c240.instantiate() as GroupBlock

	container.add_child(group)

	group._o3b6bae43(caption)
	group.caption.theme_type_variation = caption_label.theme_type_variation
	group.caption.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	return group.list






func add_stat(container: VBoxContainer, label: String, value: String) -> void :
	var row: StatRow = _oaa3078c0.instantiate() as StatRow

	container.add_child(row)

	row.populate({"name": label, "value": value})

	row.name_label.theme_type_variation = _od2433e4c.theme_type_variation
	row.value_label.theme_type_variation = _od2433e4c.theme_type_variation





func add_note(container: VBoxContainer, text: String) -> void :
	var note: Label = _o6bc4a565.instantiate() as Label

	note.text = text
	note.add_theme_color_override("font_color", Color(0.8, 0.8, 0.8, 1))
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	container.add_child(note)










func request_winners() -> void :
	last_season = _o52e0fc81()
	winners_requested = true
	_o07da744a = false
	_o2de2d829 = 0
	winners_pending = FishingConstants._oda9024b8.size()

	_o84dc0e66.text = tr("F_RECORDS_LAST_SEASON") % last_season

	_o27cfff24()
	show_season_state("LOADING")
	refresh_results()

	for board in FishingConstants._oda9024b8:
		api.request(LeaderboardApi._off6f7cb9(board, "", 0, last_season), _ob6cf5975 + board)

	_o2cbd4380()



func _o2cbd4380() -> void :
	season_ranks = {}
	_oa39f03d0 = false

	_o58e500ea()


	if Modules.DISPLAY_NAME.is_empty():
		return

	api.request(LeaderboardApi._o0e8337a6(Modules.DISPLAY_NAME, last_season), _o8fb1e4d5 + last_season)





func handle_winners(board: String, info: Dictionary) -> void :
	var list: Array = LeaderboardApi._oab7d39b5(info, 0).items

	winners_pending = maxi(winners_pending - 1, 0)

	for index in range(mini(_oa8378b7a, list.size())):
		var item: Dictionary = list[index]
		var row: RankRow = row_scene.instantiate() as RankRow

		item.value_text = format_value(board, item.value)

		winners_list.add_child(row)

		row.populate(item)
		row.pressed.connect(_o2e974ebe.bind(row._o5faf3713))

		_o2de2d829 += 1

	_o9bdcd089()



func _o9bdcd089() -> void :
	if winners_pending > 0:
		return

	UIManager._ocede837d(self)

	if _o2de2d829 > 0:
		show_season_state("")
	elif _o07da744a:
		show_season_state("LB_REQUEST_FAILED")
	else:
		show_season_state("F_RECORDS_NO_SEASON")


	refresh_results()
	_o58e500ea()





func handle_placing(season: String, info: Dictionary) -> void :

	if season != last_season:
		return

	season_ranks = LeaderboardApi._odddc4669(info)
	_oa39f03d0 = true

	_o58e500ea()



func refresh_results() -> void :
	var fishing: FishingState = StateHub.fishing
	var now: int = _oeae07a5b()

	_occ0088c2 = fishing._of94cecdd(_o2de2d829 > 0, now)
	_o9072c6ef.visible = _occ0088c2 != FishingState._o37731527

	match _occ0088c2:
		FishingState._o96045e77:

			var seconds: int = ceili((fishing.posts_at - now) / 1000.0)

			results_label.text = tr("F_RECORDS_RESULTS_TALLYING") % [fishing.last_season, _o98225cc6(seconds)]
		FishingState._oe680db91:
			results_label.text = tr("F_RECORDS_RESULTS_DUE") % fishing.last_season
		FishingState._offb201a2:
			results_label.text = tr("F_RECORDS_RESULTS_POSTED") % fishing.last_season


func _o58e500ea() -> void :

	var shown: bool = _oa39f03d0 and (_o2de2d829 > 0 or _o07da744a)

	_o1e365c89.visible = shown


	if not shown:
		return

	var lines: PackedStringArray = []

	for board in FishingConstants._oda9024b8:
		lines.append(_o78a0e5f8(board))

	_o08bdce27.text = "\n".join(lines)





func _o78a0e5f8(board: String) -> String:
	var fishing: FishingState = StateHub.fishing
	var payout: Dictionary = fishing._o84594344(last_season, board)
	var rank: int = int(season_ranks.get(board, -1))


	if not payout.is_empty():
		return tr("F_RECORDS_PLACED") % [int(payout.rank), _odbf7b06f(board), Utils._obad342f3(int(payout.tokens))]


	if rank < 1:
		return tr("F_RECORDS_NOT_PLACED") % _odbf7b06f(board)

	var tokens: String = Utils._obad342f3(FishingState._o840656f4(rank, Modules.ACCOUNT_TYPE))


	if fishing.posted:
		return tr("F_RECORDS_PLACED_COLLECTED") % [rank, _odbf7b06f(board), tokens]

	return tr("F_RECORDS_PLACED") % [rank, _odbf7b06f(board), tokens]





func show_season_state(key: String) -> void :
	season_status.visible = not key.is_empty()
	_o114e3b06.visible = key.is_empty()

	if not key.is_empty():
		season_empty.text = tr(key)


func _o27cfff24() -> void :
	for child in winners_list.get_children():
		winners_list.remove_child(child)
		child.queue_free()





func _o25f57a85() -> String:
	var now: Dictionary = Time.get_datetime_dict_from_system(true)
	var year: int = int(now.year)
	var month: int = int(now.month) - 1


	if month < 1:
		month = 12
		year -= 1

	return "%04d-%02d" % [year, month]





func _o52e0fc81() -> String:

	if StateHub.fishing.last_season.is_empty():
		return _o25f57a85()

	return StateHub.fishing.last_season


func _oeae07a5b() -> int:

	if Modules._oa0f5cfbb == -1:
		return int(Time.get_unix_time_from_system() * 1000.0)

	return Time.get_ticks_msec() - Modules._oa0f5cfbb








func _o6089c2ba() -> void :
	if not StateHub.fishing._o7a2cd968():
		if claim_block.is_inside_tree():
			season_page.remove_child(claim_block)

			UIManager._ocede837d(self)

		return

	if not claim_block.is_inside_tree():
		season_page.add_child(claim_block)

		UIManager._ocede837d(self)

	_o98d6d0ea()


func _o98d6d0ea() -> void :
	for child in claim_lines.get_children():
		claim_lines.remove_child(child)
		child.queue_free()

	var owed: Array = StateHub.fishing.owed

	for index in range(mini(_oa5731d5a, owed.size())):
		var payout: Dictionary = owed[index]

		add_claim_line(tr("F_RECORDS_CLAIM_LINE") % [payout.season, _odbf7b06f(payout.board), 
			payout.rank, Utils._obad342f3(payout.tokens)])

	if owed.size() > _oa5731d5a:
		add_claim_line(tr("F_RECORDS_CLAIM_MORE") % (owed.size() - _oa5731d5a))

	_o1c56e057.text = tr("F_RECORDS_CLAIM_TOTAL") % Utils._obad342f3(StateHub.fishing._o3cc9f87f())




func add_claim_line(text: String) -> void :
	var line: Label = Label.new()

	line.text = text
	line.theme_type_variation = _o1c56e057.theme_type_variation
	line.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	line.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	claim_lines.add_child(line)



func handle_claim_pressed() -> void :
	StateHub.fishing.claim()








func _o51a7885e() -> void :
	if not StateHub.guild._oea7c7c76():
		if guild_claim_block.is_inside_tree():
			season_page.remove_child(guild_claim_block)

			UIManager._ocede837d(self)


		if not editing_pot.is_empty():
			close_payout_popup()

		return

	if not guild_claim_block.is_inside_tree():
		season_page.add_child(guild_claim_block)

		UIManager._ocede837d(self)

	_o6efa6c1e()
	_oe15f6651()


func _o6efa6c1e() -> void :
	for child in guild_claim_lines.get_children():
		guild_claim_lines.remove_child(child)
		child.queue_free()

	for pot in StateHub.guild._o2abaca4d:
		add_guild_claim_line(tr("F_RECORDS_GUILD_CLAIM_LINE") % [pot.season, _odbf7b06f(pot.board), pot.rank, 
			Utils._obad342f3(GuildState._o06634f02(pot)), Utils._obad342f3(int(pot.tokens))])




func add_guild_claim_line(text: String) -> void :
	var line: Label = Label.new()

	line.text = text
	line.theme_type_variation = _od9adb163.theme_type_variation
	line.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	line.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	guild_claim_lines.add_child(line)




func handle_hand_out_pressed() -> void :
	var pots: Array = StateHub.guild._o2abaca4d

	if pots.is_empty():
		return

	editing_pot = pots[0]
	shares = {}

	_oe15f6651()

	_o10069e81.open()

	focus_overlay(_o10069e81)



func _oe15f6651() -> void :
	if editing_pot.is_empty():
		return

	editing_pot = _o41e2a6b1(String(editing_pot.payout_id))


	if editing_pot.is_empty():
		return close_payout_popup()

	var members: Array = GuildState._oaaf2c359(StateHub.guild._o902e3e5f, editing_pot)

	_o2074f1ee(members)

	_o2eccfa70.text = tr("F_RECORDS_GUILD_POT") % [editing_pot.season, _odbf7b06f(editing_pot.board), 
		editing_pot.rank, Utils._obad342f3(int(editing_pot.tokens))]

	_o7a72e0ac.text = tr("F_RECORDS_GUILD_PAYOUT_RULES") % Utils._obad342f3(_o52d9b984)



	_o5c68c9cd.visible = bool(editing_pot.get("estimated", false)) and not members.is_empty()
	_o5c68c9cd.text = tr("F_RECORDS_GUILD_ESTIMATED") % editing_pot.season

	_od140ca2a.visible = members.is_empty()

	_o395790aa(members)
	_o60ce288b()





func _o2074f1ee(members: Array) -> void :
	var offered: Dictionary = {}

	for member in members:
		offered[String(member.character_id)] = true

	for character_id in shares.keys():
		if not offered.has(character_id):
			shares.erase(character_id)







func _o395790aa(members: Array) -> void :

	if _o63cfe551(members):
		return

	for child in payout_list.get_children():
		payout_list.remove_child(child)
		child.queue_free()

	for member in members:
		var row: ListStaticValueStepperElement = _oc9652e2d.instantiate() as ListStaticValueStepperElement

		payout_list.add_child(row)

		row._o3b54b661(String(member.character_id), String(member.name), "0")
		row.stepped.connect(_ob42a0f8c)
		row.edit_pressed.connect(_of2491998)


	UIManager._ocede837d(self)




func _o63cfe551(members: Array) -> bool:
	var rows: Array[Node] = payout_list.get_children()


	if rows.size() != members.size():
		return false

	for index in range(rows.size()):
		var row: ListStaticValueStepperElement = rows[index] as ListStaticValueStepperElement
		var member: Dictionary = members[index]


		if row == null or String(row.key) != String(member.character_id) or row.text != String(member.name):
			return false

	return true




func _o60ce288b() -> void :
	var left: int = _o817d8522()

	for child in payout_list.get_children():
		var row: ListStaticValueStepperElement = child as ListStaticValueStepperElement

		if row == null:
			continue

		var given: int = int(shares.get(row.key, 0))
		var caught: int = GuildState._o50b37e30(editing_pot, String(row.key))

		row.set_value(Utils._obad342f3(given))
		row.set_detail(tr("F_RECORDS_GUILD_CONTRIBUTION") % format_value(String(editing_pot.board), caught))
		row.set_bounds(left > 0, given > 0)

	_oa6543dff.text = tr("F_RECORDS_GUILD_REMAINING") % [Utils._obad342f3(left), 
		Utils._obad342f3(GuildState._o06634f02(editing_pot))]





func _ob42a0f8c(key: Variant, offset: int) -> void :
	var character_id: String = String(key)

	_o80410b8a(character_id, _ob3009354(int(shares.get(character_id, 0)), offset, _o817d8522()))




func _of2491998(key: Variant) -> void :
	var character_id: String = String(key)
	var row: ListStaticValueStepperElement = _o87c43019(character_id)
	var given: int = int(shares.get(character_id, 0))
	var ceiling: int = _o4e04db1d(given, _o817d8522())


	if row == null or ceiling <= 0:
		return

	_ocab9b74d = character_id


	share_amount_popup.set_title(tr("F_RECORDS_GUILD_SHARE_FOR") % row.text)
	share_amount_popup.open()
	share_amount_popup._of684e766(ceiling, given)



	if InputDeviceManager._ode4fd6e0():
		share_amount_popup._ob3ba77c6()
	elif not Modules._o8fc0f70e:
		TextEntry.request(share_amount_popup.input_field, "ENTER_AMOUNT")


func _ocff2fa7b() -> void :
	var typed: String = Utils._ob31cb750(share_amount_popup.input_field.text)


	if not typed.is_valid_int():
		return

	share_amount_popup.close()


	if _o87c43019(_ocab9b74d) == null:
		return

	var given: int = int(shares.get(_ocab9b74d, 0))

	_o80410b8a(_ocab9b74d, clampi(int(typed), 0, _o4e04db1d(given, _o817d8522())))





func _o80410b8a(character_id: String, amount: int) -> void :

	if amount > 0:
		shares[character_id] = amount
	else:
		shares.erase(character_id)

	_o60ce288b()




func _o87c43019(character_id: String) -> ListStaticValueStepperElement:
	for child in payout_list.get_children():
		var row: ListStaticValueStepperElement = child as ListStaticValueStepperElement

		if row and String(row.key) == character_id:
			return row

	return null







static func _ob3009354(given: int, offset: int, left: int) -> int:

	if offset > 0:
		return mini(given + _o52d9b984, _o4e04db1d(given, left))

	return maxi(given - _o52d9b984, 0)







static func _o4e04db1d(given: int, left: int) -> int:
	return given + left


func _o817d8522() -> int:
	var given: int = 0

	for amount in shares.values():
		given += int(amount)

	return maxi(GuildState._o06634f02(editing_pot) - given, 0)



func _ofda1e505() -> void :
	if editing_pot.is_empty():
		return

	var chosen: Array = []

	for character_id in shares:
		chosen.append({"character_id": character_id, "tokens": int(shares[character_id])})


	if chosen.is_empty():
		return show_notification(tr("F_RECORDS_GUILD_NOBODY"))

	StateHub.guild._oef0b579b(String(editing_pot.payout_id), chosen)

	close_payout_popup()


func close_payout_popup() -> void :
	editing_pot = {}
	shares = {}


	share_amount_popup.close()
	_o10069e81.close()



func _ob4169e0e() -> void :
	super._ob4169e0e()

	_o10069e81.frame.modulate = _o8efdd8d0 if share_amount_popup.visible else _o6a98f8eb





func _o41e2a6b1(payout_id: String) -> Dictionary:
	for pot in StateHub.guild._o2abaca4d:
		if String(pot.payout_id) == payout_id:
			return pot

	return {}





func refresh_guild_section() -> void :
	var competitive: bool = StateHub.guild._o0c0add2e()


	if _oca1ab90d.visible == competitive:
		return

	_oca1ab90d.visible = competitive


	UIManager._ocede837d(self)


	if competitive:
		return


	_o5d838f14 = {}
	_o812e1847 = guild_running_season
	_oc2f50de1 = false
	_oed24e133 = false


	if section == Section.GUILD:
		select_section(Section.RECORDS)



func _o0fe9c99b() -> void :
	refresh_guild_section()

	var state: GuildState = StateHub.guild


	if state._o2e5367d5 == _of6727c76:
		return

	_of6727c76 = state._o2e5367d5

	var answered: String = String(state.fishing_contributions.get("season", ""))


	var wanted: bool = _oc2f50de1 or _oed24e133


	if not wanted or not _obcbb0411(guild_asked, guild_running_season, answered):
		return


	if guild_asked.is_empty():
		guild_running_season = answered

	_o5d838f14 = state.fishing_contributions
	_o812e1847 = answered
	_oc2f50de1 = false
	_oed24e133 = false

	_o15023c99()



func request_guild_contributions() -> void :

	guild_asked = "" if _o812e1847 == guild_running_season else _o812e1847
	_oc2f50de1 = true
	_oed24e133 = false
	_o2276f494 += 1

	StateHub.guild._o60d3fe9a(guild_asked)


	get_tree().create_timer(_o759bdaec).timeout.connect(_o61b66488.bind(_o2276f494))

	_o15023c99()




func _o61b66488(request: int) -> void :

	if request != _o2276f494 or not _oc2f50de1:
		return

	_oc2f50de1 = false
	_oed24e133 = true

	_o15023c99()




func _o1c1e695c(offset: int) -> void :
	var seasons: Array = _o677c0b4b()
	var index: int = seasons.find(_o812e1847) + offset


	if index < 0 or index >= seasons.size():
		return

	_o812e1847 = seasons[index]

	request_guild_contributions()




func _o79a892d9(board: String) -> void :
	guild_board = board

	_o62f53933()
	_o7378e086()


func _o15023c99() -> void :
	refresh_guild_stepper()
	_o62f53933()
	_o7378e086()



func refresh_guild_stepper() -> void :
	var seasons: Array = _o677c0b4b()
	var index: int = seasons.find(_o812e1847)

	_o59e876f6.text = _o02075957()


	_o95c86b4d.disabled = _oc2f50de1 or index < 0 or index >= seasons.size() - 1
	_o8b1844d9.disabled = _oc2f50de1 or index <= 0





func _o02075957() -> String:

	if _o812e1847.is_empty():
		return tr("LOADING" if _oc2f50de1 else "F_RECORDS_SEASON_TAB")


	if _o812e1847 == guild_running_season and String(_o0acfa970.get("season", "")) == _o812e1847:
		return tr("F_RECORDS_SEASON") % [_o812e1847, _o9ddc987e(int(_o0acfa970.get("season_ends", 0)))]

	return tr("F_RECORDS_GUILD_SEASON") % _o812e1847



func _o62f53933() -> void :
	var boards: Dictionary = _o5d838f14.get("boards", {}) if _o50507de3() else {}


	_o4fa734ac.text = StateHub.guild.name if not StateHub.guild.name.is_empty() else tr("F_RECORDS_GUILD_SUMMARY")
	_oc1282fd9.text = _o9b32a8e0()

	_o689483d8(_o132c6e52, guild_board)

	for slot in range(mini(_o132c6e52.get_child_count(), _o28501ef7.size())):
		var board: String = _o28501ef7[slot]
		var standing: Dictionary = boards.get(board, {})
		var rank: int = int(standing.get("rank", 0))
		var figure_cell: Label = _o132c6e52.get_child(slot).get_node("Elements/Value") as Label
		var rank_cell: Label = _o132c6e52.get_child(slot).get_node("Elements/Rank") as Label


		figure_cell.text = format_value(board, int(standing.total)) if standing.has("total") else "-"


		rank_cell.text = tr("F_RECORDS_GUILD_PLACE") % rank if rank > 0 else "-"


func _o7378e086() -> void :
	clear_guild_entries()

	var standing: Dictionary = _o5d838f14.get("boards", {}).get(guild_board, {})
	var rows: Array = GuildState._o567860cc(_o5d838f14, guild_board) if _o50507de3() else []


	var scored: bool = not rows.is_empty() and int(rows[0].figure) > 0
	var key: String = _od21c24ff(scored)

	_o6fef04db.text = _odbf7b06f(guild_board)


	_o84c7a41e.visible = not _o812e1847.is_empty() and _o812e1847 == guild_running_season


	_o7b7aa6a3.visible = key.is_empty() and bool(standing.get("estimated", false))
	_o7f4c029d.text = tr("F_RECORDS_GUILD_ESTIMATED") % _o812e1847

	_o1f59ac0d(key)


	if not key.is_empty():
		return

	_o4dfa009f(rows, standing)


	UIManager._ocede837d(self)





func _o4dfa009f(rows: Array, standing: Dictionary) -> void :
	var listed: int = GuildState._o26518b94(standing)


	var best: bool = bool(standing.get("best", false))

	for item in rows:
		var row: RankShareRow = _odd4b4f5c.instantiate() as RankShareRow
		var figure: int = int(item.figure)
		var member_name: String = String(item.name)


		var shown_name: String = tr("F_RECORDS_GUILD_UNKNOWN") if member_name.is_empty() else member_name

		guild_entries.add_child(row)

		row.populate({
			"key": String(item.character_id), 
			"name": member_name, 
			"display": shown_name, 
			"rank": int(item.rank), 
			"value": figure, 
			"value_text": format_value(guild_board, figure), 
			"own": not member_name.is_empty() and member_name == Modules.DISPLAY_NAME, 
			"left": bool(item.left), 
			"ironman": bool(item.ironman), 
			"share_text": "" if best else _o204e1ec5(figure, listed)
		})


		if not member_name.is_empty():
			row.pressed.connect(_o2e974ebe.bind(member_name))





func _od21c24ff(scored: bool) -> String:

	if _oed24e133:
		return "LB_REQUEST_FAILED"


	if _oc2f50de1 or _o5d838f14.is_empty():
		return "LOADING"


	if not scored:
		return "F_RECORDS_EMPTY"

	return ""




func _o1f59ac0d(key: String) -> void :
	guild_empty_label.visible = not key.is_empty()


	if key == "F_RECORDS_EMPTY":
		guild_empty_label.text = tr(key) % _odbf7b06f(guild_board)

	elif not key.is_empty():
		guild_empty_label.text = tr(key)


func clear_guild_entries() -> void :
	for child in guild_entries.get_children():
		guild_entries.remove_child(child)
		child.queue_free()


func _o50507de3() -> bool:
	return not _oc2f50de1 and not _oed24e133 and not _o5d838f14.is_empty()


func _o677c0b4b() -> Array:
	return _oe5bb00bb(guild_running_season, _o5d838f14.get("seasons", []))







static func _oe5bb00bb(running: String, seasons: Array) -> Array:
	var listed: Array = [] if running.is_empty() else [running]

	for season in seasons:

		if not listed.has(season):
			listed.append(season)

	return listed









static func _obcbb0411(asked: String, running: String, answered: String) -> bool:

	if not asked.is_empty():
		return answered == asked


	return answered >= running







func _o9b32a8e0() -> String:
	return tr("F_RECORDS_PAYING_BOARDS") % _odbf7b06f(FishingConstants._oda9024b8[0])






func _o204e1ec5(figure: int, listed: int) -> String:
	return tr("F_RECORDS_GUILD_SHARE_PERCENT") % share_text(figure, listed)







static func share_text(figure: int, listed: int) -> String:

	if listed <= 0:
		return "0"

	var percent: int = roundi(figure * 100.0 / listed)


	if figure > 0 and percent < 1:
		return "<1"

	return str(percent)






func _odbf7b06f(board: String) -> String:

	if board.begins_with(FishingConstants._o6855b656):
		return tr("F_RECORDS_GUILD_SHARE") % _odbf7b06f(board.substr(FishingConstants._o6855b656.length()))

	var index: int = _o28501ef7.find(board)

	return tr(_o5435cc91[index]) if index >= 0 else board






func format_value(board: String, value: int) -> String:
	return _o36f59a86(value) if board in _o87de551e else Utils._obad342f3(value)






func _o36f59a86(grams: int) -> String:
	if grams < _o86bfd4dd:
		return tr("F_RECORDS_GRAMS") % Utils._obad342f3(grams)

	return tr("F_RECORDS_KILOGRAMS") % ("%.1f" % (grams / _o86bfd4dd))





func _exit_tree() -> void :
	if NetEvents.fishing_received.is_connected(_o53175e65):
		NetEvents.fishing_received.disconnect(_o53175e65)

	if StateHub.guild.changed.is_connected(_o51a7885e):
		StateHub.guild.changed.disconnect(_o51a7885e)

	if StateHub.guild.changed.is_connected(_o0fe9c99b):
		StateHub.guild.changed.disconnect(_o0fe9c99b)

	if claim_block and not claim_block.is_inside_tree():
		claim_block.queue_free()

	if guild_claim_block and not guild_claim_block.is_inside_tree():
		guild_claim_block.queue_free()



func _process(delta: float) -> void :

	if section != Section.SEASON or _occ0088c2 != FishingState._o96045e77:
		return

	_o076e21ae += delta

	if _o076e21ae < _ocae58bab:
		return

	_o076e21ae = 0.0

	refresh_results()
