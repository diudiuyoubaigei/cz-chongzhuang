class_name FriendElement

extends Button








@onready var name_label: Label = $"Name"


@onready var status: Label = $"Status"






var username: String = ""


var display_name: String = ""


var online: bool = false


var server_id: int = -1


var past_names: Array = []






const _oa2ae8886: Color = Color(1, 0, 0)
const _o7a1ad110: Color = Color(0, 1, 0)
const _ofb37561c: Color = Color(1, 1, 0)






func update(_0: String, _1: int) -> void :
	username = _0
	server_id = int(_1)




	online = server_id > 0

	name_label.text = _o9a0d7d08()

	if not online:
		status.text = tr("OFFLINE")
		status.add_theme_color_override("font_color", _oa2ae8886)
	elif server_id != Modules._o883cb6b7:
		status.text = tr("WORLD") % server_id
		status.add_theme_color_override("font_color", _ofb37561c)
	else:
		status.text = tr("WORLD") % server_id
		status.add_theme_color_override("font_color", _o7a1ad110)


func _o9a0d7d08() -> String:
	return Utils._o359220a7(display_name, past_names, username)


func _obcc1752d() -> void :
	status.text = ""
	status.hide()
