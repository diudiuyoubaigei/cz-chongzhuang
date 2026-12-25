class_name MarketRow

extends Button









@onready var item_icon: TextureRect = $"Container/Frame/Icon"


@onready var name_label: Label = $"Container/Details/Name"


@onready var quote_label: Label = $"Container/Details/Quote"






var key: String = ""










func update(_0: String, _1: String, _2: Dictionary) -> void :
	key = _0

	name_label.text = _1
	item_icon.texture = Resources.get_item_icon(_0, 1)

	var _3: int = int(_2.get("lowest_ask", 0))
	var _4: int = int(_2.get("highest_bid", 0))


	if _3 <= 0 and _4 <= 0:
		quote_label.text = tr("EXCHANGE_NO_OFFERS_ROW")
		return

	quote_label.text = tr("EXCHANGE_ROW_QUOTE") % [_o8b4a59ed(_3), _o8b4a59ed(_4)]





func _o8b4a59ed(_5: int) -> String:
	return Utils._o1d4231fd(_5, true) if _5 > 0 else "-"
