class_name WishingWell

extends ListInterface
















@onready var _o405389c0: Label = $"Frame/Container/Content/Columns/Contribution/Scroll/List/Boost Group/Body/List/Boost Status"
@onready var level_label: Label = $"Frame/Container/Content/Columns/Contribution/Scroll/List/Boost Group/Header/Label"
@onready var level_progress: TextureProgressBar = $"Frame/Container/Content/Columns/Contribution/Scroll/List/Boost Group/Body/List/Track/Level Progress"
@onready var _o7ad9f5e7: Label = $"Frame/Container/Content/Columns/Contribution/Scroll/List/Boost Group/Body/List/Progress Label"
@onready var _o33181c87: Label = $"Frame/Container/Content/Columns/Contribution/Scroll/List/Boost Group/Body/List/Total Donated"
@onready var catch_up_label: Label = $"Frame/Container/Content/Columns/Contribution/Scroll/List/Boost Group/Body/List/Catch Up"
@onready var tier_info: Label = $"Frame/Container/Content/Columns/Contribution/Scroll/List/Donation/List/Tier Selector/Tier Info"
@onready var anonymous_checkbox: Checkmark = $"Frame/Container/Content/Columns/Contribution/Scroll/List/Donation/List/Anonymous/CheckBox"
@onready var _o4db2ae3c: Label = $"Frame/Container/Content/Status/Ranking/World Rank"
@onready var week_reset_label: Label = $"Frame/Container/Content/Status/Ranking/Week Reset"
@onready var happy_hour_label: Label = $"Frame/Container/Content/Status/Happy Hour"
@onready var event_boost_label: Label = $"Frame/Container/Content/Status/Event Boost"


@onready var tab_title: Label = $"Frame/Container/Header/Elements/Board"
@onready var _ofe62277c: Label = $"Frame/Container/Content/Columns/Leaderboard Column/Navigation/Page"
@onready var page_left: TextureButton = $"Frame/Container/Content/Columns/Leaderboard Column/Navigation/Previous"
@onready var _o51f53d9c: TextureButton = $"Frame/Container/Content/Columns/Leaderboard Column/Navigation/Next"
@onready var _od4d758c6: Label = $"Frame/Container/Header/Elements/Boost"


@onready var xp_effect_value: Label = $"Boost Info Popup/Frame/Container/Content/Body/Scroll/List/Effects/Body/Grid/XP Value"
@onready var _od240b3bf: Label = $"Boost Info Popup/Frame/Container/Content/Body/Scroll/List/Effects/Body/Grid/Drop Value"
@onready var _oeecd4497: Label = $"Boost Info Popup/Frame/Container/Content/Body/Scroll/List/Effects/Body/Grid/Move Value"
@onready var _o98c7690e: Label = $"Boost Info Popup/Frame/Container/Content/Body/Scroll/List/Effects/Body/Grid/Craft Value"
@onready var _o3f45e6ab: Label = $"Boost Info Popup/Frame/Container/Content/Body/Scroll/List/Effects/Body/Grid/Enchant Value"
@onready var _o31b52f71: Label = $"Boost Info Popup/Frame/Container/Content/Body/Scroll/List/Effects/Body/Grid/Hotspot Value"
@onready var _o596235c6: Label = $"Boost Info Popup/Frame/Container/Content/Body/Scroll/List/Effects/Body/Grid/Trophy Value"
@onready var schedule_label: Label = $"Boost Info Popup/Frame/Container/Content/Body/Scroll/List/Schedule/Label"


@onready var frame: NinePatchRect = $"Frame"


@onready var boost_info_popup: MenuPopup = $"Boost Info Popup"






var remaining_ms: int = 0


var week_reset_ms: int = 0


var happy_hour: bool = false


var happy_hour_ms: int = 0


var happy_hour_multiplier: int = 2


var max_boost_ms: int = 0


var current_tier: int = 0


var tab: int = Tab.WEEKLY


var page: int = 0


var weekly_contributors: Array = []
var _o537af5ac: Array = []
var global_contributors: Array = []


var _o748f2708: float = 0.0






const _oe997bf77: Array = [
	[45, "WISHING_WELL_TIER_30_MINUTES"], 
	[135, "WISHING_WELL_TIER_2_HOURS"], 
	[315, "WISHING_WELL_TIER_6_HOURS"], 
	[715, "WISHING_WELL_TIER_24_HOURS"]
]


const _o76e4efd7: int = 8


const _o19d9abf7: int = 1000
const SECONDS_PER_HOUR: int = 3600
const SECONDS_PER_MINUTE: int = 60
const SECONDS_PER_DAY: int = 86400
const _o378b15b9: int = 3600000


enum Tab{WEEKLY, ALL_TIME, GLOBAL}






signal profile_requested(target: String)






func _ready() -> void :
	list_container = $"Frame/Container/Content/Columns/Leaderboard Column/Leaderboard/Scroll/List"
	row_scene = preload("res://resources/leaderboard_element.tscn")

	super._ready()


	register_popups([boost_info_popup])

	boost_info_popup.accepted.connect(_o13e4c252)

	_od468dbc9()
	_od684d8fe()


func display(_0: Dictionary) -> void :
	apply_state(_0)

	super.open()


func _oe6213f85(_1: Dictionary) -> void :
	if not visible:
		return

	apply_state(_1)


func apply_state(_2: Dictionary) -> void :
	remaining_ms = _2.remaining_ms
	week_reset_ms = _2.week_reset_ms
	happy_hour = _2.happy_hour
	happy_hour_ms = _2.happy_hour_ms
	happy_hour_multiplier = _2.happy_hour_multiplier
	max_boost_ms = _2.max_boost_ms
	weekly_contributors = _2.weekly_contributors
	_o537af5ac = _2.contributors
	global_contributors = _2.global_contributors

	_o33181c87.text = tr("WISHING_WELL_TOTAL_DONATED") % Utils._odaa9ab7d(_2.total_donated)

	_of6308c7b(_2)
	_od076d03f(_2)
	_of4de3a5b(_2)
	_o620190f4()
	_oded6e2a0()
	_o5678b4a3()
	_od289d3ef()


func _of6308c7b(_3: Dictionary) -> void :
	level_label.text = tr("WISHING_WELL_BOOST_LEVEL") % str(_3.boost_level)

	if _3.next_level_threshold > 0:
		level_progress.max_value = _3.next_level_threshold
		level_progress.value = _3.weekly_tokens
		_o7ad9f5e7.text = tr("WISHING_WELL_NEXT_LEVEL") % [
			Utils._odaa9ab7d(_3.weekly_tokens), 
			Utils._odaa9ab7d(_3.next_level_threshold)
		]
	else:
		level_progress.max_value = 1
		level_progress.value = 1
		_o7ad9f5e7.text = tr("WISHING_WELL_MAX_LEVEL")


func _od076d03f(_4: Dictionary) -> void :
	var _5: String = tr("WISHING_WELL_WORLD_RANK") % [str(_4.world_rank), str(_4.world_count)]


	if _4.champion > 0:
		_5 += " • " + tr("WISHING_WELL_CHAMPION") % str(_4.champion)

	_o4db2ae3c.text = _5


	catch_up_label.text = tr("WISHING_WELL_CATCH_UP") % [str(_4.catch_up_level), str(_4.catch_up_percent)]

	if StateHub.skills.total_level < _4.catch_up_level:
		catch_up_label.text += " " + tr("WISHING_WELL_CATCH_UP_ACTIVE")
		catch_up_label.add_theme_color_override("font_color", Color(0.2, 0.9, 0.2))
	else:
		catch_up_label.remove_theme_color_override("font_color")


	event_boost_label.visible = _4.event_multiplier > 1

	if event_boost_label.visible:
		event_boost_label.text = tr("WISHING_WELL_EVENT_BOOST") % str(_4.event_multiplier)


func _of4de3a5b(_6: Dictionary) -> void :
	xp_effect_value.text = "+%s%%" % _6.xp_percent
	_od240b3bf.text = "+%s%%" % _6.drop_percent
	_oeecd4497.text = "+%s%%" % _6.move_percent
	_o98c7690e.text = "+%s%%" % _6.craft_percent
	_o3f45e6ab.text = "+%s%%" % _6.enchant_percent
	_o31b52f71.text = "+%s%%" % _6.hotspot_percent
	_o596235c6.text = "+%s%%" % _6.trophy_percent


func handle_tier_left() -> void :
	current_tier = (current_tier - 1 + _oe997bf77.size()) % _oe997bf77.size()
	_od468dbc9()


func handle_tier_right() -> void :
	current_tier = (current_tier + 1) % _oe997bf77.size()
	_od468dbc9()


func _od468dbc9() -> void :
	tier_info.text = tr("WISHING_WELL_TIER_LABEL") % [str(_oe997bf77[current_tier][0]), tr(_oe997bf77[current_tier][1])]


func handle_section_left() -> void :
	cycle_leaderboard(-1)


func handle_section_right() -> void :
	cycle_leaderboard(1)


func cycle_leaderboard(_7: int) -> void :
	tab = (tab + _7 + Tab.size()) % Tab.size()
	page = 0

	_od684d8fe()
	_od289d3ef()


func _od684d8fe() -> void :
	match tab:
		Tab.WEEKLY:
			tab_title.text = tr("WISHING_WELL_THIS_WEEK")
		Tab.GLOBAL:
			tab_title.text = tr("WISHING_WELL_GLOBAL")
		_:
			tab_title.text = tr("WISHING_WELL_ALL_TIME")


func handle_page_left() -> void :
	if page == 0:
		return

	page -= 1
	_od289d3ef()


func handle_page_right() -> void :
	var _8: Array = _ob9ec9bd3()

	if (page + 1) * _o76e4efd7 >= _8.size():
		return

	page += 1
	_od289d3ef()



func handle_contribute_pressed() -> void :
	Network.send(Packets.WishingWell, Opcodes.WishingWell.Contribute, {
		"tier_s8": current_tier, 
		"anonymous_bool": anonymous_checkbox.button_pressed
	})


func close(_9 = null) -> void :
	super.close()

	_o13e4c252()

	Network.send(Packets.WishingWell, Opcodes.WishingWell.Close)


func handle_info_pressed() -> void :
	boost_info_popup.open()


func _o13e4c252() -> void :
	boost_info_popup.close()



func _oded6e2a0() -> void :

	var _10: bool = remaining_ms > 0
	var _11: Color = Color(0.2, 0.9, 0.2) if _10 else Color(0.7, 0.3, 0.3)

	_o405389c0.text = tr("WISHING_WELL_BOOST_ACTIVE") if _10 else tr("WISHING_WELL_BOOST_INACTIVE")
	_o405389c0.add_theme_color_override("font_color", _11)

	_od4d758c6.text = _od207b4f7(remaining_ms) if _10 else "--:--:--"
	_od4d758c6.add_theme_color_override("font_color", _11)


func _o5678b4a3() -> void :
	week_reset_label.text = tr("WISHING_WELL_RESETS_IN") % _o67749fc3(week_reset_ms)

	if happy_hour:
		happy_hour_label.text = tr("WISHING_WELL_HAPPY_HOUR") % [str(happy_hour_multiplier), _od207b4f7(happy_hour_ms)]
		happy_hour_label.add_theme_color_override("font_color", Color(0.95, 0.78, 0.2))
	else:

		happy_hour_label.text = tr("WISHING_WELL_HAPPY_HOUR_NEXT") % [
			str(happy_hour_multiplier), _o9f98cc58(happy_hour_ms), _od207b4f7(happy_hour_ms)
		]
		happy_hour_label.remove_theme_color_override("font_color")


func _ob9ec9bd3() -> Array:
	match tab:
		Tab.WEEKLY:
			return weekly_contributors
		Tab.GLOBAL:
			return global_contributors
		_:
			return _o537af5ac



func _od289d3ef() -> void :
	var _12: Array = _ob9ec9bd3()


	var _13: int = maxi(0, (_12.size() - 1) / _o76e4efd7)
	page = clampi(page, 0, _13)

	var _14: Array = []

	for _15 in _12.slice(page * _o76e4efd7, page * _o76e4efd7 + _o76e4efd7):
		_14.append({
			"key": str(_15.character_id), 
			"display_name": _15.display_name, 
			"tokens": _15.tokens
		})

	set_items(_14)


	_ofe62277c.text = str(page + 1)
	page_left.disabled = page == 0
	_o51f53d9c.disabled = page == _13



func populate_row(_16: Node, _17: Dictionary) -> void :
	(_16 as LeaderboardElement).update(_17.display_name, _17.tokens)





func _o4ad0108a(_18: String) -> void :
	profile_requested.emit(_18)


func _od207b4f7(_19: int) -> String:
	var _20: int = _19 / _o19d9abf7
	var _21: int = _20 / SECONDS_PER_HOUR
	var _22: int = (_20 % SECONDS_PER_HOUR) / SECONDS_PER_MINUTE
	var _23: int = _20 % 60

	return "%02d:%02d:%02d" % [_21, _22, _23]


func _o67749fc3(_24: int) -> String:
	var _25: int = _24 / _o19d9abf7
	var _26: int = _25 / SECONDS_PER_DAY

	if _26 > 0:
		return "%dd %02d:%02d" % [_26, (_25 % SECONDS_PER_DAY) / SECONDS_PER_HOUR, (_25 % SECONDS_PER_HOUR) / SECONDS_PER_MINUTE]

	return _od207b4f7(_24)



func _o9f98cc58(_27: int) -> String:
	var _28: Dictionary = _o2989b0c3(_27)

	return "%02d:%02d" % [_28.hour, _28.minute]


func _o78ec78c1(_29: int) -> String:
	var _30: Dictionary = _o2989b0c3(_29)

	return "%04d-%02d-%02d %02d:%02d" % [_30.year, _30.month, _30.day, _30.hour, _30.minute]



func _o2989b0c3(_31: int) -> Dictionary:
	var _32: int = int(Time.get_unix_time_from_system()) + _31 / _o19d9abf7
	var _33: int = Time.get_time_zone_from_system().bias * 60

	return Time.get_datetime_dict_from_unix_time(_32 + _33)


func _o620190f4() -> void :
	schedule_label.text = tr("WISHING_WELL_SCHEDULE") % [
		_o78ec78c1(week_reset_ms), str(max_boost_ms / _o378b15b9)
	]



func _process(_34: float) -> void :
	super._process(_34)

	if not visible:
		return

	_o748f2708 += _34

	if _o748f2708 < 1.0:
		return

	var _35: int = int(_o748f2708 * _o19d9abf7)
	_o748f2708 = 0.0

	remaining_ms = maxi(remaining_ms - _35, 0)
	week_reset_ms = maxi(week_reset_ms - _35, 0)
	happy_hour_ms = maxi(happy_hour_ms - _35, 0)

	_oded6e2a0()
	_o5678b4a3()
