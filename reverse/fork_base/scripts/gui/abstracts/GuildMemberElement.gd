class_name GuildMemberElement

extends Button








@onready var banner: TextureRect = $"Banner"


@onready var username_label: Label = $"Username"


@onready var status_label: Label = $"Status"






var username: String = ""


var display_name: String = ""


var past_names: Array = []


var rank: Modules.GuildRank = Modules.GuildRank.Fledgling


var server_id: int = -1




var last_online: int = 0


var join_date: int = 0






const _oa2ae8886: Color = Color("#e00a0a")
const _o7a1ad110: Color = Color("#00a800")
const _ofb37561c: Color = Color("#e0e000")


const _o69729341: int = 1000






func update(_0: String, _1: int, _2: int = -1, _3: int = -1, _4: int = -1, _5: Array = [], _6: String = "") -> void :
	username = _0


	if _6 != "": display_name = _6
	if not _5.is_empty(): past_names = _5

	if _2 != -1:
		rank = _2 as Modules.GuildRank

	server_id = _1

	if _3 != -1:
		last_online = _3

	if _4 != -1:
		join_date = _4

	username_label.text = _o9a0d7d08()
	banner.texture = Resources._of1e534e9(rank)



	if server_id <= 0:
		status_label.add_theme_color_override("font_color", _oa2ae8886)
		status_label.text = tr("OFFLINE")
	elif server_id == Modules._o883cb6b7:
		status_label.add_theme_color_override("font_color", _o7a1ad110)
		status_label.text = tr("WORLD") % server_id
	else:
		status_label.add_theme_color_override("font_color", _ofb37561c)
		status_label.text = tr("WORLD") % server_id


func _o9a0d7d08() -> String:
	return Utils._o359220a7(display_name, past_names, username)




func _o37bfe348() -> bool:
	return server_id > 0


func _o732f95ec() -> int:
	return _occdeac36(last_online)


func _oef48318b() -> int:
	return _occdeac36(join_date)







func _occdeac36(_7: int) -> int:
	if _7 <= 0:
		return 0

	var _8: float = Time.get_unix_time_from_system() * _o69729341 - _7

	return int(floor(maxf(_8, 0.0) / _o69729341))


func _of328698a() -> void :
	server_id = -1
	status_label.add_theme_color_override("font_color", _oa2ae8886)
	status_label.text = tr("OFFLINE")
