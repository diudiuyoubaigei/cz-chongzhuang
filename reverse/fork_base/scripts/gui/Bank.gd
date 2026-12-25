class_name Bank

extends ContainerNode


















@onready var frame: NinePatchRect = $"Container"


@onready var tabs: GridContainer = $"Container/Bank/Tabs"


@onready var search: LineEdit = $"Container/Bank/Header/Search"


@onready var _o13e17119: Label = $"Container/Bank/Header/Counter/Current"
@onready var _o7048d6be: Label = $"Container/Bank/Header/Counter/Total"


@onready var _oae1db297: TextureButton = $"Container/Bank/Header/Note"


@onready var swap_button: TextureButton = $"Container/Bank/Header/Swap"
@onready var insert_button: TextureButton = $"Container/Bank/Header/Insert"


@onready var store_button: TextureButton = $"Container/Store Button"


@onready var _o86211c13: Control = $"Container/Store Button/Tooltip"
@onready var _odc77d58b: VBoxContainer = $"Container/Store Button/Tooltip/Container"
@onready var _oc5e66f02: RichTextLabel = $"Container/Store Button/Tooltip/Container/Label"


@onready var input_menu: AmountPopup = $"Container/Input Menu"


@onready var membership_label: Label = $"Container/Bank/Membership"


@onready var tab_hint: Label = $"Container/Bank/Tab Hint"


@onready var loading: Label = $"Loading"


@onready var information_menu: MenuPopup = $"Information Popup"
@onready var _o2b002f2b: MenuPopup = $"Purchase Slots Popup"



@onready var purchase_slots_full_notice: PanelContainer = $"Purchase Slots Popup/Frame/Container/Content/Body/Full"


@onready var _o08a93759: VBoxContainer = $"Purchase Slots Popup/Frame/Container/Content/Body/Costs"


@onready var _o8b1a9b87: Label = $"Purchase Slots Popup/Frame/Container/Content/Body/Costs/Gold/Row/Label"
@onready var _o172805b0: Label = $"Purchase Slots Popup/Frame/Container/Content/Body/Costs/Token/Row/Label"


@onready var _o84f0c58f: Button = $"Purchase Slots Popup/Frame/Container/Content/Body/Costs/Gold/Row/Button"
@onready var _o50c1e6d2: Button = $"Purchase Slots Popup/Frame/Container/Content/Body/Costs/Token/Row/Button"


@onready var _o103bb087: VBoxContainer = $"Container/Bank/Frame/Scroll/Content/Search Sections"



@onready var sort_menu: MenuPopup = $"Sort Popup"
@onready var _o0085be03: HBoxContainer = $"Sort Popup/Frame/Container/Content/Body/Name/Row"
@onready var _oa684f714: HBoxContainer = $"Sort Popup/Frame/Container/Content/Body/Amount/Row"
@onready var _o405a50a3: HBoxContainer = $"Sort Popup/Frame/Container/Content/Body/Rarity/Row"
@onready var _o80289850: HBoxContainer = $"Sort Popup/Frame/Container/Content/Body/Type/Row"






var tab_button: PackedScene = preload("res://resources/tab_button.tscn")


var _oc96a3bd2: PackedScene = preload("res://resources/catalog_separator.tscn")


var search_tab_sections: Dictionary = {}


var inventory: ContainerNode



var total_size: int = 0


var loaded: bool = false



var bank_items: Array = []


var display_indices: Array[int] = []



var pool: Array = []


var _odbb2e62f: Dictionary = {}



var revision_to_node: Dictionary = {}


var render_free_nodes: Array = []



var _o65fbf7e2: Dictionary = {}


var item_count: int = 0


var build_queue: Array = []
var build_cursor: int = 0
var _o9b3a8c5d: bool = false


var render_cursor: int = 0
var _o4d9480b1: bool = false



var _o4c2f3bb2: int = 0






var build_pass_set_item_usec: int = 0




var _oc840e7f1: int = 0
var render_pass_reused_count: int = 0
var _o5790f54d: int = 0



var _o0825ce2f: int = 0


var _oc7dd44f0: int = 4


var tabs_queued: bool = false


var tab_hint_timer: float = 0.0


var _od8078dc3: int = -1



var _oadfa53e6: String = ""



var model_revision: int = 0


var selected_from_container: Modules.ContainerType
var _o2e15eb83: int
var _o0b961161: Modules.ContainerType


var _o64e4b185: int = 0
var _o7ee056b5: float = 0.0
var _o01e66b22: float = 0.12
var _o97658b4d: int = 9


var easter_egg_timer: float = 0.0
var _o388975dd: float = 0.0
var easter_egg_showing: bool = false


var _o2235a6ef: Array[String] = [
	"BANK_EASTER_EGG_1", 
	"BANK_EASTER_EGG_2", 
	"BANK_EASTER_EGG_3", 
	"BANK_EASTER_EGG_4", 
	"BANK_EASTER_EGG_5"
]






const _o84fa843f: float = 1000.0



const _obc4d3b3b: int = 6000


const _o962570e0: String = "bank:bag"
const _oebdcd73d: String = "bank:slots"


const _o3bfa2378: String = "bank:deposited"
const _o32ac24b5: String = "bank:withdrawn"






signal store_button_pressed






func _ready() -> void :


	queue_loading = false

	container_type = Modules.ContainerType.Bank

	supports_amount_buttons = true
	_o30384def = true

	grid = $"Container/Bank/Frame/Scroll/Content/Grid"
	scroll = $"Container/Bank/Frame/Scroll"


	swap_button.pressed.connect(_o48058e83)
	insert_button.pressed.connect(_o30bd0ced)

	store_button.pressed.connect(_od0f1649a)


	membership_label.text = tr("misc:BANK_MEMBERSHIP_UNLOCK_TABS")
	tab_hint.text = tr("misc:BANK_TAB_ADD_HINT")


	register_popups([information_menu, _o2b002f2b, sort_menu, input_menu])

	LessonTargets.register(_oebdcd73d, scroll)



	LessonTargets._o7ff80223(frame)
	LessonTargets._o7ff80223($"Container/Close Button" as Control)

	_o3ae10007()








func _o3ae10007() -> void :

	information_menu.accepted.connect(handle_purchase_slots_pressed)


	input_menu.accepted.connect(handle_accept_pressed)

	_o84f0c58f.pressed.connect(_o8472229b)
	_o50c1e6d2.pressed.connect(handle_purchase_slots)


	var sort_rows: Array = [
		[_o0085be03, Modules.ContainerSortType.Name], 
		[_oa684f714, Modules.ContainerSortType.Amount], 
		[_o405a50a3, Modules.ContainerSortType.Rarity], 
		[_o80289850, Modules.ContainerSortType.Type]
	]

	for row in sort_rows:
		var container: HBoxContainer = row[0]

		container.get_node("Up").pressed.connect(_of8f96ce8.bind(row[1], true))
		container.get_node("Down").pressed.connect(_of8f96ce8.bind(row[1], false))





func load(bank_size: int, tab_count: int) -> void :
	total_size = bank_size
	_o7048d6be.text = str(bank_size)

	_oc7dd44f0 = tab_count
	tabs_queued = true

	if loaded:
		return

	loaded = true


func display() -> void :
	search_query = ""
	search.text = ""

	input_menu.close()
	sort_menu.close()
	reset_easter_egg()


	_ob4169e0e()

	reset_scroll()

	super.open()


	rebuild_display_list()


func close(_unused = null) -> void :
	if not visible:
		return

	input_menu.close()
	information_menu.close()
	_o2b002f2b.close()
	sort_menu.close()

	reset_easter_egg()
	reset_scroll()

	super.close()






func get_entry(index: int) -> Variant:
	if index < 0 or index >= bank_items.size():
		return null

	return bank_items[index]



func ensure_items_size(index: int) -> void :
	while bank_items.size() <= index:
		bank_items.append(null)





func _of60c6d21(index: int, info: Dictionary) -> void :
	ensure_items_size(index)

	var was_filled: bool = bank_items[index] != null
	var key: String = String(info.key) if "key" in info else ""


	if key == "" or (("count" in info) and int(info.count) == -1):
		bank_items[index] = null

		if was_filled:
			item_count -= 1

		_o13e17119.text = str(item_count)
		return

	var noted: bool = key.contains("_noted")

	if noted:
		key = key.replace("_noted", "")

	var definition: Dictionary = Utils._o18db31c8(key)

	model_revision += 1

	bank_items[index] = {
		"index": index, 
		"key": key, 
		"count": int(info.count) if "count" in info else 1, 
		"enchantments": info.enchantments if "enchantments" in info else {}, 
		"trophy": info.get("trophy", {}), 
		"pet_stamp": info.get("pet_stamp", {}), 
		"gift": info.get("gift", {}), 
		"noted": noted, 
		"locked": info.locked if "locked" in info else false, 
		"tab": int(info.tab) if "tab" in info else 0, 
		"durability": int(info.durability) if "durability" in info else -1, 
		"inventory_index": int(info.inventory_index) if "inventory_index" in info else -1, 
		"display_name": String(definition.name) if "name" in definition else "", 
		"revision": model_revision
	}

	if not was_filled:
		item_count += 1

	_o13e17119.text = str(item_count)




func _obb391281(slots: Array) -> void :

	last_select_index = -1


	if slots.size() > 0 and typeof(slots[0]) == TYPE_INT and int(slots[0]) == -1:
		return

	_o16feef2a = true



	bank_items.clear()
	item_count = 0

	build_queue = slots
	build_cursor = 0
	_o9b3a8c5d = true


	_o4c2f3bb2 = Time.get_ticks_usec()
	Log.debug("batch queued: %d slots" % slots.size(), "Bank")




func set_slot(info: Dictionary, _slot: SlotElement = null) -> void :

	last_select_index = -1

	if not "index" in info:
		return


	if not _o16feef2a:
		queued_slots[int(info.index)] = info
		return

	_of60c6d21(int(info.index), info)
	Log.debug("set_slot index=%d key=%s" % [int(info.index), String(info.key) if "key" in info else "<empty>"], "Bank")

	_ofa78137a()






func shift_slot(from_index: int, to_index: int) -> void :
	if from_index < 0 or (total_size > 0 and from_index >= total_size):
		return



	ensure_items_size(from_index)

	var clamped_to: int = clampi(to_index, 0, bank_items.size() - 1)


	var entry = bank_items[from_index]

	bank_items.remove_at(from_index)
	bank_items.insert(clamped_to, entry)


	var lo: int = mini(from_index, clamped_to)
	var hi: int = maxi(from_index, clamped_to)

	for i in range(lo, hi + 1):
		if bank_items[i] != null:
			bank_items[i].index = i

	Log.debug("shift %d -> %d" % [from_index, clamped_to], "Bank")

	_ofa78137a()


func clear() -> void :
	Log.debug("clear", "Bank")

	bank_items.clear()
	display_indices.clear()
	item_count = 0
	_odbb2e62f.clear()


	_o9b3a8c5d = false
	build_queue = []
	_o4d9480b1 = false

	for node in pool:
		if is_instance_valid(node):
			node._o68835b94()
			node.set_meta("bound_revision", -1)

	revision_to_node.clear()
	render_free_nodes.clear()
	_o65fbf7e2.clear()


	_o2dbefefc()

	_o13e17119.text = "0"
	tabs_queued = true
	_od8078dc3 = -1
	_oadfa53e6 = ""



func _o51ebb4f5() -> void :
	for node in pool:
		if is_instance_valid(node):
			node._o1f151afe()





func get_count(key: String, noted = false) -> int:
	var resolved_key: String = key.replace("_noted", "") if key.ends_with("_noted") else key
	var total: int = 0

	for entry in bank_items:
		if entry != null and entry.key == resolved_key and entry.noted == noted:
			total += entry.count

	return total





func _of080ff9c(key: String, count: int) -> bool:
	for entry in bank_items:
		if entry != null and entry.key == key and entry.count >= count and not entry.noted:
			return true

	return false


func _ofa78137a() -> void :
	tabs_queued = true
	rebuild_display_list()






func rebuild_display_list() -> void :
	display_indices.clear()

	var searching: bool = search_query != ""

	for i in range(bank_items.size()):
		var entry = bank_items[i]

		if entry == null:
			continue


		if not searching and entry.tab != selected_tab:
			continue


		if searching:
			var name_lower: String = String(entry.display_name).to_lower()

			if not (entry.key.contains(search_query) or name_lower.contains(search_query)):
				continue

		display_indices.append(i)


	if searching:
		display_indices.sort_custom( func(a: int, b: int) -> bool:
			if bank_items[a].tab != bank_items[b].tab:
				return bank_items[a].tab < bank_items[b].tab
			return a < b)

	_o3bf01e93(searching)
	_o26367e2f()




func _o3bf01e93(searching: bool) -> void :
	grid.visible = not searching
	_o103bb087.visible = searching

	if not searching:
		return


	var matched_tabs: Dictionary = {}

	for index in display_indices:
		matched_tabs[bank_items[index].tab] = true


	var first_items: Dictionary = _o47928542()


	for tab in matched_tabs:
		var section: Dictionary = _o1dcecf3f(tab)

		section.container.visible = true
		_o10ec12aa(section, tab, first_items)


	for tab in search_tab_sections:
		if tab not in matched_tabs:
			search_tab_sections[tab].container.visible = false





func _o1dcecf3f(tab: int) -> Dictionary:
	if tab in search_tab_sections:
		return search_tab_sections[tab]

	var container: VBoxContainer = VBoxContainer.new()
	container.name = "Section" + str(tab)



	var header: HBoxContainer = HBoxContainer.new()
	header.alignment = BoxContainer.ALIGNMENT_CENTER
	header.add_theme_constant_override("separation", 6)

	var icon: TextureRect = TextureRect.new()
	icon.custom_minimum_size = Vector2(26, 26)
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED

	var number: Label = _obca2f3dc(tr("misc:BANK_SEARCH_TAB_HEADER") % (tab + 1))

	header.add_child(_obca2f3dc("--"))
	header.add_child(icon)
	header.add_child(number)
	header.add_child(_obca2f3dc("--"))

	container.add_child(header)
	container.add_child(_oc96a3bd2.instantiate())


	var tab_grid: GridContainer = GridContainer.new()
	tab_grid.columns = grid.columns
	tab_grid.size_flags_horizontal = grid.size_flags_horizontal
	tab_grid.add_theme_constant_override("h_separation", 2)
	tab_grid.add_theme_constant_override("v_separation", 5)

	container.add_child(tab_grid)
	_o103bb087.add_child(container)


	var insert_index: int = 0

	for existing_tab in search_tab_sections:
		if existing_tab < tab:
			insert_index += 1

	_o103bb087.move_child(container, insert_index)

	search_tab_sections[tab] = {container = container, icon = icon, number = number, grid = tab_grid}

	return search_tab_sections[tab]




func _obca2f3dc(text: String) -> Label:
	var label: Label = Label.new()

	label.text = text
	label.theme_type_variation = TextConstants._o42b64c5a
	label.add_theme_constant_override("line_spacing", 0)

	return label






func _o10ec12aa(section: Dictionary, tab: int, first_items: Dictionary) -> void :
	var texture: Texture2D = null

	if tab in first_items:
		texture = Resources.get_item_icon(first_items[tab].key, first_items[tab].count)

	section.icon.texture = texture
	section.icon.visible = texture != null
	section.number.visible = texture == null



func process_build() -> void :
	var budget_end: int = Time.get_ticks_usec() + _obc4d3b3b



	if build_cursor == 0:
		build_pass_set_item_usec = 0

	while build_cursor < build_queue.size() and Time.get_ticks_usec() < budget_end:
		var entry = build_queue[build_cursor]

		if typeof(entry) == TYPE_DICTIONARY and "index" in entry:
			var set_item_start_usec: int = Time.get_ticks_usec()

			_of60c6d21(int(entry.index), entry)

			build_pass_set_item_usec += Time.get_ticks_usec() - set_item_start_usec

		build_cursor += 1


	if build_cursor < build_queue.size():
		return


	_o9b3a8c5d = false
	build_queue = []

	for queued_index in queued_slots:
		var set_item_start_usec: int = Time.get_ticks_usec()

		_of60c6d21(int(queued_index), queued_slots[queued_index])

		build_pass_set_item_usec += Time.get_ticks_usec() - set_item_start_usec

	queued_slots.clear()

	_o13e17119.text = str(item_count)
	tabs_queued = true



	Log.info("batch built: %d items / %d slots in %.2f ms (set_item_data %.2f ms)" % [item_count, bank_items.size(), (Time.get_ticks_usec() - _o4c2f3bb2) / _o84fa843f, build_pass_set_item_usec / _o84fa843f], "Bank")

	rebuild_display_list()





func _o26367e2f() -> void :
	render_cursor = 0
	_o4d9480b1 = true
	_odbb2e62f.clear()
	revision_to_node.clear()
	render_free_nodes.clear()
	_o65fbf7e2.clear()


	_oc840e7f1 = 0
	render_pass_reused_count = 0
	_o5790f54d = 0
	_o0825ce2f = 0


	var needed: Dictionary = {}

	for global_index in display_indices:
		var entry = bank_items[global_index]

		if entry != null:
			needed[int(entry.get("revision", -1))] = true


	for node in pool:
		if not is_instance_valid(node):
			continue

		var bound = node.get_meta("bound_revision", -1)

		if bound != -1 and bound in needed:
			revision_to_node[bound] = node
		else:
			render_free_nodes.append(node)




func process_render() -> void :
	var budget_end: int = Time.get_ticks_usec() + _obc4d3b3b

	while render_cursor < display_indices.size() and Time.get_ticks_usec() < budget_end:
		var global_index: int = display_indices[render_cursor]
		var entry = bank_items[global_index]

		if entry != null:
			var bind_start_usec: int = Time.get_ticks_usec()
			var node: SlotElement = _o27e02174(entry)

			_o758d4fe9(node, entry, global_index)
			_o4749a27e(node, entry)

			_o5790f54d += Time.get_ticks_usec() - bind_start_usec
			_odbb2e62f[global_index] = node

		render_cursor += 1


	if render_cursor < display_indices.size():
		return


	for node in render_free_nodes:
		clear_pool_node(node)

	render_free_nodes.clear()

	_o4d9480b1 = false


	_o2dbefefc()

	Log.debug("render: %d visible / %d items / pool %d / created %d / reused %d (%d reparented) / bind %.2f ms" % [display_indices.size(), item_count, pool.size(), _oc840e7f1, render_pass_reused_count, _o0825ce2f, _o5790f54d / _o84fa843f], "Bank")


	if _o4c2f3bb2 > 0:
		Log.info("LOAD COMPLETE: batch -> visible in %.2f ms" % ((Time.get_ticks_usec() - _o4c2f3bb2) / _o84fa843f), "Bank")
		_o4c2f3bb2 = 0




func _o3e194868(global_index: int) -> SlotElement:
	return _odbb2e62f.get(global_index, null)






func _o7d86b3e3(node_container_type: Modules.ContainerType, index: int) -> SlotElement:
	if node_container_type == container_type:
		return _o3e194868(index)

	return null







func _o27e02174(entry: Dictionary) -> SlotElement:
	var node: SlotElement = revision_to_node.get(int(entry.get("revision", -1)))

	if node != null:
		render_pass_reused_count += 1
		return node

	if not render_free_nodes.is_empty():
		render_pass_reused_count += 1
		return render_free_nodes.pop_back()

	var fresh: SlotElement = _o8476e252()
	pool.append(fresh)

	_oc840e7f1 += 1
	return fresh




func _o8476e252() -> SlotElement:


	var instantiate_start_usec: int = Time.get_ticks_usec()
	var slot: SlotElement = _o74ba09fb(true, true) as SlotElement
	var instantiate_usec: int = Time.get_ticks_usec() - instantiate_start_usec

	if not slot:
		return null

	var wire_start_usec: int = Time.get_ticks_usec()



	slot.pressed.connect( func() -> void : handle_slot_press(slot.container_type, slot.index, Modules.ContainerType.Inventory))
	slot.gui_input.connect( func(event: InputEvent) -> void : handle_gui_input(event, slot.container_type, slot.index, Modules.ContainerType.Inventory))

	var wire_usec: int = Time.get_ticks_usec() - wire_start_usec

	Log.debug("pool slot: instantiate %.2f ms / wire %.2f ms" % [instantiate_usec / _o84fa843f, wire_usec / _o84fa843f], "Bank")

	return slot







func _o758d4fe9(node: SlotElement, entry: Dictionary, global_index: int) -> void :
	var revision: int = int(entry.get("revision", -1))



	if node.get_meta("bound_revision", -1) == revision:
		node.index = global_index
		node.visible = true
		return

	node.index = global_index
	node._o68835b94(entry.key, entry.count, entry.enchantments, entry.noted, entry.locked, entry.get("trophy", {}), 0, entry.get("pet_stamp", {}), entry.get("gift", {}))
	node._o37e51998(entry)
	node.visible = true

	node.set_meta("bound_revision", revision)










func _o4749a27e(node: SlotElement, entry: Dictionary) -> void :
	var target: GridContainer = _o1dcecf3f(entry.tab).grid if search_query != "" else grid

	if node.get_parent() != target:
		node.reparent(target)
		_o0825ce2f += 1


	var target_id: int = target.get_instance_id()
	var desired: int = _o65fbf7e2.get(target_id, 0)

	_o65fbf7e2[target_id] = desired + 1

	if node.get_index() != desired:
		target.move_child(node, desired)



func clear_pool_node(node: SlotElement) -> void :
	if node and node.visible:
		node._o68835b94()
		node.set_meta("bound_revision", -1)












@warning_ignore("unused_parameter")
func bind_grid_neighbours(count: int, target: Control = null) -> void :

	if _o4d9480b1:
		return

	bind_target_neighbours(grid as GridContainer)

	for tab in search_tab_sections:
		bind_target_neighbours(search_tab_sections[tab].grid)





func bind_target_neighbours(target: GridContainer) -> void :
	var count: int = _o65fbf7e2.get(target.get_instance_id(), 0)
	var target_columns: int = maxi(target.columns, 1)
	var last_row: int = (count - 1) / target_columns

	for index in target.get_child_count():
		var slot: Control = target.get_child(index) as Control

		if not slot:
			continue


		if index >= count:
			clear_neighbours(slot)
			continue

		var column: int = index % target_columns
		var row: int = index / target_columns



		slot.focus_neighbor_left = _o5a9ce5af(target, index - 1) if column > 0 else ^""
		slot.focus_neighbor_right = _o5a9ce5af(target, index + 1) if column < target_columns - 1 and index + 1 < count else ^""
		slot.focus_neighbor_top = _o5a9ce5af(target, index - target_columns) if row > 0 else ^""


		slot.focus_neighbor_bottom = _o5a9ce5af(target, mini(index + target_columns, count - 1)) if row < last_row else ^""


		slot.focus_previous = _o5a9ce5af(target, index - 1) if index > 0 else ^""
		slot.focus_next = _o5a9ce5af(target, index + 1) if index + 1 < count else ^""




func clear_neighbours(slot: Control) -> void :
	slot.focus_neighbor_left = ^""
	slot.focus_neighbor_right = ^""
	slot.focus_neighbor_top = ^""
	slot.focus_neighbor_bottom = ^""
	slot.focus_previous = ^""
	slot.focus_next = ^""





func _o5a9ce5af(target: GridContainer, index: int) -> NodePath:
	return target.get_child(index).get_path()




func play_tab_sound() -> void :
	AudioController.play_sfx_requested.emit("misc/bank_tab", Vector2.ZERO)



func _o4e1b788d(active_tab_count: int) -> void :
	membership_label.visible = _oc7dd44f0 == 4 and active_tab_count >= _oc7dd44f0


func _odb964385(_value: bool = false) -> void :
	tabs_queued = true


func _oac390725() -> void :
	tab_hint.visible = true
	tab_hint_timer = 4.0


func clear_tabs() -> void :
	for child in tabs.get_children():
		if child is TabButton and not child._oae67849f:
			child.set_pressed_no_signal(false)



func _o47928542() -> Dictionary:
	var tab_first_items: Dictionary = {}

	for i in range(bank_items.size()):
		var entry = bank_items[i]

		if entry == null:
			continue


		if entry.tab not in tab_first_items:
			tab_first_items[entry.tab] = {key = entry.key, count = entry.count, index = i}

	return tab_first_items





func build_tab_button(tab_index: int, first_items: Dictionary) -> TabButton:
	var button: TabButton = tab_button.instantiate() as TabButton
	button.index = tab_index


	if tab_index in first_items:
		button.text = ""
		button.icon = Resources.get_item_icon(first_items[tab_index].key, first_items[tab_index].count)
		button.expand_icon = true
	else:
		button.text = str(tab_index + 1)

	tabs.add_child(button)

	if tab_index == selected_tab:
		button.set_pressed_no_signal(true)

	button.pressed.connect(_o9fce6255.bind(tab_index))
	button.drop_data.connect(_oa5198608)

	return button



func rebuild_tabs() -> void :
	tabs_queued = false

	var tab_first_items: Dictionary = _o47928542()


	var active_tabs: Array[int] = [0]

	for t in tab_first_items.keys():
		if t != 0 and t not in active_tabs:
			active_tabs.append(t)

	active_tabs.sort()



	var signature: String = _oeece2eb3(active_tabs, tab_first_items)

	if signature == _oadfa53e6:
		return

	_oadfa53e6 = signature


	for child in tabs.get_children():
		child.queue_free()


	if _od8078dc3 != -1 and active_tabs.size() != _od8078dc3:
		play_tab_sound()

	_od8078dc3 = active_tabs.size()


	if selected_tab != 0 and selected_tab not in active_tabs:
		selected_tab = 0
		_o6d0bee29()



	var tab_instantiate_start_usec: int = Time.get_ticks_usec()

	for t in active_tabs:
		build_tab_button(t, tab_first_items)

	Log.info("tab rebuild: %d buttons instantiated in %.2f ms" % [active_tabs.size(), (Time.get_ticks_usec() - tab_instantiate_start_usec) / _o84fa843f], "Bank")


	if Modules.GameSettings.show_bank_add_tab and active_tabs.size() < _oc7dd44f0:
		var plus_button: TabButton = tab_button.instantiate() as TabButton
		plus_button.text = "+"
		plus_button.toggle_mode = false
		plus_button._oae67849f = true
		plus_button.index = _o93b4eef6(active_tabs)

		tabs.add_child(plus_button)


		plus_button.pressed.connect(_oac390725)
		plus_button.drop_data.connect(_oa5198608)

	_o4e1b788d(active_tabs.size())






func _oeece2eb3(active_tabs: Array[int], tab_first_items: Dictionary) -> String:
	var parts: PackedStringArray = []

	for t in active_tabs:
		var first: Dictionary = tab_first_items.get(t, {})
		parts.append(str(t) + ":" + String(first.get("key", "")))

	parts.append("+" if Modules.GameSettings.show_bank_add_tab and active_tabs.size() < _oc7dd44f0 else ".")
	parts.append(str(_oc7dd44f0))

	return ";".join(parts)




func _o93b4eef6(active_tabs: Array[int]) -> int:
	for i in range(_oc7dd44f0):
		if i not in active_tabs:
			return i

	return _oc7dd44f0 - 1


func _o6d0bee29() -> void :
	rebuild_display_list()



func _o9fce6255(index: int) -> void :
	play_tab_sound()


	if search_query != "":
		search.text = ""
		search_query = ""

	clear_tabs()


	for child in tabs.get_children():
		if child is TabButton and child.index == index:
			child.set_pressed_no_signal(true)
			break

	selected_tab = index


	if scroll:
		scroll.scroll_vertical = 0

	_o6d0bee29()






func _oa5198608(index: int, from_container: Modules.ContainerType, from_index: int) -> void :
	play_tab_sound()


	release_hold(_o7d86b3e3(from_container, from_index))


	if from_container == Modules.ContainerType.Inventory:
		Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Select, {
			"type_byte" = container_type, 
			"fromContainer_byte" = from_container, 
			"toContainer_byte" = container_type, 
			"index_short" = from_index, 
			"toIndex_short" = -1, 
			"count_int" = 1, 
			"tab_byte" = index, 
			"noteEnabled_bool" = false, 
			"insert_bool" = false, 
		})

		_o4d16a012(from_container)

		return

	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Tab, {
		"type_byte" = container_type, 
		"fromIndex_short" = from_index, 
		"tab_byte" = index
	})



func handle_search_text_changed(new_text: String) -> void :
	search_query = new_text.to_lower()


	if scroll:
		scroll.scroll_vertical = 0

	rebuild_display_list()





func _o72aa2864() -> bool:
	return insert_button.visible


func _o48058e83() -> void :
	swap_button.visible = false
	insert_button.visible = true


func _o30bd0ced() -> void :
	insert_button.visible = false
	swap_button.visible = true





func display_prompt(from_container: Modules.ContainerType, index: int, to_container: Modules.ContainerType) -> void :
	selected_from_container = from_container
	_o2e15eb83 = index
	_o0b961161 = to_container


	var max_count: int = 0

	if from_container == Modules.ContainerType.Bank:
		var entry = get_entry(index)

		if entry == null:
			return

		max_count = entry.count
	else:
		var slot: SlotElement = inventory.grid.get_child(index)

		if not slot:
			return

		max_count = slot.count


	var input_field_count: int = int(input_menu.input_field.text)
	var last_count: int = input_field_count if input_field_count < max_count else max_count


	input_menu.set_title("INPUT_AMOUNT")
	input_menu.open()
	input_menu._of684e766(max_count, last_count)


	if not Modules._o8fc0f70e:
		TextEntry.request(input_menu.input_field, "ENTER_AMOUNT")







func _obdfe456a(index: int, count) -> bool:
	var entry = get_entry(index)
	var effective_count: int = int(count) if count else inventory.transfer_amount


	if entry == null:
		return false

	return _ode8608e5(index, effective_count >= entry.count or inventory.all_but_one_amount)






func handle_slot_press(from_container: Modules.ContainerType, index: int, to_container: Modules.ContainerType, count = null) -> void :
	if from_container == Modules.ContainerType.Inventory:
		var slot: SlotElement = inventory.grid.get_child(index)


		if slot.is_locked():
			return


	if not count and inventory.x_amount:
		display_prompt(from_container, index, to_container)
		return


	if not count and inventory.all_amount:
		var entry = get_entry(index)

		if entry == null:
			return


		count = min(entry.count, inventory._o849919dd()) if entry.noted else entry.count


	if not count and inventory.all_but_one_amount:
		var remainder = get_entry(index)


		if remainder == null or remainder.count <= 1:
			return

		count = min(remainder.count - 1, inventory._o849919dd()) if remainder.noted else remainder.count - 1


	if from_container == Modules.ContainerType.Bank and _obdfe456a(index, count):
		return

	var source_key: String = ""

	if from_container == Modules.ContainerType.Bank:
		var entry = get_entry(index)
		source_key = String(entry.key) if entry != null else "<empty>"

	Log.debug("press from=%d index=%d to=%d count=%s key=%s" % [from_container, index, to_container, str(count), source_key], "Bank")

	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Select, {
		"type_byte" = container_type, 
		"fromContainer_byte" = from_container, 
		"toContainer_byte" = to_container, 
		"index_short" = index, 
		"toIndex_short" = -1, 
		"count_int" = count if count else inventory.transfer_amount, 
		"tab_byte" = selected_tab, 
		"noteEnabled_bool" = _oae1db297.is_pressed(), 
		"insert_bool" = _o72aa2864(), 
	})

	_o4d16a012(from_container)




func _o4d16a012(from_container: Modules.ContainerType) -> void :
	StateHub.lessons.report(_o3bfa2378 if from_container == Modules.ContainerType.Inventory else _o32ac24b5)






func handle_gui_input(event: InputEvent, from_container: Modules.ContainerType, index: int, to_container: Modules.ContainerType) -> void :
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
		display_prompt(from_container, index, to_container)




func _ob80d8660(index: int, count: int = 1) -> void :
	handle_slot_press(Modules.ContainerType.Inventory, index, container_type, count)


func _o5cacb5b5() -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Deposit, {
		"type_byte" = Modules.ContainerType.Bank, 
		"tab_byte" = selected_tab, 
		"lockedSlots_short_array" = inventory.get_locked_slots()
	})

	_o4d16a012(Modules.ContainerType.Inventory)



func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory


	if inventory.scroll != null:
		LessonTargets.register(_o962570e0, inventory.scroll)




func handle_accept_pressed() -> void :

	var formatted_amount = Utils._ob31cb750(input_menu.input_field.text)

	if not formatted_amount.is_valid_int():
		return

	var amount: int = int(formatted_amount)


	if amount < 1:
		input_menu.close()
		return

	inventory._o143c5fe1(amount)


	handle_slot_press(selected_from_container, _o2e15eb83, _o0b961161, amount)

	input_menu.close()





func _oa5f59491() -> Control:
	return frame





func _o806562b0() -> void :
	super._o806562b0()

	if loading.visible:
		set_frame_dimmed(true)



func set_frame_dimmed(dimmed: bool) -> void :
	frame.modulate = _o8efdd8d0 if dimmed else _o6a98f8eb



func _ofe8506a9(new_size: int) -> void :

	if new_size < total_size:
		return Log.error("Cannot resize container to be smaller.", "Bank")

	total_size = new_size
	_o7048d6be.text = str(total_size)


func _o5d42d0bd() -> void :
	if not loading.visible:
		return

	set_frame_dimmed(false)
	loading.visible = false


func show_loading() -> void :
	set_frame_dimmed(true)
	loading.visible = true






func _o74a644c6(gold_cost: int, token_cost: int) -> void :
	information_menu.close()
	_o2b002f2b.open()


	if gold_cost == -1 or token_cost == -1:
		purchase_slots_full_notice.show()
		_o08a93759.hide()
		return


	_o8b1a9b87.text = tr("BANK_PURCHASE_COST_GOLD") % [Utils._o1d4231fd(gold_cost)]
	_o172805b0.text = tr("BANK_PURCHASE_COST_TOKENS") % [token_cost]


func handle_purchase_slots_pressed() -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Token, {
		"type_byte" = Modules.ContainerType.Bank
	})



func handle_purchase_slots(using_gold: bool = false) -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.PurchaseSlots, {
		"type_byte" = Modules.ContainerType.Bank, 
		"usingGold_bool" = using_gold
	})


func _o8472229b() -> void :
	handle_purchase_slots(true)


func handle_info_pressed() -> void :
	information_menu.open()




func handle_sort_pressed() -> void :
	information_menu.close()
	_o2b002f2b.close()
	input_menu.close()

	sort_menu.open()


func _oc24e777e() -> void :
	sort_menu.close()





func _of8f96ce8(sort_type: int, ascending: bool) -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Sort, {
		"type_byte" = container_type, 
		"tab_byte" = selected_tab, 
		"sortType_byte" = sort_type, 
		"ascending_bool" = ascending
	})

	play_tab_sound()
	_oc24e777e()






func _o4e4d69e8(delta: float) -> void :
	if not visible:
		return

	_o7ee056b5 += delta

	if _o7ee056b5 < _o01e66b22:
		return

	_o7ee056b5 = 0.0
	_o64e4b185 = (_o64e4b185 + 1) % _o97658b4d
	_o9af29f9a(_o64e4b185)



func _o9af29f9a(frame_index: int) -> void :
	var x: float = frame_index * 110.0

	store_button.texture_normal.region.position.x = x
	store_button.texture_hover.region.position.x = x
	store_button.texture_pressed.region.position.x = x


func reset_easter_egg() -> void :
	easter_egg_timer = 0.0
	easter_egg_showing = false
	_o86211c13.hide()




func _od92bd318(delta: float) -> void :
	if not visible:
		return

	if easter_egg_showing:

		var center_x: float = store_button.global_position.x + store_button.size.x / 2.0
		_o86211c13.position.x = center_x - _odc77d58b.size.x / 2.0
		_o86211c13.position.y = store_button.global_position.y - _odc77d58b.size.y - 16.0

		_o388975dd += delta

		if _o388975dd >= 5.0:
			reset_easter_egg()
	else:
		easter_egg_timer += delta

		if easter_egg_timer >= 600.0:
			easter_egg_showing = true
			_o388975dd = 0.0


			_oc5e66f02.text = tr(_o2235a6ef[randi() % _o2235a6ef.size()])
			_o86211c13.show()


func _od0f1649a() -> void :
	store_button_pressed.emit()






func _process(delta: float) -> void :
	super._process(delta)



	if _o9b3a8c5d:
		process_build()
	elif _o4d9480b1:
		process_render()


	if tabs_queued:
		rebuild_tabs()


	if tab_hint_timer > 0.0:
		tab_hint_timer -= delta

		if tab_hint_timer <= 0.0:
			tab_hint.visible = false

	_o4e4d69e8(delta)
	_od92bd318(delta)
