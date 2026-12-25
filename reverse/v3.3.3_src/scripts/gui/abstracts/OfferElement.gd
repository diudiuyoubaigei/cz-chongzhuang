class_name OfferElement

extends Button








@onready var item_icon: TextureRect = $"Container/Frame/Icon"


@onready var name_label: Label = $"Container/Name"


@onready var amount_label: Label = $"Container/Amount"


@onready var price_label: Label = $"Container/Price"


@onready var _of7ec0c03: Label = $"Container/Type"


@onready var completed_label: Label = $"Container/Completed"






var id: int = -1


var key: String = ""


var type: Modules.OfferType = Modules.OfferType.Sell


var display_name: String = ""


var count: int = -1


var remaining: int = -1


var price: int = -1


var completed: bool = false


var cancelled: bool = false


var items: Dictionary = {}






const _oe0a1045a: Color = Color("#5ac400")


const _o9fdf7366: Color = Color("#f80021")


const _of2b924ca: Color = Color("#e2b600")






func update(_0: Dictionary) -> void :
	if not "key" in _0:
		return Log.warning("No key identifier provided for store element.", "Offer")

	key = _0.key

	if "id" in _0:
		id = _0.id

	if "type" in _0:
		type = _0.type

	if "name" in _0:
		display_name = _0.name

	if "count" in _0:
		count = int(_0.count)

	if "remaining" in _0:

		remaining = int(_0.count) - int(_0.remaining)

	if "price" in _0:
		price = _0.price

	if "completed" in _0:
		completed = _0.remaining == 0

	if "cancelled" in _0:
		cancelled = _0.cancelled

	if "items" in _0:
		items = _0.items

	name_label.text = display_name
	amount_label.text = Utils._o1d4231fd(remaining) + "/" + Utils._o1d4231fd(count)
	price_label.text = Utils._o1d4231fd(price) + "g"

	item_icon.texture = Resources.get_item_icon(key, count)

	_of7ec0c03.text = tr("BUY") if type == Modules.OfferType.Buy else tr("SELL")
	_of7ec0c03.add_theme_color_override("font_color", _o9fdf7366 if type == Modules.OfferType.Buy else _oe0a1045a)

	if cancelled:
		completed_label.text = tr("CANCELLED")
		completed_label.add_theme_color_override("font_color", _o9fdf7366)
	elif _0.remaining == 0 and items.size() > 0:
		completed_label.text = tr("COMPLETED")
		completed_label.add_theme_color_override("font_color", _oe0a1045a)
	else:

		completed_label.text = tr("PENDING") if remaining == 0 else tr("IN_PROGRESS")
		completed_label.add_theme_color_override("font_color", _o9fdf7366 if remaining == 0 else _of2b924ca)
