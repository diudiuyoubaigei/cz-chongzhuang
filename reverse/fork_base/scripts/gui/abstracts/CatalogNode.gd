class_name CatalogNode

extends Menu













@export var categories_container: Control


@export var inventory_container: Control


@export var input_menu: Control


@export var search_input: LineEdit


@export var search_empty_label: Label


var catalog_id: String = ""


var catalog_definition: Dictionary = {}


var ownership: Dictionary = {}


var inventory: ContainerNode = null


var pending_action_type: String = ""


var _o1e1652f1: int = -1


var _o6333eb59: String = ""




var _o9526fc3f: Dictionary = {}


var uncategorised_grid: GridContainer = null


var uncategorised_section: CatalogSection = null




var build_queue: Array = []


var _o2e26aea9: int = 12 if not Modules._o8fc0f70e else 4


var is_building: bool = false


var _o3d6dfd11: int = 0




var note_enabled: bool = false


var search_query: String = ""




var _o5f183631: PackedScene = preload("res://resources/catalog_category.tscn")


var _oa8687fe7: PackedScene = preload("res://resources/catalog_subcategory.tscn")


var _oda20c175: PackedScene = preload("res://resources/catalog_slot_element.tscn")






signal item_withdrawn(item_key: String, amount: int)


signal item_deposited(slot_index: int, amount: int)






func _ready():
	blocks_movement = true
	blocks_healing = true
	blocks_zooming = true
	blocks_hotbar = true
	close_while_moving = true



	process_while_hidden = true

	if search_input:
		search_input.text_changed.connect(handle_search_text_changed)




func initialize(_0: String) -> void :
	catalog_id = _0
	_o1d41d4da()
	build_grid()




func _o2fcf99ca() -> void :
	center_all_grids(categories_container)
	update_hidden_sections()


func center_all_grids(_1: Node) -> void :
	for _2 in _1.get_children():
		if _2 is GridContainer:
			center_grid_items(_2)
		elif _2.get_child_count() > 0:
			center_all_grids(_2)


func _odbe691c2() -> void :
	pass





func _oa59251e5(_3: Node = null) -> CatalogSlotElement:
	for _4 in (_3 if _3 else categories_container).get_children():
		if _4 is CatalogSlotElement:
			return _4

		var _5: CatalogSlotElement = _oa59251e5(_4)


		if _5:
			return _5

	return null




func _o1d41d4da() -> void :
	catalog_definition = Utils._o7c653432(catalog_id)


func build_grid() -> void :
	if not catalog_definition.has("categories"):
		return

	build_queue.clear()
	_o3d6dfd11 = 0
	is_building = true

	var _6 = []

	for _7 in catalog_definition.categories:
		var _8 = catalog_definition.categories[_7]
		_6.append({"key": _7, "data": _8})

	_6.sort_custom( func(_9, _10): return _9.data.order < _10.data.order)

	for _11 in _6:
		add_category(_11.key, _11.data)


func add_category(_12: String, _13: Dictionary) -> void :
	var _14: bool = _13.get("hidden", false)

	var _15: CatalogSection = create_category(_13.name, _13.get("color", ""))


	_15.set_meta("category_key", _12)
	categories_container.add_child(_15)

	var _16: Array = []

	if _13.has("items"):
		for _17 in _13.items:
			build_queue.append({"grid": _15.grid, "item_key": _17})
			_16.append(_17)
			_o3d6dfd11 += 1
	else:

		_15.grid.free()
		_15.grid = null

	if _13.has("subcategories"):
		var _18 = []

		for _19 in _13.subcategories:
			var _20 = _13.subcategories[_19]
			_18.append({"key": _19, "data": _20})

		_18.sort_custom( func(_21, _22): return _21.data.order < _22.data.order)

		for _23 in _18:
			var _24: Array = _o4d8e5c64(_15, _23.key, _23.data)
			_16.append_array(_24)

	if _14:
		_15.visible = false
		_o9526fc3f[_15] = _16


func _o4d8e5c64(_25: CatalogSection, _26: String, _27: Dictionary) -> Array:
	var _28: bool = _27.get("hidden", false)

	var _29: CatalogSection = _of3b51fef(_27.name, _27.get("color", ""))
	_25.list.add_child(_29)

	var _30: Array = []

	for _31 in _27.items:
		build_queue.append({"grid": _29.grid, "item_key": _31})
		_30.append(_31)
		_o3d6dfd11 += 1

	if _28:
		_29.visible = false
		_o9526fc3f[_29] = _30

	return _30




func _oce8466ad(_32: ContainerNode) -> void :
	inventory = _32


func deposit_from_inventory(_33: int, _34: int = 1) -> void :
	if inventory == null:
		return

	_o3c2e504a(_33, _34)








func create_category(_35: String, _36: String = "") -> CatalogSection:
	return _o9af6d262(_o5f183631, _35, _36)






func _of3b51fef(_37: String, _38: String = "") -> CatalogSection:
	return _o9af6d262(_oa8687fe7, _37, _38)







func _o9af6d262(_39: PackedScene, _40: String, _41: String) -> CatalogSection:
	var _42: CatalogSection = _39.instantiate() as CatalogSection

	_42._o3b6bae43(_40, _41)
	_42.set_meta("category_name", _40.to_lower())

	return _42


func center_grid_items(_43: GridContainer) -> void :
	var _44 = []
	var _45 = []

	for _46 in _43.get_children():
		if _46.has_meta("is_spacer"):
			_45.append(_46)
		elif _46.visible:
			_44.append(_46)

	for _47 in _45:
		_43.remove_child(_47)
		_47.queue_free()

	var _48 = _43.columns
	var _49 = _44.size()

	if _49 == 0:
		return


	if _49 <= _48:
		return

	var _50 = _49 % _48

	if _50 == 0:
		return

	var _51 = _48 - _50
	var _52 = _51 / 2

	var _53 = _44[0]
	var _54 = _53.custom_minimum_size if _53.custom_minimum_size != Vector2.ZERO else Vector2(48, 48)

	var _55 = _44[_49 - _50]
	var _56 = _55.get_index()

	for _57 in range(_52):
		var _58 = Control.new()
		_58.custom_minimum_size = _54
		_58.set_meta("is_spacer", true)
		_43.add_child(_58)
		_43.move_child(_58, _56 + _57)


func _o51ba1953(_59: String) -> Control:
	var _60 = _oda20c175.instantiate()
	_60.item_key = _59
	_60.pressed.connect(handle_slot_pressed.bind(_59))
	_60.gui_input.connect(handle_gui_input.bind(-1, _59))

	if ownership.size() > 0:
		refresh_slot_visual(_60)

	return _60


func display() -> void :
	super.open()


func _of9676708() -> bool:
	return visible and blocks_movement


func _odf32f58d() -> bool:
	return visible and blocks_healing


func _oaf76981e() -> bool:
	return visible and blocks_zooming


func _o3bad6ae1() -> bool:
	return visible and blocks_hotbar


func _o806ac34b() -> bool:
	return close_while_moving




func _of1748c7c(_61: Dictionary):
	ownership = _61

	for _62 in ownership:
		if ownership[_62] > 0 and not _o7f75bb1c(_62):
			if not _o45897fa8(_62):
				add_uncategorised_slot(_62)

	reset_visibility_recursive(categories_container)
	_oe3d3c6cb()
	update_hidden_sections()


func _o057c20dd(_63: String, _64: int) -> void :
	ownership[_63] = _64

	if not _o7f75bb1c(_63):
		var _65 = _o45897fa8(_63)

		if _64 <= 0:
			if _65:
				remove_uncategorised_slot(_65)
			return

		if _65:
			refresh_slot_visual(_65)
		else:
			var _66 = add_uncategorised_slot(_63)
			refresh_slot_visual(_66)
		return

	_o2f5756f2(_63)

	if search_query != "":
		apply_search_filter()
	else:
		update_hidden_sections()


func _oe3d3c6cb() -> void :
	refresh_slot_recursive(categories_container)

func refresh_slot_recursive(_67: Node) -> void :
	for _68 in _67.get_children():
		if _68 is CatalogSlotElement:
			refresh_slot_visual(_68)
		elif _68.get_child_count() > 0:
			refresh_slot_recursive(_68)


func _o2f5756f2(_69: String) -> void :
	refresh_slot_by_key_recursive(categories_container, _69)

func refresh_slot_by_key_recursive(_70: Node, _71: String) -> void :
	for _72 in _70.get_children():
		if _72 is CatalogSlotElement:
			if _72.item_key == _71:
				refresh_slot_visual(_72)
				return
		elif _72.get_child_count() > 0:
			refresh_slot_by_key_recursive(_72, _71)


func refresh_slot_visual(_73: Control) -> void :
	var _74 = ownership.get(_73.item_key, 0)
	_73.set_quantity(_74)
	_73._odefa087c(_74 > 0)




func _o7f75bb1c(_75: String) -> bool:
	if not catalog_definition.has("categories"):
		return false

	for _76 in catalog_definition.categories:
		var _77 = catalog_definition.categories[_76]

		if _77.has("items") and _75 in _77.items:
			return true

		if _77.has("subcategories"):
			for _78 in _77.subcategories:
				var _79 = _77.subcategories[_78]
				if _79.has("items") and _75 in _79.items:
					return true

	return false


func _o06fa141a() -> GridContainer:
	if uncategorised_grid != null:
		return uncategorised_grid

	uncategorised_section = create_category(tr("CATALOG_OTHER"))
	categories_container.add_child(uncategorised_section)

	uncategorised_grid = uncategorised_section.grid

	return uncategorised_grid


func _o45897fa8(_80: String) -> CatalogSlotElement:
	if uncategorised_grid == null:
		return null

	for _81 in uncategorised_grid.get_children():
		if _81 is CatalogSlotElement and _81.item_key == _80:
			return _81

	return null


func remove_uncategorised_slot(_82: CatalogSlotElement) -> void :
	uncategorised_grid.remove_child(_82)
	_82.queue_free()

	var _83 = false

	for _84 in uncategorised_grid.get_children():
		if _84 is CatalogSlotElement:
			_83 = true
			break

	if not _83:
		uncategorised_section.visible = false
	else:
		center_grid_items(uncategorised_grid)


func add_uncategorised_slot(_85: String) -> CatalogSlotElement:
	var _86: GridContainer = _o06fa141a()
	uncategorised_section.visible = true

	var _87 = _o51ba1953(_85)
	_86.add_child(_87)
	center_grid_items(_86)

	return _87





func handle_gui_input(_88: InputEvent, _89: int = -1, _90: String = "") -> void :
	var _91: bool = _88 is InputEventMouseButton and _88.pressed and _88.button_index == MOUSE_BUTTON_RIGHT


	if not _91 and not _88.is_action_pressed("ui_context"):
		return

	if _89 == -1 and _90 != "":
		display_prompt_withdraw(_90)
	elif _89 >= 0 and _90 == "":
		display_prompt_deposit(_89)


func display_prompt_deposit(_92: int) -> void :
	pending_action_type = "deposit"
	_o1e1652f1 = _92

	var _93 = inventory.grid.get_child(_92)


	input_menu.open()

	if _93:
		input_menu._of684e766(_93.count, 1)

	if not Modules._o8fc0f70e:
		TextEntry.request(input_menu.input_field, "ENTER_AMOUNT")

	return


func display_prompt_withdraw(_94: String) -> void :
	pending_action_type = "withdraw"
	_o6333eb59 = _94

	var _95 = ownership.get(_94, 0)

	if _95 >= 1:
		input_menu.open()
		input_menu._of684e766(_95, 1)

	if not Modules._o8fc0f70e:
		TextEntry.request(input_menu.input_field, "ENTER_AMOUNT")

	return


func handle_accept_pressed() -> void :
	var _96 = Utils._ob31cb750(input_menu.input_field.text)

	if not _96.is_valid_int():
		return

	var _97: int = int(_96)

	if _97 < 1:
		input_menu.close()
		return

	if pending_action_type == "deposit":
		deposit_from_inventory(_o1e1652f1, _97)
	elif pending_action_type == "withdraw":
		request_withdraw(_o6333eb59, _97)

	input_menu.close()


func handle_slot_pressed(_98: String) -> void :
	var _99: int = ownership.get(_98, 0)

	if _99 <= 0:
		handle_unowned_slot_pressed(_98)
		return

	if inventory and inventory.x_amount:
		display_prompt_withdraw(_98)
		return

	var _100: int = inventory.transfer_amount if inventory else 1




	if inventory and inventory.all_amount:
		_100 = _99
	elif inventory and inventory.all_but_one_amount:

		if _99 <= 1:
			return

		_100 = _99 - 1

	_100 = min(_100, _99)

	request_withdraw(_98, _100)


func handle_unowned_slot_pressed(_101: String) -> void :
	pass


func request_withdraw(_102: String, _103: int) -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Select, {
		"type_byte": get_container_type(), 
		"item_key_string": _102, 
		"amount_int": _103, 
		"noted_bool": note_enabled
	})

	item_withdrawn.emit(_102, _103)


func _o3c2e504a(_104: int, _105: int) -> void :
	Network.send(Packets.ContainerPacket, Opcodes.ContainerOpcode.Deposit, {
		"type_byte": get_container_type(), 
		"slot_short": _104, 
		"amount_int": _105
	})

	item_deposited.emit(_104, _105)


func get_container_type() -> int:
	return -1




func _o8b4f5865(_106: bool) -> void :
	note_enabled = _106




func handle_search_text_changed(_107: String) -> void :
	search_query = _107
	apply_search_filter()


func apply_search_filter() -> void :
	if search_query == "":
		reset_visibility_recursive(categories_container)
		update_hidden_sections()
		_o3139928d(false)
		return

	var _108: Dictionary = _oa9322b7e(search_query)
	apply_filters_recursive(categories_container, _108)
	_o2b077d35()


	_o3139928d( not _o3ebd3eed(categories_container))




func _o3139928d(_109: bool) -> void :
	if search_empty_label:
		search_empty_label.visible = _109


func _oa9322b7e(_110: String) -> Dictionary:
	var _111 = {
		"text": "", 
		"equipment_types": [], 
		"rarities": [], 
		"owned": -1, 
		"is_pet": false
	}

	var _112 = _110.to_lower().split(" ", false)
	var _113 = []

	for _114 in _112:
		if _114.begins_with("is:"):
			var _115 = _114.substr(3)

			if _115 == "owned":
				_111.owned = 1
			elif _115 == "unowned":
				_111.owned = 0
			elif _115 == "pet":
				_111.is_pet = true
			elif _115 in Modules._o66a2254a:
				_111.equipment_types.append_array(Modules._o66a2254a[_115])
		elif _114.begins_with("rarity:"):
			var _116 = _114.substr(7)

			if _116 in Modules._of2028a43:
				_111.rarities.append_array(Modules._of2028a43[_116])
		else:
			_113.append(_114)

	_111.text = " ".join(PackedStringArray(_113))
	return _111


func _o907bd220(_117: CatalogSlotElement, _118: Dictionary) -> bool:
	var _119 = Utils._o18db31c8(_117.item_key)


	if _o02c27c04(_117) and ownership.get(_117.item_key, 0) <= 0:
		return false

	if _118.owned != -1:
		var _120 = ownership.get(_117.item_key, 0) > 0

		if _118.owned == 1 and not _120:
			return false

		if _118.owned == 0 and _120:
			return false

	if _118.equipment_types.size() > 0:
		var _121 = int(_119.get("equipmentType", -1))

		if not _121 in _118.equipment_types:
			return false

	if _118.is_pet:
		var _122 = int(_119.get("rarity", 0))

		if not _122 in [
			Modules.ItemRarity.CommonPet, Modules.ItemRarity.UncommonPet, 
			Modules.ItemRarity.RarePet, Modules.ItemRarity.EpicPet, 
			Modules.ItemRarity.LegendaryPet, Modules.ItemRarity.MythicalPet, 
			Modules.ItemRarity.DivinePet, Modules.ItemRarity.HalloweenPet, 
			Modules.ItemRarity.ChristmasPet, Modules.ItemRarity.ValentinesPet, 
			Modules.ItemRarity.QuestPet, Modules.ItemRarity.SpecialPet, 
			Modules.ItemRarity.PatreonPet, Modules.ItemRarity.AntiquePet
		]:
			return false

	if _118.rarities.size() > 0:
		var _123 = int(_119.get("rarity", 0))

		if not _123 in _118.rarities:
			return false

	if _118.text != "":
		var _124 = _119.get("name", "").to_lower()
		var _125 = _117.item_key.to_lower()
		var _126 = _o7ec99287(_117, _118.text)

		if not _124.contains(_118.text) and not _125.contains(_118.text) and not _126:
			return false

	return true


func _o7ec99287(_127: Node, _128: String) -> bool:
	var _129 = _127.get_parent()

	while _129 != null and _129 != categories_container:
		if _129.has_meta("category_name"):
			var _130 = _129.get_meta("category_name")

			if _130.contains(_128):
				return true

		_129 = _129.get_parent()

	return false


func _o02c27c04(_131: Node) -> bool:
	var _132 = _131.get_parent()

	while _132 != null and _132 != categories_container:
		if _o9526fc3f.has(_132):
			return true

		_132 = _132.get_parent()

	return false


func apply_filters_recursive(_133: Node, _134: Dictionary) -> void :
	for _135 in _133.get_children():
		if _135 is CatalogSlotElement:
			_135.visible = _o907bd220(_135, _134)
		elif _135 is GridContainer:
			apply_filters_recursive(_135, _134)
			_135.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			center_grid_items(_135)
		elif _135 is CatalogSection:
			apply_filters_recursive(_135, _134)
		elif _135.get_child_count() > 0:
			apply_filters_recursive(_135, _134)


func reset_visibility_recursive(_136: Node) -> void :
	for _137 in _136.get_children():
		if _137 is CatalogSlotElement:
			_137.visible = true
		elif _137 is GridContainer:
			_137.visible = true
			_137.size_flags_horizontal = Control.SIZE_SHRINK_CENTER

			for _138 in _137.get_children():
				if _138 is CatalogSlotElement:
					_138.visible = true

			center_grid_items(_137)
		elif _137 is CatalogSection:
			_137.visible = true
			reset_visibility_recursive(_137)
		elif _137 is Control:
			_137.visible = true

			if _137.get_child_count() > 0:
				reset_visibility_recursive(_137)


func _o2b077d35() -> void :
	for _139 in categories_container.get_children():

		if not _139 is CatalogSection:
			continue

		_oc4485dab(_139)
		_139.visible = _o3ebd3eed(_139)




func _oc4485dab(_140: CatalogSection) -> void :

	if _140.list == null:
		return

	for _141 in _140.list.get_children():
		if _141 is CatalogSection:
			_141.visible = _o3ebd3eed(_141)


func _o3ebd3eed(_142: Node) -> bool:
	for _143 in _142.get_children():
		if _143 is CatalogSlotElement:
			if _143.visible:
				return true
		elif _143.get_child_count() > 0:
			if _o3ebd3eed(_143):
				return true

	return false


func update_hidden_sections() -> void :
	for _144 in _o9526fc3f:
		var _145: Array = _o9526fc3f[_144]
		var _146 = false

		for _147 in _145:
			if ownership.get(_147, 0) > 0:
				_146 = true
				break

		_144.visible = _146

		if not _146:
			continue

		hide_unowned_slots_recursive(_144)


func hide_unowned_slots_recursive(_148: Node) -> void :
	for _149 in _148.get_children():
		if _149 is CatalogSlotElement:
			_149.visible = ownership.get(_149.item_key, 0) > 0
		elif _149 is GridContainer:
			hide_unowned_slots_recursive(_149)
			center_grid_items(_149)
		elif _149.get_child_count() > 0:
			hide_unowned_slots_recursive(_149)




func _process(_150: float) -> void :
	if build_queue.size() == 0:
		if is_building:
			is_building = false
			_o2fcf99ca()
		return

	for _151 in range(_o2e26aea9):
		if build_queue.size() == 0:
			break

		var _152: Dictionary = build_queue.pop_front()
		var _153: CatalogSlotElement = _o51ba1953(_152.item_key)
		_152.grid.add_child(_153)

	_odbe691c2()
