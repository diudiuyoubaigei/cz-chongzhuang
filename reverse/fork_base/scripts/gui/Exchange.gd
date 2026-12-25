class_name Exchange

extends Menu














@onready var frame: NinePatchRect = $"Frame"




@onready var gold_amount: Label = $"Frame/Container/Header/Elements/Gold/Amount"


@onready var info_button: BaseButton = $"Frame/Container/Header/Elements/Info Button"


@onready var close_button: BaseButton = $"Frame/Container/Header/Elements/Close Button"




@onready var _obc4561a3: Button = $"Frame/Container/Content/Rail/Inner/Market"
@onready var _o019fc200: Button = $"Frame/Container/Content/Rail/Inner/Offers"
@onready var _o4eaa34c9: Button = $"Frame/Container/Content/Rail/Inner/History"
@onready var rail_stats: Button = $"Frame/Container/Content/Rail/Inner/Stats"


@onready var _o841974f6: Label = $"Frame/Container/Content/Rail/Inner/Offers/Badge"


@onready var _ofb138df8: Label = $"Frame/Container/Content/Rail/Inner/Summary/Body/List/Slots/Value"
@onready var _o794a7b36: Label = $"Frame/Container/Content/Rail/Inner/Summary/Body/List/Ready/Value"
@onready var _of2f87e00: Label = $"Frame/Container/Content/Rail/Inner/Summary/Body/List/Tax/Value"


@onready var _od46182bf: Button = $"Frame/Container/Content/Rail/Inner/Summary/Body/List/Collect All"



@onready var _o5f147626: Control = $"Frame/Container/Content/Pages/Market"
@onready var offers: Control = $"Frame/Container/Content/Pages/Offers"
@onready var history: Control = $"Frame/Container/Content/Pages/History"
@onready var stats: Control = $"Frame/Container/Content/Pages/Stats"




@onready var _oad881783: LineEdit = $"Frame/Container/Content/Pages/Market/List Pane/Search"


@onready var _of0897ae2: GridContainer = $"Frame/Container/Content/Pages/Market/List Pane/Filters"


@onready var _ob4fc191c: Button = $"Frame/Container/Content/Pages/Market/List Pane/Filters/All"
@onready var _o087453b8: Button = $"Frame/Container/Content/Pages/Market/List Pane/Filters/Watchlist"
@onready var _of87f3da9: Button = $"Frame/Container/Content/Pages/Market/List Pane/Filters/Bag"
@onready var _o18744ac6: Button = $"Frame/Container/Content/Pages/Market/List Pane/Filters/Wanted"


@onready var market_scroll: ScrollContainer = $"Frame/Container/Content/Pages/Market/List Pane/List Frame/Scroll"


@onready var _ob9cd7243: VBoxContainer = $"Frame/Container/Content/Pages/Market/List Pane/List Frame/Scroll/List"


@onready var _oef31e3d8: Label = $"Frame/Container/Content/Pages/Market/List Pane/List Frame/Empty"




@onready var item_icon: TextureRect = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Title/Row/Slot/Icon"
@onready var item_name: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Title/Row/Name"
@onready var _ocbff362d: TextureButton = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Title/Row/Watch"


@onready var _o3650b274: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Prompt"


@onready var quote: Control = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote"


@onready var _odf91b190: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Strip/Ask/Stack/Value"
@onready var _o8036a65a: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Strip/Bid/Stack/Value"
@onready var _ob6bb882f: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Strip/Last/Stack/Value"

@onready var _o09e12d03: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Shop"


@onready var _o200e81b0: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Chart Group/Stack/Bar/Views/Chart"
@onready var _o52ec13ed: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Chart Group/Stack/Bar/Views/Book"


@onready var chart_ranges: HBoxContainer = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Chart Group/Stack/Bar/Ranges"


@onready var _o90c69a47: Control = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Chart Group/Stack/Views/Chart Panel"
@onready var chart: PriceChart = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Chart Group/Stack/Views/Chart Panel/Chart"



@onready var book: Control = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Chart Group/Stack/Views/Book"
@onready var _o55c7c217: MarginContainer = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Chart Group/Stack/Views/Book/Frame/Body/Heads"
@onready var _of488bbd5: ScrollContainer = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Chart Group/Stack/Views/Book/Frame/Body/Scroll"
@onready var _od96bebf2: VBoxContainer = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Chart Group/Stack/Views/Book/Frame/Body/Scroll/Sides/Asks"
@onready var _o11a93a0c: VBoxContainer = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Chart Group/Stack/Views/Book/Frame/Body/Scroll/Sides/Bids"
@onready var _o78c47e28: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Chart Group/Stack/Views/Book/Frame/Body/Note"


@onready var _o6cf163ed: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Actions/Buy"
@onready var quote_sell: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Quote/Actions/Sell"



@onready var ticket: Control = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket"


@onready var ticket_buy: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Side/Buy"
@onready var _o76f040db: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Side/Sell"


@onready var _o3ad75f8c: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Quantity/Down"
@onready var _oe93d5fc4: NumberInput = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Quantity/Input"
@onready var _o4ee2136d: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Quantity/Up"
@onready var quantity_chips: HBoxContainer = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Quantity Chips"
@onready var _od3a962ae: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Quantity Chips/Max"


@onready var _odbbe0a64: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Price/Down"
@onready var _o8a5d580c: NumberInput = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Price/Input"
@onready var _oe7b01005: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Price/Up"
@onready var _o82657376: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Price Chips/Best"



@onready var _o1ea21964: Control = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Summary/List/Total"
@onready var _o5dcf5ebf: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Summary/List/Total/Value"
@onready var _ofca0b683: Control = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Summary/List/Tax"
@onready var _o07332bb2: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Summary/List/Tax/Value"
@onready var _o9a68e1c6: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Summary/List/Net/Key"
@onready var _oc2fac274: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Summary/List/Net/Value"
@onready var _oc5bb0119: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Summary/List/Have/Value"


@onready var _o970d0ea1: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Scroll/Form/Warning"


@onready var _o10f07d4f: Label = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Notice"


@onready var _o9d9d5010: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Buttons/Back"
@onready var _o58cea356: Button = $"Frame/Container/Content/Pages/Market/Item Pane/Inner/Pages/Ticket/Buttons/Place"




@onready var _o3da9682c: Label = $"Frame/Container/Content/Pages/Offers/Toolbar/Caption"


@onready var offers_scroll: ScrollContainer = $"Frame/Container/Content/Pages/Offers/Frame/Scroll"


@onready var _o8b3247e9: GridContainer = $"Frame/Container/Content/Pages/Offers/Frame/Scroll/Grid"




@onready var history_orders: Button = $"Frame/Container/Content/Pages/History/Toolbar/Orders"
@onready var _o95cf4dfc: Button = $"Frame/Container/Content/Pages/History/Toolbar/Trades"


@onready var _o10e42ac6: Button = $"Frame/Container/Content/Pages/History/Toolbar/Pager/Previous"
@onready var _o32e0d178: Label = $"Frame/Container/Content/Pages/History/Toolbar/Pager/Page"
@onready var _o3654b99a: Button = $"Frame/Container/Content/Pages/History/Toolbar/Pager/Next"


@onready var history_list: VBoxContainer = $"Frame/Container/Content/Pages/History/Frame/Scroll/List"
@onready var _ob1d77bb0: Label = $"Frame/Container/Content/Pages/History/Frame/Empty"




@onready var _o7caebbde: GridContainer = $"Frame/Container/Content/Pages/Stats/Frame/Scroll/Margin/List/Grid"


@onready var _odf541b82: Label = $"Frame/Container/Content/Pages/Stats/Frame/Scroll/Margin/List/Note Plate/Note"


@onready var _of78c392a: Button = $"Frame/Container/Content/Pages/Stats/Frame/Scroll/Margin/List/Membership"





@onready var offer_info: MenuPopup = $"Offer Info Popup"


@onready var _o6384e693: TextureRect = $"Offer Info Popup/Frame/Container/Content/Body/Item/Row/Slot/Icon"
@onready var _o44b17a45: Label = $"Offer Info Popup/Frame/Container/Content/Body/Item/Row/Name"


@onready var _o79df64e5: Label = $"Offer Info Popup/Frame/Container/Content/Body/Side/Row/Value"
@onready var _o31a471b7: Label = $"Offer Info Popup/Frame/Container/Content/Body/Price/Row/Value"
@onready var _o0576c16a: Label = $"Offer Info Popup/Frame/Container/Content/Body/Filled/Row/Value"
@onready var _of4523168: Label = $"Offer Info Popup/Frame/Container/Content/Body/Status/Row/Value"


@onready var offer_info_item_icon: TextureRect = $"Offer Info Popup/Frame/Container/Content/Body/Collect/Row/Value/Item Icon"
@onready var _o24f0b4ed: Label = $"Offer Info Popup/Frame/Container/Content/Body/Collect/Row/Value/Item Count"
@onready var _oe7c7208c: TextureRect = $"Offer Info Popup/Frame/Container/Content/Body/Collect/Row/Value/Gold Icon"
@onready var _ob6697ab8: Label = $"Offer Info Popup/Frame/Container/Content/Body/Collect/Row/Value/Gold Count"
@onready var _o9654fb5f: Label = $"Offer Info Popup/Frame/Container/Content/Body/Collect/Row/Value/Nothing"


@onready var offer_info_cancel_order: Button = $"Offer Info Popup/Frame/Container/Content/Body/Buttons/Cancel"
@onready var _oc40346e1: Button = $"Offer Info Popup/Frame/Container/Content/Body/Buttons/Claim"




@onready var confirmation: MenuPopup = $"Confirmation"
@onready var _obaef265f: Label = $"Confirmation/Frame/Container/Content/Body/Text/Label"


@onready var purchase_slots: MenuPopup = $"Purchase Slots Confirm"
@onready var purchase_slots_text: Label = $"Purchase Slots Confirm/Frame/Container/Content/Body/Text/Label"


@onready var _oa44d9b63: MenuPopup = $"Exchange Info Popup"




@onready var history_info: MenuPopup = $"History Info Popup"


@onready var _oab5c7990: Label = $"History Info Popup/Frame/Container/Content/Body/Order/Row/Value"
@onready var _oe8520a1a: Label = $"History Info Popup/Frame/Container/Content/Body/Status/Row/Value"
@onready var _o66c108c4: Label = $"History Info Popup/Frame/Container/Content/Body/Amount/Row/Value"
@onready var _o1e326ec5: Label = $"History Info Popup/Frame/Container/Content/Body/Price/Row/Value"
@onready var _o89d56502: Label = $"History Info Popup/Frame/Container/Content/Body/Total/Row/Value"
@onready var _obec9508c: Label = $"History Info Popup/Frame/Container/Content/Body/Date/Row/Value"






var pages: Array[Control] = []


var rail_buttons: Array[Button] = []


var filter_buttons: Array[Button] = []



var inventory: ContainerNode



var loaded_views: Dictionary = {}




var browse_listings: Array = []


var listings_by_key: Dictionary = {}


var market_filter: Filter = Filter.ALL


var row_queue: Array = []



var restore_scroll: int = -1
var _of889a0cf: String = ""


var browse_stale: bool = false


var selected_key: String = ""


var depth_asks: Array = []


var _ob2afe898: Array = []


var _o6475000d: bool = false


var last_trade_price: int = 0


var _o34d91efe: int = 1




var chart_range: int = _o5ba0e6ae




var ticket_side: Modules.OfferType = Modules.OfferType.Buy


var ticket_count: int = 1


var ticket_price: int = 0


var price_touched: bool = false


var best_tooltip: Tooltip



var pending_order: Dictionary = {}



var _o6de270f0: bool = false


var _o715e495e: int = 0




var offers_by_id: Dictionary = {}


var offer_order: Array = []


var max_offers: int = 10


var token_cost: int = 15


var _o5008b37e: int = -1


var tax_basis_points: int = -1


var collect_cooling: bool = false




var queued_reads: Dictionary = {}


var read_tokens: float = _o0076fcd7


var _oa3bed5a6: int = 0


var _o4daeeccb: int = - _oaea64b69


var read_timer: Timer




var history_tab: HistoryTab = HistoryTab.ORDERS


var _o548cc6f0: int = 0


var _o02840d03: int = 0


var market_row: PackedScene = preload("res://resources/exchange/market_row.tscn")
var offer_card: PackedScene = preload("res://resources/exchange/offer_card.tscn")
var depth_row: PackedScene = preload("res://resources/exchange/depth_row.tscn")
var order_history_element: PackedScene = preload("res://resources/exchange/order_history_element.tscn")
var trade_history_element: PackedScene = preload("res://resources/exchange/trade_history_element.tscn")






enum View{MARKET, OFFERS, HISTORY, STATS}


enum Filter{ALL, WATCHLIST, BAG, WANTED}


enum HistoryTab{ORDERS, TRADES}



enum Read{DEPTH, CHART, HISTORY, STATS, BROWSE}



const _o0076fcd7: int = 4
const _od72ade85: int = 130


const _o3a0879f5: int = 2


const _oaea64b69: int = 500


const _o01787d0a: int = 500


const _o25e6ea7d: float = 5.0


const _obb9b618c: float = 1.5


const _ofefac778: int = 100



const _o2b32c5bb: int = 0
const _o718fc22c: int = 1
const _o2cedaba0: int = 2
const _o8b9974ab: int = 3
const _ofd0abae2: int = -1


const _o4e54aa71: int = 2000


const _oabd5979e: int = 25


const _o78b90345: Array[int] = [24, 168, 720, 8760]


const _o5ba0e6ae: int = 1


const _oeb3af311: int = 10


const _oe6b7a1ea: int = 10000
const _o4fa54660: float = 100.0


const _ofc740b29: int = 2147483647


const _od618d89a: float = 0.05


const _o9b9ff7d0: int = 2


const _o4101bffb: Array[int] = [1, 10, 100]


const _oe41fc485: Color = Color(1, 0.35, 0.3, 1)


const _o0c42d792: Color = Color(1, 1, 1, 1)


const _obe43e846: Color = Color(0.72, 0.72, 0.72, 1)


const _ofd55630e: float = 3.0



const _oc2980958: int = 50


const _obdfc2dd0: Dictionary = {
	Modules.OfferType.Buy: [
		preload("res://styles/simple_buttons/button_green.tres"), 
		preload("res://styles/simple_buttons/button_green_hover.tres"), 
		preload("res://styles/simple_buttons/button_green_pressed.tres")
	], 
	Modules.OfferType.Sell: [
		preload("res://styles/simple_buttons/button_red.tres"), 
		preload("res://styles/simple_buttons/button_red_hover.tres"), 
		preload("res://styles/simple_buttons/button_red_pressed.tres")
	]
}


const _o2ca59a5e: String = "exchange:search"
const _oaaa9d6a7: String = "exchange:actions"
const _oa8918fea: String = "exchange:ticket"
const _od8406aa3: String = "exchange:offers"


const _od05c2abe: String = "exchange:selected"
const _oa4c5c081: String = "exchange:ticket_opened"






func _ready() -> void :

	supports_amount_buttons = true


	container_synchronize = true

	pages = [_o5f147626, offers, history, stats]
	rail_buttons = [_obc4561a3, _o019fc200, _o4eaa34c9, rail_stats]
	filter_buttons = [_ob4fc191c, _o087453b8, _of87f3da9, _o18744ac6]

	for index in rail_buttons.size():
		rail_buttons[index].pressed.connect(select_view.bind(index))

	for index in filter_buttons.size():
		filter_buttons[index].pressed.connect(_o8f81e0bd.bind(index))

	_oad881783.text_changed.connect(_o4243428d)
	_ocbff362d.toggled.connect(_o3a56ebfb)

	_o200e81b0.pressed.connect(_o2a2eeb06.bind(false))
	_o52ec13ed.pressed.connect(_o2a2eeb06.bind(true))
	_of488bbd5.get_v_scroll_bar().visibility_changed.connect(_o7c11336e)

	for index in chart_ranges.get_child_count():
		chart_ranges.get_child(index).pressed.connect(_o073a29d3.bind(index))

	_o6cf163ed.pressed.connect(_o59f510d3.bind(Modules.OfferType.Buy))
	quote_sell.pressed.connect(_o59f510d3.bind(Modules.OfferType.Sell))

	_o043d8d40()

	_od46182bf.pressed.connect(_oded32a64)

	history_orders.pressed.connect(_o30e723c5.bind(HistoryTab.ORDERS))
	_o95cf4dfc.pressed.connect(_o30e723c5.bind(HistoryTab.TRADES))
	_o10e42ac6.pressed.connect(_o5d97351d)
	_o3654b99a.pressed.connect(_o779dd909)

	_of78c392a.pressed.connect(_oc1b00fa0)
	info_button.pressed.connect(_oa44d9b63.open)
	close_button.pressed.connect(close)


	register_popups([offer_info, confirmation, purchase_slots, history_info, _oa44d9b63])

	_o3ae10007()

	read_timer = Timer.new()
	read_timer.one_shot = true
	read_timer.timeout.connect(_o62b52a52)

	add_child(read_timer)


	bind_grid_neighbours(_of0897ae2.get_child_count(), _of0897ae2)

	_o46276ce7()


	quote.visibility_changed.connect(wire_market_exits)
	ticket.visibility_changed.connect(wire_market_exits)

	_o4acf3fac()
	_od614738c()
	_o5cda3cdd()

	select_view(View.MARKET)

	LessonTargets.register(_o2ca59a5e, _oad881783)
	LessonTargets.register(_oaaa9d6a7, _o6cf163ed.get_parent() as Control)

	LessonTargets.register(_oa8918fea, _oe93d5fc4.get_parent() as Control)
	LessonTargets.register(_od8406aa3, _o019fc200)


	LessonTargets._o7ff80223(_o019fc200.get_parent() as Control)





func _o043d8d40() -> void :
	ticket_buy.pressed.connect(_oe9e9aaf7.bind(Modules.OfferType.Buy))
	_o76f040db.pressed.connect(_oe9e9aaf7.bind(Modules.OfferType.Sell))

	_oe93d5fc4.text_changed.connect(_o9beb7063)
	_o8a5d580c.text_changed.connect(_o2f4e2911)

	_o3ad75f8c.pressed.connect(_o1e59ba34.bind(-1))
	_o4ee2136d.pressed.connect(_o1e59ba34.bind(1))

	for index in _o4101bffb.size():
		quantity_chips.get_child(index).pressed.connect(set_ticket_count.bind(_o4101bffb[index]))

	_od3a962ae.pressed.connect(_o4cbde2e1)

	_odbbe0a64.pressed.connect(_o056bc4d6.bind(-1))
	_oe7b01005.pressed.connect(_o056bc4d6.bind(1))
	_o82657376.pressed.connect(_oba13ec99)

	best_tooltip = Tooltip.attach(_o82657376, "Tooltip")

	_o9d9d5010.pressed.connect(close_ticket)
	_o58cea356.pressed.connect(handle_place_pressed)






func _o3ae10007() -> void :
	offer_info_cancel_order.pressed.connect(_o9ef33f64)
	_oc40346e1.pressed.connect(_o69bcc572)
	confirmation.accepted.connect(handle_confirm)
	purchase_slots.accepted.connect(_o58dd7d67)


	_oa44d9b63.accepted.connect(_oa44d9b63.close)




func display(offers_data: Array) -> void :
	super.open()

	loaded_views.clear()

	offers_by_id.clear()
	offer_order.clear()

	for info in offers_data:
		store_offer(info)

	_o548cc6f0 = 0
	_oad881783.text = ""

	pending_order = {}
	_o6de270f0 = false

	_o11688f87()
	offer_info.close()
	history_info.close()
	confirmation.close()

	_o4df83af8()
	refresh_gold()


	browse_stale = true



	var opening_on_offers: bool = _o90e4d03d() > 0

	if not opening_on_offers:
		focus_entry = _obc4561a3
	elif not _od46182bf.disabled:
		focus_entry = _od46182bf
	else:
		focus_entry = _o8b3247e9.get_child(0) as Control

	select_view(View.OFFERS if opening_on_offers else View.MARKET)


	reset_offers_scroll()


	if browse_stale:
		request_browse()





func select_view(index: int) -> void :

	if index == View.OFFERS and not offers.visible:
		reset_offers_scroll()

	for page_index in pages.size():
		pages[page_index].visible = page_index == index


	for rail_index in rail_buttons.size():
		rail_buttons[rail_index].set_pressed_no_signal(rail_index == index)


	if index == View.MARKET and browse_stale:
		request_browse()

	if index == View.HISTORY and not index in loaded_views:
		loaded_views[index] = true

		_oe4165f2c()

	if index == View.STATS and not index in loaded_views:
		loaded_views[index] = true

		_o7b8aef17()



func reset_offers_scroll() -> void :
	offers_scroll.scroll_vertical = 0

	offers_scroll.set_deferred("scroll_vertical", 0)


func _ocdcd0984() -> void :
	refresh_gold()

	_o9c637f92()
	_o0f03bdfb()

	if market_filter == Filter.BAG:
		refresh_market()




func request_browse() -> void :
	queue_read(Read.BROWSE)




func _oa434955b(listings: Array) -> void :
	browse_listings = listings
	listings_by_key.clear()

	for listing in listings:
		listings_by_key[listing.key] = listing

	refresh_market()

	if not selected_key.is_empty():
		refresh_quote()




func _o8f81e0bd(index: int) -> void :
	market_filter = index as Filter

	_od614738c()
	render_market()


func _od614738c() -> void :
	for index in filter_buttons.size():
		filter_buttons[index].set_pressed_no_signal(index == market_filter)




func _o4243428d(_new_text: String) -> void :
	render_market()




func refresh_market() -> void :
	var entries: Array = _oe83e291c()

	if not row_queue.is_empty() or not _o9a025dc5(entries):
		render_market(true)

		return

	for index in entries.size():
		var row: MarketRow = _ob9cd7243.get_child(index) as MarketRow

		row.update(entries[index].key, entries[index].name, listings_by_key.get(entries[index].key, {}))
		row.set_pressed_no_signal(row.key == selected_key)

	_oef31e3d8.visible = entries.is_empty()
	_oef31e3d8.text = _oeca07c8d()





func _o9a025dc5(entries: Array) -> bool:
	if _ob9cd7243.get_child_count() != entries.size():
		return false

	for index in entries.size():
		if (_ob9cd7243.get_child(index) as MarketRow).key != entries[index].key:
			return false

	return true




func render_market(keep_place: bool = false) -> void :
	restore_scroll = market_scroll.scroll_vertical if keep_place else -1
	_of889a0cf = _oceea9e53() if keep_place else ""

	clear_children(_ob9cd7243)
	row_queue.clear()

	var entries: Array = _oe83e291c()

	row_queue = entries


	wire_market_exits()

	set_process( not row_queue.is_empty())

	_oef31e3d8.visible = entries.is_empty()
	_oef31e3d8.text = _oeca07c8d()




func _oceea9e53() -> String:
	var owner_control: Control = get_viewport().gui_get_focus_owner()

	if owner_control is MarketRow and _ob9cd7243.is_ancestor_of(owner_control):
		return (owner_control as MarketRow).key

	return ""



func restore_market_place() -> void :
	if restore_scroll >= 0:
		market_scroll.scroll_vertical = restore_scroll

	if not _of889a0cf.is_empty():
		for row in _ob9cd7243.get_children():
			if (row as MarketRow).key == _of889a0cf:
				focus_pad(row)

				break

	restore_scroll = -1
	_of889a0cf = ""




func _oe83e291c() -> Array:
	var term: String = _oad881783.text.strip_edges().to_lower()
	var keys: Array = []

	match market_filter:
		Filter.ALL:


			if term.is_empty():
				for listing in browse_listings:
					keys.append(listing.key)
			else:
				for key in Utils.item_definitions:
					keys.append(key)

		Filter.WATCHLIST:
			keys = _o32afd82a().keys()

		Filter.BAG:
			keys = _of55fedcc()

		Filter.WANTED:
			keys = _o02e1cc85()

	var entries: Array = []

	for key in keys:
		var item_definition: Dictionary = Utils._o18db31c8(key)


		if not "name" in item_definition or not _o8ea4c6df(key, item_definition):
			continue

		var rank: int = _o2b32c5bb if term.is_empty() else _oe5fd45af(key, item_definition.name, term)

		if rank == _ofd0abae2:
			continue

		entries.append({"key": key, "name": item_definition.name, "rank": rank})



	if not term.is_empty():
		entries.sort_custom(_o5a69e877)
	elif market_filter == Filter.WATCHLIST or market_filter == Filter.BAG:
		entries.sort_custom( func(first, second): return first.name < second.name)

	return entries.slice(0, _ofefac778) if not term.is_empty() else entries




func _oeca07c8d() -> String:
	if not _oad881783.text.strip_edges().is_empty():
		return tr("EXCHANGE_NO_MATCHES")

	match market_filter:
		Filter.WATCHLIST:
			return tr("EXCHANGE_WATCHLIST_EMPTY")

		Filter.BAG:
			return tr("EXCHANGE_BAG_EMPTY")

		Filter.WANTED:
			return tr("EXCHANGE_WANTED_EMPTY")

	return tr("EXCHANGE_MARKET_EMPTY")




func _o02e1cc85() -> Array:
	var wanted: Array = browse_listings.filter( func(listing): return int(listing.get("highest_bid", 0)) > 0)

	wanted.sort_custom( func(first, second): return int(first.highest_bid) > int(second.highest_bid))

	return wanted.map( func(listing): return listing.key)




func create_market_row(entry: Dictionary) -> void :
	var row: MarketRow = market_row.instantiate()

	_ob9cd7243.add_child(row)

	row.update(entry.key, entry.name, listings_by_key.get(entry.key, {}))
	row.set_pressed_no_signal(entry.key == selected_key)
	row.pressed.connect(_o5453c974.bind(entry.key))




func _of55fedcc() -> Array:
	var keys: Dictionary = {}

	if inventory == null:
		return []

	for child: Node in inventory.grid.get_children():
		var slot: SlotElement = child as SlotElement

		if slot and not slot.is_empty() and _ocdbd809f(slot):
			keys[slot.key] = true

	return keys.keys()







func _o8ea4c6df(key: String, item_definition: Dictionary) -> bool:

	if key == "gold":
		return false

	if item_definition.get("untradeable", false):
		return false


	return item_definition.get("rarity", Modules.ItemRarity.Common) != Modules.ItemRarity.Quest









func _oe5fd45af(key: String, display_name: String, term: String) -> int:
	var item_name: String = display_name.to_lower()
	var identifier: String = key.to_lower()

	if item_name == term or identifier == term:
		return _o2b32c5bb

	if item_name.begins_with(term) or identifier.begins_with(term):
		return _o718fc22c


	if item_name.contains(" " + term) or identifier.contains("_" + term):
		return _o2cedaba0

	if item_name.contains(term) or identifier.contains(term):
		return _o8b9974ab

	return _ofd0abae2






func _o5a69e877(first: Dictionary, second: Dictionary) -> bool:
	if first.rank != second.rank:
		return first.rank < second.rank

	if first.name.length() != second.name.length():
		return first.name.length() < second.name.length()

	return first.name < second.name






func _o32afd82a() -> Dictionary:
	var watchlist: Variant = Modules.GameSettings.get("exchange_watchlist", {})

	if not watchlist is Dictionary:
		watchlist = {}
		Modules.GameSettings.exchange_watchlist = watchlist

	return watchlist




func _o3a56ebfb(watched: bool) -> void :
	if selected_key.is_empty():
		return

	var watchlist: Dictionary = _o32afd82a()

	if watched:
		watchlist[selected_key] = true
	else:
		watchlist.erase(selected_key)

	Storage.save(Modules.GameSettings, true)

	if market_filter == Filter.WATCHLIST:
		refresh_market()






func _o5453c974(key: String) -> void :
	key = key.trim_suffix("_noted")

	var item_definition: Dictionary = Utils._o18db31c8(key)

	if not "name" in item_definition:
		return Log.warning("Invalid item selection for the exchange: " + key, "Exchange")

	var changed: bool = key != selected_key

	selected_key = key

	item_icon.texture = Resources.get_item_icon(key, 1)
	item_name.text = item_definition.name

	_ocbff362d.show()
	_ocbff362d.set_pressed_no_signal(_o32afd82a().has(key))

	_o3650b274.hide()


	if changed:
		depth_asks = []
		_ob2afe898 = []
		_o6475000d = false
		last_trade_price = 0
		chart.clear()

		_o718071ca()
		_oe2ce3dc4()

	close_ticket()
	refresh_quote()

	for row in _ob9cd7243.get_children():
		row.set_pressed_no_signal(row.key == key)

	_o8c47b371()

	StateHub.lessons.report(_od05c2abe)


func _o11688f87() -> void :
	selected_key = ""
	depth_asks = []
	_ob2afe898 = []
	_o6475000d = false
	last_trade_price = 0

	item_icon.texture = null
	item_name.text = tr("EXCHANGE_SELECT_AN_ITEM")
	_ocbff362d.hide()

	chart.clear()
	_o718071ca()

	quote.hide()
	ticket.hide()
	_o3650b274.show()


func _o8c47b371() -> void :
	if selected_key.is_empty():
		return

	queue_read(Read.DEPTH)




func _ob4c4c596(info: Dictionary) -> void :
	if not "key" in info:
		return Log.warning("Invalid depth reply for the exchange.", "Exchange")


	if str(info.key).trim_suffix("_noted") != selected_key:
		return

	depth_asks = info.get("asks", [])
	_ob2afe898 = info.get("bids", [])
	_o6475000d = true

	_o718071ca()
	refresh_quote()



	if ticket.visible and not price_touched and not _o036b8348():
		set_ticket_price(_o2ecf8071(ticket_side), false)

	_o9c637f92()


func refresh_quote() -> void :
	if selected_key.is_empty():
		return

	if not ticket.visible:
		quote.show()

	_odf91b190.text = _o22b437e2(_o60503ccf())
	_o8036a65a.text = _o22b437e2(_o0176b03d())
	_ob6bb882f.text = _o22b437e2(last_trade_price)

	var shop_value: int = _o8730ea65(selected_key)


	_o09e12d03.visible = shop_value > 0
	_o09e12d03.text = tr("EXCHANGE_SHOP_PAYS") % Utils._o5395c18f(shop_value)

	_o0f03bdfb()


func _o0f03bdfb() -> void :
	quote_sell.disabled = selected_key.is_empty() or _oe630ff07(selected_key) <= 0





func _o60503ccf() -> int:
	if not depth_asks.is_empty():
		return int(depth_asks[0].price)

	return int(listings_by_key.get(selected_key, {}).get("lowest_ask", 0))




func _o0176b03d() -> int:
	if not _ob2afe898.is_empty():
		return int(_ob2afe898[0].price)

	return int(listings_by_key.get(selected_key, {}).get("highest_bid", 0))






func _o2ecf8071(side: Modules.OfferType) -> int:
	var price: int = _oa552fc1b(side)

	if price <= 0:
		price = last_trade_price

	if price <= 0:
		price = int(Utils._o18db31c8(selected_key).get("price", 0))

	return price





func _o8730ea65(key: String) -> int:
	return floori(int(Utils._o18db31c8(key).get("price", 0)) * _oc2980958 / 100.0)





func _o22b437e2(price: int) -> String:
	return Utils._o5395c18f(price) if price > 0 else tr("EXCHANGE_NONE")




func _o2a2eeb06(show_book: bool) -> void :
	book.visible = show_book
	_o90c69a47.visible = not show_book

	_o200e81b0.set_pressed_no_signal( not show_book)
	_o52ec13ed.set_pressed_no_signal(show_book)


	chart_ranges.visible = not show_book




func _o718071ca() -> void :
	clear_children(_od96bebf2)
	clear_children(_o11a93a0c)

	var loading: bool = not selected_key.is_empty() and not _o6475000d

	_o78c47e28.visible = loading
	_of488bbd5.visible = not loading

	if selected_key.is_empty() or loading:
		return

	_o007c77c9(_od96bebf2, "NO_OFFERS_SELL", depth_asks, OfferCard._ocddd3143)
	_o007c77c9(_o11a93a0c, "NO_OFFERS_BUY", _ob2afe898, OfferCard._o3e7d2f8b)








func _o007c77c9(column: VBoxContainer, empty: String, levels: Array, colour: Color) -> void :
	if levels.is_empty():
		add_book_note(column, empty)

		return

	var shown: int = mini(levels.size(), _oeb3af311)
	var largest: int = 1

	for index in shown:
		largest = maxi(largest, int(levels[index].count))

	for index in shown:
		var row: DepthRow = depth_row.instantiate()
		var count: int = int(levels[index].count)

		column.add_child(row)

		row.update(int(levels[index].price), count, float(count) / float(largest), colour)





func add_book_note(column: VBoxContainer, key: String) -> void :
	var note: Label = Label.new()
	var inset: StyleBoxEmpty = StyleBoxEmpty.new()

	inset.content_margin_left = _ofd55630e
	inset.content_margin_right = _ofd55630e

	note.theme_type_variation = TextConstants._o42b64c5a
	note.add_theme_color_override("font_color", _obe43e846)
	note.add_theme_stylebox_override("normal", inset)
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.mouse_filter = Control.MOUSE_FILTER_IGNORE
	note.text = tr(key)

	column.add_child(note)



func _o7c11336e() -> void :
	var scrollbar: VScrollBar = _of488bbd5.get_v_scroll_bar()
	var channel: int = int(scrollbar.get_combined_minimum_size().x) if scrollbar.visible else 0

	_o55c7c217.add_theme_constant_override("margin_right", channel)




func _oe2ce3dc4() -> void :
	if selected_key.is_empty():
		return

	queue_read(Read.CHART)




func _o4ed292e7(info: Dictionary) -> void :
	if info.get("key", "") != selected_key or int(info.get("hours", 0)) != _o78b90345[chart_range]:
		return

	chart.display(info)


	last_trade_price = int(info.get("last_trade_price", 0))

	refresh_quote()




func _o073a29d3(index: int) -> void :
	chart_range = index

	_o4acf3fac()
	_oe2ce3dc4()


func _o4acf3fac() -> void :
	for index in chart_ranges.get_child_count():
		chart_ranges.get_child(index).set_pressed_no_signal(index == chart_range)

	_o2a2eeb06(book.visible)







func _o59f510d3(side: Modules.OfferType, count: int = 1) -> void :
	if selected_key.is_empty():
		return

	quote.hide()
	ticket.show()

	price_touched = false


	_o6de270f0 = false

	_oe9e9aaf7(side)
	set_ticket_count(count)

	TextEntry._o759175ee(_oe93d5fc4, "EXCHANGE_QUANTITY")

	StateHub.lessons.report(_oa4c5c081)


	focus_pad(_oe93d5fc4)


func close_ticket() -> void :
	ticket.hide()

	_o6de270f0 = false

	if not selected_key.is_empty():
		quote.show()

	_o0f03bdfb()




func _oe9e9aaf7(side: Modules.OfferType) -> void :
	ticket_side = side

	ticket_buy.set_pressed_no_signal(side == Modules.OfferType.Buy)
	_o76f040db.set_pressed_no_signal(side == Modules.OfferType.Sell)


	var styles: Array = _obdfc2dd0[side]

	_o58cea356.add_theme_stylebox_override("normal", styles[0])
	_o58cea356.add_theme_stylebox_override("hover", styles[1])
	_o58cea356.add_theme_stylebox_override("pressed", styles[2])

	if not price_touched:
		set_ticket_price(_o2ecf8071(side), false)

	if side == Modules.OfferType.Sell:
		set_ticket_count(mini(ticket_count, _oe630ff07(selected_key)))

	_o9c637f92()




func _o9beb7063(_new_text: String) -> void :
	ticket_count = _o34e01556(_oe93d5fc4)

	_o9c637f92()




func _o2f4e2911(_new_text: String) -> void :
	ticket_price = _o34e01556(_o8a5d580c)
	price_touched = true

	_o9c637f92()





func _o34e01556(field: LineEdit) -> int:
	var text: String = Utils._ob31cb750(field.text.strip_edges())

	if not text.is_valid_int():
		return 0

	return clampi(text.to_int(), 0, _ofc740b29)




func set_ticket_count(count: int) -> void :
	ticket_count = clampi(count, 0, _ofc740b29)

	_o1896c64e(_oe93d5fc4, ticket_count)
	_o9c637f92()





func set_ticket_price(price: int, touched: bool = true) -> void :
	ticket_price = clampi(price, 0, _ofc740b29)

	if touched:
		price_touched = true

	_o1896c64e(_o8a5d580c, ticket_price)
	_o9c637f92()






func _o1896c64e(field: NumberInput, value: int) -> void :
	field.text = str(value)
	field.old_text = field.text
	field.caret_column = field.text.length()




func _o1e59ba34(direction: int) -> void :
	set_ticket_count(maxi(ticket_count + direction, 1))


func _o4cbde2e1() -> void :
	set_ticket_count(_od04915c5())




func _od04915c5() -> int:
	if ticket_side == Modules.OfferType.Sell:
		return _oe630ff07(selected_key)

	if ticket_price <= 0:
		return 0

	@warning_ignore("integer_division")
	return _ode86c0e5() / ticket_price




func _o056bc4d6(direction: int) -> void :
	var step: int = maxi(1, int(round(ticket_price * _od618d89a)))

	set_ticket_price(maxi(ticket_price + step * direction, 1))


func _oba13ec99() -> void :
	var best: int = _oa552fc1b(ticket_side)

	if best > 0:
		set_ticket_price(best)






func _oa552fc1b(side: Modules.OfferType) -> int:
	return _o60503ccf() if side == Modules.OfferType.Buy else _o0176b03d()


func _o9c637f92() -> void :
	if not ticket.visible:
		return

	var selling: bool = ticket_side == Modules.OfferType.Sell
	var total: int = ticket_count * ticket_price
	var held: int = _oe630ff07(selected_key) if selling else _ode86c0e5()

	_o5dcf5ebf.text = Utils._odaa9ab7d(total)

	_o1ea21964.visible = selling
	_ofca0b683.visible = selling
	_o07332bb2.text = Utils._odaa9ab7d(_o7af632e0(total)) if tax_basis_points >= 0 else "-"

	_o9a68e1c6.text = tr("EXCHANGE_YOU_RECEIVE") if selling else tr("EXCHANGE_YOU_PAY")
	_oc2fac274.text = Utils._odaa9ab7d(total - _o7af632e0(total)) if selling else Utils._odaa9ab7d(total)

	var short: bool = (ticket_count > held) if selling else (total > held)

	_oc5bb0119.text = ("x" + Utils._odaa9ab7d(held)) if selling else Utils._odaa9ab7d(held)
	_oc5bb0119.add_theme_color_override("font_color", _oe41fc485 if short else _o0c42d792)

	_o970d0ea1.visible = _o6feb9d50()

	_od3a962ae.disabled = _od04915c5() <= 0

	var no_opposite: bool = _oa552fc1b(ticket_side) <= 0

	_o82657376.disabled = no_opposite

	if not no_opposite:
		best_tooltip.set_text("")
	elif selling:
		best_tooltip.set_text("EXCHANGE_BEST_NO_BUYERS")
	else:
		best_tooltip.set_text("EXCHANGE_BEST_NO_SELLERS")


	_o76f040db.disabled = _oe630ff07(selected_key) <= 0


	var slots_full: bool = _oe686f328()

	_o10f07d4f.visible = slots_full

	_o58cea356.disabled = (
		ticket_count < 1 or ticket_price < 1 or total > _ofc740b29 or short or slots_full or _o6de270f0
	)




func _oe686f328() -> bool:
	return offer_order.size() >= max_offers





func _o7af632e0(total: int) -> int:
	if tax_basis_points <= 0 or total <= 0:
		return 0



	@warning_ignore("integer_division")
	var proceeds: int = maxi(1, total * (_oe6b7a1ea - tax_basis_points) / _oe6b7a1ea)

	return total - proceeds





func _o6feb9d50() -> bool:
	if ticket_price <= 0:
		return false

	if ticket_side == Modules.OfferType.Sell:
		var reference: int = maxi(_o0176b03d(), last_trade_price)

		return reference > 0 and ticket_price * _o9b9ff7d0 < reference

	var market_price: int = _o60503ccf() if _o60503ccf() > 0 else last_trade_price

	return market_price > 0 and ticket_price > market_price * _o9b9ff7d0


func handle_place_pressed() -> void :
	var item_definition: Dictionary = Utils._o18db31c8(selected_key)

	if not "name" in item_definition or _o58cea356.disabled:
		return

	pending_order = {
		"key": selected_key, 
		"side": ticket_side, 
		"count": ticket_count, 
		"price": ticket_price
	}

	var selling: bool = pending_order.side == Modules.OfferType.Sell
	var total: int = pending_order.count * pending_order.price

	var text: String = tr("EXCHANGE_CONFIRM_SELL" if selling else "EXCHANGE_CONFIRM_BUY") % [
		Utils._odaa9ab7d(pending_order.count), item_definition.name, 
		Utils._odaa9ab7d(pending_order.price), Utils._odaa9ab7d(total)]

	if selling and tax_basis_points > 0:
		text += "\n" + tr("EXCHANGE_CONFIRM_NET") % Utils._odaa9ab7d(total - _o7af632e0(total))


	text += "\n" + tr("EXCHANGE_CONFIRM")

	_obaef265f.text = text

	confirmation.open()





func handle_confirm() -> void :
	confirmation.close()

	var order: Dictionary = pending_order

	pending_order = {}

	if order.is_empty() or str(order.key).is_empty() or int(order.count) < 1 or int(order.price) < 1:
		return Log.warning("Invalid exchange order.", "Exchange")

	var opcode: int = Opcodes.Exchange.Sell if order.side == Modules.OfferType.Sell else Opcodes.Exchange.Buy

	Network.send(Packets.Exchange, opcode, {
		"key_string" = order.key, 
		"count_int" = order.count, 
		"price_int" = order.price
	})

	_o6de270f0 = true
	_o715e495e += 1

	get_tree().create_timer(_o25e6ea7d).timeout.connect(_o72f9e638.bind(_o715e495e))

	_o9c637f92()


	focus_pad(_o9d9d5010)




func _o72f9e638(serial: int) -> void :
	if serial != _o715e495e or not _o6de270f0:
		return

	_o6de270f0 = false

	_o9c637f92()








func _ob80d8660(index: int, count: int = 1) -> void :

	if _o036b8348() or (notification_popup and notification_popup.visible):
		return

	var slot: SlotElement = inventory.grid.get_child(index) as SlotElement

	if not slot or slot.is_empty() or slot.is_locked():
		return

	if not _o8ea4c6df(slot.key.trim_suffix("_noted"), Utils._o18db31c8(slot.key.trim_suffix("_noted"))):
		return show_notification(tr("EXCHANGE_NOT_TRADEABLE"))


	if not _ocdbd809f(slot):
		return show_notification(tr("EXCHANGE_PLAIN_ONLY"))

	select_view(View.MARKET)
	_o5453c974(slot.key)

	_o59f510d3(Modules.OfferType.Sell, clampi(count, 1, maxi(_oe630ff07(slot.key), 1)))





func get_input_max_count(slot: SlotElement) -> int:
	return _oe630ff07(slot.key)






func _oe630ff07(key: String) -> int:
	var base_key: String = key.trim_suffix("_noted")
	var total: int = 0

	if inventory == null or base_key.is_empty():
		return 0

	for child: Node in inventory.grid.get_children():
		var slot: SlotElement = child as SlotElement


		if not slot or slot.key != base_key or not _ocdbd809f(slot):
			continue

		total += slot.count

	return total





func _o3dcd63ff(key: String) -> SlotElement:
	var noted_slot: SlotElement = null

	if inventory == null:
		return null

	for child: Node in inventory.grid.get_children():
		var slot: SlotElement = child as SlotElement

		if not slot or slot.key != key or not _ocdbd809f(slot):
			continue

		if not slot.noted:
			return slot

		if noted_slot == null:
			noted_slot = slot

	return noted_slot





func _ocdbd809f(slot: SlotElement) -> bool:
	return (
		not slot.is_locked()
		and slot.enchantments.is_empty()
		and slot.trophy.is_empty()
		and slot.pet_stamp.is_empty()
	)




func _ode86c0e5() -> int:
	return inventory.get_count("gold") if inventory != null else 0


func refresh_gold() -> void :
	gold_amount.text = Utils._odaa9ab7d(_ode86c0e5())






func handle_update(info: Dictionary) -> void :
	if not "id" in info:
		return Log.warning("Invalid update packet for the exchange.", "Exchange")

	var id: int = int(info.id)
	var previous: Dictionary = offers_by_id.get(id, {})
	var placed: bool = previous.is_empty()


	var book_moved: bool = (
		placed
		or int(previous.get("remaining", 0)) != int(info.get("remaining", 0))
		or bool(previous.get("cancelled", false)) != bool(info.get("cancelled", false))
	)

	store_offer(info)
	_o4df83af8()


	if placed and _o6de270f0:
		close_ticket()


	if placed and offers_by_id.has(id):
		select_view(View.OFFERS)

		focus_pad.call_deferred(_od899316b(id))

	if offer_info.visible and _o5008b37e == id:
		if offers_by_id.has(id):
			show_offer_info(id)
		else:
			offer_info.close()

	if book_moved:
		refresh_after_trade(str(info.get("key", "")).trim_suffix("_noted"))

	_o4042e660()





func refresh_after_trade(key: String) -> void :
	browse_stale = true

	if _o5f147626.visible:
		queue_read(Read.BROWSE, _o01787d0a, true)

	if not key.is_empty() and key == selected_key:
		queue_read(Read.DEPTH, _o01787d0a, true)



func _o4042e660() -> void :
	loaded_views.erase(View.HISTORY)
	loaded_views.erase(View.STATS)

	if history.visible:
		loaded_views[View.HISTORY] = true

		queue_read(Read.HISTORY, _o01787d0a, true)

	if stats.visible:
		loaded_views[View.STATS] = true

		queue_read(Read.STATS, _o01787d0a, true)




func store_offer(info: Dictionary) -> void :
	var id: int = int(info.id)
	var remaining: int = int(info.get("remaining", 0))
	var holds_items: bool = not info.get("items", {}).is_empty()
	var finished: bool = remaining == 0 or bool(info.get("cancelled", false))

	if finished and not holds_items:
		offers_by_id.erase(id)
		offer_order.erase(id)
		return

	var item_definition: Dictionary = Utils._o18db31c8(info.key)

	info["name"] = item_definition.get("name", info.key)

	if not offers_by_id.has(id):
		offer_order.append(id)

	offers_by_id[id] = info



func _o4df83af8() -> void :
	var focused: Dictionary = _o6ad52727()

	clear_children(_o8b3247e9)

	for id in offer_order:
		var card: OfferCard = _ocb87029f()

		card._o2d3c2c3a(offers_by_id[id])
		card.pressed.connect(show_offer_info.bind(id))
		card.collect_requested.connect(_oce487e6b)

	for index in maxi(max_offers - offer_order.size(), 0):
		var card: OfferCard = _ocb87029f()

		card.show_empty()
		card.pressed.connect(_o8180344e)

	var unlock: OfferCard = _ocb87029f()

	unlock._oe2d210f8(token_cost)
	unlock.pressed.connect(handle_purchase_slots_pressed)


	bind_grid_neighbours(_o8b3247e9.get_child_count(), _o8b3247e9)

	_oab996857(_o8b3247e9)

	_odb41c2eb()

	if not focused.is_empty():
		restore_card_focus.call_deferred(focused)





func _o6ad52727() -> Dictionary:
	var owner_control: Control = get_viewport().gui_get_focus_owner()

	if not is_instance_valid(owner_control) or not _o8b3247e9.is_ancestor_of(owner_control):
		return {}

	var card: Node = owner_control

	while card != null and not card is OfferCard:
		card = card.get_parent()

	if card == null:
		return {}

	return {
		"id": (card as OfferCard).id, 
		"index": card.get_index(), 
		"collect": owner_control == (card as OfferCard)._o7582e791
	}




func restore_card_focus(focused: Dictionary) -> void :
	var card: OfferCard = _od899316b(int(focused.id)) if int(focused.id) != -1 else null

	if card == null and _o8b3247e9.get_child_count() > 0:
		card = _o8b3247e9.get_child(mini(int(focused.index), _o8b3247e9.get_child_count() - 1)) as OfferCard

	if card == null:
		return

	focus_pad(card._o7582e791 if focused.collect and card._o7582e791.visible else card)





func _od899316b(id: int) -> OfferCard:
	for card in _o8b3247e9.get_children():
		if (card as OfferCard).state == OfferCard.State.OFFER and (card as OfferCard).id == id:
			return card as OfferCard

	return null




func _ocb87029f() -> OfferCard:
	var card: OfferCard = offer_card.instantiate()

	_o8b3247e9.add_child(card)

	return card


func _odb41c2eb() -> void :
	var used: int = offer_order.size()
	var ready: int = _o90e4d03d()

	_ofb138df8.text = "%d/%d" % [used, max_offers]
	_o794a7b36.text = str(ready)

	_o3da9682c.text = tr("EXCHANGE_SLOTS_USED") % [str(used), str(max_offers)]

	_o841974f6.visible = ready > 0
	_o841974f6.text = str(ready)

	_od46182bf.disabled = ready == 0 or collect_cooling


	_o9c637f92()




func _o90e4d03d() -> int:
	var ready: int = 0

	for id in offer_order:
		if not offers_by_id[id].get("items", {}).is_empty():
			ready += 1

	return ready


func _o8180344e() -> void :
	select_view(View.MARKET)

	TextEntry.request(_oad881783, "EXCHANGE_SEARCH_MARKET")




func show_offer_info(id: int) -> void :
	if not offers_by_id.has(id):
		return

	var info: Dictionary = offers_by_id[id]
	var items: Dictionary = info.get("items", {})
	var key: String = str(info.get("key", ""))
	var selling: bool = int(info.type) == Modules.OfferType.Sell
	var count: int = int(info.get("count", 0))
	var remaining: int = int(info.get("remaining", count))
	var cancelled: bool = bool(info.get("cancelled", false))

	_o5008b37e = id


	offer_info.set_title(tr("SELL_OFFER") if selling else tr("BUY_OFFER"))

	_o6384e693.texture = Resources.get_item_icon(key, 1)
	_o44b17a45.text = str(info.get("name", key))

	_o79df64e5.text = tr("SELL") if selling else tr("BUY")
	_o79df64e5.add_theme_color_override("font_color", OfferCard._ocddd3143 if selling else OfferCard._o3e7d2f8b)

	_o31a471b7.text = Utils._o5395c18f(int(info.get("price", 0)))


	_o0576c16a.text = "-" if cancelled else "%s / %s" % [
		Utils._odaa9ab7d(count - remaining), Utils._odaa9ab7d(count)]

	var status: Array = OfferCard.get_status(cancelled, count - remaining, count)

	_of4523168.text = tr(status[0])
	_of4523168.add_theme_color_override("font_color", status[1])

	_o5d89170b(items)


	offer_info_cancel_order.disabled = remaining == 0 or cancelled


	_oc40346e1.disabled = items.is_empty()

	offer_info.open()





func _o5d89170b(items: Dictionary) -> void :
	var gold: int = int(items.get("gold", 0))
	var item_key: String = ""

	for item in items:
		if item != "gold" and int(items[item]) > 0:
			item_key = item

			break

	offer_info_item_icon.visible = not item_key.is_empty()
	_o24f0b4ed.visible = not item_key.is_empty()

	if not item_key.is_empty():
		offer_info_item_icon.texture = Resources.get_item_icon(item_key, int(items[item_key]))
		_o24f0b4ed.text = "x" + Utils._odaa9ab7d(int(items[item_key]))

	_oe7c7208c.visible = gold > 0
	_ob6697ab8.visible = gold > 0
	_ob6697ab8.text = Utils._odaa9ab7d(gold)

	_o9654fb5f.visible = item_key.is_empty() and gold <= 0


func _o69bcc572() -> void :
	if _o5008b37e == -1:
		return Log.warning("No offer selected to claim.", "Exchange")

	_oce487e6b(_o5008b37e)


func _o9ef33f64() -> void :
	if _o5008b37e == -1:
		return Log.warning("No offer selected to cancel.", "Exchange")

	Network.send(Packets.Exchange, Opcodes.Exchange.Cancel, {
		"id_long" = _o5008b37e
	})




func _oce487e6b(id: int) -> void :
	Network.send(Packets.Exchange, Opcodes.Exchange.Claim, {
		"id_long" = id
	})




func _oded32a64() -> void :
	if collect_cooling or _o90e4d03d() == 0:
		return

	Network.send(Packets.Exchange, Opcodes.Exchange.ClaimAll)

	collect_cooling = true

	_odb41c2eb()

	get_tree().create_timer(_obb9b618c).timeout.connect(_o96aaaa06)


func _o96aaaa06() -> void :
	collect_cooling = false

	_odb41c2eb()




func set_tax_rate(basis_points: int) -> void :
	tax_basis_points = basis_points

	_of2f87e00.text = "%.0f%%" % (float(tax_basis_points) / _o4fa54660)

	_o9c637f92()




func _oed13398f(new_token_cost: int) -> void :
	token_cost = new_token_cost

	_o4df83af8()




func _o7af29edc(new_max_offers: int = -1) -> void :
	if new_max_offers != -1:
		max_offers = new_max_offers

	_o4df83af8()


func handle_purchase_slots_pressed() -> void :
	purchase_slots_text.text = tr("PURCHASE_SLOTS_TEXT") % [str(token_cost)]

	purchase_slots.open()


func _o58dd7d67() -> void :
	purchase_slots.close()

	Network.send(Packets.Exchange, Opcodes.Exchange.Token)






func _o30e723c5(tab: HistoryTab) -> void :
	history_tab = tab
	_o548cc6f0 = 0

	_o5cda3cdd()
	_oe4165f2c()


func _o5cda3cdd() -> void :
	history_orders.set_pressed_no_signal(history_tab == HistoryTab.ORDERS)
	_o95cf4dfc.set_pressed_no_signal(history_tab == HistoryTab.TRADES)


func _oe4165f2c() -> void :
	queue_read(Read.HISTORY)




func _o336676b4(info: Dictionary) -> void :
	if history_tab != HistoryTab.ORDERS:
		return

	_ob4e234dd(info)

	for order in info.get("orders", []):
		var element: OrderHistoryElement = order_history_element.instantiate()

		history_list.add_child(element)

		element.update(order)
		element.pressed.connect(_ob04a89a4.bind(element))

	_off123b04()




func _oe3624e76(info: Dictionary) -> void :
	if history_tab != HistoryTab.TRADES:
		return

	_ob4e234dd(info)

	for trade in info.get("trades", []):
		var element: TradeHistoryElement = trade_history_element.instantiate()

		history_list.add_child(element)

		element.update(trade)

	_off123b04()





func _ob4e234dd(info: Dictionary) -> void :
	clear_children(history_list)

	_o548cc6f0 = int(info.get("offset", 0))
	_o02840d03 = int(info.get("total", 0))


func _off123b04() -> void :
	var pages_count: int = maxi(1, ceili(float(_o02840d03) / float(_oabd5979e)))

	@warning_ignore("integer_division")
	var page: int = (_o548cc6f0 / _oabd5979e) + 1

	_o32e0d178.text = "%d / %d" % [page, pages_count]

	_o10e42ac6.disabled = _o548cc6f0 <= 0
	_o3654b99a.disabled = _o548cc6f0 + _oabd5979e >= _o02840d03

	_ob1d77bb0.visible = _o02840d03 == 0




func _ob04a89a4(element: OrderHistoryElement) -> void :
	var filled: int = element.count - element.remaining

	history_info.set_title(element.name_label.text)

	_oab5c7990.text = element._of7ec0c03.text
	_oe8520a1a.text = element.status_label.text


	_o66c108c4.text = element.amount_label.text
	_o1e326ec5.text = Utils._o5395c18f(element.price)
	_o89d56502.text = Utils._o5395c18f(filled * element.price)
	_obec9508c.text = element.date_label.text

	history_info.open()


func _o5d97351d() -> void :
	if _o548cc6f0 <= 0:
		return

	_o548cc6f0 = maxi(0, _o548cc6f0 - _oabd5979e)

	_oe4165f2c()


func _o779dd909() -> void :
	if _o548cc6f0 + _oabd5979e >= _o02840d03:
		return

	_o548cc6f0 += _oabd5979e

	_oe4165f2c()




func _o7b8aef17() -> void :
	queue_read(Read.STATS)




func _o64210a80(info: Dictionary) -> void :
	set_tax_rate(int(info.get("tax_basis_points", 0)))

	var tax_percent: float = float(tax_basis_points) / _o4fa54660
	var member: bool = bool(info.get("member", false))

	var figures: Array = [
		[Utils._o1d4231fd(int(info.get("trades", 0))), "EXCHANGE_STAT_TRADES"], 
		[Utils._o1d4231fd(int(info.get("buy_trades", 0))), "EXCHANGE_STAT_BUYS"], 
		[Utils._o1d4231fd(int(info.get("sell_trades", 0))), "EXCHANGE_STAT_SELLS"], 
		[Utils._o1d4231fd(int(info.get("gold_spent", 0))), "EXCHANGE_STAT_GOLD_SPENT"], 
		[Utils._o1d4231fd(int(info.get("gold_earned", 0))), "EXCHANGE_STAT_GOLD_EARNED"], 
		[Utils._o1d4231fd(int(info.get("tax_paid", 0))), "EXCHANGE_STAT_TAX_PAID"], 
		[Utils._o1d4231fd(int(info.get("items_bought", 0))), "EXCHANGE_STAT_ITEMS_BOUGHT"], 
		[Utils._o1d4231fd(int(info.get("items_sold", 0))), "EXCHANGE_STAT_ITEMS_SOLD"], 
		[Utils._o1d4231fd(int(info.get("distinct_items", 0))), "EXCHANGE_STAT_DISTINCT_ITEMS"], 
		[Utils._o1d4231fd(int(info.get("best_trade", 0))), "EXCHANGE_STAT_BEST_TRADE"], 
		["%.2f%%" % tax_percent, "EXCHANGE_STAT_TAX_RATE"], 
		[Utils._o1d4231fd(int(info.get("active_orders", 0))), "EXCHANGE_STAT_ACTIVE_ORDERS"]
	]

	for index in _o7caebbde.get_child_count():
		var tile: StatTile = _o7caebbde.get_child(index)


		tile.visible = index < figures.size()

		if index < figures.size():
			tile.update(figures[index][0], figures[index][1])

	_o93329e60(info, member)





func _o93329e60(info: Dictionary, member: bool) -> void :
	var lines: Array[String] = []


	var recorded_from: int = int(info.get("tax_recorded_from", 0))

	if recorded_from > 0:
		lines.append(tr("EXCHANGE_TAX_TRACKED_SINCE") % Utils._o62585026(recorded_from))

	lines.append(tr("EXCHANGE_MEMBERSHIP_TAX_ACTIVE") if member else tr("EXCHANGE_MEMBERSHIP_TAX"))

	_odf541b82.text = "\n".join(lines)


	_of78c392a.visible = not member


func _oc1b00fa0() -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	game.interface.toggle("in_app_store")












func queue_read(kind: Read, delay_msec: int = 0, background: bool = false) -> void :
	var due: int = Time.get_ticks_msec() + delay_msec

	if kind == Read.BROWSE:
		due = maxi(due, _o4daeeccb + _oaea64b69)



	if queued_reads.has(kind):
		var queued: Dictionary = queued_reads[kind]

		queued.due = mini(int(queued.due), due)
		queued.background = queued.background and background
	else:
		queued_reads[kind] = {"due": due, "background": background}

	_o62b52a52()



func _o62b52a52() -> void :
	refill_read_tokens()

	var now: int = Time.get_ticks_msec()

	for kind in Read.values():
		if not queued_reads.has(kind):
			continue

		var queued: Dictionary = queued_reads[kind]

		if int(queued.due) > now or read_tokens < _o75e8d161(queued):
			continue

		queued_reads.erase(kind)

		if _o94c45199(kind):
			read_tokens -= 1.0

	_oa3acf491()


func refill_read_tokens() -> void :
	var now: int = Time.get_ticks_msec()

	read_tokens = minf(float(_o0076fcd7), read_tokens + float(now - _oa3bed5a6) / float(_od72ade85))
	_oa3bed5a6 = now





func _o75e8d161(queued: Dictionary) -> float:
	return 1.0 + (float(_o3a0879f5) if queued.background else 0.0)


func _oa3acf491() -> void :
	if queued_reads.is_empty():
		read_timer.stop()

		return

	var now: int = Time.get_ticks_msec()
	var wait: int = -1

	for kind in queued_reads:
		var queued: Dictionary = queued_reads[kind]
		var refill: int = ceili(maxf(0.0, _o75e8d161(queued) - read_tokens) * _od72ade85)

		var until: int = maxi(int(queued.due) - now, refill)

		wait = until if wait < 0 else mini(wait, until)

	read_timer.start(maxf(wait, 1) / 1000.0)





func _o94c45199(kind: Read) -> bool:
	match kind:
		Read.DEPTH:
			if selected_key.is_empty():
				return false

			Network.send(Packets.Exchange, Opcodes.Exchange.Depth, {"key_string" = selected_key})

		Read.CHART:
			if selected_key.is_empty():
				return false

			Network.send(Packets.Exchange, Opcodes.Exchange.Chart, {
				"key_string" = selected_key, 
				"hours_int" = _o78b90345[chart_range]
			})

		Read.HISTORY:
			var opcode: int = Opcodes.Exchange.Orders if history_tab == HistoryTab.ORDERS else Opcodes.Exchange.Trades

			Network.send(Packets.Exchange, opcode, {"offset_int" = _o548cc6f0})

		Read.STATS:
			Network.send(Packets.Exchange, Opcodes.Exchange.Stats)

		Read.BROWSE:
			Network.send(Packets.Exchange, Opcodes.Exchange.Browse)

			_o4daeeccb = Time.get_ticks_msec()
			browse_stale = false

	return true






func _o18ba81da() -> bool:
	if ticket.visible and not _o036b8348() and not (notification_popup and notification_popup.visible):
		close_ticket()
		focus_pad(_o6cf163ed)

		return true

	return super._o18ba81da()





func _oe8f20e44() -> bool:
	if notification_popup and notification_popup.visible:
		notification_popup.dismiss()

		return true

	for index in range(popups.size() - 1, -1, -1):
		var popup: MenuPopup = popups[index] as MenuPopup

		if popup and popup.is_visible_in_tree():
			popup.handle_declined()

			return true

	return false




func _o46276ce7() -> void :
	rail_stats.focus_neighbor_bottom = _od46182bf.get_path()
	_od46182bf.focus_neighbor_top = rail_stats.get_path()

	var first_range: Control = chart_ranges.get_child(0) as Control

	_o52ec13ed.focus_neighbor_right = first_range.get_path()
	first_range.focus_neighbor_left = _o52ec13ed.get_path()



	var top_row: Array[Control] = [_o200e81b0, _o52ec13ed, ticket_buy, _o76f040db]

	for button in chart_ranges.get_children():
		top_row.append(button as Control)

	for control in top_row:
		control.focus_neighbor_top = _ocbff362d.get_path()




func wire_market_exits() -> void :
	var entry: Control = null

	if ticket.visible:
		entry = ticket_buy
	elif quote.visible:
		entry = _o200e81b0


	var entry_path: NodePath = entry.get_path() if entry else ^""

	for row in _ob9cd7243.get_children():
		(row as Control).focus_neighbor_right = entry_path

	_o18744ac6.focus_neighbor_right = entry_path
	_of87f3da9.focus_neighbor_right = entry_path


	_ocbff362d.focus_neighbor_bottom = entry_path

	var first_path: NodePath = _ob9cd7243.get_child(0).get_path() if _ob9cd7243.get_child_count() > 0 else ^""

	_o087453b8.focus_neighbor_bottom = first_path
	_of87f3da9.focus_neighbor_bottom = first_path





func _oab996857(grid: GridContainer) -> void :
	var count: int = grid.get_child_count()

	if count == 0 or count % grid.columns == 0:
		return

	var last: Control = grid.get_child(count - 1) as Control

	last.focus_neighbor_right = last.get_path()


	for column in range(count % grid.columns, grid.columns):
		var index: int = count - (count % grid.columns) - grid.columns + column

		if index < 0:
			continue

		var above: Control = grid.get_child(index) as Control

		above.focus_neighbor_bottom = above.get_path()





func focus_pad(control: Variant) -> void :
	if not UIManager._o7e35155a() or not is_instance_valid(control):
		return

	var target: Control = control as Control

	if target == null or not target.is_visible_in_tree() or target.focus_mode == Control.FOCUS_NONE:
		return

	target.grab_focus()






func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory




func clear_children(list: Node) -> void :
	for child in list.get_children():
		list.remove_child(child)

		child.queue_free()








func _input(event: InputEvent) -> void :
	if not is_visible_in_tree() or UIManager._o7e35155a() or not event.is_action_pressed("close"):
		return

	if not _oe8f20e44():
		return

	MenuPopup._o13775ba2 = Utils._o0839447c()

	get_viewport().set_input_as_handled()




func _process(_delta: float) -> void :
	if row_queue.is_empty():
		set_process(false)

		return

	var deadline: int = Time.get_ticks_usec() + _o4e54aa71

	while not row_queue.is_empty() and Time.get_ticks_usec() < deadline:
		create_market_row(row_queue.pop_front())

	if row_queue.is_empty():
		wire_market_exits()


	if row_queue.is_empty() and (restore_scroll >= 0 or not _of889a0cf.is_empty()):
		restore_market_place.call_deferred()
