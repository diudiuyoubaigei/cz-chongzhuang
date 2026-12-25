class_name TrophyStore

extends ListInterface





























@onready var tokens_label: Label = $"Frame/Container/Header/Elements/Tokens"




@onready var _o5e08931c: Label = $"Frame/Container/Content/Catch/Caption/Label"


@onready var catch_container: VBoxContainer = $"Frame/Container/Content/Catch/Pane/Scroll/List"
@onready var _o017d1bf7: Label = $"Frame/Container/Content/Catch/Pane/Empty"


@onready var _o372301ea: Label = $"Frame/Container/Content/Catch/Ledger/List/Chosen/Value"
@onready var _oad6276ee: HBoxContainer = $"Frame/Container/Content/Catch/Ledger/List/Bonus"
@onready var _od67df8f8: Label = $"Frame/Container/Content/Catch/Ledger/List/Bonus/Label"
@onready var _o92da2c0b: Label = $"Frame/Container/Content/Catch/Ledger/List/Bonus/Value"
@onready var _oa78d931a: Label = $"Frame/Container/Content/Catch/Ledger/List/Total/Value"


@onready var _ob06a0323: Button = $"Frame/Container/Content/Catch/Actions/Select All"


@onready var _oe414fc8b: Button = $"Frame/Container/Content/Catch/Actions/Weigh In"




@onready var search_input: LineEdit = $"Frame/Container/Content/Shelf/Search"


@onready var _o9b9233b8: Label = $"Frame/Container/Content/Shelf/Pane/Empty"


@onready var item_description: Label = $"Frame/Container/Content/Shelf/Detail/Description"


@onready var _o797df003: Button = $"Frame/Container/Content/Shelf/Buy"




@onready var input_menu: StoreInputMenu = $"Input Menu"


@onready var _o707b4945: MenuPopup = $"Sell Confirm"
@onready var _oa4ea0e53: Label = $"Sell Confirm/Frame/Container/Content/Body/Info/Label"



@onready var _o1606a6b0: PopupButtons = $"Sell Confirm/Frame/Container/Content/Body/Buttons"


@onready var information: MenuPopup = $"Information"
@onready var _o439f580d: Label = $"Information/Frame/Container/Content/Body/Scroll/Info/Label"






var key: String = ""


var currency: String = ""


var tokens: int = 0


var _oc0ee5775: int = 0


var selected_element: StoreElement


var _od46b0a1b: PackedScene = preload("res://resources/trophy_element.tscn")


var bonus_tween: Tween
var tokens_tween: Tween







const _o7202227c: Color = Color(1.4, 1.4, 1.4, 1)
const _o803ba727: float = 0.08
const _od853226c: float = 0.34








func _ready() -> void :
	row_scene = preload("res://resources/store_element.tscn")

	super._ready()

	for child in list_container.get_children():
		child.queue_free()

	NetEvents.fishing_received.connect(_o53175e65)

	_o439f580d.text = "TROPHY_STORE_INFO"


	back_overlays = [_o707b4945]


	register_popups([information, _o707b4945, input_menu])


	information.accepted.connect(information.close)

	_o707b4945.set_title("TROPHY_STORE")
	_o1606a6b0._o1c05e338("CONFIRM", "CANCEL")
	_o707b4945.accepted.connect(_o9d2a4a97)



	set_token_count(tokens)
	_o4e079a57()
	refresh_ledger()





func _o420b3907(info: Dictionary) -> void :
	if not "key" in info:
		return Log.warning("No key identifier found for the trophy store.", "TrophyStore")

	key = info.key

	if "currency" in info:
		currency = info.currency

	if "tokens" in info:
		set_token_count(info.tokens)

	if "items" in info:
		set_items(info.items)


		reset_search()
		select_first()

	_o145700f3()





func handle_update(info: Dictionary) -> void :
	if "currency" in info:
		currency = info.currency

	if not "items" in info:
		return

	for item in info.items:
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


	handle_search_text_changed(search_input.text)


	if selected_element == null or not is_instance_valid(selected_element):
		select_first()




func _ob2ca23ae(info: Dictionary) -> void :
	if "tokens" in info:
		set_token_count(info.tokens)








func _o53175e65(info: Dictionary) -> void :
	if info.opcode != Opcodes.Fishing.Trophies:
		return

	_o0701d1a0(info.offers)



func _o145700f3() -> void :
	Network.send(Packets.Fishing, Opcodes.Fishing.Survey, {})




func _o0701d1a0(offers: Array) -> void :
	for child in catch_container.get_children():
		catch_container.remove_child(child)
		child.queue_free()

	for offer in offers:
		var row: TrophyElement = _od46b0a1b.instantiate() as TrophyElement

		catch_container.add_child(row)

		row.populate(offer)
		row.toggled.connect(_oe158e0af)


	_oc0ee5775 = 0



	UIManager._o951c474d(catch_container, _ob06a0323, [_ob06a0323, _oe414fc8b])
	UIManager._ocede837d(self)

	refresh_ledger()




func set_token_count(count: int) -> void :
	var moved: bool = count != tokens

	tokens = count
	tokens_label.text = tr("TROPHY_STORE_TOKENS") % Utils._obad342f3(tokens)



	if moved:
		tokens_tween = pulse(tokens_label, tokens_tween)






func populate_row(row: Node, data: Dictionary) -> void :
	(row as StoreElement).currency = currency

	super.populate_row(row, data)




func _o4ad0108a(row_key: String) -> void :
	var element: StoreElement = _o7e45072e(row_key) as StoreElement

	if element:
		select(element)




func select_first() -> void :
	for child in list_container.get_children():
		var row: StoreElement = child as StoreElement

		if row == null or row.key == "" or not row.visible:
			continue

		select(row)
		return

	selected_element = null

	_o4e079a57()




func select(element: StoreElement) -> void :
	selected_element = element

	_o4e079a57()


func _o4e079a57() -> void :
	if selected_element == null or not is_instance_valid(selected_element):
		item_description.text = "TROPHY_STORE_HINT"
		_o797df003.disabled = true
		return

	item_description.text = Utils._o21becd7d(selected_element.description)


	_o797df003.disabled = selected_element.count == 0






func refresh_ledger() -> void :
	var rows: Array[TrophyElement] = _o05fc90e2()
	var chosen: Array[TrophyElement] = _o40d45fcb()
	var filled: bool = not rows.is_empty() and chosen.size() == rows.size()
	var species: int = _o3ea64134(chosen)
	var base: int = get_total(chosen)
	var bonus: int = _o2fe8dfd9(base, species)

	_o372301ea.text = "%d/%d" % [chosen.size(), rows.size()]
	_oa78d931a.text = Utils._obad342f3(base + bonus)


	_oad6276ee.visible = bonus > 0
	_od67df8f8.text = tr("TROPHY_STORE_BONUS") % species
	_o92da2c0b.text = "+" + Utils._obad342f3(bonus)


	if species > _oc0ee5775 and bonus > 0:
		bonus_tween = pulse(_oad6276ee, bonus_tween)

	_oc0ee5775 = species


	_oe414fc8b.disabled = chosen.is_empty()


	_ob06a0323.disabled = rows.is_empty()
	_ob06a0323.text = "TROPHY_STORE_SELECT_NONE" if filled else "TROPHY_STORE_SELECT_ALL"

	_o017d1bf7.visible = rows.is_empty()






func pulse(control: Control, running: Tween) -> Tween:
	if running and running.is_valid():
		running.kill()

	control.modulate = Color.WHITE


	if not is_visible_in_tree():
		return null

	var tween: Tween = create_tween()

	tween.tween_property(control, "modulate", _o7202227c, _o803ba727)
	tween.tween_property(control, "modulate", Color.WHITE, _od853226c)

	return tween




func _o05fc90e2() -> Array[TrophyElement]:
	var rows: Array[TrophyElement] = []

	for child in catch_container.get_children():
		var row: TrophyElement = child as TrophyElement

		if row:
			rows.append(row)

	return rows


func _o40d45fcb() -> Array[TrophyElement]:
	var chosen: Array[TrophyElement] = []

	for row in _o05fc90e2():
		if row.button_pressed:
			chosen.append(row)

	return chosen





func get_total(rows: Array[TrophyElement]) -> int:
	var total: int = 0

	for row in rows:
		total += row.tokens

	return total






func _o3ea64134(rows: Array[TrophyElement]) -> int:
	var species: Dictionary = {}

	for row in rows:
		if row.mine:
			species[row.key] = true

	return species.size()







func _o2fe8dfd9(base: int, species: int) -> int:
	if species < 2:
		return 0

	var rate: float = minf(FishingConstants._oa3c1768d, (species - 1) * FishingConstants._o31d231a9)

	return int(floorf(base * rate))




func _oe158e0af(_pressed: bool) -> void :
	refresh_ledger()


func handle_select_all_pressed() -> void :
	var rows: Array[TrophyElement] = _o05fc90e2()
	var chosen: bool = _o40d45fcb().size() < rows.size()



	for row in rows:
		row.set_pressed_no_signal(chosen)

	refresh_ledger()


func handle_buy_pressed() -> void :
	if selected_element == null:
		return


	if selected_element.count == 0:
		show_notification("store:ITEM_OUT_OF_STOCK")
		return

	input_menu.update(key, selected_element)
	input_menu.display()


func handle_weigh_pressed() -> void :
	var chosen: Array[TrophyElement] = _o40d45fcb()

	if chosen.is_empty():
		return

	var base: int = get_total(chosen)
	var total: int = base + _o2fe8dfd9(base, _o3ea64134(chosen))

	_oa4ea0e53.text = tr("TROPHY_STORE_SELL_PROMPT") % [chosen.size(), Utils._obad342f3(total)]

	_o707b4945.open()





func _o9d2a4a97() -> void :
	var slots: Array[int] = []

	for row in _o40d45fcb():
		slots.append(row.slot)

	_o707b4945.close()

	if slots.is_empty():
		return



	var data: Dictionary = {"count_byte": slots.size()}

	for index in slots.size():
		data["slot_%d_short" % index] = slots[index]

	Network.send(Packets.Fishing, Opcodes.Fishing.Trophies, data)


func handle_info_button() -> void :
	information.open()





func handle_search_text_changed(new_text: String) -> void :
	var query: String = new_text.to_lower()
	var matched: int = 0

	for child in list_container.get_children():
		var row: StoreElement = child as StoreElement

		if row == null or row.key == "":
			continue

		row.visible = query == "" or row.key.to_lower().contains(query) or row.display_name.to_lower().contains(query)

		if row.visible:
			matched += 1

	_o9b9233b8.text = "TROPHY_STORE_EMPTY" if query == "" else "TROPHY_STORE_NO_MATCH"
	_o9b9233b8.visible = matched == 0



func reset_search() -> void :
	search_input.text = ""

	handle_search_text_changed("")


func display() -> void :
	input_menu.close()
	_o707b4945.close()

	super.open()



func close(_unused = null) -> void :
	super.close()

	input_menu.close()
	_o707b4945.close()

	selected_element = null


func _exit_tree() -> void :
	if NetEvents.fishing_received.is_connected(_o53175e65):
		NetEvents.fishing_received.disconnect(_o53175e65)
