extends GutTest
















var gui: GUI


var hud: HousingHUD


var definitions: Array = [
	{"key": "test_oak_floor", "name": "Oak Floor", "level": 1, "type": "ground", "materials": [{"key": "boardoak", "count": 2}]}, 
	{"key": "test_stone_floor", "name": "Stone Floor", "level": 20, "type": "ground", "materials": [{"key": "brickstone", "count": 4}]}, 
	{"key": "test_oak_wall", "name": "Oak Wall", "level": 5, "type": "wall", "materials": [{"key": "boardoak", "count": 3}, {"key": "coal", "count": 1}]}, 
	{"key": "test_oak_table", "name": "Oak Table", "level": 1, "materials": [{"key": "boardoak", "count": 3}]}
]






const _o14298f57: Array = ["test_oak_floor", "test_stone_floor", "test_oak_wall"]
const _ocde0a19b: Array = ["test_oak_table", "test_birch_chest", "test_oak_chest", "test_oak_shelf"]


const FIXTURE_CATEGORY: String = "test_shelving"


const _o340d2093: String = "miscellaneous_granite_bird_fountain"






func _o8d502f94() -> void :
	for key in _o14298f57:
		Utils.piece_definitions.erase(key)

	for key in _ocde0a19b:
		Utils._o78099ae8.erase(key)


	Utils._o736d3dce.clear()



func _o512cfbe4() -> void :
	assert_true(HousingCatalogFilter._oe579c1e4("Oak Floor", "oak"))
	assert_true(HousingCatalogFilter._oe579c1e4("Oak Floor", "FLOOR"))
	assert_false(HousingCatalogFilter._oe579c1e4("Stone Floor", "oak"))

func _ocfad9f3a() -> void :
	assert_true(HousingCatalogFilter._oe579c1e4("Stone Floor", "  stone  "))
	assert_true(HousingCatalogFilter._oe579c1e4("Stone Floor", ""))
	assert_true(HousingCatalogFilter._oe579c1e4("Stone Floor", "   "))

func _obc736db6() -> void :
	assert_true(HousingCatalogFilter._oe579c1e4("Oak Bed (Blue)", "oak bed blue"))
	assert_true(HousingCatalogFilter._oe579c1e4("Oak Bed (Blue)", "blue  OAK"), "any order, any case, extra spaces")
	assert_false(HousingCatalogFilter._oe579c1e4("Oak Bed (Blue)", "oak bed red"), "every word has to be there")

func _o0db77489() -> void :
	assert_false(HousingCatalogFilter._oe579c1e4(Utils._o0bd4b974("floor_oak"), "floor_oak"))



func _oc03e7810() -> void :
	assert_eq(HousingCatalogFilter._o017c525a(definitions[2], false), "wall")
	assert_eq(HousingCatalogFilter._o017c525a(definitions[3], true), HousingCatalogFilter._o0c971fbd)
	assert_eq(HousingCatalogFilter._o017c525a({}, false), "ground")

func _oeb2a44ce() -> void :
	assert_true(HousingCatalogFilter._ocb879cf0(definitions[2], false, ""))
	assert_true(HousingCatalogFilter._ocb879cf0(definitions[2], false, "wall"))
	assert_false(HousingCatalogFilter._ocb879cf0(definitions[0], false, "wall"))

func _o2715ad1d() -> void :
	var bed: Dictionary = {"key": "oak_bed", "category": "bed"}

	assert_true(HousingCatalogFilter._ocb879cf0(bed, true, HousingCatalogFilter._o0c971fbd), "every decoration")
	assert_true(HousingCatalogFilter._ocb879cf0(bed, true, "bed"), "its own category")
	assert_false(HousingCatalogFilter._ocb879cf0(bed, true, "storage"))
	assert_false(HousingCatalogFilter._ocb879cf0(definitions[0], false, "bed"), "a piece is in no category")



func _of7f608eb() -> void :
	assert_eq(HousingCatalogFilter.get_category({"category": "bed"}), "bed")
	assert_eq(HousingCatalogFilter.get_category({}), HousingCatalogFilter._o1c964c0f)
	assert_eq(HousingCatalogFilter.get_kind({"kind": "chest"}), "chest")
	assert_eq(HousingCatalogFilter.get_kind({}), HousingCatalogFilter._o1c964c0f)

func _o15cf14cb() -> void :
	assert_eq(HousingCatalogFilter._oc643b371(definitions[2]), "boardoak")
	assert_eq(HousingCatalogFilter._oc643b371({}), "", "built from nothing")

func _oe75e9658() -> void :
	var entries: Array = [{"category": "bed"}, {"category": "storage", "kind": "chest"}, {"category": "bed"}, {"category": "storage"}]

	assert_eq(HousingCatalogFilter._o4690868d(entries), ["bed", "storage"])
	assert_eq(HousingCatalogFilter._o3c101c30(entries.slice(1)), ["chest", HousingCatalogFilter._o1c964c0f], "one without a kind is Other")

func _obed6e88f() -> void :
	var groups: Array = ["toy", "misc", "bed", "art"]
	var names: Dictionary = {"toy": "Toys", "misc": "Other", "bed": "Beds", "art": "Art"}

	assert_eq(HousingCatalogFilter._o50b2d773(groups, names), ["art", "bed", "toy", "misc"])
	assert_eq(groups, ["toy", "misc", "bed", "art"], "the list is not changed in place")

func _odfe68efe() -> void :
	var entries: Array = [
		{"key": "birch_chest", "name": "Birch Chest", "level": 41, "materials": [{"key": "boardbirch"}]}, 
		{"key": "oak_shelf", "name": "Oak Shelf", "level": 9, "materials": [{"key": "boardoak"}]}, 
		{"key": "oak_barrel_2", "name": "Oak Barrel", "level": 2, "materials": [{"key": "boardoak"}]}, 
		{"key": "birch_barrel", "name": "Birch Barrel", "level": 45, "materials": [{"key": "boardbirch"}]}, 
		{"key": "oak_barrel_1", "name": "Oak Barrel", "level": 2, "materials": [{"key": "boardoak"}]}
	]
	var keys: Array = HousingCatalogFilter._of0483c79(entries).map( func(entry: Dictionary) -> String: return entry.key)

	assert_eq(keys, ["oak_barrel_1", "oak_barrel_2", "oak_shelf", "birch_barrel", "birch_chest"], "oak unlocks first, then by name, then by key")
	assert_eq(entries[0].key, "birch_chest", "the list is not changed in place")



func _o6dd45579() -> void :
	assert_true(HousingCatalogFilter._o8d325662(definitions[2], "coal"))
	assert_true(HousingCatalogFilter._o8d325662(definitions[2], ""))
	assert_false(HousingCatalogFilter._o8d325662(definitions[1], "boardoak"))
	assert_false(HousingCatalogFilter._o8d325662({}, "boardoak"))

func _odd9704aa() -> void :
	assert_eq(HousingCatalogFilter._of1afa915(definitions), ["boardoak", "brickstone", "coal"])



func _o82d15faf() -> void :
	var recent: Array = ["a", "b", "c"]
	var updated: Array = HousingCatalogFilter._occ40b2e0(recent, "c", 10)

	assert_eq(updated, ["c", "a", "b"])
	assert_eq(recent, ["a", "b", "c"], "the saved list is not changed in place")

func _o32cfbd88() -> void :
	var recent: Array = []

	for index in range(12):
		recent = HousingCatalogFilter._occ40b2e0(recent, "key%d" % index, HousingHUD._o33f0d705)

	assert_eq(recent.size(), 10)
	assert_eq(recent[0], "key11")
	assert_eq(recent[9], "key2")

func _o9c8b66c4() -> void :
	var favourites: Array = HousingCatalogFilter._o4866b646([], "a")

	assert_eq(favourites, ["a"])
	assert_eq(HousingCatalogFilter._o4866b646(favourites, "b"), ["a", "b"])
	assert_eq(HousingCatalogFilter._o4866b646(favourites, "a"), [])
	assert_eq(favourites, ["a"], "the saved list is not changed in place")



func _ob80dadde() -> void :
	var bag: FixtureBag = autofree(FixtureBag.new())

	bag.counts = {"boardoak": 10, "coal": 2}

	assert_eq(HousingElementValidator._obd871e61(definitions[2].materials, bag), 2)
	assert_eq(HousingElementValidator._obd871e61(definitions[0].materials, bag), 5)
	assert_eq(HousingElementValidator._obd871e61(definitions[1].materials, bag), 0)

func _oc1bb0cb1() -> void :
	var bag: FixtureBag = autofree(FixtureBag.new())

	assert_eq(HousingElementValidator._obd871e61([], bag), HousingElementValidator.UNLIMITED)

func _od8f632a0() -> void :
	assert_eq(HousingElementValidator._obd871e61(definitions[0].materials, null), 0)



func _ob4bf1c7c() -> void :
	var bag: FixtureBag = autofree(FixtureBag.new())

	bag.counts = {"boardoak": 1}

	assert_true(HousingElementValidator._o79473491(definitions[0].materials, bag, false), "the bag alone falls short")
	assert_false(HousingElementValidator._o79473491(definitions[0].materials, bag, true), "the bank may cover it, so the server decides")

func _offd6a1c0() -> void :
	assert_false(HousingElementValidator.is_locked(false, false, ""))
	assert_true(HousingElementValidator.is_locked(false, false, "housing:DECORATION_LOCKED"))

	var reason: String = HousingElementValidator._o3dbf7211(false, false, "housing:DECORATION_LOCKED", 1, [], null)

	assert_eq(reason, Utils._o21becd7d("housing:DECORATION_LOCKED"))
	assert_false(reason.contains("housing:"), "the player never sees the key")




func open_panel() -> void :
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	hud = gui.housing_hud

	for definition in definitions:
		var key: String = definition.key
		var stored: Dictionary = definition.duplicate()

		stored.erase("key")

		if key in _o14298f57:
			Utils.piece_definitions[key] = stored
		else:
			Utils._o78099ae8[key] = stored

func _o10ed8d2d() -> void :
	open_panel()

	var bag: FixtureBag = autofree(FixtureBag.new())

	bag.counts = {"boardoak": 3}
	hud.inventory = bag
	hud.architecture_level = 10

	hud.search_query = "oak"
	assert_true(hud._o0a5c7253(definitions[0]))
	assert_false(hud._o0a5c7253(definitions[1]))
	assert_true(hud._o0a5c7253(definitions[3]), "decorations are searched too")

	hud.type_filter = HousingCatalogFilter._o0c971fbd
	assert_false(hud._o0a5c7253(definitions[0]))
	assert_true(hud._o0a5c7253(definitions[3]))

	hud.type_filter = ""
	hud.material_filter = "coal"
	assert_true(hud._o0a5c7253(definitions[2]))
	assert_false(hud._o0a5c7253(definitions[0]))

	hud.material_filter = ""
	hud.buildable_only = true
	assert_true(hud._o0a5c7253(definitions[0]), "level 1, and the bag covers it")
	assert_false(hud._o0a5c7253(definitions[2]), "the bag has no coal")

	hud.search_query = ""
	assert_false(hud._o0a5c7253(definitions[1]), "level 20 is above the builder")

	hud.inventory = null

func _o5497bc61() -> void :
	open_panel()

	assert_false(hud._o879db7d7())

	hud.search_query = "   "
	assert_false(hud._o879db7d7(), "blank text is no search")

	hud.search_query = "oak"
	assert_true(hud._o879db7d7())

	hud.search_query = ""
	hud.buildable_only = true
	assert_true(hud._o879db7d7())

func _o2c315e95() -> void :
	open_panel()

	hud.select_catalog_tab(HousingCatalogFilter._oa08b4ca6)

	assert_eq(hud.type_filter_dropdown.item_count, hud._o360806a2.size())

	hud.handle_type_filter_selected(2)
	assert_eq(hud.type_filter, "wall")

	hud.select_catalog_tab(HousingCatalogFilter._oa08b4ca6)

	assert_eq(hud._o360806a2, ["", "floor", "wall", "door", "window"], "Build lists the kit kinds")
	assert_eq(hud.type_filter_dropdown.item_count, 5)
	assert_eq(hud.type_filter, "", "a new tab starts unfiltered")

	hud.select_catalog_tab(HousingCatalogFilter._o0732aae4)

	var storage: int = hud._o360806a2.find("storage")

	assert_gt(storage, 0, "Furniture lists each decoration category")
	assert_eq(hud.type_filter_dropdown.get_item_text(storage), tr("HOUSING_COMFORT_STORAGE"), "by the name the player reads")

	hud.handle_type_filter_selected(storage)
	assert_eq(hud.type_filter, "storage")

	hud.handle_type_filter_selected(-1)
	assert_eq(hud.type_filter, "")

	hud._o76058fed()

func _ocb2b3d8f() -> void :
	open_panel()

	var keys: Array = hud._o6a54c24b

	assert_eq(keys[0], "", "the first entry is every material")
	assert_eq(hud.material_filter_dropdown.item_count, keys.size())

	for key in keys:
		assert_eq(keys.count(key), 1, "%s is listed once" % key)

func _o2b8bc75f() -> void :
	open_panel()

	var used: Array = HousingCatalogFilter._of1afa915(Utils._o0f328104() + Utils._o105e7ec9())
	var keys: Array = hud._o6a54c24b.slice(1)

	for key in keys:
		assert_true(key in used, "%s is built with" % key)

	for index in range(1, keys.size()):
		var before: String = hud.get_material_name(keys[index - 1])
		var after: String = hud.get_material_name(keys[index])

		assert_true(before.naturalnocasecmp_to(after) <= 0, "%s comes before %s" % [before, after])

func _o3e73399e() -> void :
	open_panel()

	for dropdown in [hud.type_filter_dropdown, hud.material_filter_dropdown]:
		var popup: PopupMenu = dropdown.get_popup()

		assert_eq(popup.get_theme_stylebox("panel"), DropdownElement._o41f182a0, "the list sits on the opaque plate")

		hud._o120220d8(popup)

		assert_gt(popup.max_size.y, 0, "the list has a height cap")
		assert_lt(float(popup.max_size.y), hud.get_viewport_rect().size.y, "below the screen height, so it scrolls")
		assert_eq(popup.max_size.x, int(hud.get_viewport_rect().size.x), "and as wide as the screen, so the cap holds")

func _o36a920ba() -> void :
	open_panel()

	hud.catalog_tab = HousingCatalogFilter._o0732aae4


	var locked: Dictionary = hud._od47bd053().filter( func(entry: Dictionary) -> bool: return entry.get("key", "") == _o340d2093).front()

	hud.architecture_level = 99

	assert_false(locked.is_empty(), "a recipe not learned yet is still listed")
	assert_eq(hud.get_unlock_refusal(locked), "housing:DECORATION_LOCKED")

	hud.search_query = "bird granite"
	assert_true(hud._o0a5c7253(locked), "a search finds it, shown locked")

	hud.buildable_only = true
	assert_false(hud._o0a5c7253(locked), "and \"Can build\" takes it out")

func _o1b1337bc() -> void :
	open_panel()

	var element: HousingGridElement = autofree((load("res://resources/housing/housing_grid_element.tscn") as PackedScene).instantiate())

	hud.add_child(element)
	element.update("test_oak_table", "Oak Table", 1, 0, [])
	element.unlock_refusal = "housing:DECORATION_LOCKED"
	element.update_level_requirement(10)

	assert_true(element.is_locked())
	assert_true(element.lock_mark.visible, "the lock shows")
	assert_true(hud._o86be074d(element).contains(Utils._o21becd7d("housing:DECORATION_LOCKED")), "and the card says why")

func _odd9c4a29() -> void :
	open_panel()

	var categories: Dictionary = hud._oc6bb69b8()
	var shipped: Array = HousingCatalogFilter._o4690868d(Utils._o105e7ec9())

	assert_eq(categories.size(), shipped.size(), "one cell per category")
	assert_eq(categories.keys().back(), HousingCatalogFilter._o1c964c0f, "Other comes last")
	assert_eq(categories["storage"].name, tr("HOUSING_COMFORT_STORAGE"), "named for the player")
	assert_false(categories["storage"].icon_key.is_empty(), "and shown by one of its decorations")

func _o776bf6d0() -> void :
	open_panel()

	var storage: Array = hud._ob939784b("storage")

	assert_gt(storage.size(), 0)

	for entry in storage:
		assert_eq(HousingCatalogFilter.get_category(entry), "storage", "%s is storage" % entry.key)

	assert_eq(HousingCatalogFilter._oc643b371(storage.front()), "boardoak", "oak opens the page")

func _o00f1d20c() -> void :
	open_panel()

	var storage: Array = hud._ob939784b("storage")
	var kinds: Array = hud._oa0e1e9dd("storage")
	var shelved: int = 0

	for kind in kinds:
		shelved += storage.filter( func(entry: Dictionary) -> bool: return HousingCatalogFilter.get_kind(entry) == kind).size()

	assert_eq(shelved, storage.size(), "every decoration is on a shelf")
	assert_eq(hud.get_group_name(HousingHUD._o048425df, "chest"), tr("HOUSING_KIND_CHEST"))
	assert_eq(hud.get_group_name(HousingHUD._o048425df, "unnamed"), "Unnamed", "a kind with no name yet shows its key")

func _o9220399e() -> void :
	open_panel()

	Utils._o78099ae8["test_birch_chest"] = {"name": "Birch Chest", "level": 40, "category": FIXTURE_CATEGORY, "kind": "chest", "materials": [{"key": "boardbirch", "count": 1}]}
	Utils._o78099ae8["test_oak_chest"] = {"name": "Oak Chest", "level": 2, "category": FIXTURE_CATEGORY, "kind": "chest", "materials": [{"key": "boardoak", "count": 1}]}
	Utils._o78099ae8["test_oak_shelf"] = {"name": "Oak Shelf", "level": 3, "category": FIXTURE_CATEGORY, "kind": "shelf", "materials": [{"key": "boardoak", "count": 1}]}
	Utils._o736d3dce.clear()

	assert_eq(hud._oa0e1e9dd(FIXTURE_CATEGORY), ["chest", "shelf"], "by the names the player reads")

	hud._o441528b3 = false
	hud._o27ed4840(FIXTURE_CATEGORY)

	var sections: Array = hud.elements_list.get_children()
	var queued: Array = hud.build_queue.map( func(descriptor: Dictionary) -> String: return descriptor.key)

	assert_eq(hud.elements_list.columns, 1, "the sections stack like the root")
	assert_eq(sections.size(), 2, "one section per kind")
	assert_eq(sections[0].header.text, tr("HOUSING_KIND_CHEST"))
	assert_eq(sections[1].header.text, tr("HOUSING_KIND_SHELF"))
	assert_eq(queued, ["test_oak_chest", "test_birch_chest", "test_oak_shelf"], "oak before birch inside a kind")
	assert_true(hud._o18800d0b(), "and Back climbs to the root")

	hud.handle_back_pressed()
	assert_eq(hud.current_decoration_category, "")

	hud._o76058fed()

func _o76839457() -> void :
	var key: String = "miscellaneous_oak_chest"
	var icon: Texture2D = Resources._o0a392ddf(key)

	assert_not_null(icon, "the icon is installed")
	assert_eq(icon.get_size(), Vector2(16, 16))
	assert_eq(Resources._ob2d73ee5(key), icon, "the catalog draws it")
	assert_null(Resources._o0a392ddf("no_such_decoration"), "one without falls back to its art")

func _ob625fd35() -> void :
	open_panel()

	var element: HousingGridElement = autofree((load("res://resources/housing/housing_grid_element.tscn") as PackedScene).instantiate())

	hud.add_child(element)
	element.update("miscellaneous_oak_chest", "Oak Chest", 1, 0, [])

	assert_true(hud._o86be074d(element).begins_with("[center][img="), "a decoration card leads with its icon")

	element.update("test_oak_table", "Oak Table", 1, 0, [])

	assert_false(hud._o86be074d(element).contains("[img"), "one without an icon has none")



func _oabb8dab7() -> void :
	open_panel()

	var field: LineEdit = LineEdit.new()

	add_child_autofree(field)
	field.grab_focus()

	assert_true(gui._o8521b0e5(), "typing never walks the player")

	Input.action_press("guilds")

	assert_false(gui._o9ae183e4(), "the typed \"g\" is not a hotkey")
	assert_false(gui.guilds.visible, "and Guilds stays shut")

	Input.action_release("guilds")
	field.release_focus()

func _o4e6ba4b2() -> void :
	open_panel()

	hud.show()
	hud.elements_panel.show()
	hud.search_input.grab_focus()

	assert_true(hud._o940e832c(), "the search held the caret")
	assert_false(hud.search_input.has_focus())
	assert_false(hud._o940e832c(), "and a second Escape goes on to the panels")

func _oe7b89b47() -> void :
	open_panel()

	assert_eq(hud.search_input.mouse_filter, Control.MOUSE_FILTER_STOP)
	assert_ne(hud._o7b7b31b6.mouse_filter, Control.MOUSE_FILTER_IGNORE, "the \"Can build\" hint hovers")



func _of071b02b() -> void :
	open_panel()

	hud.set_build_mode(true)
	hud.select_catalog_tab(HousingCatalogFilter._oa08b4ca6)

	assert_true(hud._o748cb5d2.visible, "a root is headed by the tabs")
	assert_false(hud.list_title.visible)
	assert_false(hud.back_button.visible, "a root has nowhere to go back to")
	assert_eq(hud.back_button.get_parent(), hud.list_title.get_parent(), "Back sits beside the title it navigates")

	hud.select_catalog_tab(HousingCatalogFilter._o0732aae4)
	hud._o27ed4840("storage")

	assert_true(hud.list_title.visible)
	assert_eq(hud.list_title.text, tr("HOUSING_COMFORT_STORAGE"), "a category page is titled by the category")
	assert_true(hud.back_button.visible)
	assert_false(hud._o748cb5d2.visible, "the title takes the tabs place")

	hud.handle_back_pressed()

	assert_true(hud._o748cb5d2.visible)
	assert_false(hud.back_button.visible)

	hud.handle_search_changed("chest")

	assert_true(hud._o748cb5d2.visible, "a search keeps the tabs, since it looks through the open one")

	hud.handle_search_changed("")
	hud.set_build_mode(false)
	hud._o76058fed()

func _of577967b() -> void :
	open_panel()

	var grid: Button = hud.get_node("Frame/Container/Body/List Header/Elements/View/Grid")
	var list: Button = hud.get_node("Frame/Container/Body/List Header/Elements/View/List")

	assert_true(grid.button_pressed, "the grid is the default")
	assert_false(list.button_pressed)
	assert_eq(grid.button_group, list.button_group, "one state at a time")

	hud.set_condensed_mode(false)
	assert_false(hud._o441528b3)

	hud.set_condensed_mode(true)
	assert_true(hud._o441528b3)
	hud._o76058fed()

func _o77c9dc50() -> void :
	open_panel()

	hud.selected_blueprint = "old room"
	hud._o05bd950a({"name": "old room", "pieces": 0, "cost": []})

	assert_eq(hud.blueprint_status_label.text, tr("BLUEPRINT_NOTHING_BUILDABLE"))
	assert_true(hud.blueprint_paste_button.disabled, "nothing to paste")

func _o441d800e() -> void :
	open_panel()

	assert_gt(gui.banner_container.get_index(), gui.housing_hud.get_index(), "later in the HUD band, so a refusal is never under the panel")
	assert_lt(gui.banner_container.get_index(), gui.darken_overlay.get_index(), "still under the darken, with the rest of the HUD")

func _od7dc1b84() -> void :
	open_panel()

	hud._oc6a44ed7([{"name": "hut", "pieces": 1}, {"name": "hall", "pieces": 2}])

	assert_eq((hud.blueprint_list.get_child(0) as TeleportElement).name_label.text, tr("BLUEPRINT_ROW_ONE") % ["hut", 1])
	assert_eq((hud.blueprint_list.get_child(1) as TeleportElement).name_label.text, tr("BLUEPRINT_ROW") % ["hall", 2])

	hud.selected_blueprint = "hut"
	hud._o05bd950a({"name": "hut", "pieces": 1, "cost": []})

	assert_eq(hud.blueprint_status_label.text, tr("BLUEPRINT_COST_FREE_ONE") % [1])
	assert_ne(tr("BLUEPRINT_COST_FREE_ONE"), tr("BLUEPRINT_COST_FREE"))

func _od3e8ce38() -> void :
	open_panel()

	hud._o10334046.text = "Old floor"
	hud.handle_blueprint_save_pressed()

	assert_eq(hud._o10334046.text, "", "the next name starts afresh")



func _o3a407c2b() -> void :
	assert_eq(Utils.get_piece_name("floor_oak"), tr("name:piece.floor_oak"))
	assert_ne(Utils.get_piece_name("floor_oak"), "name:piece.floor_oak", "the kit has a row")
	assert_eq(Utils._o0bd4b974("miscellaneous_oak_chest"), tr("name:decoration.miscellaneous_oak_chest"))

func _o3d4aae23() -> void :
	assert_eq(Utils._oea557eab("granite_lapis"), tr("name:material.granite_lapis"))
	assert_ne(Utils._oea557eab("granite_lapis"), "name:material.granite_lapis", "every kit material has a row")
	assert_eq(Utils._oea557eab("test_stone"), "Test Stone", "one without a row is its key, capitalised")

func _ob4b13a20() -> void :
	var before: String = TranslationServer.get_locale()


	Modules.ensure_locale_loaded("de")
	TranslationServer.set_locale("de")

	var piece_line: String = Utils._o21becd7d("housing:PIECE_BUILT;name=name:piece.window_soul")
	var decoration_line: String = Utils._o21becd7d("housing:DECORATION_BUILT;name=name:decoration.table_oak")

	TranslationServer.set_locale(before)

	assert_eq(piece_line, "Platziert: Fenster aus Seelenholz.")
	assert_eq(decoration_line, "Gebaut: Eichentisch.")

func _o3fdd5888() -> void :
	open_panel()

	assert_eq(Utils.get_piece_name("test_oak_floor"), "Oak Floor", "a piece without a row")
	assert_eq(Utils._o0bd4b974("test_oak_table"), "Oak Table", "a decoration without a row")








class FixtureBag extends ContainerNode:

	var counts: Dictionary = {}


	func get_count(key: String, _noted = false) -> int:
		return counts.get(key, 0)


	func _notification(what: int) -> void :
		if what == NOTIFICATION_PREDELETE:
			hold_timer.free()
