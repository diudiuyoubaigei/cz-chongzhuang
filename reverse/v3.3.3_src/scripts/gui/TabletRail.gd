class_name TabletRail

extends NinePatchRect














@onready var _oa91fb5a0: Label = $"Container/Header/Row/Stocked"


@onready var list_scroll: ScrollContainer = $"Container/Body/Stack/Scroll"
@onready var list: VBoxContainer = $"Container/Body/Stack/Scroll/List"


@onready var _of5d4921d: ScrollContainer = $"Container/Body/Stack/Tiles Scroll"
@onready var tiles: GridContainer = $"Container/Body/Stack/Tiles Scroll/Tiles"


@onready var empty_state: VBoxContainer = $"Container/Body/Stack/Empty"


@onready var _oa522fda5: Label = $"Container/Body/Stack/Empty/Hint"


@onready var store_all_button: Button = $"Container/Store All"






var state: TabletState
var inventory: InventoryState


var rows: Dictionary[String, TabletRow] = {}
var _o9c82b0bc: Dictionary[String, TabletTile] = {}


var selected_key: String = ""


var compact: bool = false


var refresh_queued: bool = false


var row_scene: PackedScene = preload("res://resources/world_map/tablet_row.tscn")
var _o812abd05: PackedScene = preload("res://resources/world_map/tablet_tile.tscn")






const _of9afacf5: float = 200.0
const _o0a0c5878: float = 104.0






signal selection_changed(key: String)


signal picked(key: String)


signal confirmed(key: String)


signal store_requested(key: String)


signal store_all_requested


signal refreshed






func _ready() -> void :
	store_all_button.pressed.connect(store_all_requested.emit)

	bind(StateHub.tablets, StateHub.inventory)





func bind(tablet_state: TabletState, inventory_state: InventoryState) -> void :

	if state != null and state.changed.is_connected(queue_refresh):
		state.changed.disconnect(queue_refresh)

	if inventory != null and inventory.changed.is_connected(queue_refresh):
		inventory.changed.disconnect(queue_refresh)

	state = tablet_state
	inventory = inventory_state

	_obfd80fa9()

	state.changed.connect(queue_refresh)
	inventory.changed.connect(queue_refresh)

	refresh()


func queue_refresh() -> void :

	if refresh_queued:
		return

	refresh_queued = true

	refresh.call_deferred()


func refresh() -> void :
	refresh_queued = false

	var catalogue: Array[Dictionary] = state._o2e86fd08()
	var any_held: bool = false

	_oe4e874b4(catalogue)

	for tablet in catalogue:
		var key: String = tablet.key
		var stored: int = state._o1f0101ac(key)
		var bag: int = TabletState._o65351f04(inventory, key)

		any_held = any_held or stored > 0 or bag > 0

		rows[key].display(key, get_title(tablet), stored, bag, state._o19af8b05(key))
		_o9c82b0bc[key].display(key, stored, bag, state._o19af8b05(key))

	_oa91fb5a0.text = tr("TABLETS_STOCKED").format({"count": state._o735309f6(), "total": catalogue.size()}, "{{_}}")

	_o176e4ccb()
	_o22484eb1(any_held)
	_of0988552(catalogue)

	refreshed.emit()




func _oe4e874b4(catalogue: Array[Dictionary]) -> void :
	for tablet in catalogue:
		var key: String = tablet.key


		if rows.has(key):
			continue

		var row: TabletRow = row_scene.instantiate() as TabletRow
		var tile: TabletTile = _o812abd05.instantiate() as TabletTile

		list.add_child(row)
		tiles.add_child(tile)

		row.pressed.connect(_o4750b076.bind(key))
		row.gui_input.connect(_o18b9c298.bind(key))
		tile.pressed.connect(_o4750b076.bind(key))
		tile.gui_input.connect(_o18b9c298.bind(key))

		rows[key] = row
		_o9c82b0bc[key] = tile



func _obfd80fa9() -> void :
	for key in rows:
		list.remove_child(rows[key])
		tiles.remove_child(_o9c82b0bc[key])

		rows[key].queue_free()
		_o9c82b0bc[key].queue_free()

	rows.clear()
	_o9c82b0bc.clear()


func _o176e4ccb() -> void :
	var total: int = state._oa8490292(inventory)

	store_all_button.disabled = total == 0


	if compact:
		store_all_button.text = tr("TABLETS_STORE_ALL_SHORT")
		return

	store_all_button.text = tr("TABLETS_STORE_ALL").format({"count": total}, "{{_}}")






func _o22484eb1(any_held: bool) -> void :
	empty_state.visible = not any_held
	_oa522fda5.visible = not compact
	list_scroll.visible = not compact
	_of5d4921d.visible = compact




func _of0988552(catalogue: Array[Dictionary]) -> void :
	var pins: Dictionary = {}

	for tablet in catalogue:
		var key: String = tablet.key

		pins[TabletConstants._oaba09d55(key)] = {
			"category": Enums.MarkerCategory.Tablet, 
			"scope": Enums.MarkerScope.Personal, 
			"icon": MarkerConstants._o7ece6108 + key, 
			"label": get_title(tablet), 
			"x": tablet.x, 
			"y": tablet.y, 
			"progress": MarkerConstants._ob5b77931, 
			"flags": 0, 
			"entity": "", 
			"tablet": key, 
			"count": state._o1f0101ac(key), 
			"bag": TabletState._o65351f04(inventory, key), 
			"locks": state._o19af8b05(key)
		}

	StateHub.markers._o576601d6(TabletConstants._obc770ff1, pins)





func get_title(tablet: Dictionary) -> String:

	if not str(tablet.origin).is_empty():
		return tr("TABLETS_ESCAPE_TO").format({"name": tablet.name}, "{{_}}")

	return str(tablet.name)




func select(key: String) -> void :
	selected_key = key

	for tablet_key in rows:
		rows[tablet_key].set_selected(tablet_key == key)
		_o9c82b0bc[tablet_key].set_selected(tablet_key == key)


	if rows.has(key):
		list_scroll.ensure_control_visible.call_deferred(rows[key])
		_of5d4921d.ensure_control_visible.call_deferred(_o9c82b0bc[key])

	selection_changed.emit(key)


func _o2616622a() -> Control:
	var elements: Dictionary = _o9c82b0bc if compact else rows


	if elements.is_empty():
		return store_all_button


	if elements.has(selected_key):
		return elements[selected_key]

	return (tiles if compact else list).get_child(0) as Control




func _o1b342a9c(is_compact: bool) -> void :
	compact = is_compact

	custom_minimum_size.x = _o0a0c5878 if compact else _of9afacf5
	_oa91fb5a0.visible = not compact


	if state != null:
		refresh()





func _o4750b076(key: String) -> void :

	if key == selected_key and InputDeviceManager._ode4fd6e0():
		confirmed.emit(key)
		return

	select(key)
	picked.emit(key)





func _o18b9c298(event: InputEvent, key: String) -> void :

	if not event.is_action_pressed("ui_context"):
		return

	accept_event()

	select(key)
	store_requested.emit(key)
