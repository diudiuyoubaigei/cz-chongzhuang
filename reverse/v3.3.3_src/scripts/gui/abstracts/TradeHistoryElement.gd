class_name TradeHistoryElement

extends Button









@onready var item_icon: TextureRect = $"Container/Frame/Icon"


@onready var name_label: Label = $"Container/Details/Name"


@onready var date_label: Label = $"Container/Details/Date"


@onready var quantity_label: Label = $"Container/Quantity"


@onready var price_label: Label = $"Container/Price"


@onready var _o98e3e1c9: Label = $"Container/Gold"


@onready var _od5d255fb: TextureRect = $"Container/Token"


@onready var _oa048a9a4: Label = $"Container/Side"






var key: String = ""


var sold: bool = false


var tax: int = 0








func update(info: Dictionary) -> void :
	if not "key" in info:
		return Log.warning("No key identifier provided for trade history element.", "Exchange")

	key = info.key
	sold = bool(info.get("sold", false))
	tax = int(info.get("tax", 0))

	var item_definition: Dictionary = Utils._o18db31c8(key)

	name_label.text = item_definition.name if "name" in item_definition else key
	item_icon.texture = Resources.get_item_icon(key, int(info.get("quantity", 1)))

	date_label.text = Utils._o62585026(int(info.get("timestamp", 0)))

	quantity_label.text = "x" + Utils._o1d4231fd(int(info.get("quantity", 0)))
	price_label.text = Utils._o1d4231fd(int(info.get("price", 0)))
	_o98e3e1c9.text = Utils._o1d4231fd(int(info.get("gold", 0)))

	_od5d255fb.texture = OfferCard._o0679a940 if sold else OfferCard._o4c5d3ed8
	_oa048a9a4.text = tr("EXCHANGE_SOLD") if sold else tr("EXCHANGE_BOUGHT")
	_oa048a9a4.add_theme_color_override("font_color", OfferCard._ocddd3143 if sold else OfferCard._o3e7d2f8b)
