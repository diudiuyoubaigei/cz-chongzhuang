class_name CosmeticBank

extends CatalogNode








@onready var categories: VBoxContainer = $"Frame/Container/Content/Catalog Pane/Scroll/List"



@onready var loading_label: Label = $"Frame/Loading"


@onready var content: VBoxContainer = $"Frame/Container"


@onready var input: AmountPopup = $"Frame/Input Menu"


@onready var search: LineEdit = $"Frame/Container/Content/Toolbar/Search"


@onready var search_empty: Label = $"Frame/Container/Content/Catalog Pane/Search Empty"


@onready var scroll: ScrollContainer = $"Frame/Container/Content/Catalog Pane/Scroll"


@onready var nightcap_confirm: NightcapConfirm = $"Frame/Nightcap Confirm"






var _ob3942f69: bool = false


var pending_category: String = ""






const _o61ee59d9: String = "nightcaps"






func _ready() -> void :
	supports_amount_buttons = true
	_o30384def = true


	categories_container = categories
	input_menu = input
	search_input = search
	search_empty_label = search_empty


	register_popups([input, nightcap_confirm])


	_o068b0d11[nightcap_confirm] = nightcap_confirm.buttons.accept_button


	input.set_title("INPUT_AMOUNT")


	input.accepted.connect(handle_accept_pressed)

	nightcap_confirm.accepted.connect(_o9bcd20c1)


func get_container_type() -> int:
	return Modules.ContainerType.CosmeticBank


func display() -> void :

	set_loading(true)


	if not _ob3942f69:
		initialize("cosmetic_bank")
		_ob3942f69 = true
	else:

		show_pending_category.call_deferred()

	super.open()



static func _o74148ee5() -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Open, {
		"type_byte" = Modules.ContainerType.CosmeticBank
	})




func _o0950df56(category: String) -> void :
	pending_category = category

	_o74148ee5()


func show_pending_category() -> void :
	var category: String = pending_category

	pending_category = ""


	if category.is_empty():
		return

	for section in categories.get_children():
		if section.get_meta("category_key", "") == category:
			scroll.scroll_vertical = int(section.position.y)
			return




func handle_slot_pressed(item_key: String) -> void :

	if _o673ff695(item_key) and ownership.get(item_key, 0) > 0:
		nightcap_confirm._oabc4109e(item_key, item_key == _o26d6ec94())
		return

	super.handle_slot_pressed(item_key)




func _o673ff695(item_key: String) -> bool:
	var category: Dictionary = catalog_definition.get("categories", {}).get(_o61ee59d9, {})

	if item_key in category.get("items", []):
		return true

	for subcategory in category.get("subcategories", {}).values():
		if item_key in subcategory.get("items", []):
			return true

	return false


func _o26d6ec94() -> String:
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return ""

	return game.player._o226a8a1d()




func wear_nightcap(item_key: String) -> void :
	Network.send(Packets.Appearance, Opcodes.Appearance.Nightcap, {
		"key_string": item_key
	})


func _o9bcd20c1() -> void :
	nightcap_confirm.close()


	if not nightcap_confirm.worn:
		wear_nightcap(nightcap_confirm.key)





func _ob4169e0e() -> void :
	super._ob4169e0e()


	if loading_label.visible:
		content.modulate = _o8efdd8d0


func close(_unused = null) -> void :
	input.close()
	nightcap_confirm.close()

	super.close()


func _of1748c7c(new_ownership: Dictionary) -> void :
	super._of1748c7c(new_ownership)


	if not is_building:
		set_loading(false)


func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory


func _ob80d8660(index: int, count: int = 1) -> void :
	var slot: SlotElement = inventory.grid.get_child(index) as SlotElement

	if not slot or slot.is_empty():
		return

	deposit_from_inventory(index, count)


func _odbe691c2() -> void :
	if loading_label and _o3d6dfd11 > 0:
		var slots_created: int = _o3d6dfd11 - build_queue.size()
		var percent: int = floori(float(slots_created) / float(_o3d6dfd11) * 100.0)
		loading_label.text = tr("COSMETIC_BANK_LOADING_PROGRESS") % percent


func _o2fcf99ca() -> void :
	super._o2fcf99ca()

	set_loading(false)

	var slot: CatalogSlotElement = _oa59251e5()


	if slot:
		focus_entry = slot

	show_pending_category.call_deferred()




func set_loading(loading: bool) -> void :

	if loading:
		loading_label.text = tr("COSMETIC_BANK_LOADING")

	loading_label.visible = loading
	content.modulate = _o8efdd8d0 if loading else _o6a98f8eb


func close_bank() -> void :
	clear_search()

	close()


func clear_search() -> void :
	if search_input and search_input.text != "":

		search_input.text_changed.disconnect(handle_search_text_changed)
		search_input.text = ""
		search_query = ""
		search_input.text_changed.connect(handle_search_text_changed)


		_o3139928d(false)


func handle_note_pressed() -> void :
	note_enabled = !note_enabled


func _o5cacb5b5() -> void :

	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Deposit, {
		"type_byte": get_container_type(), 
		"slot_short": -1, 
		"lockedSlots_short_array": inventory.get_locked_slots()
	})
