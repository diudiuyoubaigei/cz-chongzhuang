class_name CharacterSelectElement

extends Button








var username: String = ""






signal character_selected(username: String)






func update(_0: String, _1: int = 0, _2: int = 0, _3: String = "", _4: bool = false) -> void :
	username = _0


	var _5: String = Utils._oa722637c(_3, _0)


	var _6: String
	if _1 > 0:
		_6 = tr("CHARACTER_SELECT_TOTAL_LEVEL") % [_5, _1]
	else:
		_6 = _5


	if _4:
		text = tr("CHARACTER_SELECT_BANNED") % [_6]
		add_theme_color_override("font_color", Color(0.85, 0.2, 0.2))
		return

	text = _6


	if Resources._o3a2c95be.has(_2):
		icon = Resources._o3a2c95be[_2]


	if Modules._oddc84e95.has(_2) and _2 != Modules.Ranks.None:
		add_theme_color_override("font_color", Color(Modules._oddc84e95[_2]))


func _pressed() -> void :
	character_selected.emit(username)
