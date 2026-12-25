class_name OrderHistoryElement

extends Button









@onready var item_icon: TextureRect = $"Container/Frame/Icon"


@onready var name_label: Label = $"Container/Details/Name"


@onready var date_label: Label = $"Container/Details/Date"


@onready var _od92f4448: TextureRect = $"Container/Token"


@onready var _of7ec0c03: Label = $"Container/Type"


@onready var amount_label: Label = $"Container/Amount"


@onready var price_label: Label = $"Container/Price"


@onready var status_label: Label = $"Container/Status"






var id: int = -1


var key: String = ""


var completed: bool = false


var count: int = 0


var remaining: int = 0


var price: int = 0






const _oe0a1045a: Color = Color("#5ac400")


const _o9fdf7366: Color = Color("#f80021")








func update(info: Dictionary) -> void :
	if not "key" in info:
		return Log.warning("No key identifier provided for order history element.", "Exchange")

	key = info.key
	id = int(info.get("id", -1))
	completed = bool(info.get("completed", false))

	count = int(info.get("count", 0))
	remaining = int(info.get("remaining", 0))
	price = int(info.get("price", 0))

	var is_buy: bool = int(info.get("type", 0)) == Modules.OfferType.Buy

	var item_definition: Dictionary = Utils._o18db31c8(key)

	name_label.text = item_definition.name if "name" in item_definition else key
	item_icon.texture = Resources.get_item_icon(key, count)

	date_label.text = Utils._o62585026(int(info.get("timestamp", 0)))


	amount_label.text = Utils._o1d4231fd(count - remaining) + "/" + Utils._o1d4231fd(count)
	price_label.text = Utils._o1d4231fd(price)

	_od92f4448.texture = OfferCard._o4c5d3ed8 if is_buy else OfferCard._o0679a940
	_of7ec0c03.text = tr("BUY") if is_buy else tr("SELL")
	_of7ec0c03.add_theme_color_override("font_color", OfferCard._o3e7d2f8b if is_buy else OfferCard._ocddd3143)

	status_label.text = tr("COMPLETED") if completed else tr("CANCELLED")
	status_label.add_theme_color_override("font_color", _oe0a1045a if completed else _o9fdf7366)
