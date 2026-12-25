extends GutTest













var gui: GUI






const TILE: Vector2i = Vector2i(1580, 520)


const _of789d4f6: int = 481






func piece(id: int, key: String, tile: Vector2i, layer: int) -> Dictionary:
	return {"id": id, "key": key, "x": tile.x, "y": tile.y, "layer": layer, "flipped": false, "placed_by": "alice"}


func _od62bfa1d() -> BuildController:
	var controller: BuildController = BuildController.new(null)

	add_child_autofree(controller)

	controller.placement_context.level = 99
	controller.placement_context._o01fa6895 = true

	return controller






func _o24da5fa3(controller: BuildController, cell: Vector2i, material: String) -> Array:
	var first: int = int(Utils._ob58b19fc[material].tile)
	var slots: Array = []

	for entry in controller.ghost_layer.kit_tiles:
		if entry.cell == cell and entry.tile >= first and entry.tile < first + 64:
			slots.append(entry.tile - first)

	return slots


func open_panel() -> HousingHUD:
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	return gui.housing_hud




func _o47ea3864(hud: HousingHUD) -> Array:
	return hud.build_queue.filter( func(descriptor: Dictionary) -> bool: return descriptor.get("card", false)).map( func(descriptor: Dictionary) -> String: return descriptor.key)





func _o81f05e7a(keys: Array, where: String) -> void :
	var seen: Dictionary = {}

	for key in keys:
		assert_false(seen.has(key), "%s lists %s twice" % [where, key])
		seen[key] = true



func _oe012e6c4() -> void :
	for key in ["floor_oak", "wall_oak", "door_oak", "window_oak", "floor_stone", "wall_stone", "door_stone_archway", "window_stone", "floor_marble", "wall_marble"]:
		var definition: Dictionary = Utils.piece_definitions.get(key, {})

		assert_false(HousingBuildTools._o0164c0e4(definition).is_empty(), key + " names a known material")

	assert_eq(HousingBuildTools._o0164c0e4(Utils.piece_definitions.get("wooden_floor_normal", {})), "", "a classic piece is no kit piece")

func _oa0cd7a4b() -> void :
	assert_eq(HousingBuildTools._o987bcdbf(Utils.piece_definitions.floor_oak, 2), HousingBuildTools._o0e79df1f)
	assert_eq(HousingBuildTools._o987bcdbf(Utils.piece_definitions.wall_oak, 2), HousingBuildTools._o4841e184)
	assert_eq(HousingBuildTools._o987bcdbf(Utils.piece_definitions.door_oak, 0), HousingBuildTools._o4841e184)
	assert_eq(HousingBuildTools._o987bcdbf(Utils.piece_definitions.window_stone, 0), HousingBuildTools._o4841e184, "a window is a structure")

func _o6e670d3b() -> void :
	var definitions: Dictionary = Utils.piece_definitions

	assert_true(HousingBuildTools._oe655b9b9(definitions.floor_oak, "floor_oak", definitions.floor_marble, "floor_marble"), "oak floor to marble")
	assert_true(HousingBuildTools._oe655b9b9(definitions.wall_oak, "wall_oak", definitions.window_oak, "window_oak"), "a wall to a window")
	assert_true(HousingBuildTools._oe655b9b9(definitions.wall_stone, "wall_stone", definitions.door_oak, "door_oak"), "a wall to a doorway")
	assert_false(HousingBuildTools._oe655b9b9(definitions.wall_oak, "wall_oak", definitions.floor_oak, "floor_oak"), "never across planes")
	assert_false(HousingBuildTools._oe655b9b9(definitions.wall_oak, "wall_oak", definitions.wall_oak, "wall_oak"), "never with itself")
	assert_true(HousingBuildTools._oe655b9b9(definitions.wooden_floor_normal, "wooden_floor_normal", definitions.floor_oak, "floor_oak"), "a classic floor turns to the kit")
	assert_false(HousingBuildTools._oe655b9b9(definitions.floor_oak, "floor_oak", definitions.wooden_floor_normal, "wooden_floor_normal"), "never back to a classic piece")

func _o810a9af1() -> void :
	var controller: BuildController = _od62bfa1d()

	assert_eq(controller._o38d1ed71("wall_oak"), Vector2i.ONE, "whatever size its preview is")
	assert_eq(Resources.get_piece_texture("wall_oak"), Resources.get_piece_texture("kit/oak_wall"), "the catalog shows the material's preview")
	assert_ne(Resources.get_piece_texture("wall_oak"), Resources.Items.get("undefined", null))

func _occ615199() -> void :
	var controller: BuildController = _od62bfa1d()

	assert_eq(controller.validate_piece("wall_oak", TILE, HousingBuildTools._o4841e184), "")
	assert_eq(controller.validate_piece("wall_oak", TILE, HousingBuildTools._o0e79df1f), "housing:INVALID_LAYER")
	assert_eq(controller.validate_piece("floor_oak", TILE, HousingBuildTools._o4841e184), "housing:INVALID_LAYER")
	assert_eq(controller.validate_piece("window_oak", Vector2i(TILE.x, _of789d4f6), HousingBuildTools._o4841e184), "housing:NO_ROOM_ABOVE")
	assert_eq(controller.validate_piece("floor_oak", Vector2i(TILE.x, _of789d4f6), HousingBuildTools._o0e79df1f), "", "a floor has no top")
	assert_ne(tr("housing:NO_ROOM_ABOVE"), "housing:NO_ROOM_ABOVE", "the refusal is worded for players")

func _oc2825680() -> void :
	var controller: BuildController = _od62bfa1d()

	controller._o5fdf0ac6 = "wall_oak"
	controller.is_placing = true
	controller.current_build_layer = HousingBuildTools._o4841e184

	controller.toggle_placement_flip()
	controller.cycle_build_layer()

	assert_false(controller._o0c351c9a)
	assert_eq(controller.current_build_layer, HousingBuildTools._o4841e184)
	assert_false(controller._o3eaf2272)

func _of99b8f4d() -> void :
	var controller: BuildController = _od62bfa1d()
	var pieces: Array = [piece(1, "floor_oak", TILE, 0), piece(2, "wall_oak", TILE, 1)]

	assert_eq(HousingBuildTools._od402af5c(pieces, TILE, controller._o38d1ed71).key, "wall_oak")



func _o928b382c() -> void :
	var controller: BuildController = _od62bfa1d()

	controller.index_piece(piece(1, "wall_oak", TILE, 1))
	controller._o5fdf0ac6 = "wall_oak"

	controller.set_kit_stroke([])
	assert_eq(controller.ghost_layer.kit_tiles, [] as Array[Dictionary], "nothing previewed, nothing drawn")

	controller.set_kit_stroke([TILE + Vector2i.RIGHT])

	assert_eq(_o24da5fa3(controller, TILE + Vector2i.UP, "oak_wall"), [Autotile._o96a4514f], "the built post grows an east arm")
	assert_eq(_o24da5fa3(controller, TILE + Vector2i(1, -1), "oak_wall"), [Autotile._o7c512845], "and the stroke ends in a cap")
	assert_eq(_o24da5fa3(controller, TILE, "oak_wall"), [Autotile._o8ed0c251 + Autotile._o46291949])

	for entry in controller.ghost_layer.kit_tiles:
		assert_has(Autotile._o9c964d45(TILE + Vector2i.RIGHT), entry.cell, "only cells the stroke reaches are resolved")

func _o24bde583() -> void :
	var controller: BuildController = _od62bfa1d()

	controller._o5fdf0ac6 = "wall_oak"
	controller.active_tool = BuildController._o2f50134b
	controller.box_start = TILE

	var ring: Array[Vector2i] = controller._o00a149ee(TILE + Vector2i(2, 2))

	assert_eq(ring.size(), 8, "a kit wall steps a cell at a time")

	controller.set_kit_stroke(ring)

	assert_eq(_o24da5fa3(controller, TILE + Vector2i.UP, "oak_wall"), [Autotile._o96a4514f | Autotile._o2836cacb], "the north-west corner")
	assert_eq(_o24da5fa3(controller, TILE + Vector2i(2, -1), "oak_wall"), [Autotile._o2836cacb | Autotile._o7c512845], "the north-east corner")
	assert_has(_o24da5fa3(controller, TILE, "oak_wall"), Autotile._oe73f7011 | Autotile._o2836cacb, "the west side runs on under the corner")

func _oa5f769eb() -> void :
	var controller: BuildController = _od62bfa1d()

	controller.queue_op(HousingBuildQueue._o07d07e29("floor_oak", TILE, 0, false))
	controller.ghost_layer.refresh(controller.build_queue._o8095d2e1())

	assert_eq(_o24da5fa3(controller, TILE, "oak_floor"), [0], "a lone floor is the island")
	assert_false(controller.ghost_layer._o78f1e3c5)

func _o949abd6d() -> void :
	var controller: BuildController = _od62bfa1d()
	var built: Dictionary = piece(7, "floor_oak", TILE, 0)

	controller.index_piece(built)
	controller.queue_op(HousingBuildQueue._o100f51e8(built, "floor_marble", false))

	assert_eq(controller.placement_context._oc757ac48(TILE, 0).key, "floor_marble")
	assert_eq(controller._o49611187(Enums.AutotilePlane.Ground, TILE), "marble_floor", "so the ghosts resolve the new material")

func _oa38a5698() -> void :
	var controller: BuildController = _od62bfa1d()

	controller.index_piece(piece(1, "wooden_floor_normal", TILE, 0))

	assert_eq(controller._o49611187(Enums.AutotilePlane.Ground, TILE), Autotile._od4f002b4)
	assert_eq(controller._o49611187(Enums.AutotilePlane.Structure, TILE), "")



func _o1f6949ea() -> void :
	assert_eq(HousingCatalogFilter._o94f65bce(Utils.piece_definitions.wall_oak, false), HousingCatalogFilter._oa08b4ca6)
	assert_eq(HousingCatalogFilter._o94f65bce(Utils.piece_definitions.wooden_floor_normal, false), "", "a classic piece is on no tab")
	assert_eq(HousingCatalogFilter._o94f65bce({"name": "Oak Table"}, true), HousingCatalogFilter._o0732aae4)
	assert_eq(HousingCatalogFilter._o017c525a(Utils.piece_definitions.window_oak, false), "window", "the kit filters by kind")
	assert_eq(HousingCatalogFilter._o017c525a(Utils.piece_definitions.wooden_floor_normal, false), "ground")

func _oc683d843() -> void :
	var hud: HousingHUD = open_panel()

	assert_eq(hud._o748cb5d2.get_theme_constant("separation"), 1)
	assert_eq(hud._o748cb5d2.get_parent(), hud.list_title.get_parent(), "the tabs head the list")
	assert_eq(hud.catalog_tabs.keys(), ["build", "furniture"])
	assert_eq(hud.catalog_tab, HousingCatalogFilter._oa08b4ca6, "Build is the default")

	hud.select_catalog_tab(HousingCatalogFilter._o0732aae4)

	assert_true(hud.catalog_tabs[HousingCatalogFilter._o0732aae4].button_pressed)
	assert_false(hud.catalog_tabs[HousingCatalogFilter._oa08b4ca6].button_pressed)
	assert_eq(hud._o15c37bfc(), "root:furniture", "each tab caches its own root")

	hud._o76058fed()

func _oaff6a7a9() -> void :
	var hud: HousingHUD = open_panel()

	hud.select_catalog_tab(HousingCatalogFilter._oa08b4ca6)

	var headers: Array = hud.elements_list.get_children().map( func(section: Node) -> String: return section.header.text)
	var cells: Array = hud.build_queue.filter( func(descriptor: Dictionary) -> bool: return not descriptor.get("card", false))
	var levels: Array = cells.map( func(descriptor: Dictionary) -> int: return descriptor.level)
	var sorted_levels: Array = levels.duplicate()

	sorted_levels.sort()

	assert_eq(headers[-1], tr("HOUSING_BUILD_MATERIALS"))
	assert_eq(cells.size(), HousingBuildTools._o02e5a636().size(), "one cell a material, no variants beside it")
	assert_eq(levels, sorted_levels, "by unlock level")
	assert_eq(cells[0].scene, hud._o5f1e919f, "large cells in the grid view")
	assert_has(cells.map( func(descriptor: Dictionary) -> String: return descriptor.name), Utils._oea557eab("granite_lapis"))

	hud._o76058fed()

func _o28cb41ad() -> void :
	var hud: HousingHUD = open_panel()

	hud.select_catalog_tab(HousingCatalogFilter._oa08b4ca6)
	hud._of4d7d9cb("granite_lapis")

	assert_eq(_o47ea3864(hud), ["floor_granite_lapis", "wall_granite_lapis", "door_granite_lapis", "window_granite_lapis"])
	assert_true(hud.back_button.visible, "Back leads to the materials")
	assert_eq(hud.list_title.text, Utils._oea557eab("granite_lapis"))
	assert_true(hud._o00b0509e.visible and hud._o73bd6d87.visible)

	hud.handle_timber_toggled(true)

	assert_eq(_o47ea3864(hud), ["floor_granite_lapis_cobble", "wall_granite_lapis_timber", "door_oak", "window_granite_lapis_timber"], "timber takes cobbles and the oak doorway")

	hud.handle_light_toggled(true)

	assert_eq(_o47ea3864(hud)[1], "wall_granite_lapis_light_timber")

	hud.handle_back_pressed()

	assert_false(hud._od0ffe3fc.visible, "the ticks are the page's own")

	hud._o76058fed()

func _o1c12df6b() -> void :
	var hud: HousingHUD = open_panel()

	hud._o441528b3 = true
	hud._of4d7d9cb("marble_ruby")

	assert_eq(hud.elements_list.columns, HousingHUD._o80860bf8, "three cells a row in the grid")
	assert_eq(hud.build_queue.map( func(descriptor: Dictionary) -> String: return descriptor.name), [tr("HOUSING_PIECE_FLOOR"), tr("HOUSING_PIECE_WALL"), tr("HOUSING_PIECE_DOORWAY"), tr("HOUSING_PIECE_WINDOW")], "named by kind, which fits a cell")

	hud._o441528b3 = false
	hud.load_housing_list()

	assert_eq(hud.elements_list.columns, 1, "one row an entry in the list")
	assert_eq(hud.build_queue[0].name, Utils.get_piece_name("floor_marble_ruby"), "the full name")
	assert_eq(hud.build_queue[0].scene, hud._o27691882)

	hud.handle_back_pressed()

	assert_eq(hud.build_queue[-1].scene, hud._o27691882, "the materials are rows in the list view too")

	hud._o76058fed()

func _o09318ef8() -> void :
	var hud: HousingHUD = open_panel()

	hud._of4d7d9cb("bloodwood")

	assert_false(hud._od0ffe3fc.visible)

	hud._of4d7d9cb("oak")

	assert_true(hud._o00b0509e.visible, "light oak")
	assert_false(hud._o73bd6d87.visible, "no timbered oak")

	hud._o76058fed()

func _o65c40a8f() -> void :
	var hud: HousingHUD = open_panel()

	for kit_material in HousingBuildTools._o02e5a636():
		for variant in [[false, false], [true, false], [false, true], [true, true]]:
			hud.current_kit_material = kit_material
			hud.kit_light = variant[0]
			hud.kit_timbered = variant[1]
			hud.load_housing_list()

			_o81f05e7a(_o47ea3864(hud), "%s %s" % [kit_material, variant])

	hud.handle_back_pressed()

	for query in ["oak", "door", "timbered", "marble", "window"]:
		hud.search_query = query
		hud.load_housing_list()

		_o81f05e7a(_o47ea3864(hud), "search " + query)

	hud.search_query = ""
	hud._o76058fed()

func _oe6a5a72e() -> void :
	var hud: HousingHUD = open_panel()

	hud.create_entry_section("Recent", ["door_oak", "wall_oak", "door_oak"])

	assert_eq(_o47ea3864(hud), ["door_oak", "wall_oak"])

	hud._o76058fed()

func _o1db904a0() -> void :
	var hud: HousingHUD = open_panel()

	hud._o441528b3 = true
	hud.search_query = "amethyst"
	hud.load_housing_list()

	assert_eq(hud.elements_list.columns, 1, "one entry a row")
	assert_true(hud.build_queue.all( func(descriptor: Dictionary) -> bool: return descriptor.scene == hud._o27691882), "the list cell, with the full name")

	hud.search_query = ""
	hud.load_housing_list()

	assert_ne(hud.elements_list.columns, 0)
	assert_false(hud.results_shown, "the toggle holds again once the search is cleared")

	hud._o76058fed()

func _o7e715539() -> void :
	var hud: HousingHUD = open_panel()

	for tab in HousingCatalogFilter._o9f1b7cd2:
		hud.catalog_tab = tab

		for entry in hud._od47bd053():
			assert_false(HousingBuildTools._o0f7fb0b1(Utils.piece_definitions.get(entry.key, {})), "%s searched from %s" % [entry.key, tab])

		assert_true(hud._o7c653432("wooden_floor_normal").is_empty(), "no classic recent or favourite on " + tab)

	hud._o76058fed()

func _od02ef303() -> void :
	var saved: Array = ["wooden_floor_normal", "wall_oak", "miscellaneous_oak_chest", "stone_wall"]

	assert_eq(HousingCatalogFilter._oc8efbb6c(saved), ["wall_oak", "miscellaneous_oak_chest"])

func _oa1cdca67() -> void :
	var hud: HousingHUD = open_panel()

	hud.catalog_tab = HousingCatalogFilter._oa08b4ca6

	var kit: Array = hud._od47bd053()

	assert_eq(kit.size(), Utils.piece_definitions.values().filter( func(definition: Dictionary) -> bool: return not HousingBuildTools._o0f7fb0b1(definition)).size(), "every kit entry")

	hud.catalog_tab = HousingCatalogFilter._o0732aae4

	for entry in hud._od47bd053():
		assert_false(Utils.piece_definitions.has(entry.key), "%s is a decoration" % entry.key)

func _of26ed065() -> void :
	var hud: HousingHUD = open_panel()

	hud.catalog_tab = HousingCatalogFilter._o0732aae4

	assert_false(hud._o7c653432("wall_oak").is_empty(), "a kit piece on the Furniture tab")
	assert_false(hud._o7c653432("miscellaneous_oak_chest").is_empty(), "and a decoration")

func _oae80efde() -> void :
	var hud: HousingHUD = open_panel()

	hud._o7e0609ac(1, true)
	assert_eq(hud.layer_label.text, tr("LAYER_LABEL") % tr("HOUSING_LAYER_AUTO"))

	hud._o7e0609ac(1)
	assert_ne(hud.layer_label.text, tr("LAYER_LABEL") % tr("HOUSING_LAYER_AUTO"))

func _od03cb136() -> void :
	var hud: HousingHUD = open_panel()

	assert_null(hud.get_node_or_null("Frame/Container/Footer/Tools/Smart Brush"))
	assert_false("smart_brush" in hud.tool_buttons)
	assert_false(ResourceLoader.exists("res://resources/build_buttons/smart_brush.tres"))
	assert_eq(tr("BUILD_TOOL_SMART_BRUSH"), "BUILD_TOOL_SMART_BRUSH", "its words went with it")
