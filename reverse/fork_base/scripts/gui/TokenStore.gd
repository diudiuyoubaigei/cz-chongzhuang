class_name TokenStore

extends ListInterface

























@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"


@onready var item_icon: TextureRect = $"Frame/Container/Content/Detail/Preview/Center/Slot/Icon"
@onready var item_name: Label = $"Frame/Container/Content/Detail/Info/Scroll/Content/Name"
@onready var item_description: Label = $"Frame/Container/Content/Detail/Info/Scroll/Content/Description"


@onready var _o797df003: Button = $"Frame/Container/Content/Detail/Buy"


@onready var token_amount_label: Label = $"Frame/Container/Header/Elements/Tokens/Amount"


@onready var search_input: LineEdit = $"Frame/Container/Content/Shelf/Search"
@onready var search_empty: Label = $"Frame/Container/Content/Shelf/Pane/Search Empty"



@onready var sale_strip: HBoxContainer = $"Frame/Container/Content/Shelf/Sale"
@onready var _o91582b42: TextureButton = $"Frame/Container/Content/Shelf/Sale/Item"
@onready var _ob3ff7313: TextureRect = $"Frame/Container/Content/Shelf/Sale/Item/Icon"
@onready var _o0fe4d4fa: Label = $"Frame/Container/Content/Shelf/Sale/Item/Amount"
@onready var _oa9e14f51: TextureButton = $"Frame/Container/Content/Shelf/Sale/Return"
@onready var sale_return_icon: TextureRect = $"Frame/Container/Content/Shelf/Sale/Return/Icon"
@onready var _o4f556d29: Label = $"Frame/Container/Content/Shelf/Sale/Return/Amount"
@onready var _oca51c1cb: Button = $"Frame/Container/Content/Shelf/Sale/Sell Button"


@onready var input_menu: StoreInputMenu = $"Input Menu"


@onready var information: MenuPopup = $"Information"
@onready var _o439f580d: Label = $"Information/Frame/Container/Content/Body/Scroll/Info/Label"







@export var information_key: String = "TOKEN_STORE_INFO"


var key: String = ""


var currency: String = ""


var tokens: int = 0


var selected_store_element: StoreElement


var search_query: String = ""


var _o746915da: String = ""


var inventory: ContainerNode


var buys_items: bool = false


var _o7e2be842: int = -1
var _o5b28793d: int = 0






const _o2204b621: String = "TOKEN_STORE_"



const _o66c9b400: Dictionary = {"anniversarytoken": "coin_anniversary_3rd", "halloweentoken": "halloween_token_4th"}






signal tokens_changed(count: int)






func _ready() -> void :
	list_container = $"Frame/Container/Content/Shelf/Pane/Scroll/List"
	row_scene = preload("res://resources/store_element.tscn")

	super._ready()

	_o439f580d.text = information_key
	_o746915da = title_label.text


	supports_amount_buttons = true


	register_popups([information, input_menu])


	information.accepted.connect(information.close)


	_o91582b42.pressed.connect(clear_sale)
	_oa9e14f51.pressed.connect(clear_sale)
	_oca51c1cb.pressed.connect(_o1d08a5fc)



func _o420b3907(info: Dictionary) -> void :
	if not "key" in info:
		return Log.warning("No key identifier found for the token store.", "TokenStore")

	key = info.key

	if "currency" in info:
		currency = info.currency

	_o2237dde0()


	if "tokens" in info:
		set_token_count(info.tokens)

	if "items" in info:

		reset_search()

		_o513177dd(info.items)



	var buys: bool = not info.get("restricted", false) or not info.get("allowed_items", []).is_empty()


	clear_sale()

	sale_strip.visible = buys


	if buys != buys_items:
		buys_items = buys

		docking_changed.emit()


func handle_update(info: Dictionary) -> void :
	if "key" in info:
		key = info.key

	if "currency" in info:
		currency = info.currency

	if "items" in info:
		update_items(info.items)



func _o2237dde0() -> void :
	var title_key: String = _o2204b621 + currency.to_upper()


	title_label.text = title_key if tr(title_key) != title_key else _o746915da


func _o3bea4adc() -> void :
	token_amount_label.text = str(tokens)


func set_token_count(count: int) -> void :
	tokens = count
	token_amount_label.text = str(tokens)
	tokens_changed.emit(count)


func _ob2ca23ae(info: Dictionary) -> void :
	if "tokens" in info:
		set_token_count(info.tokens)



func _o513177dd(items: Array) -> void :
	set_items(items)
	_oc84975ab()



func update_items(items: Array) -> void :
	for item in items:
		var element: StoreElement = _o7e45072e(str(item.key)) as StoreElement


		if element == null:
			if item.count > 0:
				instance_row(item)

			continue


		if item.count > 0 or item.original:
			populate_row(element, item)

			continue

		rows_by_key.erase(str(item.key))
		element.queue_free()
		_o22484eb1()



func populate_row(row: Node, data: Dictionary) -> void :
	(row as StoreElement).currency = currency

	super.populate_row(row, data)


func _o4ad0108a(row_key: String) -> void :
	var element: StoreElement = _o7e45072e(row_key) as StoreElement

	if element:
		handle_store_slot_select(element)



func _oc84975ab() -> void :
	if is_empty():
		clear_selection()
		return

	var element: StoreElement = list_container.get_child(0) as StoreElement
	selected_store_element = element
	handle_store_slot_select(element)



func clear_selection() -> void :
	selected_store_element = null

	item_icon.texture = null
	item_name.text = ""
	item_description.text = ""
	item_description.hide()

	_o797df003.disabled = true




func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory



func _o67871f8a() -> bool:
	return super._o67871f8a() and buys_items






func get_input_max_count(slot: SlotElement) -> int:

	if slot.noted:
		return slot.count

	return inventory.get_count(slot.key, false)






func _ob80d8660(index: int, count: int = 1) -> void :
	Network.send(Packets.Store, Opcodes.Store.Select, {
		"storeKey_string" = key, 
		"index_short" = index, 
		"count_int" = count
	})





func handle_select(info: Dictionary) -> void :

	if info.get("key", key) != key:
		return

	var slot: SlotElement = inventory.grid.get_child(info.index) as SlotElement


	clear_sale()

	_o7e2be842 = info.index
	_o5b28793d = info.count

	_ob3ff7313.texture = slot.icon_texture.texture
	_o0fe4d4fa.text = Utils._o1d4231fd(_o5b28793d) if _o5b28793d > 1 else ""
	_o4f556d29.text = str(info.total_cost)


	if currency in _o66c9b400:
		sale_return_icon.texture = Resources.get_item_icon(_o66c9b400[currency], info.total_cost)

	_o426c8a48(slot.rarity, slot.key)

	inventory._od86fe15e(_o7e2be842, _o5b28793d)





func _o426c8a48(rarity: Modules.ItemRarity = Modules.ItemRarity.Common, item_key: String = "") -> void :
	var textures: Dictionary = Resources._oa6534d5c(rarity, item_key)

	_o91582b42.texture_normal = textures.normal
	_o91582b42.texture_hover = textures.hover
	_o91582b42.texture_pressed = textures.pressed


func clear_sale() -> void :

	if _o7e2be842 >= 0:
		inventory._oecb4c6db()

	_o7e2be842 = -1
	_o5b28793d = 0

	_ob3ff7313.texture = null
	_o0fe4d4fa.text = ""
	sale_return_icon.texture = null
	_o4f556d29.text = ""

	_o426c8a48()


func _o9f6bdf37() -> void :
	clear_sale()



func _o1d08a5fc() -> void :

	if _o7e2be842 < 0:
		return

	Network.send(Packets.Store, Opcodes.Store.Sell, {
		"key_string" = key, 
		"index_s16" = _o7e2be842, 
		"count_s32" = _o5b28793d
	})

	clear_sale()


func display() -> void :
	input_menu.close()

	open()


func close(_unused = null) -> void :
	super.close()

	selected_store_element = null

	input_menu.close()


	clear_sale()


func handle_store_slot_select(slot: StoreElement) -> void :
	selected_store_element = slot

	item_icon.texture = Resources.get_item_icon(slot.key, slot.count)

	item_name.text = slot.display_name
	item_description.text = Utils._o21becd7d(slot.description)


	item_description.visible = not item_description.text.is_empty()

	_o797df003.disabled = false


func handle_purchase_pressed() -> void :
	if selected_store_element == null:
		return


	if selected_store_element.count == 0:
		show_notification("store:ITEM_OUT_OF_STOCK")
		return

	input_menu.update(key, selected_store_element)
	input_menu.display()


func handle_info_button() -> void :
	information.open()


func handle_search_text_changed_store(new_text: String) -> void :
	var search_text: String = new_text.to_lower()

	search_query = search_text

	var shown: int = 0

	for child in list_container.get_children():
		if child.key == "":
			continue

		var display_name: String = child.display_name.to_lower()

		child.visible = child.key.to_lower().contains(search_text) or display_name.contains(search_text) or search_query == ""

		if child.visible:
			shown += 1


	search_empty.visible = shown == 0 and not search_query.is_empty() and not is_empty()



func reset_search() -> void :
	search_input.text = ""

	handle_search_text_changed_store("")
