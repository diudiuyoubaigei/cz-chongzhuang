class_name Store

extends ListInterface
















@onready var frame: NinePatchRect = $"Frame"


@onready var buttons: HBoxContainer = $"Frame/Container/Content/Store/Buttons"


@onready var list: VBoxContainer = $"Frame/Container/Content/Store/Container/Scroll/List"


@onready var _ocfce78ee: TextureButton = $"Frame/Container/Content/Store/Buttons/Item"
@onready var _oaa39bfba: TextureRect = $"Frame/Container/Content/Store/Buttons/Item/Icon"
@onready var item_select_amount: Label = $"Frame/Container/Content/Store/Buttons/Item/Amount"
@onready var _o9d18cb60: TextureRect = $"Frame/Container/Content/Store/Buttons/Return/Icon"
@onready var _o84f9b8f9: Label = $"Frame/Container/Content/Store/Buttons/Return/Amount"


@onready var _o02181303: PanelContainer = $"Frame/Container/Content/Store/Sell Note"
@onready var sell_note_label: Label = $"Frame/Container/Content/Store/Sell Note/Label"


@onready var search_input: LineEdit = $"Frame/Container/Content/Store/Search"



@onready var input_menu: StoreInputMenu = $"Input Menu"


@onready var _of9b6166c: Label = $"Frame/Container/Header/Elements/Title"


@onready var information: MenuPopup = $"Information"
@onready var _o27f1b945: PopupRow = $"Information/Frame/Container/Content/Body/Scroll/Info"


@onready var global_panel: NinePatchRect = $"Global Panel"
@onready var global_points_label: Label = $"Global Panel/Content/Points"
@onready var _o4aa335fd: Label = $"Global Panel/Content/Level"
@onready var global_progress_bar: TextureProgressBar = $"Global Panel/Content/Bar/Progress"
@onready var _oa82aea4d: VBoxContainer = $"Global Panel/Content/Contributors/Scroll/List"
@onready var no_contributors_label: Label = $"Global Panel/Content/Contributors/No Contributors"


@onready var _o5f7ed8e1: VBoxContainer = $"Global Panel/Content/Next"
@onready var _o72eca50e: Label = $"Global Panel/Content/Next/Caption"
@onready var next_icons: HFlowContainer = $"Global Panel/Content/Next/Icons"






var inventory: ContainerNode


var key: String = ""
var restricted: bool = false
var currency: String = "gold"


var search_query: String = ""


var selected_index: int = -1
var selected_count: int = -1
var _o7aae46f3: int = -1
var _o6c59188c: int = -1


var global: bool = false
var global_points: int = 0
var global_level: int = 1
var next_level_points: int = 0
var prev_level_points: int = 0
var contributors: Array = []


var _ob062bd29: float = 0.0
var _o28546e4a: float = 0.0
var _oa3fb78ae: float = 0.0
var _o38ca7483: float = 0.0


var _o480cdf19: PackedScene = preload("res://resources/event_guide/event_guide_icon.tscn")


var contributor_element: PackedScene = preload("res://resources/contributor_element.tscn")






func _ready() -> void :

	list_container = $"Frame/Container/Content/Store/Container/Scroll/List"
	row_scene = preload("res://resources/store_element.tscn")

	super._ready()

	supports_amount_buttons = true


	register_popups([information, input_menu])


	information.accepted.connect(information.close)


	_o27f1b945.align_left = true
	_o27f1b945.set_text("STORE_SELLING_INFO")


	_ob062bd29 = frame.offset_left
	_o28546e4a = frame.offset_right
	_oa3fb78ae = global_panel.offset_left
	_o38ca7483 = global_panel.offset_right




	StateHub.store.changed.connect(refresh_from_state)



func refresh_from_state() -> void :
	var state: StoreState = StateHub.store

	if not visible or state.currency != currency:
		return

	_o513177dd(state.items)

	if state.is_global:
		global_points = state.global_points
		global_level = state.global_level
		next_level_points = state.next_level_points
		prev_level_points = state.prev_level_points
		contributors = state.contributors

		_of5a5d546()


func close(_unused = null) -> void :

	reset_selected_item()

	super.close()

	input_menu.close()
	clear()


	global = false
	set_global_panel_visible(false)

	Cursor._od2ff3339()



func _o420b3907(info: Dictionary) -> void :
	key = info.key
	buttons.visible = not info.restricted
	_o02181303.visible = buttons.visible

	currency = info.currency


	var item_definition: Dictionary = Utils._o18db31c8(currency)
	var item_name = item_definition.name if "name" in item_definition else currency.capitalize()

	_of9b6166c.text = tr("CURRENCY") % [item_name]


	if info.get("restock_at", 0) > 0:
		var seconds: int = maxi(0, int(info.restock_at / 1000.0 - Time.get_unix_time_from_system()))

		_of9b6166c.text += "  " + tr("STORE_RESTOCK_IN") % [Utils._oae91a6b2(seconds)]

	global = info.global

	if global:
		set_global_panel_visible(true)

		if "global_points" in info:
			global_points = info.global_points
			global_level = info.global_level
			next_level_points = info.next_level_points
			prev_level_points = info.prev_level_points

		if "contributors" in info:
			contributors = info.contributors

		_of5a5d546()
	else:
		set_global_panel_visible(false)


	reset_search()

	_o513177dd(info.items)


	_o6d87246d()



func handle_update(info: Dictionary) -> void :

	var item_definition: Dictionary = Utils._o18db31c8(currency)
	_of9b6166c.text = tr("CURRENCY") % [item_definition.name]


	update_items(info.items)



func handle_select(info: Dictionary) -> void :

	if "key" in info and info.key != key:
		return Log.warning("Mismatch in store identifier. Cannot proceed.", "Store")


	reset_selected_item()

	var child: SlotElement = inventory.grid.get_child(info.index) as SlotElement


	selected_index = info.index
	selected_count = info.count
	_o7aae46f3 = selected_index
	_o6c59188c = selected_count


	_oaa39bfba.texture = child.icon_texture.texture


	if info.count > 1:
		item_select_amount.text = Utils._o1d4231fd(info.count)
	else:
		item_select_amount.text = ""


	_o9d18cb60.texture = Resources.get_item_icon(currency)

	_o84f9b8f9.text = str(info.total_cost)

	_oa75fbefd(info.get("held", -1), info.get("rate", -1), info.get("last_rate", -1), info.count)


	if child:
		update_slot_textures(child.rarity, child.key)


		inventory._od86fe15e(info.index, info.count)







func _oa75fbefd(held: int, rate: int, last_rate: int, count: int) -> void :

	if rate < 0:
		reset_sell_note()
		return


	if held < 0:
		sell_note_label.text = tr("STORE_SELL_RATE_FLAT") % [rate]

	elif count > 1 and last_rate == rate:
		sell_note_label.text = tr("STORE_SELL_RATE_HELD_FLOOR") % [held, count, rate]

	elif count > 1 and held == 0:
		sell_note_label.text = tr("STORE_SELL_RATE_FIRST_STACK") % [count, rate, last_rate]

	elif count > 1:
		sell_note_label.text = tr("STORE_SELL_RATE_HELD_STACK") % [held, count, rate, last_rate]

	elif held == 0:
		sell_note_label.text = tr("STORE_SELL_RATE_FIRST") % [rate]

	else:
		sell_note_label.text = tr("STORE_SELL_RATE_HELD") % [held, rate]


func reset_sell_note() -> void :
	sell_note_label.text = "STORE_SELL_HINT"


func _o9f6bdf37() -> void :

	if _o7aae46f3 < 0 or _o6c59188c < 1:
		return


	inventory._oecb4c6db()


	_o7aae46f3 = -1
	_o6c59188c = -1


	update_slot_textures()



func _o513177dd(items: Array) -> void :
	set_items(items)




func update_items(items: Array) -> void :

	for item in items:

		var element: StoreElement = _o2c2dd8ff(item.key)


		if element:

			if item.count > 0 or item.original:
				populate_row(element, item)
			else:

				rows_by_key.erase(str(item.key))
				element.queue_free()
				_o22484eb1()
		else:

			if item.count > 0:
				create_item_slot(item)


func update_slot_textures(rarity: Modules.ItemRarity = Modules.ItemRarity.Common, item_key: String = "") -> void :
	var textures: Dictionary = Resources._oa6534d5c(rarity, item_key)

	_ocfce78ee.texture_normal = textures.normal
	_ocfce78ee.texture_hover = textures.hover
	_ocfce78ee.texture_pressed = textures.pressed



func create_item_slot(info: Dictionary) -> void :
	instance_row(info)




func populate_row(row: Node, data: Dictionary) -> void :
	var element: StoreElement = row as StoreElement


	element.currency = currency
	element.update(data)


	if global and element.unlock_level > 0 and global_level < element.unlock_level:
		element.locked = true
		element.modulate = Color(0.4, 0.4, 0.4, 1.0)
		element.get_node("Container/Price").text = tr("STORE_ITEM_LOCKED") % [str(element.unlock_level)]


func _o4ad0108a(row_key: String) -> void :
	var element: StoreElement = _o2c2dd8ff(row_key)

	if element:
		handle_store_slot_select(element)



func display() -> void :

	selected_index = -1
	selected_count = -1

	input_menu.close()

	clear()


	global = false
	set_global_panel_visible(false)

	super.open()

	Cursor._od2ff3339()


func get_input_max_count(slot: SlotElement) -> int:
	if not slot.noted:
		return inventory.get_count(slot.key, false)
	return slot.count





func clear() -> void :
	inventory._oecb4c6db()

	update_slot_textures()


	selected_index = -1
	selected_count = -1

	_oaa39bfba.texture = null
	item_select_amount.text = ""

	_o9d18cb60.texture = null
	_o84f9b8f9.text = ""

	reset_sell_note()


func reset_selected_item() -> void :
	if selected_index == -1:
		return

	inventory._oecb4c6db()


func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory



func handle_store_slot_select(slot: StoreElement) -> void :

	if slot.locked:
		return


	if slot.count == 0:
		show_notification("store:ITEM_OUT_OF_STOCK")
		return

	input_menu.update(key, slot)

	input_menu.display()


func _ob80d8660(index: int, count: int = 1) -> void :
	var child: SlotElement = inventory.grid.get_child(index) as SlotElement


	if not child or child.is_empty() or child.is_locked():
		return

	Network.send(Packets.Store, Opcodes.Store.Select, {
		"storeKey_string" = key, 
		"index_short" = index, 
		"count_int" = count
	})


func set_global_panel_visible(show_panel: bool) -> void :
	global_panel.visible = show_panel

	var shift: float = 40.0 if show_panel else 0.0

	frame.offset_left = _ob062bd29 + shift
	frame.offset_right = _o28546e4a + shift
	global_panel.offset_left = _oa3fb78ae + shift
	global_panel.offset_right = _o38ca7483 + shift



	supports_large_scale = not show_panel


	if not visible:
		return



	if not get_tree().process_frame.is_connected(_o4d9e0e8c):
		get_tree().process_frame.connect(_o4d9e0e8c, CONNECT_ONE_SHOT)






func _o4d9e0e8c() -> void :


	handle_gui_scale_changed()

	docking_changed.emit()


func _o2c2dd8ff(item_key: String) -> StoreElement:
	return _o7e45072e(item_key) as StoreElement



func handle_sell_button_pressed(_new_text: String = "") -> void :

	if selected_index == -1 or selected_count == -1 or _oaa39bfba.texture == null or _o9d18cb60.texture == null:
		return

	Network.send(Packets.Store, Opcodes.Store.Sell, {
		"key_string" = key, 
		"index_s16" = selected_index, 
		"count_s32" = selected_count
	})


	reset_selected_item()


	_oaa39bfba.texture = null
	item_select_amount.text = ""
	_o9d18cb60.texture = null
	_o84f9b8f9.text = ""

	selected_index = -1
	selected_count = -1


	update_slot_textures()

	reset_sell_note()


func handle_info_button() -> void :
	information.open()


func handle_search_text_changed_store(new_text: String) -> void :
	var search_text: String = new_text.to_lower()

	search_query = search_text

	for child in list.get_children():

		if child.key == "":
			continue

		var item_name: String = child.display_name.to_lower()


		child.visible = child.key.to_lower().contains(search_text) or item_name.contains(search_text) or search_query == ""



func reset_search() -> void :
	search_input.text = ""

	handle_search_text_changed_store("")



func _o56995e5a(info: Dictionary) -> void :


	if not global:
		return


	if info.get("key", key) != key:
		return

	if "global_points" in info:
		global_points = info.global_points

	if "global_level" in info:
		global_level = info.global_level

	if "next_level_points" in info:
		next_level_points = info.next_level_points

	if "prev_level_points" in info:
		prev_level_points = info.prev_level_points

	if "contributors" in info:
		contributors = info.contributors

	_of5a5d546()
	_o6d87246d()


func _of5a5d546() -> void :

	if next_level_points > 0:
		global_points_label.text = tr("STORE_GLOBAL_POINTS") % [Utils._odaa9ab7d(global_points) + " / " + Utils._odaa9ab7d(next_level_points)]
	else:
		global_points_label.text = tr("STORE_GLOBAL_POINTS") % [Utils._odaa9ab7d(global_points)]
	_o4aa335fd.text = _o3e5fe99e(global_level)


	if next_level_points > 0 and prev_level_points >= 0:
		global_progress_bar.min_value = prev_level_points
		global_progress_bar.max_value = next_level_points
		global_progress_bar.value = global_points
	else:
		global_progress_bar.value = global_progress_bar.max_value

	_oa2f39ade()
	_o851b030f()





func _o3e5fe99e(level: int) -> String:
	var name_key: String = EventGuide._o22c672cc % [key.to_upper(), level]
	var tier_name: String = tr(name_key)


	if tier_name == name_key:
		return tr("STORE_GLOBAL_LEVEL") % [str(level)]

	return tr("STORE_GLOBAL_TIER").replace("{{level}}", str(level)).replace("{{name}}", tier_name)



func _o851b030f() -> void :
	for child in next_icons.get_children():
		next_icons.remove_child(child)
		child.queue_free()

	for child in list.get_children():

		if not child is StoreElement or child.key.is_empty() or child.unlock_level != global_level + 1:
			continue

		var element: Tooltip = _o480cdf19.instantiate() as Tooltip
		var definition: Dictionary = Utils._o18db31c8(child.key)

		next_icons.add_child(element)

		element.text = str(definition.get("name", child.key))
		element.get_node("Slot").texture = Resources._o2f5f2a1b(int(definition.get("rarity", Modules.ItemRarity.Common)), child.key)
		element.get_node("Slot/Icon").texture = Resources.get_item_icon(child.key)

	_o72eca50e.text = tr("STORE_GLOBAL_NEXT").replace("{{level}}", _o3e5fe99e(global_level + 1))
	_o5f7ed8e1.visible = next_icons.get_child_count() > 0


func _oa2f39ade() -> void :

	for child in _oa82aea4d.get_children():
		child.queue_free()


	if contributors.size() == 0:
		no_contributors_label.show()
		return

	no_contributors_label.hide()


	for i in range(contributors.size()):
		var element: ContributorElement = contributor_element.instantiate() as ContributorElement

		_oa82aea4d.add_child(element)

		element.update(contributors[i].name, contributors[i].count, i + 1)


func _o6d87246d() -> void :
	if not global:
		return

	for child in list.get_children():
		if child is StoreElement:
			child.locked = child.unlock_level > 0 and global_level < child.unlock_level
			child.currency = currency
			child.update({
				"key": child.key, 
				"count": child.count, 
				"price": child.price, 
				"unlock_level": child.unlock_level
			})


	_o851b030f()
