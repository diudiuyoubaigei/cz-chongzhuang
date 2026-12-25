class_name WorldMap

extends Menu


















@onready var layout: HBoxContainer = $"Layout"


@onready var frame: NinePatchRect = $"Layout/Map Column/Map Area/Frame"


@onready var _o348a30d2: Control = $"Layout/Map Column/Map Area/Sub Frame"


@onready var _o43b04210: Control = $"Layout/Map Column/Map Area/Dimension/Scroll/Map"



@onready var _oc64a1b86: Control = $"Layout/Map Column/Map Area/Dimension"


@onready var scroll_container: ScrollContainer = $"Layout/Map Column/Map Area/Dimension/Scroll"


@onready var elements_container: Control = $"Layout/Map Column/Map Area/Sub Frame/Children"


@onready var player: TextureRect = $"Layout/Map Column/Map Area/Sub Frame/Children/Player"




@onready var rail: TabletRail = $"Layout/Rail"


@onready var detail: TabletDetail = $"Layout/Map Column/Detail"


@onready var _o0e0acb8a: TabletStorePopup = $"Store Popup"


@onready var amount_popup: AmountPopup = $"Amount Popup"


@onready var legend_popup: MenuPopup = $"Legend Popup"


@onready var _o2991c6d0: GridContainer = $"Legend Popup/Frame/Container/Content/Body/Scroll/Grid"


@onready var _oefab9e0a: PanelContainer = $"Legend Popup/Frame/Container/Content/Body/Scroll/Grid/Quest"


@onready var adrift_confirm: AdriftConfirm = $"Adrift Confirm"






var _oc2b8fff3: String = _of057fc49
var legacy_mode: bool = false


var map_zoom: float = 1.0



var hovering_map: bool = false


var zoom_in: bool = false
var zoom_out: bool = false
var zoom_tick: float = 0.0




var chunk_textures: Dictionary = {}


var chunk_nodes: Dictionary = {}


var _ob4b13822: Dictionary = {}


var _ofb0862e2: Dictionary = {}


var chunk_load_queue: Array = []


var chunks_loading: Dictionary = {}


var chunk_unload_queue: Array = []




var compact: bool = false


var store_all_confirmed: bool = false


var _o0e88f139: PackedScene = preload("res://resources/world_map/tablet_pin.tscn")




var marker_nodes: Dictionary = {}


var _oadd16c9d: Dictionary = {}


var moving_marker_keys: Array[String] = []



var markers_dirty: bool = true





var authored_markers: Dictionary = {}


var _o07516e06: Warp




var quest_texture: AtlasTexture = preload("res://resources/warps/quest.tres")
var quest_texture_hover: AtlasTexture = preload("res://resources/warps/quest_hover.tres")
var quest_texture_pressed: AtlasTexture = preload("res://resources/warps/quest_pressed.tres")


var achievement_texture: AtlasTexture = preload("res://resources/warps/achievement.tres")


var hotspot_texture: AtlasTexture = preload("res://resources/warps/hotspot.tres")


var world_event_texture: AtlasTexture = preload("res://resources/warps/world_event.tres")






const _o3952ee98: float = 0.1
const _o6b5ee132: float = 2.0


const _od730cb41: float = 600.0


const _o02a1dcfd: float = 2.5


const _o6146eb02: float = 0.02


const _ob3862663: float = 0.3
const _o78d272c9: float = 1.0




const WARP_ICON_SIZE: int = 128
const MARKER_ICON_SIZE: int = 96
const PLAYER_ICON_SIZE: int = 80


const _oef7b3f5a: String = "Tooltip"


const _o4dccb824: int = 1728
const _oce4ffdfd: int = 2016
const _o81fbb0d4: int = 864
const _o31ac642f: int = 1008
const _o608c01cf: int = 16
const _o5f8c003c: int = 8
const _od2d169dd: int = 27648
const _obf028f54: int = 16128


const _of057fc49: String = "res://images/interface/map/chunks_full/"
const _o7c15888b: String = "res://images/interface/map/chunks_small/"


const _o5f216c3a: int = 4


const _oc0df5219: String = "bronzehelmet"





const _oc091690b: Dictionary = {
	Enums.MarkerCategory.Tablet: {
		"pin": true, "icon_size": WARP_ICON_SIZE, "order": -1, "legend": "WORLD_MAP_TABLET"
	}, 
	Enums.MarkerCategory.Quest: {
		"pin": true, "icon_size": MARKER_ICON_SIZE, "order": 0, "legend": "WORLD_MAP_QUEST_INFORMATION"
	}, 
	Enums.MarkerCategory.FishingHotspot: {
		"pin": true, "icon_size": MARKER_ICON_SIZE, "order": 1, "legend": "WORLD_MAP_FISHING_HOTSPOT"
	}, 
	Enums.MarkerCategory.PartyMember: {
		"pin": false, "icon_size": PLAYER_ICON_SIZE, "order": 2, "legend": "WORLD_MAP_PARTY_MEMBER"
	}, 
	Enums.MarkerCategory.WorldEvent: {
		"pin": false, "icon_size": MARKER_ICON_SIZE, "order": 3, "legend": "WORLD_MAP_WORLD_EVENT"
	}
}


const _o69db02f4: Vector2 = Vector2(0.5, 0.5)


const _o285ee3cb: String = "WORLD_MAP_MARKER_HEALTH"


const _o61777322: Vector2 = Vector2(720, 356)


const _oea259552: float = 4.0


const LEGEND_TABLET: String = "tablet_mudwich"
const _od28d7dc5: Array[String] = ["WORLD_MAP_TABLET", "WORLD_MAP_TABLET_BAG", "WORLD_MAP_TABLET_NONE"]






signal zoom_changed


signal quest_pressed(key: String)







func _ready() -> void :


	pad_pages_scroll = false






	scroll_container.mouse_entered.connect(_o398af058.bind(true))
	scroll_container.mouse_exited.connect(_o398af058.bind(false))


	register_popups([legend_popup, _o0e0acb8a, amount_popup, adrift_confirm])
	_o357868a2()

	_ob963ac55()

	legend_popup.accepted.connect(_oa080d114)


	_o068b0d11[adrift_confirm] = adrift_confirm.buttons.decline_button


	visibility_changed.connect(_od170032b)


	visibility_changed.connect(_o2074433c)



	StateHub.markers.changed.connect(refresh_markers)
	visibility_changed.connect(_o3021fa8c)


	StateHub.markers._o5229867c = _o8fdaf232

	_o7d527dc2()
	_of21049dd()

	_o43b04210.custom_minimum_size = Vector2(_od2d169dd, _obf028f54)
	scroll_container.set_deferred("size", _oa69f4d66())


	call_deferred("handle_zooming", true, 0.4)


	visibility_changed.connect(_o796e5d14)




func _o7d527dc2() -> void :
	legacy_mode = Modules.GameSettings.legacy_map
	_oc2b8fff3 = _o7c15888b if legacy_mode else _of057fc49


func reload_chunks() -> void :
	for chunk_pos in chunk_nodes.keys():
		var node: TextureRect = chunk_nodes[chunk_pos]
		node.queue_free()

	chunk_textures.clear()
	chunk_nodes.clear()
	_ofb0862e2.clear()
	_ob4b13822.clear()
	chunk_load_queue.clear()
	chunks_loading.clear()
	chunk_unload_queue.clear()

	_o7d527dc2()
	_ode5f7e78()






func _of21049dd() -> void :
	for marker in Utils._o0ed23fa6.get("markers", []):
		add_map_marker(marker)





func add_map_marker(definition: Dictionary) -> void :
	var icon: String = str(definition.get("icon", ""))
	var texture: Texture2D = Resources._od60713cb(icon)

	if texture == null:
		Log.warning("The world map has no art for the \"%s\" marker icon." % icon, "WorldMap")
		return

	var marker: Warp = add_marker(texture, Vector2(definition.x, definition.y))
	var key: String = str(definition.get("key", icon))


	if not authored_markers.has(key):
		authored_markers[key] = marker


	if definition.has("tooltip"):
		set_marker_tooltip(marker, str(definition.tooltip))




func set_map_position(grid_position: Vector2i) -> void :
	centre_view(Vector2(MapParser._o66ae2dbe(grid_position)))


func centre_view(absolute_position: Vector2) -> void :

	if scroll_container.size.x <= 0 or scroll_container.size.y <= 0:
		scroll_container.size = _oa69f4d66()

	scroll_container.scroll_horizontal = int(absolute_position.x - scroll_container.size.x / 2)
	scroll_container.scroll_vertical = int(absolute_position.y - scroll_container.size.y / 2)

	_oc6e3de14()
	_ode5f7e78()


func _oc6e3de14() -> void :
	var scroll_x: float = float(scroll_container.scroll_horizontal)
	var scroll_y: float = float(scroll_container.scroll_vertical)
	var new_position: Vector2 = Vector2( - scroll_x, - scroll_y) * map_zoom

	if elements_container.position != new_position:
		elements_container.position = new_position


func get_icon_scale() -> float:
	return clamp(map_zoom, _ob3862663, _o78d272c9)


func _oc4d770f6() -> void :
	var icon_scale: float = get_icon_scale()

	for element in elements_container.get_children():
		element.scale = Vector2(icon_scale, icon_scale)

		if not element is Warp:
			continue


		if element is TabletPin:
			(element as TabletPin).place(WARP_ICON_SIZE, icon_scale, map_zoom)
			continue

		element.position = element.original_position * map_zoom





func add_marker(texture: Texture2D, grid_position: Vector2) -> Warp:
	var marker: Warp = Warp.new()

	marker.custom_minimum_size = Vector2(MARKER_ICON_SIZE, MARKER_ICON_SIZE)

	marker.position = MapParser._od3833b97(grid_position) - Vector2(MARKER_ICON_SIZE, MARKER_ICON_SIZE)
	marker.original_position = marker.position

	elements_container.add_child(marker)

	marker.texture_normal = texture
	marker.texture_hover = texture
	marker.texture_pressed = texture

	return marker



func set_marker_tooltip(marker: Warp, text: String) -> void :
	Tooltip.attach(marker, _oef7b3f5a).set_text(text)








func _o69fe2fc6(helmet_key: String) -> Texture:
	if not helmet_key in Resources._o21a1d3df:
		helmet_key = _oc0df5219

	return Resources.get_item_icon(helmet_key)


func _o4fed0705(helmet_key: String, grid_position: Vector2i, position_update: bool = true) -> void :
	player.texture = _o69fe2fc6(helmet_key)
	player.custom_minimum_size = Vector2i(PLAYER_ICON_SIZE, PLAYER_ICON_SIZE)


	player.position = MapParser._o66ae2dbe(grid_position) - Vector2i(PLAYER_ICON_SIZE / 2, PLAYER_ICON_SIZE / 2)
	player.position *= map_zoom

	var icon_scale: float = get_icon_scale()
	player.scale = Vector2(icon_scale, icon_scale)

	if position_update and not visible:
		set_map_position(grid_position)





func _o3021fa8c() -> void :
	var state: MarkerState = StateHub.markers


	if visible == state.is_open:
		return


	if not visible:
		state._o2ae77730()
		return

	state._o21be16e8()


	if markers_dirty:
		refresh_markers()



func refresh_markers() -> void :

	if not visible:
		markers_dirty = true
		return

	markers_dirty = false

	var state: MarkerState = StateHub.markers
	var now_ms: int = Time.get_ticks_msec()
	var built: bool = false

	for key in marker_nodes.keys():

		if state.has_marker(key):
			continue

		marker_nodes[key].queue_free()
		marker_nodes.erase(key)
		_oadd16c9d.erase(key)

	moving_marker_keys.clear()

	for key in state.markers:
		var row: Dictionary = state.markers[key]


		if not marker_nodes.has(key):
			marker_nodes[key] = build_marker(key, row)
			built = true

		var marker: Warp = marker_nodes[key]


		if _oadd16c9d.get(key, -1) != int(row.revision):
			style_marker(marker, row)
			_oadd16c9d[key] = int(row.revision)

		place_marker(marker, row, state._ofc3aa3bf(key, now_ms))


		if int(row.flags) & Enums.MarkerFlag.Moving != 0 or not str(row.entity).is_empty():
			moving_marker_keys.append(key)


	if built:
		sort_markers()

	var pulse: String = state._od674e8f0()


	if not pulse.is_empty():
		focus_marker(pulse)




func build_marker(key: String, row: Dictionary) -> Warp:
	var tablet: bool = int(row.category) == Enums.MarkerCategory.Tablet
	var marker: Warp = _o0e88f139.instantiate() as Warp if tablet else Warp.new()

	elements_container.add_child(marker)

	marker.key = key
	marker.pressed.connect(handle_marker_pressed.bind(key))


	if tablet:
		LongPress.watch(marker, _o6722990a.bind(key))

	return marker


func style_marker(marker: Warp, row: Dictionary) -> void :

	if marker is TabletPin:
		var pin: TabletPin = marker as TabletPin

		pin.display(row)
		pin.set_selected(pin.tablet_key == rail.selected_key)

		set_marker_tooltip(marker, _o089efef5(row))

		return

	var icon_size: float = float(_o548d9ba3(int(row.category))["icon_size"])
	var textures: Dictionary = _oec4117a6(row)
	var icon_scale: float = get_icon_scale()

	marker.custom_minimum_size = Vector2(icon_size, icon_size)
	marker.size = marker.custom_minimum_size
	marker.scale = Vector2(icon_scale, icon_scale)

	marker.texture_normal = textures.normal
	marker.texture_hover = textures.hover
	marker.texture_pressed = textures.pressed

	set_marker_tooltip(marker, _o089efef5(row))



func place_marker(marker: Warp, row: Dictionary, tile: Vector2) -> void :

	if marker is TabletPin:
		marker.original_position = _o13b96caa(tile) - Vector2(WARP_ICON_SIZE / 2.0, WARP_ICON_SIZE)
		(marker as TabletPin).place(WARP_ICON_SIZE, get_icon_scale(), map_zoom)

		return

	var style: Dictionary = _o548d9ba3(int(row.category))
	var icon_size: float = float(style["icon_size"])



	var offset: Vector2 = Vector2(icon_size, icon_size) if style["pin"] else Vector2(icon_size, icon_size) / 2.0
	var original: Vector2 = _o13b96caa(tile) - offset


	if marker.original_position == original:
		return

	marker.original_position = original
	marker.position = original * map_zoom


func _oef7a3587(now_ms: int) -> void :
	var state: MarkerState = StateHub.markers

	for key in moving_marker_keys:

		if not state.has_marker(key) or not marker_nodes.has(key):
			continue

		place_marker(marker_nodes[key], state._od7bd5d05(key), state._ofc3aa3bf(key, now_ms))


func _oec4117a6(row: Dictionary) -> Dictionary:
	var icon: Texture2D = Resources._od60713cb(str(row.icon))


	if icon == null:
		return _o14267668(int(row.category))

	return {"normal": icon, "hover": icon, "pressed": icon}


func _o14267668(category: int) -> Dictionary:
	match category:

		Enums.MarkerCategory.PartyMember:
			var helmet: Texture = _o69fe2fc6("")

			return {"normal": helmet, "hover": helmet, "pressed": helmet}

		Enums.MarkerCategory.FishingHotspot:
			return {"normal": hotspot_texture, "hover": hotspot_texture, "pressed": hotspot_texture}

		Enums.MarkerCategory.WorldEvent:
			return {"normal": world_event_texture, "hover": world_event_texture, "pressed": world_event_texture}


		Enums.MarkerCategory.Quest:
			return {"normal": quest_texture, "hover": quest_texture_hover, "pressed": quest_texture_pressed}


	return {"normal": achievement_texture, "hover": achievement_texture, "pressed": achievement_texture}


func _o089efef5(row: Dictionary) -> String:
	var lines: PackedStringArray = [Utils._o21becd7d(str(row.label))]
	var progress: int = int(row.progress)


	if progress != MarkerConstants._ob5b77931:
		lines.append(tr(_o285ee3cb).format({"percent": progress}, "{{_}}"))

	return "\n".join(lines)


func _o548d9ba3(category: int) -> Dictionary:
	return _oc091690b.get(category, _oc091690b[Enums.MarkerCategory.WorldEvent])



func sort_markers() -> void :
	var keys: Array = marker_nodes.keys()

	keys.sort_custom( func(a: String, b: String) -> bool: return _ob24371a6(a) < _ob24371a6(b))

	for key in keys:
		elements_container.move_child(marker_nodes[key], -1)


func _ob24371a6(key: String) -> int:
	return int(_o548d9ba3(int(StateHub.markers._od7bd5d05(key).get("category", -1)))["order"])



func handle_marker_pressed(key: String) -> void :
	var row: Dictionary = StateHub.markers._od7bd5d05(key)


	match int(row.get("category", -1)):
		Enums.MarkerCategory.Quest:
			quest_pressed.emit(str(row.get("quest", "")))

		Enums.MarkerCategory.WorldEvent:
			focus_marker(key)

		Enums.MarkerCategory.Tablet:
			rail.select(str(row.get("tablet", "")))
			focus_marker(key)






func _o6722990a(touch_position: Vector2, key: String) -> void :
	handle_marker_pressed(key)




func focus_marker(key: String) -> bool:
	var state: MarkerState = StateHub.markers


	if not state.has_marker(key):
		return false

	centre_view(_o13b96caa(state._ofc3aa3bf(key, Time.get_ticks_msec())))

	return true






func _ob4b4c17a(key: String) -> bool:
	var marker: Warp = authored_markers.get(key) as Warp


	if marker == null:
		Log.warning("The world map has no marker named \"%s\"." % key, "WorldMap")

		return false

	clear_highlight()

	centre_view(marker.original_position + marker.custom_minimum_size * 0.5)

	_o07516e06 = marker

	ControlFlash.apply(marker)

	return true


func clear_highlight() -> void :

	if not is_instance_valid(_o07516e06):
		return

	ControlFlash.stop(_o07516e06)

	_o07516e06 = null


func _o2074433c() -> void :

	if not visible:
		clear_highlight()



func _o8fdaf232(instance: String) -> Variant:
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return null

	var entity: Node2D = game.entities.find(instance)


	if entity == null or entity.get("dead"):
		return null

	return entity.position / float(MapParser.tile_size) - _o69db02f4


func _o13b96caa(tile: Vector2) -> Vector2:
	return tile * MapParser.tile_size + Vector2(MapParser._o529613d4)




func _oa69f4d66() -> Vector2i:
	var dim_x: float = _oc64a1b86.size.x if _oc64a1b86.size.x > 0 else 500.0
	var dim_y: float = _oc64a1b86.size.y if _oc64a1b86.size.y > 0 else 240.0

	var x = ceil(dim_x / map_zoom)
	var y = ceil(dim_y / map_zoom)

	return Vector2i(x, y)


func handle_zooming(out: bool = false, enforce_zoom: float = -1.0) -> void :
	var previous_size = scroll_container.size

	if enforce_zoom > 0:
		map_zoom = clamp(enforce_zoom, _o3952ee98, _o6b5ee132)
	else:
		map_zoom += -0.05 if out else 0.05
		map_zoom = clamp(map_zoom, _o3952ee98, _o6b5ee132)

	scroll_container.scale = Vector2(map_zoom, map_zoom)
	scroll_container.size = _oa69f4d66()


	var size_difference = scroll_container.size - previous_size
	scroll_container.scroll_horizontal = scroll_container.scroll_horizontal - size_difference.x / 2
	scroll_container.scroll_vertical = scroll_container.scroll_vertical - size_difference.y / 2

	_oc4d770f6()
	zoom_changed.emit()
	zoom_tick = 0

	_ode5f7e78()


func handle_zoom_in(status: bool = false) -> void :
	zoom_out = false
	zoom_in = status


func handle_zoom_out(status: bool = false) -> void :
	zoom_in = false
	zoom_out = status





func _o357868a2() -> void :
	var authored: Array[String] = []

	for row in _o2991c6d0.get_children():
		authored.append((row.get_node("Row/Label") as Label).text)

	for category in _oc091690b:
		var key: String = _oc091690b[category]["legend"]



		if key in authored or category == Enums.MarkerCategory.Tablet:
			continue

		var row: PanelContainer = _oefab9e0a.duplicate() as PanelContainer
		var icon: TextureRect = row.get_node("Row/Icon") as TextureRect

		row.name = str(Enums.MarkerCategory.find_key(category))
		_o2991c6d0.add_child(row)



		icon.custom_minimum_size = (_oefab9e0a.get_node("Row/Icon") as TextureRect).texture.get_size()
		icon.texture = _o14267668(category).normal

		(row.get_node("Row/Label") as Label).text = key

	_o2336f143()



func _o2336f143() -> void :
	var rows: Array[Dictionary] = [
		{"tablet": LEGEND_TABLET, "count": 3, "bag": 0}, 
		{"tablet": LEGEND_TABLET, "count": 0, "bag": 2}, 
		{"tablet": LEGEND_TABLET, "count": 0, "bag": 0}
	]

	for index in rows.size():
		var row: PanelContainer = _oefab9e0a.duplicate() as PanelContainer
		var icon: TextureRect = row.get_node("Row/Icon") as TextureRect
		var pin: TabletPin = _o0e88f139.instantiate() as TabletPin
		var slot: Control = Control.new()

		row.name = _od28d7dc5[index]
		_o2991c6d0.add_child(row)


		slot.custom_minimum_size = (_oefab9e0a.get_node("Row/Icon") as TextureRect).texture.get_size()
		slot.mouse_filter = Control.MOUSE_FILTER_IGNORE
		icon.add_sibling(slot)
		icon.queue_free()

		slot.add_child(pin)

		pin.mouse_filter = Control.MOUSE_FILTER_IGNORE
		pin.position = ((slot.custom_minimum_size - pin.custom_minimum_size) / 2.0).round()
		pin.display(rows[index])

		(row.get_node("Row/Label") as Label).text = _od28d7dc5[index]


func show_information() -> void :
	legend_popup.open()



func _oa080d114() -> void :
	legend_popup.close()






func _ob4169e0e() -> void :
	layout.modulate = _o8efdd8d0 if _o036b8348() else _o6a98f8eb




func _ob963ac55() -> void :
	rail.selection_changed.connect(_o979d6c2b)
	rail.picked.connect(_o7f6a5bef)
	rail.confirmed.connect(_o1c4c337b)
	rail.store_requested.connect(_o68627eb1)
	rail.store_all_requested.connect(_obcad326e)

	detail.store_pressed.connect(_o68627eb1)
	detail.teleport_pressed.connect(_o97e018e6)

	_o0e0acb8a.accepted.connect(_o3b66166e)
	_o0e0acb8a.amount_requested.connect(_o8ffa8f42)
	amount_popup.accepted.connect(_odc53af5b)



	rail.refreshed.connect(_o4e079a57)




func _o979d6c2b(key: String) -> void :
	for marker_key in marker_nodes:
		var pin: TabletPin = marker_nodes[marker_key] as TabletPin


		if pin != null:
			pin.set_selected(pin.tablet_key == key)

	_o4e079a57()


func _o4e079a57() -> void :
	var tablet: Dictionary = rail.state.get_entry(rail.selected_key)


	if tablet.is_empty():
		detail.clear()
		return

	var stored: int = rail.state._o1f0101ac(tablet.key)
	var bag: int = TabletState._o65351f04(rail.inventory, tablet.key)

	detail.display(tablet, rail.get_title(tablet), stored, bag, rail.state._o19af8b05(tablet.key))




func _o7f6a5bef(key: String) -> void :
	focus_marker(TabletConstants._oaba09d55(key))




func _o1c4c337b(_key: String) -> void :

	if detail._oa4d992aa.disabled:
		return

	detail._oa4d992aa.grab_focus()






func _o97e018e6(key: String) -> void :
	adrift_confirm._o13be6234(TabletState._of73493b0.bind(key))




func _o68627eb1(key: String) -> void :
	var tablet: Dictionary = rail.state.get_entry(key)
	var bag: int = TabletState._o65351f04(rail.inventory, key)


	if tablet.is_empty() or bag == 0:
		return

	_o0e0acb8a._oabc4109e(key, rail.get_title(tablet), bag)


func _o3b66166e() -> void :
	TabletState._o545ad172(rail.inventory, _o0e0acb8a.key, _o0e0acb8a.amount)

	_o0e0acb8a.close()




func _o8ffa8f42(maximum: int) -> void :
	amount_popup.set_title("INPUT_AMOUNT")
	amount_popup.open()
	amount_popup._of684e766(maximum, maximum)


	if InputDeviceManager._ode4fd6e0():
		amount_popup._ob3ba77c6()
	elif not Modules._o8fc0f70e:
		TextEntry.request(amount_popup.input_field, "ENTER_AMOUNT")


func _odc53af5b() -> void :
	var typed: String = Utils._ob31cb750(amount_popup.input_field.text)


	if not typed.is_valid_int():
		return

	amount_popup.close()

	_o0e0acb8a.set_amount(int(typed))

	_o3b66166e()


func _obcad326e() -> void :

	if store_all_confirmed:
		TabletState._o008caab2(rail.inventory)
		return

	ask_confirmation(tr("TABLETS_STORE_ALL_CONFIRM"), _o9d42f0a8)


func _o9d42f0a8() -> void :
	store_all_confirmed = true

	TabletState._o008caab2(rail.inventory)


func _o77bc170c() -> void :
	var pin: TabletPin = marker_nodes.get(TabletConstants._oaba09d55(rail.selected_key)) as TabletPin


	if pin == null:
		return

	pin._o97414a9c(Rect2( - elements_container.position, _o348a30d2.size))





func _o2e834655() -> bool:
	var room: Vector2 = _oa9b23534().size / get_base_scale()

	return room.x >= _o61777322.x and room.y >= _o61777322.y


func _occe7e0a3() -> float:
	return 1.0


func apply_layout() -> void :
	compact = not _o2e834655()


	if compact:
		set_anchors_preset(Control.PRESET_FULL_RECT)

		offset_left = _oea259552
		offset_top = _oea259552
		offset_right = - _oea259552
		offset_bottom = - _oea259552
	else:
		set_anchors_preset(Control.PRESET_CENTER)

		offset_left = - _o61777322.x / 2.0
		offset_top = - _o61777322.y / 2.0
		offset_right = _o61777322.x / 2.0
		offset_bottom = _o61777322.y / 2.0

	rail._o1b342a9c(compact)
	detail._o1b342a9c(compact)

	focus_entry = rail._o2616622a()


func handle_gui_scale_changed() -> void :
	apply_layout()

	super.handle_gui_scale_changed()


func _o796e5d14() -> void :

	if visible:
		apply_layout()




func _ode5f7e78() -> void :
	var view_x: float = scroll_container.scroll_horizontal
	var view_y: float = scroll_container.scroll_vertical
	var view_width: float = scroll_container.size.x
	var view_height: float = scroll_container.size.y


	var start_chunk_x: int = max(0, int(view_x / _o4dccb824) - 1)
	var start_chunk_y: int = max(0, int(view_y / _oce4ffdfd) - 1)
	var end_chunk_x: int = min(_o608c01cf - 1, int((view_x + view_width) / _o4dccb824) + 1)
	var end_chunk_y: int = min(_o5f8c003c - 1, int((view_y + view_height) / _oce4ffdfd) + 1)

	var new_needed: Dictionary = {}

	for cy in range(start_chunk_y, end_chunk_y + 1):
		for cx in range(start_chunk_x, end_chunk_x + 1):
			var chunk_pos: Vector2i = Vector2i(cx, cy)
			new_needed[chunk_pos] = true

			if not _ofb0862e2.has(chunk_pos) and not chunk_pos in chunk_load_queue:
				chunk_load_queue.append(chunk_pos)

	for chunk_pos in _ofb0862e2.keys():
		if not new_needed.has(chunk_pos) and not chunk_pos in chunk_unload_queue:
			chunk_unload_queue.append(chunk_pos)

	_ob4b13822 = new_needed


func _o2acafbce() -> void :
	while chunks_loading.size() < _o5f216c3a and not chunk_load_queue.is_empty():
		var chunk_pos: Vector2i = chunk_load_queue.pop_front()

		if not _ob4b13822.has(chunk_pos):
			continue

		if _ofb0862e2.has(chunk_pos) or chunks_loading.has(chunk_pos):
			continue

		var cx: int = chunk_pos.x
		var cy: int = chunk_pos.y
		var chunk_key: String = "map_tile_%d_%d" % [cx, cy]


		var resource_key: String = "full" if not legacy_mode else "small"

		if resource_key in Resources._o8e869c8a and chunk_key in Resources._o8e869c8a[resource_key]:
			var texture: Texture2D = Resources._o8e869c8a[resource_key][chunk_key]
			create_chunk_node(chunk_pos, texture)
			continue


		var texture_path: String = _oc2b8fff3 + chunk_key + ".png"

		if not ResourceLoader.exists(texture_path):
			continue

		ResourceLoader.load_threaded_request(texture_path)
		chunks_loading[chunk_pos] = texture_path


func _o2c2c06f6() -> void :
	if chunks_loading.is_empty():
		return

	var completed: Array = []

	for chunk_pos in chunks_loading.keys():
		var texture_path: String = chunks_loading[chunk_pos]
		var status: ResourceLoader.ThreadLoadStatus = ResourceLoader.load_threaded_get_status(texture_path)

		if status == ResourceLoader.THREAD_LOAD_LOADED:
			var texture: Texture2D = ResourceLoader.load_threaded_get(texture_path)
			if texture and _ob4b13822.has(chunk_pos):
				create_chunk_node(chunk_pos, texture)
			completed.append(chunk_pos)
		elif status == ResourceLoader.THREAD_LOAD_FAILED or status == ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
			completed.append(chunk_pos)

	for chunk_pos in completed:
		chunks_loading.erase(chunk_pos)


func create_chunk_node(chunk_pos: Vector2i, texture: Texture2D) -> void :
	if not texture:
		return

	if _ofb0862e2.has(chunk_pos):
		return

	var cx: int = chunk_pos.x
	var cy: int = chunk_pos.y

	chunk_textures[chunk_pos] = texture

	var chunk_rect: TextureRect = TextureRect.new()
	chunk_rect.texture = texture
	chunk_rect.position = Vector2(cx * _o4dccb824, cy * _oce4ffdfd)


	if legacy_mode:
		chunk_rect.stretch_mode = TextureRect.STRETCH_SCALE
		chunk_rect.custom_minimum_size = Vector2(_o4dccb824, _oce4ffdfd)
	else:
		chunk_rect.stretch_mode = TextureRect.STRETCH_KEEP

	_o43b04210.add_child(chunk_rect)
	chunk_nodes[chunk_pos] = chunk_rect
	_ofb0862e2[chunk_pos] = true


func _o0a3f6c49() -> void :
	if chunk_unload_queue.is_empty():
		return

	var chunk_pos: Vector2i = chunk_unload_queue.pop_front()

	if _ob4b13822.has(chunk_pos):
		return

	if not _ofb0862e2.has(chunk_pos):
		return

	if chunk_nodes.has(chunk_pos):
		var node: TextureRect = chunk_nodes[chunk_pos]
		node.queue_free()
		chunk_nodes.erase(chunk_pos)

	if chunk_textures.has(chunk_pos):
		chunk_textures.erase(chunk_pos)

	_ofb0862e2.erase(chunk_pos)








func handle_gui_input(event: InputEvent) -> void :
	if not event is InputEventMouseButton:
		return

	if event.button_index == MOUSE_BUTTON_WHEEL_DOWN or event.button_index == MOUSE_BUTTON_WHEEL_UP:
		scroll_container.accept_event()
		handle_zooming(event.button_index == MOUSE_BUTTON_WHEEL_DOWN)









func _o398af058(hovering: bool) -> void :
	hovering_map = hovering








func _od170032b() -> void :
	if visible:
		return

	hovering_map = false

	_oa3320c9a()





func _oa3320c9a() -> void :
	for chunk_pos in chunk_nodes:
		chunk_nodes[chunk_pos].queue_free()




	for chunk_pos in chunks_loading:
		var texture_path: String = chunks_loading[chunk_pos]

		if ResourceLoader.load_threaded_get_status(texture_path) != ResourceLoader.THREAD_LOAD_FAILED:
			ResourceLoader.load_threaded_get(texture_path)

	chunk_nodes.clear()
	chunk_textures.clear()
	_ofb0862e2.clear()
	_ob4b13822.clear()
	chunk_load_queue.clear()
	chunks_loading.clear()
	chunk_unload_queue.clear()


func handle_dimension_resized() -> void :
	if not _oc64a1b86:
		return

	scroll_container.size = _oa69f4d66()





func _ob16318b9(delta: float) -> void :
	if not InputDeviceManager._ode4fd6e0():
		return

	var tilt: Vector2 = InputDeviceManager._o316e6abe()

	if tilt.is_zero_approx():
		return



	var speed: float = _od730cb41 * (_o02a1dcfd if Input.is_action_pressed("ui_accept") else 1.0)
	var travel: Vector2 = tilt * speed * delta

	scroll_container.scroll_horizontal += int(travel.x)
	scroll_container.scroll_vertical += int(travel.y)











func _o7d407149(delta: float) -> void :
	if not InputDeviceManager._ode4fd6e0() or _o8ba1ff8a():
		return

	var tilt: float = InputDeviceManager._ob91db638(false).y

	if absf(tilt) < Modules.GameSettings.stick_deadzone_left:
		return

	zoom_tick += delta

	if zoom_tick <= _o6146eb02:
		return


	handle_zooming(tilt > 0.0)


func _o8ba1ff8a() -> bool:
	var owner_control: Control = get_viewport().gui_get_focus_owner()

	return is_instance_valid(owner_control) and rail.is_ancestor_of(owner_control)




func _process(delta: float) -> void :
	if not visible:
		return

	_o2acafbce()
	_o2c2c06f6()
	_o0a3f6c49()

	_ob16318b9(delta)
	_o7d407149(delta)





	if (hovering_map and (Input.is_action_pressed("zoom_in") or Input.is_action_just_released("zoom_in"))) or zoom_in:
		zoom_tick += delta

		if zoom_tick > 0.02:
			handle_zooming()
	elif (hovering_map and (Input.is_action_pressed("zoom_out") or Input.is_action_just_released("zoom_out"))) or zoom_out:
		zoom_tick += delta

		if zoom_tick > 0.02:
			handle_zooming(true)

	var now_ms: int = Time.get_ticks_msec()


	StateHub.markers._oe82d837c(now_ms)

	_oef7a3587(now_ms)
	_oc6e3de14()
	_o77bc170c()
	_ode5f7e78()
