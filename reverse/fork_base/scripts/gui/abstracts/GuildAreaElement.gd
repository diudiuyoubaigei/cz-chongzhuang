class_name GuildAreaElement

extends HBoxContainer














@onready var select_button: Button = $"Select"


@onready var name_label: Label = $"Select/Info/Name"


@onready var detail_label: Label = $"Select/Info/Detail"


@onready var action_button: Button = $"Action"






var area_key: String = ""






signal area_selected(area_key: String)


signal purchase_pressed(area_key: String)






func _ready() -> void :
	select_button.pressed.connect(_ob47b6c04)
	action_button.pressed.connect(_o6cfc36be)







func update(_0: Dictionary, _1: int, _2: int, _3: bool) -> void :
	area_key = _0.get("key", "")

	var _4: int = int(_0.get("level", 0))
	var _5: bool = _0.get("owned", false)

	name_label.text = tr(area_key)



	var _6: bool = not _5 and _2 >= _4

	if _5:
		detail_label.text = tr("GUILD_AREA_STATE_OWNED")
	elif _6:
		detail_label.text = tr("GUILD_AREA_STATE_PASSED")
	elif _1 < _4:
		detail_label.text = tr("GUILD_AREA_STATE_LOCKED") % _4
	else:
		detail_label.text = tr("GUILD_AREA_DETAIL") % [_4, price_text(_0)]

	select_button.set_pressed_no_signal(false)



	action_button.visible = _3 and not _5 and not _6 and _1 >= _4
	action_button.text = tr("GUILD_AREA_UPGRADE") if _2 >= 0 else tr("BUY")




func set_selected(_7: bool) -> void :
	select_button.set_pressed_no_signal(_7)




func price_text(_8: Dictionary) -> String:
	var _9: String = _8.get("currency_key", "")
	var _10: int = int(_8.get("currency_amount", 0))

	if _9 == "" or _10 <= 0:
		return tr("GUILD_AREA_FREE")

	var _11: Dictionary = Utils._o18db31c8(_9)

	return tr("GUILD_AREA_PRICE") % [Utils._odaa9ab7d(_10), _11.get("name", _9)]


func _ob47b6c04() -> void :
	area_selected.emit(area_key)


func _o6cfc36be() -> void :
	purchase_pressed.emit(area_key)
