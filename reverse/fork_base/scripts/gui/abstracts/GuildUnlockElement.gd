class_name GuildUnlockElement

extends PanelContainer














@onready var name_label: Label = $"Container/Info/Name"


@onready var detail_label: Label = $"Container/Info/Detail"


@onready var action_button: Button = $"Container/Action"






var unlock_key: String = ""






signal purchase_pressed(unlock_key: String)






func _ready() -> void :
	action_button.pressed.connect(_o6cfc36be)







func update(_0: Dictionary, _1: int, _2: bool, _3: bool) -> void :
	unlock_key = _0.get("key", "")

	var _4: int = int(_0.get("level", 0))
	var _5: String = _0.get("currency_key", "")
	var _6: int = int(_0.get("currency_amount", 0))

	var _7: bool = _5 != "" and _6 > 0
	var _8: bool = _0.get("unlocked", false)


	var _9: bool = _0.get("competitive_only", false) and not _3

	name_label.text = tr(unlock_key)

	if _9:
		detail_label.text = tr("GUILD_AREA_UNLOCK_COMPETITIVE")
	elif _8:
		detail_label.text = tr("GUILD_AREA_UNLOCK_OWNED")
	elif _7:
		var _10: Dictionary = Utils._o18db31c8(_5)

		detail_label.text = tr("GUILD_AREA_UNLOCK_PRICE") % [
			Utils._odaa9ab7d(_6), _10.get("name", _5)
		]


		if _4 > 0 and _1 < _4:
			detail_label.text = tr("GUILD_AREA_UNLOCK_LOCKED") % _4
	elif _4 > 0:
		detail_label.text = tr("GUILD_AREA_UNLOCK_LEVEL") % _4
	else:
		detail_label.text = tr("GUILD_AREA_UNLOCK_FREE")



	action_button.visible = _2 and _7 and not _8 and _1 >= _4 and not _9
	action_button.text = tr("GUILD_AREA_UNLOCK_BUY")


func _o6cfc36be() -> void :
	purchase_pressed.emit(unlock_key)
