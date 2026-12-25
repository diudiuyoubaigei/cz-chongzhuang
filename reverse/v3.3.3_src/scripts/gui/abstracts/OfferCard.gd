class_name OfferCard

extends Button










@onready var item_icon: TextureRect = $"Container/Frame/Icon"


@onready var name_label: Label = $"Container/Details/Top/Name"


@onready var _od5d255fb: TextureRect = $"Container/Details/Top/Token"


@onready var _oa048a9a4: Label = $"Container/Details/Top/Side"


@onready var progress: StatBarElement = $"Container/Details/Progress"


@onready var _of1e81d71: TextureRect = $"Container/Details/Bottom/Coin"


@onready var detail_label: Label = $"Container/Details/Bottom/Detail"


@onready var status_label: Label = $"Container/Details/Bottom/Status"


@onready var _o7582e791: Button = $"Container/Collect"






var state: State = State.EMPTY


var id: int = -1


var key: String = ""


var type: Modules.OfferType = Modules.OfferType.Sell


var count: int = 0


var filled: int = 0


var price: int = 0


var cancelled: bool = false


var items: Dictionary = {}






enum State{OFFER, EMPTY, UNLOCK}


const _oe0a1045a: Color = Color("#5ac400")


const _o9fdf7366: Color = Color("#f80021")



const _o3e7d2f8b: Color = Color("#6bb885")
const _ocddd3143: Color = Color("#eb5f46")


const _of2b924ca: Color = Color("#e2b600")


const _obe43e846: Color = Color(0.72, 0.72, 0.72, 1)


const _of3fdb585: Texture2D = preload("res://images/sprites/items/token.png")


const _oabe878b8: Texture2D = preload("res://images/interface/icons/slot_empty.png")


const _o4c5d3ed8: Texture2D = preload("res://images/interface/icons/token_arrow_up.png")
const _o0679a940: Texture2D = preload("res://images/interface/icons/token_arrow_down.png")






signal collect_requested(offer_id: int)






func _ready() -> void :
	progress.icon.hide()
	progress._o3d876907(_of2b924ca)


	progress.bar.mouse_filter = Control.MOUSE_FILTER_IGNORE

	_o7582e791.pressed.connect(_o9ff32e88)




func _o2d3c2c3a(_0: Dictionary) -> void :
	state = State.OFFER

	id = int(_0.get("id", -1))
	key = str(_0.get("key", ""))
	type = int(_0.get("type", Modules.OfferType.Sell)) as Modules.OfferType
	count = int(_0.get("count", 0))
	price = int(_0.get("price", 0))
	cancelled = bool(_0.get("cancelled", false))
	items = _0.get("items", {})


	filled = count - int(_0.get("remaining", count))

	item_icon.texture = Resources.get_item_icon(key, count)
	name_label.text = str(_0.get("name", key))

	_od5d255fb.show()
	_od5d255fb.texture = _o4c5d3ed8 if type == Modules.OfferType.Buy else _o0679a940

	_oa048a9a4.show()
	_oa048a9a4.text = tr("BUY") if type == Modules.OfferType.Buy else tr("SELL")
	_oa048a9a4.add_theme_color_override("font_color", _o3e7d2f8b if type == Modules.OfferType.Buy else _ocddd3143)

	progress.show()
	progress.update(filled, count, false)



	if cancelled:
		progress.update(0, count, false)
		progress.value_label.text = tr("CANCELLED")

	status_label.show()


	_of1e81d71.show()
	detail_label.autowrap_mode = TextServer.AUTOWRAP_OFF
	detail_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	detail_label.text = Utils._o5395c18f(price)

	_o82334a45()

	_o7582e791.visible = _o717d09f3()


	status_label.visible = not _o7582e791.visible


func show_empty() -> void :
	show_placeholder(State.EMPTY, _oabe878b8, tr("EXCHANGE_EMPTY_SLOT"), tr("EXCHANGE_EMPTY_SLOT_HINT"))




func _oe2d210f8(_1: int) -> void :
	show_placeholder(State.UNLOCK, _of3fdb585, tr("EXCHANGE_UNLOCK_SLOT"), tr("EXCHANGE_TOKEN_COST") % str(_1))







func show_placeholder(_2: State, _3: Texture2D, _4: String, _5: String) -> void :
	state = _2
	id = -1
	key = ""
	items = {}

	item_icon.texture = _3
	name_label.text = _4
	_of1e81d71.hide()
	detail_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	detail_label.text_overrun_behavior = TextServer.OVERRUN_NO_TRIMMING
	detail_label.text = _5

	_od5d255fb.hide()
	_oa048a9a4.hide()
	progress.hide()
	status_label.hide()
	_o7582e791.hide()


func _o82334a45() -> void :
	var _6: Array = get_status(cancelled, filled, count)

	status_label.text = tr(_6[0])
	status_label.add_theme_color_override("font_color", _6[1])







static func get_status(_7: bool, _8: int, _9: int) -> Array:
	if _7:
		return ["CANCELLED", _o9fdf7366]

	if _8 >= _9:
		return ["COMPLETED", _oe0a1045a]

	if _8 > 0:
		return ["IN_PROGRESS", _of2b924ca]

	return ["PENDING", _obe43e846]




func _o717d09f3() -> bool:
	return state == State.OFFER and not items.is_empty()




func _o65f2a7f1() -> bool:
	return state == State.OFFER and items.is_empty() and (cancelled or filled >= count)


func _o9ff32e88() -> void :
	collect_requested.emit(id)
