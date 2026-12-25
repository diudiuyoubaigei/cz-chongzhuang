class_name Trade

extends Menu











@onready var offers: ContainerNode = $"Frame/Container/Content/Container/Offers Group/Offers"
@onready var offers_scroll: ScrollContainer = $"Frame/Container/Content/Container/Offers Group/Offers/Scroll"
@onready var _o6eb1337a: GridContainer = $"Frame/Container/Content/Container/Offers Group/Offers/Scroll/Grid"


@onready var _o5cc8c316: ContainerNode = $"Frame/Container/Content/Container/Other Offers Group/Other Offers"
@onready var _oadc21852: ScrollContainer = $"Frame/Container/Content/Container/Other Offers Group/Other Offers/Scroll"
@onready var _o45652faf: GridContainer = $"Frame/Container/Content/Container/Other Offers Group/Other Offers/Scroll/Grid"


@onready var _oeec9e153: Label = $"Frame/Container/Content/Container/Offers Group/Username"
@onready var _o8a66ef4a: Label = $"Frame/Container/Content/Container/Other Offers Group/Username"


@onready var status_message: Label = $"Frame/Container/Content/Status Message"


@onready var accept_button: Button = $"Frame/Container/Content/Accept"




@onready var frame: NinePatchRect = $"Frame"


@onready var confirmation: MenuPopup = $"Confirmation"


@onready var _off4917b0: VBoxContainer = $"Confirmation/Frame/Container/Content/Columns/Your Offer/Pane/Scroll/List"
@onready var confirmation_offers_caption: Label = $"Confirmation/Frame/Container/Content/Columns/Your Offer/Caption"
@onready var _o0845d689: Label = $"Confirmation/Frame/Container/Content/Columns/Your Offer/Pane/Empty"


@onready var _o5bc40661: VBoxContainer = $"Confirmation/Frame/Container/Content/Columns/Their Offer/Pane/Scroll/List"
@onready var _o9cf577c5: Label = $"Confirmation/Frame/Container/Content/Columns/Their Offer/Caption"
@onready var _o6856834e: Label = $"Confirmation/Frame/Container/Content/Columns/Their Offer/Pane/Empty"



@onready var confirmation_status_message: Label = $"Confirmation/Frame/Container/Content/Status Message"



@onready var confirmation_buttons: PopupButtons = $"Confirmation/Frame/Container/Content/Buttons"


@onready var _o443824b1: Button = $"Confirmation/Frame/Container/Content/Buttons/Accept"






var trade_item_element: PackedScene = preload("res://resources/trade_item_element.tscn")


var selected_index: int = -1




var built: bool = false


var inventory: ContainerNode


var stage: int = Modules.TradeStage.None


var _o6f037e2e: String = ""






var offer_infos: Dictionary = {}


var changed_offers: Dictionary = {}


var own_offers_changed: bool = false
var other_offers_changed: bool = false



var accepted_once: bool = false


var accept_unlocks_at_ms: int = 0



var _o2ab9a34e: String = ""
var _oe430f844: int = 0






const _oe0d098ca: float = 3.0




const _oa16888ee: String = "TRADE_ACCEPT_WAIT"
const _o10774c05: String = "TRADE_ACCEPT_WAIT_CHANGED"



const _oa25bd4cc: Array[String] = ["misc:ACCEPTED_TRADE", "misc:CONFIRMED_TRADE"]


const _o1cd51f87: Color = Color(1, 1, 0, 1)



const _of22667a0: Color = Color(1, 1, 1, 1)






signal chatbox_request



signal profile_requested(target: String)






func _ready() -> void :
	supports_amount_buttons = true


	offers._o70458e84 = false
	_o5cc8c316._o70458e84 = false


	offers._o16feef2a = true
	_o5cc8c316._o16feef2a = true

	offers.grid = _o6eb1337a
	offers.scroll = offers_scroll

	_o5cc8c316.grid = _o45652faf
	_o5cc8c316.scroll = _oadc21852


	offers.pressed.connect(_od0d85776)


	_o0845d689.text = "misc:TRADE_YOU_OFFER_NOTHING"
	_o6856834e.text = "misc:TRADE_THEY_OFFER_NOTHING"

	_o10176549()


	register_popups([confirmation])








func _o10176549() -> void :
	confirmation_buttons._o1c05e338("misc:TRADE_CONFIRM", "CANCEL")

	confirmation.accepted.connect(handle_accept)
	confirmation.declined.connect(_obedb136b)


	_o068b0d11[confirmation] = _o443824b1



func build_slots() -> void :
	if built:
		return

	built = true


	for i in range(Modules._o9e538697.INVENTORY_SIZE):
		offers._o74ba09fb()
		_o5cc8c316._o74ba09fb(true, false, 1, true)


func display(other_player_username: String) -> void :

	build_slots()




	_o97192fdc()

	_o6f037e2e = other_player_username


	_oeec9e153.text = Utils._o0ebc417a(Modules.DISPLAY_NAME)

	_o8a66ef4a.text = Utils._o0ebc417a(other_player_username)


	set_status_message()


	_o6c9db874()

	_o5ee0127f(Modules.TradeStage.FirstScreen)


	_o6858a14f(false)


	super.open()



func close(with_packet: Variant = true) -> void :
	super.close()


	if with_packet:
		Network.send(Packets.Trade, Opcodes.Trade.Close)


	_o97192fdc()

	_oca8f597a()


	_o6c9db874()


	stage = Modules.TradeStage.None
	_o6f037e2e = ""
	accept_unlocks_at_ms = 0
	_o2ab9a34e = ""




func _o97192fdc() -> void :
	if inventory:
		inventory._oecb4c6db()

	selected_index = -1

	offer_infos.clear()


	offers.clear()
	_o5cc8c316.clear()


	_o1b99de3d()




func add_item(info: Dictionary) -> void :

	set_status_message()


	_o6858a14f()


	var container: ContainerNode = offers if info.instance == Modules.INSTANCE else _o5cc8c316


	info["inventory_index"] = selected_index


	_oea061752(info)


	_o97f386cc(info.instance, int(info.index))


	container.set_slot(info)


	_o3338c41d(container, info)


	refresh_reservations()


	_oca8f597a()









func _o3338c41d(container: ContainerNode, info: Dictionary) -> void :
	var stamp: String = Utils._o57b55461(info.get("trophy", {}))

	if stamp.is_empty():
		return

	var slot: SlotElement = container._o7d86b3e3(container.container_type, int(info.index))

	if not slot:
		return


	var label: String = slot.text.strip_edges()

	if not label.is_empty():
		label += "\n\n"

	slot.slot_container.set_text(label + stamp)


func remove_item(instance: String, index: int) -> void :

	set_status_message()


	_o6858a14f()


	var container: ContainerNode = offers if instance == Modules.INSTANCE else _o5cc8c316


	_o392030f6(instance, index)


	_o97f386cc(instance)


	container.set_slot({
		"index" = index
	})


	refresh_reservations()


	_oca8f597a()







func handle_select(index: int, _count: int = 1) -> void :

	selected_index = index


func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory


func set_status_message(message: String = "") -> void :
	status_message.text = message


	_o2ab9a34e = ""




func _oaf85054d(message: String = "") -> void :
	confirmation_status_message.text = message






func _oea061752(info: Dictionary) -> void :

	if not info.instance in offer_infos:
		offer_infos[info.instance] = {}

	offer_infos[info.instance][int(info.index)] = info





func _o392030f6(instance: String, index: int) -> void :

	if instance in offer_infos:
		offer_infos[instance].erase(index)


	if instance in changed_offers:
		changed_offers[instance].erase(index)





func _o97f386cc(instance: String, index: int = -1) -> void :

	if not accepted_once:
		return


	if instance == Modules.INSTANCE:
		own_offers_changed = true
	else:
		other_offers_changed = true


	if index < 0:
		return

	if not instance in changed_offers:
		changed_offers[instance] = {}

	changed_offers[instance][index] = true




func _o6c9db874() -> void :
	accepted_once = false
	own_offers_changed = false
	other_offers_changed = false

	changed_offers.clear()




func _o5ee0127f(new_stage: int) -> void :
	stage = new_stage

	match stage:
		Modules.TradeStage.FirstScreen:
			accept_button.text = tr("ACCEPT")


			_oca8f597a()

		Modules.TradeStage.SecondScreen:
			accept_button.text = tr("misc:TRADE_CONFIRM")

			show_confirmation()


func show_confirmation() -> void :

	confirmation_offers_caption.text = Utils._o0ebc417a(Modules.DISPLAY_NAME)
	_o9cf577c5.text = Utils._o0ebc417a(_o6f037e2e)

	_o1b99de3d()

	_oe059d3c0()


	_oaf85054d()

	confirmation.open()

	focus_overlay(confirmation)


func _oca8f597a() -> void :
	confirmation.close()




func _obedb136b() -> void :
	close()





func _o1b99de3d() -> void :
	var other_entries: Dictionary = {}
	var other_marks: Dictionary = {}


	for instance in offer_infos:
		if instance == Modules.INSTANCE:
			continue

		other_entries.merge(offer_infos[instance])
		other_marks.merge(changed_offers.get(instance, {}))

	_ocfb264ad(_off4917b0, _o0845d689, 
		offer_infos.get(Modules.INSTANCE, {}), changed_offers.get(Modules.INSTANCE, {}))
	_ocfb264ad(_o5bc40661, _o6856834e, 
		other_entries, other_marks)







func _ocfb264ad(list: VBoxContainer, empty: Label, entries: Dictionary, marked: Dictionary) -> void :

	for row in list.get_children():
		list.remove_child(row)
		row.queue_free()


	var indices: Array = entries.keys()

	indices.sort()

	for index in indices:
		var row: TradeItemElement = trade_item_element.instantiate() as TradeItemElement

		list.add_child(row)
		row.populate(entries[index], index in marked)

	empty.visible = entries.is_empty()






func _oe059d3c0() -> void :

	confirmation_offers_caption.add_theme_color_override("font_color", _o1cd51f87 if own_offers_changed else _of22667a0)
	_o9cf577c5.add_theme_color_override("font_color", _o1cd51f87 if other_offers_changed else _of22667a0)








func _o18ba81da() -> bool:

	if confirmation.visible:
		close()

		return true

	return super._o18ba81da()


func _ob80d8660(index: int, count: int = 1) -> void :

	if stage == Modules.TradeStage.SecondScreen:
		set_status_message(tr("misc:TRADE_LOCKED_CONFIRMATION"))
		return

	var slot: SlotElement = inventory.grid.get_child(index) as SlotElement


	if not slot or slot.is_empty() or slot.is_locked():
		return


	selected_index = index


	Network.send(Packets.Trade, Opcodes.Trade.Add, {
		"index_short" = index, 
		"count_int" = count
	})



func _od0d85776(_type: Modules.ContainerType, index: int) -> void :

	if stage == Modules.TradeStage.SecondScreen:
		set_status_message(tr("misc:TRADE_LOCKED_CONFIRMATION"))
		return


	Network.send(Packets.Trade, Opcodes.Trade.Remove, {
		"index_short" = index
	})


func handle_accept() -> void :
	Network.send(Packets.Trade, Opcodes.Trade.Accept)




func _oca2c9af9(message: String) -> void :
	var line: String = Utils._o21becd7d(message)

	set_status_message(line)


	_oaf85054d(line)


	if message in _oa25bd4cc:
		accepted_once = true




func refresh_reservations() -> void :
	if not inventory:
		return

	inventory._oecb4c6db()

	var offered: Dictionary = {}

	for child in offers.grid.get_children():
		if child.is_empty() or child.inventory_index < 0:
			continue

		offered[child.inventory_index] = offered.get(child.inventory_index, 0) + child.count


	for index in offered:
		inventory._o8885adf3(index, offered[index])





func _o6858a14f(changed: bool = true) -> void :
	accept_button.disabled = true


	accept_unlocks_at_ms = Time.get_ticks_msec() + int(_oe0d098ca * 1000.0)

	_o2ab9a34e = _o10774c05 if changed else _oa16888ee
	_oe430f844 = 0

	render_accept_wait()


func render_accept_wait() -> void :

	if _o2ab9a34e.is_empty():
		return

	var seconds: int = ceili(float(accept_unlocks_at_ms - Time.get_ticks_msec()) / 1000.0)


	if seconds == _oe430f844:
		return

	_oe430f844 = seconds
	status_message.text = tr(_o2ab9a34e) % [seconds]


func _ofa1f55b8() -> void :
	accept_unlocks_at_ms = 0


	if stage == Modules.TradeStage.None:
		return

	accept_button.disabled = false


	if not _o2ab9a34e.is_empty():
		set_status_message()


func handle_chatbox_request_pressed() -> void :
	chatbox_request.emit()



func handle_profile_pressed() -> void :

	if _o6f037e2e.is_empty():
		return

	profile_requested.emit(_o6f037e2e)









func _process(_delta: float) -> void :

	if accept_unlocks_at_ms == 0:
		return


	if Time.get_ticks_msec() < accept_unlocks_at_ms:
		render_accept_wait()

		return

	_ofa1f55b8()
