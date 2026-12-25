class_name HousingHUD

extends DraggableTracker



































@onready var owner_label: Label = $"Frame/Container/Header/Elements/Owner"


@onready var mode_label: Label = $"Frame/Container/Status/Lines/Row/Mode"


@onready var elements_panel: Control = $"Frame/Container/Body"


@onready var elements_list: GridContainer = $"Frame/Container/Body/Catalog/Scroll/List"


@onready var layer_label: Label = $"Frame/Container/Footer/Layer"


@onready var comfort_row: Tooltip = $"Frame/Container/Status/Lines/Row/Comfort"


@onready var comfort_label: Label = $"Frame/Container/Status/Lines/Row/Comfort/Label"


@onready var _o1caa1a39: Tooltip = $"Frame/Container/Status/Lines/Social/Privacy"
@onready var privacy_icon: TextureRect = $"Frame/Container/Status/Lines/Social/Privacy/Icon"
@onready var _o73d54c3b: Label = $"Frame/Container/Status/Lines/Social/Privacy/Label"


@onready var _od078f2e2: Tooltip = $"Frame/Container/Status/Lines/Social/Visitors"
@onready var _o86430784: Label = $"Frame/Container/Status/Lines/Social/Visitors/Label"


@onready var _o20fdb25c: Tooltip = $"Frame/Container/Status/Lines/Social/Rating"
@onready var rating_label: Label = $"Frame/Container/Status/Lines/Social/Rating/Label"


@onready var stop_button: TextureButton = $"Frame/Container/Header/Elements/Stop Button"


@onready var _o5c56e052: Tooltip = $"Frame/Container/Header/Elements/Stop Button/Tooltip"


@onready var guide_button: Button = $"Frame/Container/Header/Elements/Guide Button"


@onready var _oc2774112: Tooltip = $"Frame/Container/Header/Elements/Guide Button/Tooltip"



@onready var list_header: PanelContainer = $"Frame/Container/Body/List Header"


@onready var back_button: Button = $"Frame/Container/Body/List Header/Elements/Back Button"


@onready var list_title: Label = $"Frame/Container/Body/List Header/Elements/Title"


@onready var scroll_container: ScrollContainer = $"Frame/Container/Body/Catalog/Scroll"


@onready var search_input: LineEdit = $"Frame/Container/Body/Search Row/Search"


@onready var _o3b4ae5d9: Checkmark = $"Frame/Container/Body/Search Row/Buildable/Check"


@onready var _o7b7b31b6: Tooltip = $"Frame/Container/Body/Search Row/Buildable"


@onready var type_filter_dropdown: OptionButton = $"Frame/Container/Body/Filter Row/Type"


@onready var _od0ffe3fc: HBoxContainer = $"Frame/Container/Body/Variant Row"


@onready var _o00b0509e: Tooltip = $"Frame/Container/Body/Variant Row/Light"


@onready var _o5314b061: Checkmark = $"Frame/Container/Body/Variant Row/Light/Check"


@onready var _o73bd6d87: Tooltip = $"Frame/Container/Body/Variant Row/Timber"


@onready var _o31f3691a: Checkmark = $"Frame/Container/Body/Variant Row/Timber/Check"


@onready var material_filter_dropdown: OptionButton = $"Frame/Container/Body/Filter Row/Material"


@onready var search_empty_label: Label = $"Frame/Container/Body/Catalog/Search Empty"


@onready var footer: HBoxContainer = $"Frame/Container/Footer"


@onready var tool_row: GridContainer = $"Frame/Container/Footer/Tools"



@onready var placement_row: GridContainer = $"Frame/Container/Footer/Placement"


@onready var _ocbf40854: Array[TextureButton] = [
	$"Frame/Container/Footer/Placement/Flip", 
	$"Frame/Container/Footer/Placement/Rotate", 
	$"Frame/Container/Footer/Placement/Pivot", 
	$"Frame/Container/Footer/Placement/Place"
]


@onready var layer_pick_button: TextureButton = $"Frame/Container/Footer/Placement/Layer"


@onready var _o4ec68f5b: Tooltip = $"Frame/Container/Footer/Placement/Layer"


@onready var tool_buttons: Dictionary = {
	BuildController.TOOL_UNDO: $"Frame/Container/Footer/Tools/Undo", 
	BuildController._obbd2e091: $"Frame/Container/Footer/Tools/Redo", 
	BuildController._o1f9cdfc6: $"Frame/Container/Footer/Tools/Eyedropper", 
	BuildController._o42468226: $"Frame/Container/Footer/Tools/Box Fill", 
	BuildController._o2f50134b: $"Frame/Container/Footer/Tools/Box Outline", 
	BuildController._o660f5d7b: $"Frame/Container/Footer/Tools/Replace", 
	BuildController._o6176bf4c: $"Frame/Container/Footer/Tools/Move", 
	BuildController._o0cc8acd5: $"Frame/Container/Footer/Tools/Remove", 
	BuildController._o0be46e19: $"Frame/Container/Footer/Tools/Grid", 
	BuildController._o696525d7: $"Frame/Container/Footer/Tools/Layers", 
	BuildController._ob53c6891: $"Frame/Container/Footer/Tools/Blueprints"
}




@onready var _o748cb5d2: HBoxContainer = $"Frame/Container/Body/List Header/Elements/Tabs"


@onready var catalog_tabs: Dictionary = {
	HousingCatalogFilter._oa08b4ca6: $"Frame/Container/Body/List Header/Elements/Tabs/Build", 
	HousingCatalogFilter._o0732aae4: $"Frame/Container/Body/List Header/Elements/Tabs/Furniture"
}


@onready var _o2c84fb21: HBoxContainer = $"Frame/Container/Body/Search Row"


@onready var _ob594ed63: HBoxContainer = $"Frame/Container/Body/Filter Row"


@onready var catalog_frame: NinePatchRect = $"Frame/Container/Body/Catalog"




@onready var _o521db2eb: NinePatchRect = $"Frame/Container/Body/Blueprints"


@onready var _o10334046: LineEdit = $"Frame/Container/Body/Blueprints/Container/Save Row/Name"


@onready var blueprint_list: VBoxContainer = $"Frame/Container/Body/Blueprints/Container/Scroll/List"


@onready var blueprint_scroll: ScrollContainer = $"Frame/Container/Body/Blueprints/Container/Scroll"


@onready var _obcd36916: Label = $"Frame/Container/Body/Blueprints/Container/Empty"


@onready var blueprint_status_label: Label = $"Frame/Container/Body/Blueprints/Container/Cost"


@onready var _o9475888e: Checkmark = $"Frame/Container/Body/Blueprints/Container/Actions/Mirror/Check"


@onready var blueprint_paste_button: Button = $"Frame/Container/Body/Blueprints/Container/Actions/Paste"


@onready var _oefe53706: Button = $"Frame/Container/Body/Blueprints/Container/Actions/Delete"





@onready var housing: Housing = $"../Housing"








var is_owner: bool = false


var is_roommate: bool = false




var showing_blueprints: bool = false


var blueprints: Array = []


var selected_blueprint: String = ""



var _o1159ffa0: bool = false


var _oddbe7881: PackedScene = preload("res://resources/teleport_element.tscn")



var building: bool = false







var mode_state: String = "visiting"


var previous_mode_state: String = ""


var _odc282cc6: String = ""


var _oebb0985b: int = 0


var current_decoration_category: String = ""


var current_kit_material: String = ""


var kit_light: bool = false


var kit_timbered: bool = false


var architecture_level: int = 1



var list_cache: Dictionary = {}


var stale_views: Dictionary = {}


var build_queue: Array = []


var is_building: bool = false


var build_initial_key: String = ""


var inventory: ContainerNode = null


var _o441528b3: bool = true


var results_shown: bool = false


var _ofbcd623f: bool = false



var catalog_scrolling: bool = false




var catalog_tab: String = HousingCatalogFilter._oa08b4ca6


var search_query: String = ""


var type_filter: String = ""


var material_filter: String = ""


var buildable_only: bool = false



var _o360806a2: Array = [""]


var _o6a54c24b: Array = [""]




var guild_mode: bool = false




var comfort_shown: float = -1.0


var _odd52d0f5: int = 0


var comfort_tween: Tween


var page_tween: Tween


var _o466858ef: String = ""


var _obefd092d: bool = false


var _o87cca819: Tween




var _ob81ec2ae: PackedScene = preload("res://resources/housing/housing_grid_element.tscn")


var _o5f1e919f: PackedScene = preload("res://resources/housing/housing_material_element.tscn")


var _o27691882: PackedScene = preload("res://resources/housing/housing_element.tscn")


var _oc9b84635: PackedScene = preload("res://resources/housing/housing_tileset_section.tscn")




var _was_visible_before_menu: bool = false


var _o94f3967d: float = 0.0









const _ob05d16b2: Dictionary = {
	HousingCatalogFilter._oa08b4ca6: ["", Autotile._o7660d8ed, Autotile.KIND_WALL, Autotile._oebac6539, Autotile._oe9be5d8d], 
	HousingCatalogFilter._o0732aae4: [""]
}


const _o83c75ec5: Dictionary = {
	HousingCatalogFilter._oa08b4ca6: ["HOUSING_FILTER_ALL_TYPES", "HOUSING_FILTER_FLOORS", "HOUSING_FILTER_WALLS", "HOUSING_FILTER_DOORS", "HOUSING_FILTER_WINDOWS"], 
	HousingCatalogFilter._o0732aae4: ["HOUSING_FILTER_ALL_TYPES"]
}


const _ofdafef91: Dictionary = {
	HousingCatalogFilter._oa08b4ca6: "HOUSING_TAB_BUILD", 
	HousingCatalogFilter._o0732aae4: "HOUSING_TAB_FURNITURE"
}


const _o6ee4ebe9: String = "root:"


const _o42b12f1d: String = "kit_material:"


const _o80860bf8: int = 3



const _o027be1da: Dictionary = {
	Autotile._o7660d8ed: "HOUSING_PIECE_FLOOR", 
	Autotile.KIND_WALL: "HOUSING_PIECE_WALL", 
	Autotile._oebac6539: "HOUSING_PIECE_DOORWAY", 
	Autotile._oe9be5d8d: "HOUSING_PIECE_WINDOW"
}


const _o33f0d705: int = 10


const _o8d8729b2: String = "recent"


const _o02a96758: String = "favorites"




const _obd717b6f: float = 0.5


const _o7267d16a: float = 16.0




const LAYER_PICK_TEXTURES: Array[Array] = [
	[preload("res://resources/build_buttons/layer_1.tres"), preload("res://resources/build_buttons/layer_1_hover.tres"), preload("res://resources/build_buttons/layer_1_pressed.tres"), preload("res://resources/build_buttons/layer_1_disabled.tres")], 
	[preload("res://resources/build_buttons/layer_2.tres"), preload("res://resources/build_buttons/layer_2_hover.tres"), preload("res://resources/build_buttons/layer_2_pressed.tres"), preload("res://resources/build_buttons/layer_2_disabled.tres")], 
	[preload("res://resources/build_buttons/layer_3.tres"), preload("res://resources/build_buttons/layer_3_hover.tres"), preload("res://resources/build_buttons/layer_3_pressed.tres"), preload("res://resources/build_buttons/layer_3_disabled.tres")]
]




const _o09e42aba: String = "#4dcc4d"


const _o4bfaa3e9: String = "#b3b3b3"


const _o581ed2e8: int = 32




const _o40844489: String = "HOUSING_COMFORT_"


const _o048425df: String = "HOUSING_KIND_"




const _o4221f176: int = 2


const _oad4f7e61: int = 10


const _of0add4b9: Color = Color(1.0, 0.6, 0.6, 1.0)


const _ocd57c765: float = 1.0




const _oae547b92: float = 0.3
const _o55c032dc: float = 0.15


const _oa7a8b0cb: Color = Color(0.961, 0.835, 0.212, 1.0)


const _oa9b5b930: float = 0.15
const _ofc69c4a3: float = 0.15
const _o96d1b8a8: float = 0.14



const _o3752892a: float = 0.05
const _o10a8fbc1: float = 0.18
const _o010237ca: float = 0.6


const _o85085878: float = 64.0






signal build_mode_toggled(enabled: bool)


signal piece_placement_requested(piece_type: String)


signal decoration_placement_requested(key: String)


signal cancel_mode_requested()


signal flip_requested()


signal rotate_requested()


signal pivot_requested()


signal place_requested()


signal layer_cycle_requested()


signal lock_reason_displayed(message: String)


signal tool_requested(tool: String)


signal blueprint_save_requested(blueprint_name: String)


signal blueprint_paste_requested(blueprint_name: String, mirrored: bool)







func _ready() -> void :

	hide()


	enabled = true


	_o94f3967d = catalog_frame.custom_minimum_size.y

	_o1ca9bd65()

	super ()



	process_while_hidden = true

	set_process(false)

	_od345a4b4()
	_o35be8533()

	_o36e45c82(type_filter_dropdown)
	_o36e45c82(material_filter_dropdown)

	scroll_container.scroll_started.connect(_od3b65ce2)
	scroll_container.scroll_ended.connect(_oa003b617)
	scroll_container.gui_input.connect(_o59b035e4)

	_o5e2d605f()



func _o05de63bb() -> void :
	fit_catalog_to_screen()

	super._o05de63bb()


func handle_gui_scale_changed() -> void :
	super.handle_gui_scale_changed()

	_o05de63bb()




func fit_catalog_to_screen() -> void :
	if _o94f3967d <= 0.0 or not catalog_frame.is_visible_in_tree():
		return

	var current: float = catalog_frame.custom_minimum_size.y


	var needed: float = container.get_combined_minimum_size().y - current + _o94f3967d + _o482e8742().y

	var room: float = _od25041f5().y / frame.scale.y - 2.0 * _of5c2aa3d
	var height: float = clampf(_o94f3967d - (needed - room), _o85085878, _o94f3967d)

	if not is_equal_approx(height, current):
		catalog_frame.custom_minimum_size.y = height
















func _o46b8768c() -> void :
	super ()

	header.mouse_filter = Control.MOUSE_FILTER_STOP
	scroll_container.mouse_filter = Control.MOUSE_FILTER_STOP
	search_input.mouse_filter = Control.MOUSE_FILTER_STOP
	_o7b7b31b6.mouse_filter = Control.MOUSE_FILTER_PASS
	_o00b0509e.mouse_filter = Control.MOUSE_FILTER_PASS
	_o73bd6d87.mouse_filter = Control.MOUSE_FILTER_PASS
	_o5c56e052.mouse_filter = Control.MOUSE_FILTER_PASS
	_oc2774112.mouse_filter = Control.MOUSE_FILTER_PASS
	comfort_row.mouse_filter = Control.MOUSE_FILTER_PASS
	_o10334046.mouse_filter = Control.MOUSE_FILTER_STOP
	blueprint_scroll.mouse_filter = Control.MOUSE_FILTER_STOP



func _o5e2d605f() -> void :
	for button in frame.find_children("*", "BaseButton", true, false):
		button.pressed.connect(ControlFlash.press.bind(button))








func refresh_visibility() -> void :
	var expanded: bool = building and not collapsed
	var opening: bool = expanded and not elements_panel.visible

	elements_panel.visible = expanded



	footer.visible = expanded or (building and _ob756edfc())

	if opening:
		ease_in([elements_panel, footer])

	for tool in tool_buttons:
		tool_buttons[tool].visible = _o455beedb(tool)

	_o2c84fb21.visible = not showing_blueprints
	_ob594ed63.visible = not showing_blueprints
	list_header.visible = not showing_blueprints

	_o2ebf9b0e()

	catalog_frame.visible = not showing_blueprints
	_o521db2eb.visible = showing_blueprints



	placement_row.visible = building and _ob756edfc()
	layer_label.visible = building and not guild_mode and not placement_row.visible
	layer_pick_button.visible = not guild_mode

	collapse_button.visible = expanded
	expand_button.visible = (building and collapsed) or ( not building and (is_owner or is_roommate))
	stop_button.visible = building


	guide_button.visible = (is_owner or is_roommate) and not guild_mode


func finish_build() -> void :
	is_building = false
	set_process(false)



	UIManager._ocede837d(self)

	if elements_list.columns > 1:
		bind_grid_neighbours(elements_list.get_child_count(), elements_list)


	if results_shown:
		return

	var final_key: String = _o15c37bfc()
	list_cache[final_key] = elements_list.get_children().duplicate()

	if final_key != build_initial_key:
		list_cache[build_initial_key] = list_cache[final_key]








func _oac1a4a20(event: InputEvent) -> void :
	var press: InputEventMouseButton = event as InputEventMouseButton

	if press != null and press.pressed and press.button_index == MOUSE_BUTTON_LEFT:
		catalog_scrolling = false


func reset_scroll() -> void :
	scroll_container.release_focus()
	scroll_container.mouse_filter = Control.MOUSE_FILTER_PASS



func _od3b65ce2() -> void :
	catalog_scrolling = true
	Tooltip._oe2227eca = true

	get_tree().call_group(Tooltip._o0d831259, "dismiss")


func _oa003b617() -> void :
	catalog_scrolling = false
	Tooltip._oe2227eca = false





func _o59b035e4(event: InputEvent) -> void :
	var wheel: InputEventMouseButton = event as InputEventMouseButton

	if wheel == null or not wheel.pressed or not wheel.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
		return

	var direction: int = -1 if wheel.button_index == MOUSE_BUTTON_WHEEL_UP else 1


	var notches: float = wheel.factor if wheel.factor > 0.0 else 1.0

	scroll_container.scroll_vertical += int(direction * _ocebcc63d() * notches)
	scroll_container.accept_event()



func _ocebcc63d() -> float:
	for entry in elements_list.find_children("*", "BaseButton", true, false):
		var row: Control = entry as Control


		if row.visible and row.size.y > 0.0:
			return row.size.y + row.get_parent().get_theme_constant("v_separation")

	return scroll_container.get_v_scroll_bar().page / 8.0











func _oaf76981e() -> bool:
	if not is_visible_in_tree() or not elements_panel.visible:
		return false



	if InputDeviceManager._ode4fd6e0():
		return false



	return elements_panel.get_global_rect().has_point(elements_panel.get_global_mouse_position())











func _o1abd56e3(owner_display_name: String, is_house_owner: bool, is_house_roommate: bool) -> void :
	is_owner = is_house_owner
	is_roommate = is_house_roommate


	owner_label.text = tr("HOUSING_HUD_OWNER") % [owner_display_name]



	set_build_mode(false)

	show()
	ease_in([frame])




func _o13c8079d() -> void :
	is_owner = false
	is_roommate = false
	current_decoration_category = ""
	current_kit_material = ""
	catalog_tab = HousingCatalogFilter._oa08b4ca6

	end_browse()
	_o02c2b9fd()



	_was_visible_before_menu = false

	_o76058fed()
	elements_panel.hide()

	comfort_shown = -1.0
	_o466858ef = ""


	_o86430784.text = ""

	showing_blueprints = false
	tool_buttons[BuildController._ob53c6891].set_pressed_no_signal(false)
	comfort_row.hide()

	set_build_mode(false)
	hide()









func set_build_mode(build_enabled: bool) -> void :

	clear_mode_override()

	building = build_enabled

	current_decoration_category = ""
	current_kit_material = ""

	if build_enabled:
		set_mode_state("building")
		_o7e0609ac(0)
		elements_list.columns = 7 if _o441528b3 else 1

		select_catalog_tab(catalog_tab)
	else:
		set_mode_state(_o59819993())

		end_browse()

	refresh_visibility()





func handle_build_mode_pressed() -> void :
	if not is_owner and not is_roommate:
		return



	if guild_mode:
		var game: Game = get_tree().current_scene as Game

		if game:
			game.interface.guild_housing._o3ea2ed09()

		return


	var new_state: bool = not Modules._o5e6ea8bc
	Modules._o5e6ea8bc = new_state

	set_build_mode(new_state)


	build_mode_toggled.emit(new_state)


func handle_expand_pressed() -> void :
	set_collapsed(false)

	if not building:
		handle_build_mode_pressed()



func handle_collapse_button() -> void :
	if _o87cca819 and _o87cca819.is_running():
		return

	if Modules.GameSettings.reduced_effects:
		set_collapsed(true)
		return

	var drawn_up: float = elements_panel.size.y + footer.size.y + 2.0 * container.get_theme_constant("separation")
	var grow: Control.GrowDirection = container.grow_vertical


	container.grow_vertical = Control.GROW_DIRECTION_END
	frame.clip_contents = true


	_o87cca819 = create_tween().set_parallel()
	_o87cca819.tween_property(frame, "offset_bottom", frame.offset_bottom - drawn_up, _o96d1b8a8).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	_o87cca819.tween_property(elements_panel, "modulate:a", 0.0, _o96d1b8a8)
	_o87cca819.tween_property(footer, "modulate:a", 0.0, _o96d1b8a8)
	_o87cca819.chain().tween_callback(_o1a4a63d9.bind(grow))




func _o1a4a63d9(grow: Control.GrowDirection) -> void :
	frame.clip_contents = false
	container.grow_vertical = grow

	set_collapsed(true)




func ease_in(controls: Array) -> void :
	for control in controls:
		control.modulate.a = 1.0

	if Modules.GameSettings.reduced_effects:
		return

	for control in controls:
		control.modulate.a = 0.0
		control.create_tween().tween_property(control, "modulate:a", 1.0, _ofc69c4a3)








func _o408c1333(guild_name: String) -> void :
	guild_mode = true
	is_owner = true
	catalog_tab = HousingCatalogFilter._o0732aae4

	owner_label.text = tr("GUILD_AREA_BUILD_TITLE") % guild_name



	_o76058fed()

	show()
	set_build_mode(true)



func _o321f65f9() -> void :
	if not guild_mode:
		return

	guild_mode = false
	catalog_tab = HousingCatalogFilter._oa08b4ca6



	is_owner = housing.is_owner if housing else false

	_o76058fed()
	set_build_mode(false)
	hide()



func _o0963117e() -> Array:
	if not guild_mode:
		return Utils._o105e7ec9()

	var game: Game = get_tree().current_scene as Game

	return game.build_controller._oaee96c93() if game else []





func _obbb92875(key: String) -> bool:
	return StateHub.guild._o90160ee5(key) if guild_mode else housing.unlocked_recipes.has(key)





func _o25ad1d47(key: String) -> bool:
	return false if guild_mode else housing.built_unique_decorations.has(key)







func load_housing_list() -> void :

	build_queue.clear()
	is_building = false
	set_process(false)



	for child in elements_list.get_children():
		elements_list.remove_child(child)

		if results_shown:
			child.queue_free()

	results_shown = false
	search_empty_label.hide()

	_o2ebf9b0e()
	_o340c202a()

	if _o879db7d7():
		load_search_results()
		return



	var is_root: bool = current_decoration_category.is_empty() and current_kit_material.is_empty() and not guild_mode

	var is_kind_page: bool = not current_decoration_category.is_empty() and _oa0e1e9dd(current_decoration_category).size() > 1


	elements_list.columns = 1 if (is_root or is_kind_page or not _o441528b3) else 7

	if not current_kit_material.is_empty() and _o441528b3:
		elements_list.columns = _o80860bf8

	var initial_key: String = _o15c37bfc()


	if stale_views.has(initial_key) and list_cache.has(initial_key):
		drop_cached_view(initial_key)

	if list_cache.has(initial_key):
		for child in list_cache[initial_key]:
			elements_list.add_child(child)

		var from_bank: bool = _o9586ec07()

		for element in _off4071fe():
			element.update_level_requirement(architecture_level)

			if inventory:
				element._o1f469fd5(inventory, from_bank)


			if element._oeb3cef79:
				refresh_card(element)

			if _obefd092d:
				fan_out(element)

		return


	build_initial_key = initial_key

	if not current_kit_material.is_empty():
		load_kit_material_page()
	elif is_kind_page:
		load_decoration_kinds(current_decoration_category)
	elif not current_decoration_category.is_empty():
		load_decorations_in_category(current_decoration_category)
	elif guild_mode:

		load_decoration_categories()
	else:
		load_root_menu()

	_o973414b1()


func _o973414b1() -> void :

	if not build_queue.is_empty():
		is_building = true
		set_process(true)
	else:
		finish_build()




func _o340c202a() -> void :
	var page: String = _o15c37bfc()
	var opened: bool = page != _o466858ef and not _o879db7d7()

	_o466858ef = page
	_obefd092d = opened and not current_kit_material.is_empty() and not Modules.GameSettings.reduced_effects


	if opened and _o18800d0b():
		scroll_container.scroll_vertical = 0

	if page_tween:
		page_tween.kill()

	elements_list.modulate.a = 1.0

	if not opened or Modules.GameSettings.reduced_effects:
		return

	elements_list.modulate.a = 0.0

	page_tween = create_tween()
	page_tween.tween_property(elements_list, "modulate:a", 1.0, _oa9b5b930)





func fan_out(element: HousingBuildElement) -> void :
	var resting: float = HousingBuildElement._of667165b if element.is_locked() else 1.0
	var tween: Tween = element.create_tween()

	element.scale = Vector2.ONE * _o010237ca
	element.modulate.a = 0.0

	tween.tween_interval(element.get_index() * _o3752892a)
	tween.tween_property(element, "scale", Vector2.ONE, _o10a8fbc1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(element, "modulate:a", resting, _o10a8fbc1)



func _o18800d0b() -> bool:
	return not _o879db7d7() and not (current_decoration_category.is_empty() and current_kit_material.is_empty())




func _o2ebf9b0e() -> void :
	back_button.visible = _o18800d0b()

	_o798429cc()
	_o748cb5d2.visible = not guild_mode and not back_button.visible
	list_title.visible = not _o748cb5d2.visible
	list_title.text = _o24090966()


func _o24090966() -> String:
	if not current_decoration_category.is_empty():
		return get_group_name(_o40844489, current_decoration_category)

	if not current_kit_material.is_empty() and not _o879db7d7():
		return Utils._oea557eab(current_kit_material)

	if _o879db7d7():
		return tr("HOUSING_LIST_RESULTS")

	return tr(_ofdafef91[catalog_tab])


func _o15c37bfc() -> String:
	if not current_decoration_category.is_empty():
		return "decor_category:" + current_decoration_category

	if not current_kit_material.is_empty():
		return _o42b12f1d + "%s:%s:%s" % [current_kit_material, kit_light, kit_timbered]

	return _o6ee4ebe9 + catalog_tab


func _o76058fed() -> void :
	build_queue.clear()
	is_building = false
	set_process(false)

	for state_key in list_cache:
		for element in list_cache[state_key]:
			element.queue_free()

	list_cache.clear()
	stale_views.clear()




func load_root_menu() -> void :
	create_entry_section(tr("FAVORITES"), get_favorites())

	create_entry_section(tr("RECENT"), _o36fc1675())

	match catalog_tab:

		HousingCatalogFilter._oa08b4ca6:
			create_root_section(tr("HOUSING_BUILD_MATERIALS"), _o4f82019b(), _of4d7d9cb, _o5f1e919f)


		HousingCatalogFilter._o0732aae4:
			create_root_section(tr("DECORATIONS"), _oc6bb69b8(), _o27ed4840, _ob81ec2ae)








func create_root_section(title: String, groups: Dictionary, selected: Callable, grid_scene: PackedScene) -> void :
	if groups.is_empty():
		return

	var section_container: Container = _o7ab4594a(title)
	var element_scene: PackedScene = grid_scene if _o441528b3 else _o27691882


	for group_key in groups.keys():
		var descriptor: Dictionary = _o049e9e73(group_key, groups[group_key], selected.bind(group_key))

		descriptor.container = section_container
		descriptor.scene = element_scene

		build_queue.push_back(descriptor)









func _o049e9e73(group_key: String, group: Dictionary, callback: Callable) -> Dictionary:
	var icon_key: String = group.get("icon_key", "")

	return {
		"key": icon_key if not icon_key.is_empty() else group_key, 
		"name": group.get("name", group_key.capitalize()), 
		"level": group.get("level", 1), 
		"experience": 0, 
		"materials": [], 
		"callback": callback
	}





func _o7ab4594a(title: String) -> Container:
	var section: HousingTilesetSection = _oc9b84635.instantiate()
	var is_first: bool = elements_list.get_child_count() == 0

	elements_list.add_child(section)
	section._oc6173260(title)

	if is_first:
		section.separator.hide()


	section.flow.add_theme_constant_override("h_separation", 0)
	section.flow.add_theme_constant_override("v_separation", 0)


	if _o441528b3:
		return section.flow

	var vbox: VBoxContainer = VBoxContainer.new()

	vbox.size_flags_horizontal = Control.SIZE_FILL
	vbox.add_theme_constant_override("separation", 0)

	section.flow.replace_by(vbox)
	section.flow.queue_free()

	return vbox







func create_entry_section(title: String, keys: Array) -> void :
	var definitions: Array = []
	var listed: Array = []


	for key in keys:
		var definition: Dictionary = _o7c653432(str(key))

		if not definition.is_empty() and not definition.key in listed:
			definitions.append(definition)
			listed.append(definition.key)

	if definitions.is_empty():
		return

	var section_container: Container = _o7ab4594a(title)
	var element_scene: PackedScene = _ob81ec2ae if _o441528b3 else _o27691882

	for definition in definitions:
		var descriptor: Dictionary = _o291438e4(definition)

		descriptor.container = section_container
		descriptor.scene = element_scene

		build_queue.push_back(descriptor)





func _o291438e4(definition: Dictionary) -> Dictionary:
	var key: String = definition.get("key", "")
	var is_piece: bool = Utils.piece_definitions.has(key)

	return {
		"key": key, 
		"name": Utils._o0bd4b974(key), 
		"level": definition.get("level", 1), 
		"experience": definition.get("experience", 0), 
		"materials": definition.get("materials", []), 
		"unlock_refusal": get_unlock_refusal(definition), 
		"card": true, 
		"callback": choose_piece.bind(key) if is_piece else _o1d8ef40e.bind(key)
	}






func get_unlock_refusal(definition: Dictionary) -> String:
	var key: String = definition.get("key", "")

	if not definition.get("unlockable", false) or _obbb92875(key):
		return ""

	return "housing:PIECE_LOCKED" if Utils.piece_definitions.has(key) else "housing:DECORATION_LOCKED"









func _o7c653432(key: String) -> Dictionary:
	if Utils.piece_definitions.has(key):
		var piece_definition: Dictionary = Utils.piece_definitions[key]

		if guild_mode or HousingBuildTools._o0f7fb0b1(piece_definition) or (piece_definition.get("unlockable", false) and not housing.unlocked_recipes.has(key)):
			return {}

		var folded: Dictionary = piece_definition.duplicate()

		folded["key"] = key

		return folded

	for decoration_definition in _o0963117e():
		if decoration_definition.get("key", "") != key:
			continue

		if decoration_definition.get("unlockable", false) and not _obbb92875(key):
			return {}

		if decoration_definition.get("onlyOne", false) and _o25ad1d47(key):
			return {}

		return decoration_definition

	return {}



func _o08c47eca() -> Array:
	return _o0963117e().filter( func(definition: Dictionary) -> bool: return not (definition.get("onlyOne", false) and _o25ad1d47(definition.get("key", ""))))





func _ob939784b(category: String) -> Array:
	var members: Array = _o08c47eca().filter( func(definition: Dictionary) -> bool: return HousingCatalogFilter.get_category(definition) == category)

	return HousingCatalogFilter._of0483c79(members)





func _oa0e1e9dd(category: String) -> Array:
	var kinds: Array = HousingCatalogFilter._o3c101c30(_ob939784b(category))

	return HousingCatalogFilter._o50b2d773(kinds, get_group_names(_o048425df, kinds))





func _oc6bb69b8() -> Dictionary:
	var categories: Array = HousingCatalogFilter._o4690868d(_o08c47eca())
	var names: Dictionary = get_group_names(_o40844489, categories)
	var undefined: Texture = Resources.Items.get("undefined", null)
	var collected: Dictionary = {}

	for category in HousingCatalogFilter._o50b2d773(categories, names):
		var level: int = -1
		var icon_key: String = ""

		for definition in _ob939784b(category):
			var key: String = definition.get("key", "")

			level = int(definition.get("level", 1)) if level == -1 else mini(level, int(definition.get("level", 1)))

			if icon_key.is_empty() and Resources._ob2d73ee5(key) != undefined:
				icon_key = key

		collected[category] = {"name": names[category], "level": maxi(level, 1), "icon_key": icon_key}

	return collected






func get_group_names(prefix: String, groups: Array) -> Dictionary:
	var names: Dictionary = {}

	for group in groups:
		names[group] = get_group_name(prefix, group)

	return names





func get_group_name(prefix: String, group: String) -> String:
	var key: String = prefix + group.to_upper()
	var group_name: String = tr(key)

	return group.capitalize() if group_name == key else group_name



func load_decoration_categories() -> void :
	var categories: Dictionary = _oc6bb69b8()

	if categories.size() == 1:
		current_decoration_category = categories.keys()[0]
		load_decorations_in_category(current_decoration_category)

		return

	for category in categories:
		build_queue.push_back(_o049e9e73(category, categories[category], _o27ed4840.bind(category)))




func load_decorations_in_category(category: String) -> void :
	for definition in _ob939784b(category):
		build_queue.push_back(_o291438e4(definition))





func load_decoration_kinds(category: String) -> void :
	var members: Array = _ob939784b(category)
	var element_scene: PackedScene = _ob81ec2ae if _o441528b3 else _o27691882

	for kind in _oa0e1e9dd(category):
		var section_container: Container = _o7ab4594a(get_group_name(_o048425df, kind))

		for definition in members:
			if HousingCatalogFilter.get_kind(definition) != kind:
				continue

			var descriptor: Dictionary = _o291438e4(definition)

			descriptor.container = section_container
			descriptor.scene = element_scene

			build_queue.push_back(descriptor)




func _o27ed4840(category: String) -> void :
	current_decoration_category = category
	load_housing_list()







func _o4f82019b() -> Dictionary:
	var materials: Dictionary = HousingBuildTools._o02e5a636()
	var keys: Array = materials.keys()
	var collected: Dictionary = {}

	for kit_material in keys:
		materials[kit_material].name = Utils._oea557eab(kit_material)

	keys.sort_custom( func(first: String, second: String) -> bool:
		if materials[first].level != materials[second].level:
			return materials[first].level < materials[second].level

		return materials[first].name.naturalnocasecmp_to(materials[second].name) < 0)

	for kit_material in keys:
		collected[kit_material] = materials[kit_material]

	return collected




func _of4d7d9cb(kit_material: String) -> void :
	current_kit_material = kit_material
	kit_light = false
	kit_timbered = false

	load_housing_list()



func load_kit_material_page() -> void :
	for key in HousingBuildTools._ob538e1e9(current_kit_material, kit_light, kit_timbered):
		var definition: Dictionary = _o7c653432(key)

		if definition.is_empty():
			continue

		var descriptor: Dictionary = _o291438e4(definition)

		descriptor.scene = _o5f1e919f if _o441528b3 else _o27691882

		if _o441528b3:
			descriptor.name = tr(_o027be1da[HousingBuildTools._o0164c0e4(definition)])

		build_queue.push_back(descriptor)



func _o798429cc() -> void :
	var on_page: bool = not current_kit_material.is_empty() and not _o879db7d7() and not showing_blueprints

	_o00b0509e.visible = on_page and HousingBuildTools._occf3213c(current_kit_material, true, false)
	_o73bd6d87.visible = on_page and HousingBuildTools._occf3213c(current_kit_material, false, true)
	_od0ffe3fc.visible = _o00b0509e.visible or _o73bd6d87.visible

	_o5314b061.set_pressed_no_signal(kit_light)
	_o31f3691a.set_pressed_no_signal(kit_timbered)




func handle_light_toggled(pressed: bool) -> void :
	kit_light = pressed

	load_housing_list()





func handle_timber_toggled(pressed: bool) -> void :
	kit_timbered = pressed

	load_housing_list()




func load_search_results() -> void :
	results_shown = true


	elements_list.columns = 1

	var listed: Array = []


	for definition in _od47bd053():
		if definition.key in listed or not _o0a5c7253(definition):
			continue

		var descriptor: Dictionary = _o291438e4(definition)

		descriptor.scene = _o27691882

		build_queue.push_back(descriptor)
		listed.append(definition.key)

	search_empty_label.visible = build_queue.is_empty()

	_o973414b1()



func _od47bd053() -> Array:
	var entries: Array = []

	if not guild_mode:
		for piece_def in Utils._o0f328104():
			var piece_key: String = piece_def.get("key", "")

			if piece_def.get("unlockable", false) and not housing.unlocked_recipes.has(piece_key):
				continue


			if not _odf0312b3(piece_def):
				continue

			entries.append(piece_def)



	if catalog_tab == HousingCatalogFilter._o0732aae4:
		entries.append_array(_o08c47eca())

	return entries



func handle_back_pressed() -> void :
	current_decoration_category = ""
	current_kit_material = ""

	load_housing_list()





func set_condensed_mode(condensed: bool) -> void :
	if condensed == _o441528b3:
		return

	_o441528b3 = condensed

	_o76058fed()
	load_housing_list()






func choose_piece(key: String) -> void :
	record_recent(key)
	end_browse()

	piece_placement_requested.emit(key)




func _o1d8ef40e(key: String) -> void :
	record_recent(key)
	end_browse()

	decoration_placement_requested.emit(key)




func handle_cancel_pressed() -> void :
	cancel_mode_requested.emit()




func _o78472bcf() -> bool:
	if mode_state != "placing" and mode_state != "removing":
		return false

	cancel_mode_requested.emit()

	return true




func handle_flip_pressed() -> void :
	flip_requested.emit()




func handle_rotate_pressed() -> void :
	rotate_requested.emit()




func handle_pivot_pressed() -> void :
	pivot_requested.emit()




func handle_layer_pressed() -> void :
	layer_cycle_requested.emit()




func handle_place_pressed() -> void :
	place_requested.emit()





func handle_tool_pressed(tool: String) -> void :
	if tool == BuildController._ob53c6891:
		show_blueprint_pane( not showing_blueprints)
		return

	tool_requested.emit(tool)





func _o455beedb(tool: String) -> bool:
	return not (tool == BuildController._ob53c6891 and guild_mode)






func _o9d3e5b83(state: Dictionary) -> void :
	var piece_tools: Array[String] = [BuildController._o1f9cdfc6, BuildController._o42468226, BuildController._o2f50134b, BuildController._o660f5d7b, BuildController._o6176bf4c, BuildController._o696525d7]

	for tool in tool_buttons:
		var button: TextureButton = tool_buttons[tool]

		button.disabled = tool in piece_tools and not state.pieces
		button.visible = _o455beedb(tool)

		if button.toggle_mode:
			button.set_pressed_no_signal(tool == state.active_tool)

	tool_buttons[BuildController.TOOL_UNDO].disabled = not state.can_undo
	tool_buttons[BuildController._obbd2e091].disabled = not state.can_redo
	tool_buttons[BuildController._o0be46e19].set_pressed_no_signal(state.grid_shown)
	tool_buttons[BuildController._o696525d7].set_pressed_no_signal(state.dim_layers and state.pieces)
	tool_buttons[BuildController._o0cc8acd5].set_pressed_no_signal(state.removing)
	tool_buttons[BuildController._ob53c6891].set_pressed_no_signal(showing_blueprints)

	_o767592fc(state.active_tool in [BuildController._o93ca6e08, BuildController._o1ce4c288])








func _o39429125(level: int) -> void :
	architecture_level = level

	for child in _off4071fe():
		child.update_level_requirement(level)

		if child._oeb3cef79:
			refresh_card(child)


	if buildable_only and results_shown:
		load_housing_list()







func _ob3522d49(new_inventory: ContainerNode) -> void :
	inventory = new_inventory
	_o9751729f.call_deferred()



func _o9751729f() -> void :
	var any_shown: bool = false
	var from_bank: bool = _o9586ec07()

	for child in _off4071fe():
		child._o1f469fd5(inventory, from_bank)

		if not child._oeb3cef79:
			continue

		refresh_card(child)



		if buildable_only and results_shown:
			child.visible = not child.is_locked()
			any_shown = any_shown or child.visible

	if buildable_only and results_shown:
		search_empty_label.visible = not any_shown and build_queue.is_empty()


func _off4071fe() -> Array:
	var elements: Array = []

	collect_elements(elements_list, elements)

	return elements


func collect_elements(node: Node, result: Array) -> void :
	for child in node.get_children():
		if child.has_method("update_level_requirement"):
			result.append(child)
		elif child is Container:
			collect_elements(child, result)




func _o879db7d7() -> bool:
	return not search_query.strip_edges().is_empty() or not type_filter.is_empty() or not material_filter.is_empty() or buildable_only




func _odf0312b3(definition: Dictionary) -> bool:
	return HousingCatalogFilter._o94f65bce(definition, not Utils.piece_definitions.has(definition.get("key", ""))) == catalog_tab




func _o0a5c7253(definition: Dictionary) -> bool:
	var key: String = definition.get("key", "")
	var is_decoration: bool = not Utils.piece_definitions.has(key)

	if not HousingCatalogFilter._oe579c1e4(Utils._o0bd4b974(key), search_query):
		return false

	if not HousingCatalogFilter._ocb879cf0(definition, is_decoration, type_filter):
		return false

	if not HousingCatalogFilter._o8d325662(definition, material_filter):
		return false

	return not buildable_only or _o68ee8cb0(definition)





func _o68ee8cb0(definition: Dictionary) -> bool:
	if architecture_level < int(definition.get("level", 1)) or not get_unlock_refusal(definition).is_empty():
		return false

	if _o9586ec07():
		return true

	return HousingElementValidator._obd871e61(definition.get("materials", []), inventory) != 0


func _o9586ec07() -> bool:
	var game: Game = get_tree().current_scene as Game

	return game != null and game.build_controller._o7a4c0237()



func _od345a4b4() -> void :
	var categories: Array = HousingCatalogFilter._o4690868d(Utils._o105e7ec9())
	var names: Dictionary = get_group_names(_o40844489, categories)

	type_filter_dropdown.clear()

	_o360806a2 = _ob05d16b2[catalog_tab].duplicate()

	for caption in _o83c75ec5[catalog_tab]:
		type_filter_dropdown.add_item(tr(caption))


	if catalog_tab != HousingCatalogFilter._o0732aae4:
		return

	for category in HousingCatalogFilter._o50b2d773(categories, names):
		type_filter_dropdown.add_item(names[category])
		_o360806a2.append(category)


func _o35be8533() -> void :
	var definitions: Array = (Utils._o0f328104() + Utils._o105e7ec9()).filter(_odf0312b3)
	var keys: Array = HousingCatalogFilter._of1afa915(definitions)

	keys.sort_custom( func(first: String, second: String) -> bool: return get_material_name(first).naturalnocasecmp_to(get_material_name(second)) < 0)

	material_filter_dropdown.clear()
	material_filter_dropdown.add_item(tr("HOUSING_FILTER_ALL_MATERIALS"))

	_o6a54c24b = [""]

	for key in keys:
		material_filter_dropdown.add_item(get_material_name(key))
		_o6a54c24b.append(key)





func _o36e45c82(dropdown: OptionButton) -> void :
	var popup: PopupMenu = dropdown.get_popup()

	popup.about_to_popup.connect(_o120220d8.bind(popup))
	popup.about_to_popup.connect(_o2cf685ed.bind(popup))






func _o120220d8(popup: PopupMenu) -> void :
	var screen: Vector2 = get_viewport_rect().size

	popup.max_size = Vector2i(int(screen.x), int(screen.y * _obd717b6f))






func _o2cf685ed(popup: PopupMenu) -> void :
	var pending: Array[Node] = [popup]

	while not pending.is_empty():
		var node: Node = pending.pop_back()

		if node is VScrollBar:
			(node as VScrollBar).custom_minimum_size.x = _o7267d16a if Modules._o8fc0f70e else 0.0

		pending.append_array(node.get_children(true))




func get_material_name(key: String) -> String:
	return str(Utils._o18db31c8(key).get("name", key.capitalize()))


func _o02c2b9fd() -> void :
	search_query = ""
	type_filter = ""
	material_filter = ""
	buildable_only = false

	search_input.text = ""
	type_filter_dropdown.select(0)
	material_filter_dropdown.select(0)
	_o3b4ae5d9.set_pressed_no_signal(false)




func handle_search_changed(text: String) -> void :
	search_query = text

	load_housing_list()





func _o940e832c() -> bool:
	for field in [search_input, _o10334046]:
		if field.has_focus():
			field.release_focus()
			return true

	return false




func handle_buildable_toggled(pressed: bool) -> void :
	buildable_only = pressed

	load_housing_list()





func select_catalog_tab(tab: String) -> void :
	catalog_tab = tab
	current_decoration_category = ""
	current_kit_material = ""
	type_filter = ""
	material_filter = ""


	for key in catalog_tabs:
		catalog_tabs[key].set_pressed_no_signal(key == tab)

	_od345a4b4()
	_o35be8533()

	type_filter_dropdown.select(0)
	material_filter_dropdown.select(0)

	load_housing_list()




func handle_type_filter_selected(index: int) -> void :
	type_filter = _o360806a2[index] if index >= 0 and index < _o360806a2.size() else ""

	load_housing_list()




func handle_material_filter_selected(index: int) -> void :
	material_filter = _o6a54c24b[index] if index >= 0 and index < _o6a54c24b.size() else ""

	load_housing_list()





func get_favorites() -> Array:
	return HousingCatalogFilter._oc8efbb6c(get_setting(_o02a96758, []))



func _o36fc1675() -> Array:
	return HousingCatalogFilter._oc8efbb6c(get_setting(_o8d8729b2, []))




func record_recent(key: String) -> void :
	set_setting(_o8d8729b2, HousingCatalogFilter._occ40b2e0(_o36fc1675(), key, _o33f0d705))

	_ob7429ef1()




func toggle_favorite(key: String) -> void :
	set_setting(_o02a96758, HousingCatalogFilter._o4866b646(get_favorites(), key))

	for element in _off4071fe():
		if element._oeb3cef79 and element.key == key:
			refresh_card(element)

	_ob7429ef1()


func _ob7429ef1() -> void :
	for tab in HousingCatalogFilter._o9f1b7cd2:
		forget_view(_o6ee4ebe9 + tab)





func forget_view(state_key: String) -> void :
	if not list_cache.has(state_key):
		return

	if not results_shown and _o15c37bfc() == state_key:
		stale_views[state_key] = true
		return

	drop_cached_view(state_key)




func drop_cached_view(state_key: String) -> void :
	var elements: Array = list_cache[state_key]

	stale_views.erase(state_key)


	for cached_key in list_cache.keys():
		if is_same(list_cache[cached_key], elements):
			list_cache.erase(cached_key)

	for element in elements:
		element.queue_free()





func _o6b2d2573(event: InputEvent, element: HousingBuildElement) -> void :
	var right_click: bool = event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT

	if not right_click and not event.is_action_pressed("ui_context"):
		return

	element.accept_event()

	toggle_favorite(element.key)





func _o6abf750f(_at: Vector2, element: HousingBuildElement) -> void :
	toggle_favorite(element.key)






func refresh_card(element: HousingBuildElement) -> void :
	element._od4125e56(element.key in get_favorites())
	element._oe2c1e68d(_o86be074d(element))







func _o86be074d(element: HousingBuildElement) -> String:
	var definition: Dictionary = Utils.piece_definitions.get(element.key, Utils._o78099ae8.get(element.key, {}))
	var display_name: String = Utils._o0bd4b974(element.key)
	var level_colour: String = Utils._o48767fa7(Modules.Skills.Architecture, element.level)
	var lines: PackedStringArray = ["[center]%s[/center]" % Utils._o17a407cb(display_name)]
	var from_bank: bool = _o9586ec07()
	var icon_path: String = Resources._o4ee5c4bd + Resources._o29985ca7(element.key)


	if Resources._o0c3a47ce(icon_path) != null:
		lines.insert(0, "[center][img=%dx%d]%s[/img][/center]" % [_o581ed2e8, _o581ed2e8, icon_path])


	if not element.unlock_refusal.is_empty():
		lines.append("[color=%s]%s[/color]" % [Utils._oa2599323(1), Utils._o17a407cb(Utils._o21becd7d(element.unlock_refusal))])

	lines.append("[color=%s]%s[/color]" % [level_colour, tr("HOUSING_REQUIRES_ARCHITECTURE") % [str(element.level)]])

	if element.experience > 0:
		lines.append("[color=%s]%s[/color]" % [_o09e42aba, tr("EXPERIENCE_GAIN") % [str(element.experience)]])

	for required_material in element.materials:
		var needed: int = int(required_material.count)
		var have: int = inventory.get_count(required_material.key) if inventory else 0
		var material_line: String = tr("HOUSING_CARD_MATERIAL") % [str(needed), get_material_name(required_material.key), str(have)]



		var colour: String = _o4bfaa3e9 if from_bank and have < needed else Utils._oa2599323(needed - have)

		lines.append("[color=%s]%s[/color]" % [colour, Utils._o17a407cb(material_line)])

	var placeable: int = HousingElementValidator._obd871e61(element.materials, inventory)

	if placeable != HousingElementValidator.UNLIMITED:
		lines.append(tr("HOUSING_CARD_CAN_PLACE") % [str(placeable)])

		if from_bank:
			lines.append("[color=%s]%s[/color]" % [_o4bfaa3e9, tr("HOUSING_CARD_PLUS_BANK")])

	var hint_key: String = "HOUSING_CARD_FAVORITE_REMOVE" if element.key in get_favorites() else "HOUSING_CARD_FAVORITE_ADD"

	lines.append("[color=%s]%s[/color]" % [_o4bfaa3e9, Utils._o17a407cb(tr(hint_key) % [_o1994bd16()])])

	return "\n".join(lines)


func _o1994bd16() -> String:
	if InputDeviceManager._ode4fd6e0():
		return InputDeviceManager._oc11e5cab("ui_context")

	return tr("TOUCH_LONG_PRESS") if Modules._o8fc0f70e else tr("MOUSE_RIGHT_CLICK")







func _o3871d94e() -> void :
	if not visible or not elements_panel.visible:
		return

	_ofbcd623f = true
	focusable = true

	var elements: Array = _off4071fe()

	focus_entry = elements[0] if not elements.is_empty() else search_input

	UIManager.refresh_focus_session()


func end_browse() -> void :
	if not _ofbcd623f:
		return

	_ofbcd623f = false
	focusable = false

	UIManager.refresh_focus_session()


func _o18ba81da() -> bool:
	if not _ofbcd623f:
		return super ()

	if _o18800d0b():
		handle_back_pressed()
	else:
		end_browse()

	return true










func _odadfca1d(removal_enabled: bool, layer: int = 0) -> void :
	if removal_enabled:


		if mode_state != "removing" and mode_state != "placing":
			previous_mode_state = mode_state

		_oebb0985b = layer

		set_mode_state("removing")


		mode_label.add_theme_color_override("font_color", Color(1, 0.4, 0.4, 1))

		_oa5115e86()









func _o2f4e81d8(_item_type: String, item_name: String, layer: int = 0) -> void :

	if mode_state != "removing" and mode_state != "placing":
		previous_mode_state = mode_state

	_odc282cc6 = item_name
	_oebb0985b = layer

	set_mode_state("placing")


	mode_label.add_theme_color_override("font_color", Color(0.4, 1, 0.4, 1))

	_oa5115e86()


func clear_mode_override() -> void :

	if not previous_mode_state.is_empty():
		set_mode_state(previous_mode_state)
		previous_mode_state = ""


	mode_label.remove_theme_color_override("font_color")

	_oa5115e86()



func _o4eee453a() -> void :
	clear_mode_override()


func _ob756edfc() -> bool:
	return mode_state == "placing" or mode_state == "removing"





func _oa5115e86() -> void :
	for button in _ocbf40854:
		button.disabled = mode_state != "placing"

	refresh_visibility()






func _o4d21e945(layer: int, automatic: bool) -> void :
	var textures: Array = LAYER_PICK_TEXTURES[clampi(layer, 0, LAYER_PICK_TEXTURES.size() - 1)]

	layer_pick_button.texture_normal = textures[0]
	layer_pick_button.texture_hover = textures[1]
	layer_pick_button.texture_pressed = textures[2]
	layer_pick_button.texture_disabled = textures[3]
	layer_pick_button.disabled = automatic

	_o4ec68f5b.set_text(tr("LAYER_LABEL") % (tr("HOUSING_LAYER_AUTO") if automatic else str(layer + 1)))






func _o7e0609ac(layer: int, automatic: bool = false) -> void :
	var display_layer: String = tr("HOUSING_LAYER_AUTO") if automatic else str(layer + 1)
	var hotkey: String = Utils._o03a2f013("layer_cycle")



	if automatic or Modules._o8fc0f70e or hotkey.is_empty():
		layer_label.text = tr("LAYER_LABEL") % display_layer
	else:
		layer_label.text = tr("HOUSING_HUD_LAYER_HOTKEY") % [layer + 1, hotkey]

	_o4d21e945(layer, automatic)

	_oebb0985b = layer

	_o239a99ec()




func set_mode_state(state: String) -> void :
	mode_state = state

	_o239a99ec()







func _o239a99ec() -> void :
	match mode_state:
		"placing":
			mode_label.text = tr("PLACING_ITEM") % _odc282cc6
		"removing":
			var reach: String = tr("HOUSING_LAYER_TOP") if _oebb0985b < 0 else tr("LAYER_LABEL") % str(_oebb0985b + 1)
			mode_label.text = "%s (%s)" % [tr("MODE_REMOVING"), reach]
		"building":
			mode_label.text = "%s: %s" % [tr("MODE"), tr("MODE_BUILDING")]
		"owner":
			mode_label.text = "%s: %s" % [tr("MODE"), tr("MODE_OWNER")]
		"roommate":
			mode_label.text = "%s: %s" % [tr("MODE"), tr("MODE_ROOMMATE")]
		_:
			mode_label.text = "%s: %s" % [tr("MODE"), tr("MODE_VISITING")]


func _o59819993() -> String:
	if is_owner:
		return "owner"

	if is_roommate:
		return "roommate"

	return "visiting"





func _of23db14d() -> void :
	var privacy: int = housing.current_privacy
	var count: int = housing.visitors.size()

	privacy_icon.texture = HousePreviewElement._odda6ae33.get(privacy, privacy_icon.texture)
	_o73d54c3b.text = tr(str(HousePreviewElement._oabaf2191.get(privacy, "")))
	_o1caa1a39.set_text("HOUSING_HUD_PRIVACY_TIP")


	if _o86430784.text != str(count) and visible and not _o86430784.text.is_empty():
		ControlFlash.press(_od078f2e2)

	_o86430784.text = str(count)
	_od078f2e2.set_text(tr("HOUSING_HUD_VISITORS_TIP") % count)

	if housing._ocad8c46e > 0:
		rating_label.text = "%.1f" % housing.house_average_rating
		_o20fdb25c.set_text(tr("HOUSING_HUD_RATING_TIP") % housing._ocad8c46e)
	else:
		rating_label.text = "-"
		_o20fdb25c.set_text("NO_RATINGS_YET")




func _o1ca9bd65() -> void :
	LessonTargets.register("build", expand_button)
	LessonTargets.register("build:material", catalog_frame)
	LessonTargets.register("build:undo", tool_buttons[BuildController.TOOL_UNDO])
	LessonTargets.register("comfort", comfort_row)
	LessonTargets.register("housing:guide", guide_button)

	LessonTargets._o28395965("interface:build", func() -> bool: return visible and building)







func _obb288dc1(comfort: Dictionary) -> void :
	comfort_row.set_text(_o564f6ae4(comfort))


	if comfort_shown >= 0.0 and int(comfort.total) > roundi(comfort_shown):
		StateHub.lessons.report("housing:comfort")

	_ocff19628(int(comfort.total), int(comfort.cap))

	comfort_row.show()






func _ocff19628(total: int, cap: int) -> void :
	var from: float = comfort_shown

	_odd52d0f5 = cap

	if comfort_tween:
		comfort_tween.kill()

	if from < 0.0 or roundi(from) == total or not comfort_row.visible or Modules.GameSettings.reduced_effects:
		comfort_label.modulate = Color.WHITE

		_o93d93ff5(total)
		return

	comfort_label.modulate = _oa7a8b0cb

	comfort_tween = create_tween()
	comfort_tween.tween_method(_o93d93ff5, from, float(total), _oae547b92)
	comfort_tween.tween_property(comfort_label, "modulate", Color.WHITE, _o55c032dc)




func _o93d93ff5(total: float) -> void :
	comfort_shown = total
	comfort_label.text = tr("HOUSING_COMFORT") % [roundi(total), _odd52d0f5]





func _o564f6ae4(comfort: Dictionary) -> String:
	if comfort.categories.is_empty():
		return tr("HOUSING_COMFORT_NONE")

	var lines: PackedStringArray = [tr("HOUSING_COMFORT_TOOLTIP")]
	var sum: int = 0

	for entry in comfort.categories:
		lines.append(tr("HOUSING_COMFORT_ENTRY") % [get_group_name(_o40844489, str(entry.category)), int(entry.comfort)])
		sum += int(entry.comfort)

	if sum > int(comfort.cap):
		lines.append(tr("HOUSING_COMFORT_CAPPED"))

	return "\n".join(lines)






func show_blueprint_pane(shown: bool) -> void :
	showing_blueprints = shown

	tool_buttons[BuildController._ob53c6891].set_pressed_no_signal(shown)

	if shown:
		housing._o15ae0b60()
		_oa7cf9f3b()

	refresh_visibility()




func _oc6a44ed7(list: Array) -> void :
	blueprints = list

	if not blueprints.any( func(blueprint: Dictionary) -> bool: return blueprint.name == selected_blueprint):
		selected_blueprint = ""

	for child in blueprint_list.get_children():
		blueprint_list.remove_child(child)
		child.queue_free()

	for blueprint in blueprints:
		var row: TeleportElement = _oddbe7881.instantiate() as TeleportElement

		blueprint_list.add_child(row)

		row.toggle_mode = true
		row._o7bf6b2bd(tr("BLUEPRINT_ROW_ONE" if int(blueprint.pieces) == 1 else "BLUEPRINT_ROW") % [blueprint.name, int(blueprint.pieces)])
		row.set_pressed_no_signal(blueprint.name == selected_blueprint)
		row.pressed.connect(_o505c4f04.bind(str(blueprint.name)))

	_oa7cf9f3b()




func _o505c4f04(blueprint_name: String) -> void :
	selected_blueprint = blueprint_name

	for index in blueprint_list.get_child_count():
		(blueprint_list.get_child(index) as Button).set_pressed_no_signal(blueprints[index].name == blueprint_name)

	_o46c98ddf()

	_oa7cf9f3b()





func _o05bd950a(quote: Dictionary) -> void :
	if quote.name != selected_blueprint:
		return


	if int(quote.pieces) == 0:
		blueprint_paste_button.disabled = true
		set_blueprint_status(tr("BLUEPRINT_NOTHING_BUILDABLE"), true)
		return

	var parts: PackedStringArray = []
	var short: bool = false

	for material in quote.cost:
		var item_name: String = Utils._o18db31c8(material.key).get("name", material.key)

		parts.append(tr("HOUSING_CARD_MATERIAL") % [int(material.count), item_name, int(material.available)])
		short = short or int(material.available) < int(material.count)

	var single: bool = int(quote.pieces) == 1

	if parts.is_empty():
		set_blueprint_status(tr("BLUEPRINT_COST_FREE_ONE" if single else "BLUEPRINT_COST_FREE") % [int(quote.pieces)])
	else:
		set_blueprint_status(tr("BLUEPRINT_COST_ONE" if single else "BLUEPRINT_COST") % [int(quote.pieces), ", ".join(parts)], short)


func handle_blueprint_save_pressed() -> void :
	var blueprint_name: String = _o10334046.text.strip_edges()
	var replacing: bool = blueprints.any( func(blueprint: Dictionary) -> bool: return blueprint.name == blueprint_name)

	_o940e832c()

	if blueprint_name.length() < _o4221f176:
		set_blueprint_status(tr("BLUEPRINT_NAME_SHORT"), true)
		return

	if not replacing and blueprints.size() >= _oad4f7e61:
		set_blueprint_status(tr("BLUEPRINT_FULL") % [_oad4f7e61], true)
		return

	blueprint_save_requested.emit(blueprint_name)


	_o10334046.clear()

	set_blueprint_status(tr("BLUEPRINT_SAVE_HINT"))


func handle_blueprint_paste_pressed() -> void :
	if selected_blueprint.is_empty():
		return

	blueprint_paste_requested.emit(selected_blueprint, _o9475888e.button_pressed)

	set_blueprint_status(tr("BLUEPRINT_PASTE_HINT"))


func handle_blueprint_delete_pressed() -> void :
	if selected_blueprint.is_empty():
		return

	housing._ofa3dd703(selected_blueprint)






func _o767592fc(armed: bool) -> void :
	var was_armed: bool = _o1159ffa0

	_o1159ffa0 = armed

	if armed or not was_armed:
		return

	_oa7cf9f3b()

	if not selected_blueprint.is_empty():
		get_tree().create_timer(_ocd57c765).timeout.connect(_o46c98ddf)


func _o46c98ddf() -> void :
	if not selected_blueprint.is_empty():
		housing._o8aa3bfdd(selected_blueprint)



func _oa7cf9f3b() -> void :
	blueprint_scroll.visible = not blueprints.is_empty()
	_obcd36916.visible = blueprints.is_empty()

	blueprint_paste_button.disabled = selected_blueprint.is_empty()
	_oefe53706.disabled = selected_blueprint.is_empty()

	if selected_blueprint.is_empty():
		set_blueprint_status(tr("BLUEPRINT_PICK"))





func set_blueprint_status(text: String, warning: bool = false) -> void :
	blueprint_status_label.text = text

	if warning:
		blueprint_status_label.add_theme_color_override("font_color", _of0add4b9)
	else:
		blueprint_status_label.remove_theme_color_override("font_color")







func _o394c4d07(menu_visible: bool) -> void :
	if menu_visible:
		_was_visible_before_menu = visible

		if _was_visible_before_menu:
			hide()
	else:
		if _was_visible_before_menu:
			show()
			refresh_visibility()
			_was_visible_before_menu = false







func _input(event: InputEvent) -> void :
	super (event)

	if not event is InputEventMouseButton or not event.pressed:
		return

	for field in [search_input, _o10334046]:
		if field.has_focus() and not field.get_global_rect().has_point(field.get_global_mouse_position()):
			field.release_focus()



func _notification(what: int) -> void :
	if what == NOTIFICATION_DRAG_END:
		reset_scroll()


func _process(_delta: float) -> void :
	var count: int = mini(3, build_queue.size())
	var default_scene: PackedScene = _ob81ec2ae if _o441528b3 else _o27691882
	var from_bank: bool = _o9586ec07()

	for i in range(count):
		var descriptor: Dictionary = build_queue.pop_front()
		var scene: PackedScene = descriptor.get("scene", default_scene)
		var element_container: Node = descriptor.get("container", elements_list)
		var element: Node = scene.instantiate()

		element_container.add_child(element)


		if element_container is FlowContainer:
			element.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN

		element.update(descriptor.key, descriptor.name, descriptor.level, descriptor.experience, descriptor.get("materials", []))
		element.unlock_refusal = descriptor.get("unlock_refusal", "")
		element.update_level_requirement(architecture_level)

		if inventory:
			element._o1f469fd5(inventory, from_bank)

		if element is HousingElement:
			element.level_label.hide()

		element.gui_input.connect(_oac1a4a20)

		if descriptor.get("card", false):
			element._oeb3cef79 = true
			element.gui_input.connect(_o6b2d2573.bind(element))


			LongPress.watch(element, _o6abf750f.bind(element))

			refresh_card(element)

		if _obefd092d:
			fan_out(element)

		var callback: Callable = descriptor.callback
		element.pressed.connect( func():

			if catalog_scrolling:
				return

			if element.is_locked():
				lock_reason_displayed.emit(element._o3dbf7211())
				return
			ControlFlash.press(element)
			callback.call()
		)

	if build_queue.is_empty():
		finish_build()
