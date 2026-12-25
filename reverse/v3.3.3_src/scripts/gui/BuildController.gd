class_name BuildController

extends Node2D























var game: Game




var decoration_data: Dictionary = {}






var build_source: String = _odfc5c39e




var _ob7e52245: Dictionary = {}


var _o3ca660fe: Texture2D = null




var _obfaae93a: String = ""


var _oab38aa2b: Dictionary = {}


var _o5fdf0ac6: String = ""


var selected_decoration: Entity = null


var _oaf30854b: String = ""




var cursor_grid_position: Vector2i = Vector2i.ZERO


var is_placing: bool = false


var is_removing_piece: bool = false


var _o8b139fc2: bool = false




var _ocb8fec8b: Array[String] = []


var _oa4a1a570: Vector2i = Vector2i(-1, -1)


var current_build_layer: int = 0


var current_decoration_texture: Texture2D = null


var _o0c351c9a: bool = false


var placement_rotation: int = 0



var _odf374c52: int = 0




var placement_preview: Sprite2D



var kit_stroke: Dictionary = {}




var placement_reason: Label


var placement_context: HousingPlacementContext = HousingPlacementContext.new()


var _o6887f2bd: Dictionary = {}




var build_queue: HousingBuildQueue = HousingBuildQueue.new()


var _o6e2f37eb: HousingUndoStack = HousingUndoStack.new()



var _o412750e2: Dictionary = {}



var ghosts_stale: bool = false


var ghost_layer: HousingGhostLayer


var reveal_layer: HousingRevealLayer


var layer_overlay: HousingLayerOverlay


var wreath_layer: HousingWreathLayer




var active_tool: String = _o4798a34b


var box_start: Vector2i = _o01c7031a


var box_cost_label: Label


var moving_piece: Dictionary = {}



var _o3eaf2272: bool = false




var blueprint_name: String = ""


var _ob16c2a44: bool = false



var _o873b4295: int = -1




var middle_pressed: bool = false


var _od6e97b78: bool = false


var _oe8e4cc41: Vector2 = Vector2.ZERO


var _o10105110: Vector2 = Vector2.ZERO





var touch_stroke_pending: bool = false


var _o79e17055: Vector2 = Vector2.ZERO





var _o8e25c469: Vector2i = Vector2i(-1, -1)




var _o20c51360: Sprite2D


var spawn_position: Vector2i = Vector2i.ZERO


var _o916897c9: bool = false




var _o7bdcac78: ShaderMaterial = preload("res://shaders/outline.tres")






const _o841fcd48: Color = Color(0.5, 1.0, 0.5, 0.7)


const _o6664a791: Color = Color(1.0, 0.5, 0.5, 0.7)


const _o319c80d7: Color = Color(0.5, 0.8, 1.0, 0.8)





const _ob37571df: Rect2i = Rect2i(1537, 481, 93, 94)


const _o98024760: Array[String] = ["wall", "corner"]


const _oe297fada: Array[String] = ["ground"]


const _odc280ab6: Color = Color(1.0, 0.6, 0.6, 1.0)


const _o1b3ec8ee: String = "#ff4444"


const _o79f56acf: int = 5


const _o5be75542: int = 16


const _oa6f2292d: int = 4


const _ob9759379: float = 4.0


const _o39fb1c84: int = 101




const _odfc5c39e: String = "housing"


const _o9a74d666: String = "guild"




const _oaa5a8051: Array[String] = ["Bottom-Left", "Bottom-Right", "Top-Right", "Top-Left"]




const _o8b4da280: Color = Color(1.0, 0.9, 0.3, 0.8)




const _o4798a34b: String = ""


const _o42468226: String = "box_fill"


const _o2f50134b: String = "box_outline"


const _o93ca6e08: String = "blueprint_save"


const _o1ce4c288: String = "blueprint_paste"



const _o660f5d7b: String = "replace"


const _o6176bf4c: String = "move"


const _o0cc8acd5: String = "remove"


const _o1f9cdfc6: String = "eyedropper"


const TOOL_UNDO: String = "undo"


const _obbd2e091: String = "redo"


const _o0be46e19: String = "grid"


const _o696525d7: String = "layers"


const _ob53c6891: String = "blueprints"



const _o94fd6075: Array[String] = [_o42468226, _o2f50134b, _o1f9cdfc6, _o93ca6e08, _o1ce4c288]



const _o35897013: Array[String] = [_o6176bf4c, _o1f9cdfc6, _o93ca6e08, _o1ce4c288]


const _o01c7031a: Vector2i = Vector2i(-1, -1)


const _o079a5325: Color = Color(0.8, 1.0, 0.8, 1.0)


const _oe987a6df: Texture2D = preload("res://resources/housing/kit_cell.tres")




const _od749e818: float = 4.0


const _o40051a6c: float = 8.0


const _o1545030b: float = 480.0







signal tools_changed(state: Dictionary)











func _init(game_instance: Game) -> void :
	name = "Build Controller"
	game = game_instance

	refresh_decoration_data()


func _ready() -> void :

	placement_preview = Sprite2D.new()
	placement_preview.visible = false
	placement_preview.z_index = 100
	placement_preview.centered = true
	add_child(placement_preview)

	placement_reason = _o34cfae8f()
	add_child(placement_reason)

	box_cost_label = _o34cfae8f()
	box_cost_label.label_settings.font_color = _o079a5325
	add_child(box_cost_label)

	layer_overlay = HousingLayerOverlay.new()
	layer_overlay._oe521e059 = _o38d1ed71
	add_child(layer_overlay)

	ghost_layer = HousingGhostLayer.new()
	ghost_layer._oe521e059 = _o38d1ed71
	ghost_layer._od8758623 = get_piece_texture
	ghost_layer._od6249543 = _o49611187
	add_child(ghost_layer)

	reveal_layer = HousingRevealLayer.new()
	add_child(reveal_layer)

	wreath_layer = HousingWreathLayer.new()
	wreath_layer._oe521e059 = _o38d1ed71
	add_child(wreath_layer)


	_o20c51360 = Sprite2D.new()
	_o20c51360.visible = false
	_o20c51360.centered = true
	_o20c51360.z_index = 2
	_o20c51360.modulate = _o8b4da280
	_o20c51360.texture = load("res://resources/misc/spawn.tres")
	add_child(_o20c51360)






func refresh_decoration_data() -> void :
	decoration_data = Utils._o78099ae8






func scan_decoration_sprites() -> void :
	refresh_decoration_data()





func get_piece_texture(piece_type: String) -> Texture2D:

	var texture = Resources.get_piece_texture(piece_type)
	if texture and texture != Resources.Items.get("undefined", null):
		return texture

	if piece_type in _ob7e52245:
		return _ob7e52245[piece_type]

	return null







func _oc9a8296a(decoration_key: String) -> Dictionary:
	if decoration_key in Utils._o78099ae8:
		return Utils._o78099ae8[decoration_key]
	if decoration_key in decoration_data:
		return decoration_data[decoration_key]

	return {}






func _oc8ed1013(decoration_key: String, piece_rotation: int = -1) -> Vector2i:
	var data: Dictionary = _oc9a8296a(decoration_key)

	if data.is_empty():
		return Vector2i(1, 1)

	var width: int = data.get("width", 1)
	var height: int = data.get("height", 1)


	if piece_rotation == -1:
		piece_rotation = placement_rotation


	if "rotations" in data:
		var suffix: String = "right" if piece_rotation == 90 or piece_rotation == 270 else "up" if piece_rotation == 180 else "down"
		var rotation_entry: Dictionary = data.rotations.get(suffix, {})

		if "width" in rotation_entry:
			width = rotation_entry.width
		if "height" in rotation_entry:
			height = rotation_entry.height

	return Vector2i(width, height)




func _o41212bc2() -> Array:
	return Utils._o78099ae8.keys()








func _o2bfab3e8(grid_position: Vector2i) -> void :
	spawn_position = grid_position


	var absolute_pos: Vector2 = MapParser._o66ae2dbe(spawn_position)
	_o20c51360.position = absolute_pos


	_oe4b94173()


func _oe4b94173() -> void :
	var should_show: bool = Modules._o5e6ea8bc and spawn_position != Vector2i.ZERO


	if should_show and game.interface != null and game.interface.housing != null:
		var housing = game.interface.housing

		should_show = housing.is_inside_house and housing.is_owner

	_o20c51360.visible = should_show


func _o88fe709b() -> void :
	spawn_position = Vector2i.ZERO
	_o20c51360.visible = false
	_o916897c9 = false






func _o5e72d6cc() -> void :

	var grid_pos: Vector2i = MapParser._o459270e2(game._oe99c4a46())


	if grid_pos == cursor_grid_position and placement_preview.visible:
		return

	cursor_grid_position = grid_pos


	var absolute_pos: Vector2 = MapParser._o66ae2dbe(grid_pos)
	placement_preview.position = absolute_pos

	refresh_placement_validity()










func start_decoration_placement(decoration_key: String, data: Dictionary = {}) -> void :
	if not Modules._o5e6ea8bc:
		return

	disarm_pick_tool()
	clear_selection()

	_obfaae93a = decoration_key
	_oab38aa2b = data if not data.is_empty() else _oc9a8296a(decoration_key)


	placement_rotation = _od5b9fa37(_oab38aa2b)


	var texture_key: String = decoration_key
	if "rotations" in _oab38aa2b:
		var suffix: String = "right" if placement_rotation == 90 else "up" if placement_rotation == 180 else "down"
		var rotation_entry: Dictionary = _oab38aa2b.rotations.get(suffix, {})
		if "sprite" in rotation_entry and not rotation_entry.sprite.is_empty():
			texture_key = rotation_entry.sprite
		else:
			texture_key = decoration_key + "_" + suffix

	var texture: Texture2D = Resources._oe69a7ab3(texture_key)


	if not texture:
		texture = Resources._oe69a7ab3(decoration_key)

	current_decoration_texture = texture

	_o767b7b5e(true, decoration_key, texture)







func start_piece_removal() -> void :
	if not Modules._o5e6ea8bc or is_removing_piece:
		return


	if active_tool in _o35897013 or active_tool == _o660f5d7b:
		active_tool = _o4798a34b

	clear_selection()

	is_removing_piece = true
	is_placing = false
	refresh_pointer_claim()
	_ocb8fec8b.clear()
	_o3eaf2272 = false


	Cursor.update("remove")

	refresh_removal_mode()


func refresh_removal_mode() -> void :
	if game.interface != null and game.interface.housing_hud != null:
		game.interface.housing_hud._odadfca1d(true, current_build_layer if _o3eaf2272 else -1)

	refresh_tool_state()
	refresh_removal_feedback()










func start_piece_placement(piece_type: String, keep_tool: bool = false) -> void :
	if not Modules._o5e6ea8bc:
		return

	if not keep_tool:
		disarm_pick_tool()

	clear_selection()

	_o5fdf0ac6 = piece_type
	_o3ca660fe = _oe987a6df if _ocec3902d() else get_piece_texture(piece_type)


	_o3eaf2272 = false
	_o5ef3e35f(HousingBuildTools._o987bcdbf(Utils.piece_definitions.get(piece_type, {}), current_build_layer))

	_o767b7b5e(false, piece_type, _o3ca660fe)









func _o767b7b5e(is_decoration: bool, key: String, texture: Texture2D) -> void :

	if not texture:
		clear_selection()
		return

	is_placing = true
	refresh_pointer_claim()
	_o0c351c9a = false
	_odf374c52 = 0
	placement_preview.flip_h = false

	placement_preview.texture = texture
	placement_preview.visible = true
	placement_preview.centered = false

	_o8a2c7cd6()


	if game.interface != null and game.interface.housing_hud != null:
		var display_name: String = Utils._o2d088361(key) if is_decoration else Utils.get_piece_name(key)
		var mode: String = "decoration" if is_decoration else "piece"
		game.interface.housing_hud._o2f4e81d8(mode, display_name, current_build_layer)

	_o5e72d6cc()


	refresh_placement_validity()









func _oaee96c93() -> Array:
	var definitions: Array = Utils._o105e7ec9()

	if build_source != _o9a74d666:
		return definitions

	var catalogue: Array = []

	for definition in definitions:
		if int(definition.get("containerSize", 0)) > 0:
			continue

		catalogue.append(definition)

	return catalogue




func cancel_placement() -> void :
	is_placing = false
	is_removing_piece = false
	_o8b139fc2 = false
	touch_stroke_pending = false
	_oa4a1a570 = Vector2i(-1, -1)
	_oaf30854b = ""
	_obfaae93a = ""
	_oab38aa2b = {}
	_o5fdf0ac6 = ""
	current_decoration_texture = null
	_o3ca660fe = null
	_o0c351c9a = false
	placement_rotation = 0
	_odf374c52 = 0
	box_start = _o01c7031a


	if not moving_piece.is_empty():
		moving_piece = {}
		_oce8f3b67()

	placement_preview.flip_h = _o0c351c9a
	placement_preview.visible = false
	placement_reason.visible = false
	box_cost_label.visible = false

	ghost_layer._ocf0b3394([])
	set_kit_stroke([])
	_o8e66df32()
	_o99998734()
	refresh_tool_state()

	_o01f20155()


	if game.interface != null and game.interface.housing_hud != null:
		game.interface.housing_hud._o4eee453a()



func _odfd062ec() -> bool:
	return ControlPicker._o09834644(get_viewport().gui_get_hovered_control())


func _o01f20155() -> void :
	Cursor.apply_texture("hand")

	Cursor._ode739e02 = "hand"








func select_decoration(decoration: Entity) -> void :
	if selected_decoration != null:
		selected_decoration.hide_outline()

	selected_decoration = decoration

	if decoration != null:
		decoration.show_outline()


func clear_selection() -> void :
	if selected_decoration != null:
		selected_decoration.hide_outline()
		selected_decoration = null

	cancel_placement()





func _o0fd11743(grid_position: Vector2i) -> bool:
	var entities_at_pos: Array = game.entities._o49b4f72f(grid_position)

	for entity in entities_at_pos:
		if entity._o679fa4e9():
			select_decoration(entity)
			return true


	clear_selection()

	return false






func _o34e3f610(decoration: Decoration) -> void :
	if _o82292ae3(decoration):
		begin_move_decoration(decoration)
		return

	select_decoration(decoration)





func _o82292ae3(decoration: Decoration) -> bool:
	if build_source != _odfc5c39e or StateHub.guild._oba8d3938(decoration.grid_position) != 0:
		return false

	var housing: Housing = game.interface.housing if game != null and game.interface != null else null

	return housing != null and housing._of6460134(decoration)
















func _of9330617(grid_position: Vector2i) -> bool:
	if not Modules._o5e6ea8bc:
		return false

	if Modules._o8fc0f70e and is_placing and active_tool not in _o94fd6075:
		cursor_grid_position = grid_position
		placement_preview.position = MapParser._o66ae2dbe(grid_position)
		refresh_placement_validity()


		touch_stroke_pending = _o0d092ba5()
		_o79e17055 = _o6f209896()
		_o8b139fc2 = touch_stroke_pending

		return true


	if _oe3bdeb29(grid_position):
		return true


	return _o0fd11743(grid_position)












func _o50c62ff6(_grid_position: Vector2i) -> bool:
	if not Modules._o5e6ea8bc:
		return false


	if is_placing:
		cancel_placement()
		return true


	if is_removing_piece:
		cancel_placement()
		return true


	if active_tool in _o35897013:
		set_active_tool(_o4798a34b)
		return true

	return false








func _o7db2b342() -> void :
	if not is_placing:
		return

	if not _obfaae93a.is_empty():
		try_place(_obfaae93a, cursor_grid_position, true)
		return

	if _o5fdf0ac6.is_empty():
		return

	build_queue.begin_gesture()

	if build_source == _odfc5c39e:
		capture_placement_context()

	if active_tool == _o660f5d7b:
		try_replace(cursor_grid_position)
	else:
		try_place(_o5fdf0ac6, cursor_grid_position, false)

	flush_build_queue()












func try_place(key: String, grid_position: Vector2i, is_decoration: bool) -> bool:

	var server_position: Vector2i = _ob76c4b29(grid_position)

	if is_decoration:


		if build_source == _odfc5c39e:
			capture_placement_context()

			if not _o38a08103(key, server_position, placement_rotation).is_empty():
				refresh_placement_validity()
				return false



		if build_source == _o9a74d666:

			if game.interface.guild_housing._of2044c1b():
				game.interface.guild_housing._od6e782a6(server_position)
			else:
				game.interface.guild_housing._oa1a893c6(key, server_position, _o0c351c9a, placement_rotation)
		elif _oaf30854b.is_empty():
			game.interface.housing._o99bfcfd6(key, server_position, _o0c351c9a, placement_rotation)



			_o873b4295 = Time.get_ticks_msec()

			return true
		else:


			game.interface.housing._oad1e1544(_oaf30854b, server_position, _o0c351c9a, placement_rotation)

		cancel_placement()
		return true


	if build_source == _o9a74d666:
		return false

	if not _oa4a5de28(key, server_position):
		return false

	if not moving_piece.is_empty():
		queue_move(server_position)
		return true

	_o429d35c1(key, server_position, _o0c351c9a)


	_oa4a1a570 = grid_position

	return true






func _oa4a5de28(key: String, server_position: Vector2i) -> bool:

	if build_queue._o7b5950d6(server_position, current_build_layer):
		return false

	return validate_piece(key, server_position, current_build_layer).is_empty()






func _o429d35c1(key: String, server_position: Vector2i, flipped: bool) -> void :
	queue_op(HousingBuildQueue._o07d07e29(key, server_position, current_build_layer, flipped))





func queue_move(server_position: Vector2i) -> void :
	build_queue.begin_gesture()
	queue_op(HousingBuildQueue._o2cf3b553(moving_piece, server_position, current_build_layer, _o0c351c9a))

	flush_build_queue()
	cancel_placement()











func try_remove_piece(grid_position: Vector2i) -> bool:
	var decoration: Decoration = _od4cdacd4(grid_position)

	if decoration != null:


		if decoration.instance in _ocb8fec8b:
			return true


		if build_source == _odfc5c39e and not game.interface.housing._of6460134(decoration):
			return false

		_ocb8fec8b.append(decoration.instance)

		if build_source == _o9a74d666:
			game.interface.guild_housing._ob2d483e7(decoration)
		else:
			game.interface.housing._ob2d483e7(decoration)

		return true

	return try_remove_built_piece(grid_position)








func try_remove_built_piece(grid_position: Vector2i) -> bool:

	if build_source == _o9a74d666:
		return false

	var piece: Dictionary = _o5878373b(grid_position)

	if piece.is_empty() or build_queue._o6709a281(int(piece.id)) or not _o70461c49(piece):
		return false

	queue_op(HousingBuildQueue._oe52c5498(piece))

	return true





func _o5878373b(grid_position: Vector2i) -> Dictionary:
	return HousingBuildTools._od402af5c(game.interface.housing.pieces, grid_position, _o38d1ed71, current_build_layer if _o3eaf2272 else -1)





func _o70461c49(piece: Dictionary) -> bool:
	return game.interface.housing.is_owner or HousingUndoStack._o3f0519de(piece, Modules.USERNAME)














func _od4cdacd4(grid_position: Vector2i) -> Decoration:
	for entity in game.entities.entities.values():
		if not entity._o679fa4e9():
			continue

		var decoration: Decoration = entity as Decoration

		if decoration == null:
			continue

		var origin: Vector2i = decoration.grid_position

		if grid_position.x < origin.x or grid_position.x >= origin.x + maxi(decoration.tile_width, 1):
			continue

		if grid_position.y > origin.y or grid_position.y <= origin.y - maxi(decoration._o44aa9df8, 1):
			continue

		return decoration

	return null











func _oe3bdeb29(grid_position: Vector2i) -> bool:
	if active_tool == _o1f9cdfc6:
		pick_at(grid_position)
		return true

	if active_tool == _o6176bf4c and moving_piece.is_empty() and _oaf30854b.is_empty():
		pick_up_piece(grid_position)
		return true

	if active_tool == _o1ce4c288:
		paste_blueprint(grid_position)
		return true

	if active_tool == _o93ca6e08:
		cursor_grid_position = grid_position
		box_start = grid_position
		_o8b139fc2 = true
		_o049b14cf()
		return true

	if not is_removing_piece and not is_placing:
		return false

	cursor_grid_position = grid_position
	build_queue.begin_gesture()


	if build_source == _odfc5c39e:
		capture_placement_context()

	if _ofb695ccf() and (is_removing_piece or not _o5fdf0ac6.is_empty()):
		box_start = grid_position
		_o8b139fc2 = true
		_o412750e2.clear()
		_o4de351b0()
		return true

	if is_removing_piece:
		try_remove_piece(grid_position)
		_o8b139fc2 = true
		return true


	if Input.is_key_pressed(KEY_SHIFT) and _oa4a1a570 != _o01c7031a:
		place_line(_oa4a1a570, grid_position)
		flush_build_queue()
		_o8b139fc2 = false
		return true


	if not _obfaae93a.is_empty():
		try_place(_obfaae93a, grid_position, true)
		return true

	if active_tool == _o660f5d7b:
		try_replace(grid_position)
	else:
		try_place(_o5fdf0ac6, grid_position, false)


	_o8b139fc2 = is_placing

	return true




func _o1f832d3c() -> void :
	if box_start != _o01c7031a and active_tool == _o93ca6e08:
		save_blueprint_box(cursor_grid_position)
	elif box_start != _o01c7031a:
		commit_box(cursor_grid_position)

	_o8b139fc2 = false
	touch_stroke_pending = false



	_ocb8fec8b.clear()

	flush_build_queue()








func _o3ac92689(grid_position: Vector2i) -> void :
	if grid_position == cursor_grid_position:
		return

	if touch_stroke_pending:

		if _o6f209896().distance_to(_o79e17055) < _o40051a6c:
			return

		_o8105cc18()

	if box_start != _o01c7031a and active_tool == _o93ca6e08:
		cursor_grid_position = grid_position
		_o049b14cf()
		return

	if box_start != _o01c7031a:
		cursor_grid_position = grid_position
		placement_preview.position = MapParser._o66ae2dbe(grid_position)
		_o4de351b0()
		return

	var previous_position: Vector2i = cursor_grid_position
	var delta: Vector2i = grid_position - previous_position
	var steps: int = maxi(abs(delta.x), abs(delta.y))



	for i in range(1, steps + 1):
		var t: float = float(i) / float(steps)
		var interp: Vector2i = Vector2i(
			previous_position.x + roundi(delta.x * t), 
			previous_position.y + roundi(delta.y * t)
		)

		if interp == cursor_grid_position:
			continue

		cursor_grid_position = interp
		placement_preview.position = MapParser._o66ae2dbe(interp)

		_oc9bb563b(interp)

	refresh_placement_validity()


func _o0d092ba5() -> bool:
	return _obfaae93a.is_empty() and moving_piece.is_empty() and not _o5fdf0ac6.is_empty()


func _o6f209896() -> Vector2:
	return get_viewport().get_mouse_position()



func _o8105cc18() -> void :
	touch_stroke_pending = false

	build_queue.begin_gesture()

	if build_source == _odfc5c39e:
		capture_placement_context()

	_oc9bb563b(cursor_grid_position)








func place_line(from: Vector2i, to: Vector2i) -> void :
	var delta: Vector2i = to - from


	var steps: int = 0
	var step: Vector2i = Vector2i.ZERO

	if abs(delta.x) >= abs(delta.y):
		steps = abs(delta.x)
		step = Vector2i(sign(delta.x), 0)
	else:
		steps = abs(delta.y)
		step = Vector2i(0, sign(delta.y))

	if steps == 0:
		return


	var current: Vector2i = from
	for _i in range(steps):
		current += step
		cursor_grid_position = current


		var absolute_pos: Vector2 = MapParser._o66ae2dbe(current)
		placement_preview.position = absolute_pos

		_oc9bb563b(current)

	_oa4a1a570 = to

	refresh_placement_validity()




func _oc9bb563b(grid_position: Vector2i) -> void :
	if is_removing_piece:
		try_remove_piece(grid_position)
	elif not is_placing or _o5fdf0ac6.is_empty():
		return
	elif active_tool == _o660f5d7b:
		try_replace(grid_position)
	else:
		try_place(_o5fdf0ac6, grid_position, false)




func _o5ef3e35f(layer: int) -> void :
	current_build_layer = clampi(layer, 0, 2)
	_o412750e2.clear()

	_o8e66df32()


	refresh_placement_validity()
	_o99998734()


func _o8e66df32() -> void :
	if game.interface != null and game.interface.housing_hud != null:
		game.interface.housing_hud._o7e0609ac(current_build_layer, _ocec3902d())






func cycle_build_layer() -> void :

	if _ocec3902d():
		return

	_o3eaf2272 = true

	_o5ef3e35f((current_build_layer + 1) % 3)

	if is_removing_piece:
		refresh_removal_mode()










func begin_move_decoration(decoration: Decoration) -> void :
	if decoration == null or not Modules._o5e6ea8bc:
		return

	var instance: String = decoration.instance


	start_decoration_placement(decoration.decoration_key)

	if not is_placing:
		return

	_oaf30854b = instance


	placement_rotation = decoration._o23e77e64
	_o0c351c9a = decoration.flipped

	if "rotations" in _oab38aa2b:
		update_rotation_preview()
	else:
		placement_preview.flip_h = Utils._o255d8f83(placement_rotation, _o0c351c9a)


	refresh_placement_validity()


func remove_selected_decoration() -> void :
	if selected_decoration == null:
		return


	if build_source == _o9a74d666:
		game.interface.guild_housing._ob2d483e7(selected_decoration)
	else:
		game.interface.housing._ob2d483e7(selected_decoration)

	clear_selection()








func _o4131fced(enabled: bool) -> void :
	if not enabled:
		clear_selection()


		flush_build_queue()
		active_tool = _o4798a34b


		middle_pressed = false
		_od6e97b78 = false
	else:
		scan_decoration_sprites()
		_oce8f3b67()


	_o2bfab3e8(game.interface.housing.spawn_position)

	_o01f20155()

	_o99998734()
	refresh_tool_state()










func _ocd3b2f17(event: InputEvent) -> bool:
	if not Modules._o5e6ea8bc or InputDeviceManager._o3b483040():
		return false

	if not _o57a12240(event):
		return false

	_o8e25c469 = Utils._o0839447c()

	get_viewport().set_input_as_handled()

	return true


func _o510208df() -> bool:
	return Utils._o81461437(_o8e25c469)













func _o57a12240(event: InputEvent) -> bool:
	if _oca2240ec(event):
		return true

	if event.is_action_pressed("build_undo"):
		undo()
		return true

	if event.is_action_pressed("build_redo"):
		redo()
		return true

	if event.is_action_pressed("build_grid"):
		handle_tool_requested(_o0be46e19)
		return true

	if event is InputEventKey and event.pressed:
		match event.keycode:
			KEY_ESCAPE:
				if is_placing:
					cancel_placement()
					return true
				elif is_removing_piece:
					cancel_placement()
					return true
				elif selected_decoration != null:
					clear_selection()
					return true
				elif active_tool != _o4798a34b:
					set_active_tool(_o4798a34b)
					return true

			KEY_DELETE, KEY_BACKSPACE:
				if selected_decoration != null:
					remove_selected_decoration()
					return true

			KEY_R:
				if is_placing:
					toggle_placement_rotation()
					return true



	if event.is_action_pressed("flip"):
		if is_placing:
			toggle_placement_flip()
			return true

	if event.is_action_pressed("pivot"):
		if is_placing:
			toggle_placement_pivot()
			return true

	if event.is_action_pressed("layer_cycle"):
		cycle_build_layer()
		return true


	if InputDeviceManager._o2944b363(event, "remove_piece"):
		start_piece_removal()
		return true

	return false








func toggle_placement_flip() -> void :
	if not is_placing:
		return


	if _obfaae93a.is_empty() and _ocec3902d():
		return


	if not _obfaae93a.is_empty():
		var is_flippable: bool = _oab38aa2b.get("flippable", true)

		if not is_flippable:
			game.interface.chatbox._o469bd163({
				source = "SERVER", 
				message = Utils._o21becd7d("housing:DECORATION_NOT_FLIPPABLE"), 
				colour = "red", 
				chatType = Modules.ChatType.Game
			})
			return

	_o0c351c9a = not _o0c351c9a


	placement_preview.flip_h = Utils._o255d8f83(placement_rotation, _o0c351c9a)







func toggle_placement_rotation() -> void :
	if not is_placing or _obfaae93a.is_empty():
		return


	if not "rotations" in _oab38aa2b:
		return

	var rotations_map: Dictionary = _oab38aa2b.rotations
	var angles: Array[int] = [0, 90, 180, 270]
	var current_index: int = angles.find(placement_rotation)


	for i in range(1, angles.size() + 1):
		var next_index: int = (current_index + i) % angles.size()
		var next_angle: int = angles[next_index]

		if _ofc906d20(rotations_map, next_angle):
			placement_rotation = next_angle
			update_rotation_preview()
			return





func _od5b9fa37(data: Dictionary) -> int:
	if not "rotations" in data:
		return 0

	var rotations_map: Dictionary = data.rotations

	if "down" in rotations_map:
		return 0
	if "right" in rotations_map:
		return 90
	if "up" in rotations_map:
		return 180

	return 0


func _ofc906d20(rotations_map: Dictionary, angle: int) -> bool:
	if angle == 0:
		return "down" in rotations_map
	if angle == 90:
		return "right" in rotations_map
	if angle == 180:
		return "up" in rotations_map
	if angle == 270:
		return "right" in rotations_map
	return false


func update_rotation_preview() -> void :
	if _obfaae93a.is_empty():
		return


	var suffix: String = "down"
	var rotation_entry: Dictionary = {}

	if "rotations" in _oab38aa2b:
		match placement_rotation:
			90, 270:
				suffix = "right"
			180:
				suffix = "up"
		rotation_entry = _oab38aa2b.rotations.get(suffix, {})


	var resolved_key: String = ""
	if "sprite" in rotation_entry and not rotation_entry.sprite.is_empty():
		resolved_key = rotation_entry.sprite
	else:
		resolved_key = _obfaae93a + "_" + suffix


	var texture: Texture2D = Resources._o7fa4534d(resolved_key)

	if texture == null or texture == Resources.Items.get("undefined", null):
		var sprite_path: String = "res://images/sprites/decorations/" + resolved_key + ".png"
		if ResourceLoader.exists(sprite_path):
			texture = load(sprite_path)

	if texture != null:
		current_decoration_texture = texture
		placement_preview.texture = texture


	placement_preview.flip_h = Utils._o255d8f83(placement_rotation, _o0c351c9a)


	_o8a2c7cd6()


	refresh_placement_validity()





func toggle_placement_pivot() -> void :
	if not is_placing:
		return


	_odf374c52 = (_odf374c52 + 1) % 4


	_o8a2c7cd6()


	refresh_placement_validity()





func _o8a2c7cd6() -> void :
	var texture: Texture2D = current_decoration_texture if not _obfaae93a.is_empty() else _o3ca660fe

	if texture == null:
		return

	var tiles_width: int = texture.get_width() / MapParser.tile_size
	var tiles_height: int = texture.get_height() / MapParser.tile_size
	var center_x: int = - texture.get_width() / 2
	var center_y: int = - texture.get_height() / 2

	var offset_x: int = 0
	var offset_y: int = 0

	match _odf374c52:
		0:
			offset_x = (tiles_width - 1) * MapParser._o9a6d76b2
			offset_y = - (tiles_height - 1) * MapParser._o9a6d76b2
		1:
			offset_x = - (tiles_width - 1) * MapParser._o9a6d76b2
			offset_y = - (tiles_height - 1) * MapParser._o9a6d76b2
		2:
			offset_x = - (tiles_width - 1) * MapParser._o9a6d76b2
			offset_y = (tiles_height - 1) * MapParser._o9a6d76b2
		3:
			offset_x = (tiles_width - 1) * MapParser._o9a6d76b2
			offset_y = (tiles_height - 1) * MapParser._o9a6d76b2

	placement_preview.offset = Vector2(center_x + offset_x, center_y + offset_y)


	Cursor.update("crafting")








func _ob76c4b29(grid_position: Vector2i) -> Vector2i:
	var is_decoration: bool = not _obfaae93a.is_empty()
	var texture: Texture2D = current_decoration_texture if is_decoration else _o3ca660fe

	if texture == null:
		return grid_position

	var tiles_width: int = texture.get_width() / MapParser.tile_size
	var tiles_height: int = texture.get_height() / MapParser.tile_size

	var adjusted_pos: Vector2i = grid_position

	if is_decoration:

		match _odf374c52:
			0:
				pass
			1:
				adjusted_pos.x -= (tiles_width - 1)
			2:
				adjusted_pos.x -= (tiles_width - 1)
				adjusted_pos.y += (tiles_height - 1)
			3:
				adjusted_pos.y += (tiles_height - 1)
	else:

		match _odf374c52:
			0:
				adjusted_pos.y -= (tiles_height - 1)
			1:
				adjusted_pos.x -= (tiles_width - 1)
				adjusted_pos.y -= (tiles_height - 1)
			2:
				adjusted_pos.x -= (tiles_width - 1)
			3:
				pass

	return adjusted_pos




static func _o34cfae8f() -> Label:
	var label: Label = Label.new()
	var settings: LabelSettings = LabelSettings.new()

	settings.font_size = _o5be75542
	settings.font_color = _odc280ab6
	settings.outline_size = _oa6f2292d
	settings.outline_color = Color.BLACK

	label.label_settings = settings
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.z_index = _o39fb1c84
	label.visible = false

	return label





func refresh_placement_validity() -> void :

	if is_removing_piece:
		refresh_removal_feedback()
		return

	if not is_placing or build_source != _odfc5c39e:
		placement_preview.modulate = _o841fcd48
		placement_reason.visible = false
		return

	capture_placement_context()

	var reason: String = _oe80fcb4e()

	placement_preview.modulate = _o841fcd48 if reason.is_empty() else _o6664a791


	placement_reason.visible = not reason.is_empty() and reason != "housing:PIECE_OVERLAP"


	if box_start == _o01c7031a and _obfaae93a.is_empty() and _ocec3902d() and active_tool != _o660f5d7b:
		set_kit_stroke([_ob76c4b29(cursor_grid_position)] if reason.is_empty() else [])

	if not placement_reason.visible:
		return

	placement_reason.text = Utils._o21becd7d(reason)
	placement_reason.label_settings.font_color = _odc280ab6
	placement_reason.reset_size()

	place_placement_reason()




func _oe80fcb4e() -> String:
	if not _obfaae93a.is_empty():
		return _o38a08103(_obfaae93a, _ob76c4b29(cursor_grid_position), placement_rotation)

	return validate_piece(_o5fdf0ac6, _ob76c4b29(cursor_grid_position), current_build_layer)






func _o8e58bf3d(message: String) -> void :
	var waiting: bool = _o873b4295 >= 0 and Time.get_ticks_msec() - _o873b4295 <= HousingBuildQueue._o54c7ccc7

	if not waiting or not is_placing or _obfaae93a.is_empty():
		return

	_o873b4295 = -1


	if message.begins_with("housing:DECORATION_BUILT"):
		return

	placement_preview.modulate = _o6664a791
	placement_reason.text = Utils._o21becd7d(message)
	placement_reason.label_settings.font_color = _odc280ab6
	placement_reason.reset_size()
	placement_reason.visible = true

	place_placement_reason()


func place_placement_reason() -> void :
	var ghost: Rect2 = placement_preview.get_rect()

	_o541bd98d(placement_reason, placement_preview.position + Vector2(ghost.get_center().x, ghost.end.y))





static func _o541bd98d(label: Label, bottom_centre: Vector2) -> void :
	var zoom: float = maxf(label.get_viewport().get_canvas_transform().get_scale().x, 0.001)

	label.scale = Vector2.ONE / zoom
	label.position = bottom_centre + Vector2( - label.size.x / 2.0, _ob9759379) / zoom






func capture_placement_context() -> void :
	var housing: Housing = game.interface.housing

	placement_context.decorations = _o12e3484b()
	placement_context.occupied = _o2442da4f()
	placement_context.spawn = housing.spawn_position
	placement_context.level = game.interface._ofc06c341(Modules.Skills.Architecture)
	placement_context.unlocked_recipes = housing.unlocked_recipes
	placement_context.inventory = game.interface.inventory
	placement_context._o01fa6895 = _o7a4c0237()




func _oce8f3b67() -> void :
	var gone: Dictionary = {}
	var waiting: Array[Dictionary] = build_queue._o8095d2e1()

	placement_context._od8f0ac73()
	_o412750e2.clear()

	if not moving_piece.is_empty():
		gone[int(moving_piece.id)] = true

	for op in waiting:
		if int(op.op) != Enums.HousingBatchOp.Add:
			gone[int(op.id)] = true

	for piece in game.interface.housing.pieces:
		if not gone.has(int(piece.id)):
			index_piece(piece)

	for op in waiting:
		index_op(op)


	ghosts_stale = true




func index_piece(piece: Dictionary) -> void :
	placement_context.add_piece(piece, _o89c37c13(piece))





func index_op(op: Dictionary) -> void :
	if int(op.op) != Enums.HousingBatchOp.Add:
		placement_context.remove_piece(op.piece, _o89c37c13(op.piece))

	if int(op.op) == Enums.HousingBatchOp.Add or int(op.op) == Enums.HousingBatchOp.Move:
		index_piece(op)


	if int(op.op) == Enums.HousingBatchOp.Replace:
		index_piece(op.piece.merged({"key": op.key, "flipped": op.flipped}, true))





func queue_op(op: Dictionary) -> void :
	build_queue.queue(op, Time.get_ticks_msec())
	index_op(op)

	ghosts_stale = true





func _oc0be6feb(piece: Dictionary) -> Dictionary:
	var found: Dictionary = placement_context._oc757ac48(Vector2i(int(piece.x), int(piece.y)), int(piece.layer))

	if found.is_empty() or int(found.x) != int(piece.x) or int(found.y) != int(piece.y) or str(found.key) != str(piece.key):
		return piece

	return found


func _o12e3484b() -> Array:
	var decorations: Array = []

	for entity in game.entities.entities.values():
		var decoration: Decoration = entity as Decoration

		if decoration == null:
			continue

		decorations.append({
			"key": decoration.decoration_key, 
			"x": decoration.grid_position.x, 
			"y": decoration.grid_position.y, 
			"rotation": decoration._o23e77e64, 
			"instance": decoration.instance
		})

	return decorations












func validate_piece(key: String, grid_position: Vector2i, layer: int) -> String:
	var definition: Dictionary = Utils.piece_definitions.get(key, {})

	if definition.is_empty():
		return "housing:UNKNOWN_PIECE_TYPE"

	var moving: bool = not moving_piece.is_empty()


	if not moving and HousingBuildTools._o0f7fb0b1(definition):
		return "housing:CLASSIC_RETIRED"

	var eligibility: String = "" if moving else validate_eligibility(key, definition, "housing:PIECE_LOCKED")

	if not eligibility.is_empty():
		return eligibility

	var kind: String = HousingBuildTools._o0164c0e4(definition)


	if not kind.is_empty() and layer != HousingBuildTools._o08c8eeff(kind):
		return "housing:INVALID_LAYER"


	if not kind.is_empty() and Autotile.get_plane(kind) == Enums.AutotilePlane.Structure and grid_position.y == _ob37571df.position.y:
		return "housing:NO_ROOM_ABOVE"

	var footprint: Rect2i = Rect2i(grid_position, _o38d1ed71(key))

	if not _ob37571df.encloses(footprint):
		return "housing:INVALID_POSITION"

	if _o558c858f(footprint, layer):
		return "housing:PIECE_OVERLAP"



	if (kind == Autotile.KIND_WALL or kind == Autotile._oe9be5d8d) and placement_context.occupied.has(grid_position):
		return "housing:POSITION_BLOCKED"

	return "" if moving else _o83fbb669(definition)













func _o38a08103(key: String, grid_position: Vector2i, piece_rotation: int) -> String:
	var definition: Dictionary = _oc9a8296a(key)

	if definition.is_empty():
		return "housing:UNKNOWN_DECORATION"

	var moving: bool = not _oaf30854b.is_empty()

	if not moving:
		var eligibility: String = validate_eligibility(key, definition, "housing:DECORATION_LOCKED")

		if not eligibility.is_empty():
			return eligibility

		if definition.get("onlyOne", false) and _obe3b11d5(key):
			return "housing:ONLY_ONE_ALLOWED"

	var size: Vector2i = _oc8ed1013(key, piece_rotation)
	var far_corner: Vector2i = Vector2i(grid_position.x + size.x - 1, grid_position.y - (size.y - 1))

	if not _oe6c0e791(grid_position) or not _oe6c0e791(far_corner):
		return "housing:INVALID_POSITION"

	var wall_mounted: bool = bool(definition.get("wallMounted", false))

	if not _oefd9a698(grid_position, size, wall_mounted):
		return "housing:NO_FLOOR"


	if not wall_mounted and _oa640f7fc(grid_position, size.x):
		return "housing:POSITION_BLOCKED"

	if _o94ff8ad1(grid_position, size):
		return "housing:POSITION_OCCUPIED"


	if not definition.get("bottomLayer", false) and definition.get("collision", true) and _of88a2e5e(grid_position, size.x):
		return "housing:POSITION_BLOCKED"

	if not definition.get("bottomLayer", false) and _o7f79e63d(grid_position, size).has_point(placement_context.spawn):
		return "housing:CANNOT_BLOCK_SPAWN"

	return "" if moving else _o83fbb669(definition)







func validate_eligibility(key: String, definition: Dictionary, locked_message: String) -> String:
	var required_level: int = int(definition.get("level", 1))

	if placement_context.level < required_level:
		return "housing:LEVEL_TOO_LOW;level=%d" % required_level

	if definition.get("unlockable", false) and not key in placement_context.unlocked_recipes:
		return locked_message

	return ""






func _o83fbb669(definition: Dictionary) -> String:
	if placement_context._o01fa6895:
		return ""

	if HousingElementValidator._obd871e61(definition.get("materials", []), placement_context.inventory) == 0:
		return "housing:MISSING_MATERIALS"

	return ""




func _o7a4c0237() -> bool:
	if build_source != _odfc5c39e or game.player == null:
		return false

	return not Utils._oc98dbf9d(game.player.account_type)





func _o38d1ed71(key: String) -> Vector2i:
	if _o6887f2bd.has(key):
		return _o6887f2bd[key]

	var texture: Texture2D = get_piece_texture(key)
	var size: Vector2i = Vector2i.ONE


	if texture and HousingBuildTools._o0164c0e4(Utils.piece_definitions.get(key, {})).is_empty():
		size = Vector2i(maxi(texture.get_width() / MapParser.tile_size, 1), maxi(texture.get_height() / MapParser.tile_size, 1))

	_o6887f2bd[key] = size

	return size




func _o89c37c13(piece: Dictionary) -> Rect2i:
	return HousingBuildTools.footprint(piece, _o38d1ed71)






func _o7f79e63d(grid_position: Vector2i, size: Vector2i) -> Rect2i:
	return Rect2i(grid_position.x, grid_position.y - (size.y - 1), size.x, size.y)





func _o558c858f(footprint: Rect2i, layer: int) -> bool:
	for x in range(footprint.position.x, footprint.end.x):
		for y in range(footprint.position.y, footprint.end.y):
			if not placement_context._oc757ac48(Vector2i(x, y), layer).is_empty():
				return true

	return false




func _oe6c0e791(tile: Vector2i) -> bool:
	return tile.x > _ob37571df.position.x and tile.x < _ob37571df.end.x and tile.y > _ob37571df.position.y and tile.y < _ob37571df.end.y







func _oefd9a698(grid_position: Vector2i, size: Vector2i, wall_mounted: bool) -> bool:
	for x in range(grid_position.x, grid_position.x + size.x):
		for y in range(grid_position.y - (size.y - 1), grid_position.y + 1):
			var tile: Vector2i = Vector2i(x, y)
			var supported: bool = _o8ad99a19(tile)

			if y == grid_position.y:
				supported = _o8ad99a19(tile, _o98024760 if wall_mounted else _oe297fada)

			if not supported:
				return false

	return true






func _oa640f7fc(grid_position: Vector2i, width: int) -> bool:
	for x in range(grid_position.x, grid_position.x + width):
		if _o8ad99a19(Vector2i(x, grid_position.y), _o98024760):
			return true

	return false






func _o8ad99a19(tile: Vector2i, types: Array[String] = []) -> bool:
	for piece in placement_context._ob5bbb9ff(tile):
		if types.is_empty() or Utils.piece_definitions.get(piece.key, {}).get("type", "") in types:
			return true

	return false






func _o94ff8ad1(grid_position: Vector2i, size: Vector2i) -> bool:
	var footprint: Rect2i = _o7f79e63d(grid_position, size)

	for decoration in placement_context.decorations:
		if not _oaf30854b.is_empty() and decoration.get("instance", "") == _oaf30854b:
			continue

		var existing_size: Vector2i = _oc8ed1013(str(decoration.key), int(decoration.rotation))
		var existing: Rect2i = _o7f79e63d(Vector2i(int(decoration.x), int(decoration.y)), existing_size)

		if existing.intersects(footprint):
			return true

	return false





func _of88a2e5e(grid_position: Vector2i, width: int) -> bool:
	for tile in placement_context.occupied:
		if tile.y == grid_position.y and tile.x >= grid_position.x and tile.x < grid_position.x + width:
			return true

	return false



func _o2442da4f() -> Array[Vector2i]:
	var tiles: Array[Vector2i] = [game.player.grid_position]

	for value in game.entities.entities.values():
		var entity: Entity = value as Entity

		if entity == null or entity == game.player or entity._o679fa4e9() or entity.is_pet() or entity._oe04860aa() or entity._oad359c04():
			continue

		tiles.append(entity.grid_position)

	return tiles




func _obe3b11d5(key: String) -> bool:
	for decoration in placement_context.decorations:
		if decoration.key == key:
			return true

	return false




func flush_build_queue() -> void :

	if build_queue.pending.is_empty() or build_queue._o913482e3():
		return

	for batch in build_queue.flush(Time.get_ticks_msec()):
		reveal_layer._o0ceb27f8(batch.ops.map( func(op: Dictionary) -> Vector2i: return ghost_layer._oe8818134(op).position))
		game.interface.housing._o309ebea4(batch.ops)

	ghost_layer.refresh(build_queue._o8095d2e1())
	refresh_tool_state()





func _o8e06a24d(info: Dictionary) -> void :
	var settled: Dictionary = build_queue.settle(info)

	if settled.is_empty():
		return

	_o6e2f37eb.record(settled.changes, settled.batch.purpose, int(settled.batch.gesture))
	_o6e2f37eb._o000b5a6b(settled.refused, settled.batch.purpose, int(settled.batch.gesture))

	_o2ac41adc(settled)


	_oce8f3b67()

	ghost_layer.refresh(build_queue._o8095d2e1())

	if settled.batch.purpose == HousingBuildQueue.PURPOSE_PASTE:
		show_paste_refusals(settled.refused)
	else:
		ghost_layer.flash(settled.refused)

	refresh_placement_validity()
	refresh_tool_state()



func process_build_queue() -> void :
	var now: int = Time.get_ticks_msec()

	if ghosts_stale:
		ghosts_stale = false
		ghost_layer.refresh(build_queue._o8095d2e1())

	if build_queue._o0f9dfcce(now):
		flush_build_queue()

	var dropped: Array[Dictionary] = build_queue._o34d3d399(now)

	if dropped.is_empty():
		return

	Log.error("Housing batches went unanswered for %d ms; dropped %d of them." % [HousingBuildQueue._o54c7ccc7, dropped.size()], "Housing")

	_oce8f3b67()

	ghost_layer.refresh(build_queue._o8095d2e1())
	refresh_tool_state()




func _o2ac41adc(settled: Dictionary) -> void :

	if (settled.changes as Array).is_empty():
		return

	match str(settled.batch.purpose):
		HousingBuildQueue._o1668981b:
			StateHub.lessons.report("housing:undo")
		HousingBuildQueue._od10a8f1f, HousingBuildQueue.PURPOSE_PASTE:
			StateHub.lessons.report("housing:placed")




func undo() -> void :
	if not can_step_history() or not _o6e2f37eb.can_undo():
		return

	_ob1d705dd(_o6e2f37eb._o5fbbc004(), HousingBuildQueue._o1668981b)


func redo() -> void :
	if not can_step_history() or not _o6e2f37eb.can_redo():
		return

	_ob1d705dd(_o6e2f37eb._o797baf56(), HousingBuildQueue._o03f386bd)


func can_step_history() -> bool:
	return build_source == _odfc5c39e and build_queue.pending.is_empty() and build_queue._o87083930.is_empty()





func _ob1d705dd(step: Dictionary, purpose: String) -> void :
	build_queue.begin_gesture(purpose)

	for op in HousingUndoStack._o43f97e25(step.changes, _oc0be6feb):
		queue_op(op)

	flush_build_queue()


func _o7359de2f() -> void :
	build_queue.clear()
	_o6e2f37eb.clear()

	ghost_layer.refresh([])
	refresh_tool_state()







func handle_tool_requested(tool: String) -> void :
	match tool:
		TOOL_UNDO:
			undo()
		_obbd2e091:
			redo()
		_o0be46e19:
			layer_overlay.grid_shown = not layer_overlay.grid_shown
			_o99998734()
		_o696525d7:
			layer_overlay.dim_layers = not layer_overlay.dim_layers
			_o99998734()
		_o0cc8acd5:
			if is_removing_piece:
				cancel_placement()
			else:
				start_piece_removal()
		_:
			set_active_tool(_o4798a34b if active_tool == tool else tool)

	refresh_tool_state()





func set_active_tool(tool: String) -> void :
	active_tool = tool

	if tool == _o1f9cdfc6 or tool == _o6176bf4c:
		clear_selection()
	elif is_removing_piece and tool != _o4798a34b and not _ofb695ccf():
		cancel_placement()


	ghost_layer._ocf0b3394([])

	refresh_tool_state()



func refresh_pointer_claim() -> void :
	Modules._o071b90d0 = is_placing or is_removing_piece or (Modules._o5e6ea8bc and active_tool in _o35897013)


func disarm_pick_tool() -> void :
	if active_tool in _o35897013:
		set_active_tool(_o4798a34b)


func _ofb695ccf() -> bool:
	return active_tool == _o42468226 or active_tool == _o2f50134b


func _ocec3902d() -> bool:
	return not HousingBuildTools._o0164c0e4(Utils.piece_definitions.get(_o5fdf0ac6, {})).is_empty()





func pick_at(grid_position: Vector2i) -> void :
	var decoration: Decoration = _od4cdacd4(grid_position)

	if active_tool == _o1f9cdfc6:
		active_tool = _o4798a34b

	if decoration != null and build_source == _odfc5c39e:
		start_decoration_placement(decoration.decoration_key)
		placement_rotation = decoration._o23e77e64
		_o0c351c9a = decoration.flipped


		if "rotations" in _oab38aa2b:
			update_rotation_preview()
		else:
			placement_preview.flip_h = Utils._o255d8f83(placement_rotation, _o0c351c9a)

		refresh_tool_state()
		return

	var piece: Dictionary = HousingBuildTools._od402af5c(game.interface.housing.pieces, grid_position, _o38d1ed71)

	if piece.is_empty():
		refresh_tool_state()
		return

	var definition: Dictionary = Utils.piece_definitions.get(str(piece.key), {})


	if HousingBuildTools._o0f7fb0b1(definition):
		var kit_key: String = HousingBuildTools._o991e6ee2(definition)

		if kit_key.is_empty():
			game.interface.handle_banner(tr("HOUSING_EYEDROPPER_CLASSIC"), _o1b3ec8ee, _o79f56acf)
			refresh_tool_state()
		else:
			start_piece_placement(kit_key, true)

		return

	_od836a595(piece)





func pick_up_piece(grid_position: Vector2i) -> void :
	var decoration: Decoration = _od4cdacd4(grid_position)

	if decoration != null and build_source == _odfc5c39e:
		pick_up_decoration(decoration)
		return

	var piece: Dictionary = _o5878373b(grid_position)

	if piece.is_empty() or not _o70461c49(piece) or build_queue._o6709a281(int(piece.id)):
		return

	_od836a595(piece)

	moving_piece = piece


	_oce8f3b67()

	refresh_placement_validity()





func pick_up_decoration(decoration: Decoration) -> void :
	begin_move_decoration(decoration)

	if _oaf30854b.is_empty():
		return


	active_tool = _o6176bf4c

	refresh_tool_state()




func _od836a595(piece: Dictionary) -> void :
	start_piece_placement(str(piece.key), true)

	_o3eaf2272 = true
	_o5ef3e35f(int(piece.layer))

	_o0c351c9a = bool(piece.flipped)
	placement_preview.flip_h = _o0c351c9a






func try_replace(grid_position: Vector2i) -> bool:
	var target: Dictionary = HousingBuildTools._o4a5539ae(game.interface.housing.pieces, grid_position, _o5fdf0ac6, _o38d1ed71)

	if target.is_empty() or build_queue._o6709a281(int(target.id)) or not _o70461c49(target):
		return false

	queue_op(HousingBuildQueue._o100f51e8(target, _o5fdf0ac6, bool(target.flipped)))

	return true




func _o00a149ee(end: Vector2i) -> Array[Vector2i]:
	var step: Vector2i = Vector2i.ONE if is_removing_piece else _o38d1ed71(_o5fdf0ac6)

	return HousingBuildTools._ob8c14ab9(box_start, end, step, active_tool != _o42468226)




func commit_box(end: Vector2i) -> void :
	for tile in _o00a149ee(end):
		if is_removing_piece:
			try_remove_built_piece(tile)
		else:
			try_place(_o5fdf0ac6, tile, false)

	box_start = _o01c7031a
	box_cost_label.visible = false

	ghost_layer._ocf0b3394([])
	set_kit_stroke([])



func _o4de351b0() -> void :
	var tiles: Array[Vector2i] = _o00a149ee(cursor_grid_position)
	var footprints: Array[Rect2i] = []

	for tile in tiles:
		footprints.append(Rect2i(tile, Vector2i.ONE) if is_removing_piece else Rect2i(_ob76c4b29(tile), _o38d1ed71(_o5fdf0ac6)))

	ghost_layer._ocf0b3394(footprints)


	placement_reason.visible = false

	if is_removing_piece:
		box_cost_label.visible = false
		return

	var definition: Dictionary = Utils.piece_definitions.get(_o5fdf0ac6, {})
	var count: int = _o8c291dd7(tiles)


	if count == 0:
		set_kit_stroke([])
		box_cost_label.text = Utils._o21becd7d(validate_piece(_o5fdf0ac6, _ob76c4b29(cursor_grid_position), current_build_layer))
		box_cost_label.label_settings.font_color = _odc280ab6
		box_cost_label.reset_size()
		box_cost_label.visible = true
		_o541bd98d(box_cost_label, Vector2(MapParser._o66ae2dbe(cursor_grid_position)) + Vector2(0, MapParser._o9a6d76b2))
		return


	if _ocec3902d():
		set_kit_stroke(tiles.filter( func(tile: Vector2i) -> bool: return _o412750e2[tile]))
	var totals: Array[Dictionary] = HousingBuildTools._ob6a12b19(definition, count)
	var placeable: int = HousingElementValidator._obd871e61(definition.get("materials", []), game.interface.inventory)
	var short: bool = not placement_context._o01fa6895 and placeable != HousingElementValidator.UNLIMITED and placeable < count

	box_cost_label.text = _obd59d8b3(count, totals)
	box_cost_label.label_settings.font_color = _odc280ab6 if short else _o079a5325
	box_cost_label.reset_size()
	box_cost_label.visible = true

	_o541bd98d(box_cost_label, Vector2(MapParser._o66ae2dbe(cursor_grid_position)) + Vector2(0, MapParser._o9a6d76b2))





func set_kit_stroke(cells: Array) -> void :
	kit_stroke.clear()

	for cell in cells:
		kit_stroke[cell] = _o5fdf0ac6

	ghost_layer.set_kit_stroke(kit_stroke.keys())








func _o49611187(plane: int, cell: Vector2i) -> String:
	var stroke: Dictionary = Utils.piece_definitions.get(kit_stroke.get(cell, ""), {})
	var kind: String = HousingBuildTools._o0164c0e4(stroke)


	if not kind.is_empty() and Autotile.get_plane(kind) == plane:
		return str(stroke.material)

	var layer: int = HousingBuildTools._o0e79df1f if plane == Enums.AutotilePlane.Ground else HousingBuildTools._o4841e184
	var built: Dictionary = Utils.piece_definitions.get(str(placement_context._oc757ac48(cell, layer).get("key", "")), {})

	kind = HousingBuildTools._o0164c0e4(built)


	if not kind.is_empty() and Autotile.get_plane(kind) == plane:
		return str(built.material)


	if plane == Enums.AutotilePlane.Ground and _o8ad99a19(cell, _oe297fada):
		return Autotile._od4f002b4

	return ""





func _o8c291dd7(tiles: Array[Vector2i]) -> int:
	var count: int = 0

	for tile in tiles:
		if not _o412750e2.has(tile):
			var reason: String = validate_piece(_o5fdf0ac6, _ob76c4b29(tile), current_build_layer)

			_o412750e2[tile] = reason.is_empty() or reason == "housing:MISSING_MATERIALS"

		if _o412750e2[tile]:
			count += 1

	return count





func _obd59d8b3(count: int, totals: Array[Dictionary]) -> String:
	var parts: PackedStringArray = []

	for total in totals:
		var item_name: String = Utils._o18db31c8(total.key).get("name", total.key)

		parts.append(tr("HOUSING_MISSING_MATERIAL_ENTRY") % [str(total.count), item_name])


	if parts.is_empty():
		return tr("HOUSING_BOX_COST_FREE_ONE" if count == 1 else "HOUSING_BOX_COST_FREE") % [str(count)]

	return tr("HOUSING_BOX_COST_ONE" if count == 1 else "HOUSING_BOX_COST") % [str(count), ", ".join(parts)]



func refresh_removal_feedback() -> void :
	var housing: bool = is_removing_piece and build_source == _odfc5c39e
	var decoration: Decoration = _od4cdacd4(cursor_grid_position) if housing else null
	var piece: Dictionary = _o5878373b(cursor_grid_position) if housing and decoration == null else {}
	var footprint: Rect2i = Rect2i()
	var text: String = "HOUSING_REMOVE_NOTHING_BACK"


	if decoration != null:
		footprint = _o7f79e63d(decoration.grid_position, Vector2i(maxi(decoration.tile_width, 1), maxi(decoration._o44aa9df8, 1)))

		if not game.interface.housing._of6460134(decoration):
			text = "housing:NOT_PLACED_BY_YOU"
	elif not piece.is_empty():
		footprint = _o89c37c13(piece)

		if not _o70461c49(piece):
			text = "housing:NOT_PLACED_BY_YOU"
	else:
		placement_reason.visible = false
		return

	placement_reason.text = Utils._o21becd7d(text)
	placement_reason.label_settings.font_color = _odc280ab6
	placement_reason.reset_size()
	placement_reason.visible = true

	var bottom_centre: Vector2 = Vector2(footprint.position * MapParser.tile_size) + Vector2(footprint.size.x * MapParser._o9a6d76b2, footprint.size.y * MapParser.tile_size)

	_o541bd98d(placement_reason, bottom_centre)


func track_removal_cursor() -> void :
	if _o8b139fc2 or Modules._o8fc0f70e:
		return

	var grid_position: Vector2i = MapParser._o459270e2(game._oe99c4a46())

	if grid_position != cursor_grid_position:
		cursor_grid_position = grid_position
		refresh_removal_feedback()






func _odfd08440(name_to_save: String) -> void :
	clear_selection()

	blueprint_name = name_to_save
	active_tool = _o93ca6e08

	refresh_tool_state()





func _obbbb6130(name_to_paste: String, mirrored: bool) -> void :
	clear_selection()

	blueprint_name = name_to_paste
	_ob16c2a44 = mirrored
	active_tool = _o1ce4c288

	refresh_tool_state()


func _o049b14cf() -> void :
	ghost_layer._ocf0b3394([_o8a2806f8(cursor_grid_position)])




func _o8a2806f8(end: Vector2i) -> Rect2i:
	return Rect2i(box_start.min(end), (end - box_start).abs() + Vector2i.ONE)




func save_blueprint_box(end: Vector2i) -> void :
	game.interface.housing._o7f491bf5(blueprint_name, _o8a2806f8(end))

	box_start = _o01c7031a
	active_tool = _o4798a34b

	ghost_layer._ocf0b3394([])
	refresh_tool_state()





func paste_blueprint(grid_position: Vector2i) -> void :
	if not can_step_history():
		return


	if not _oe6c0e791(grid_position):
		show_paste_refusals([{"op": {}, "reason": "housing:INVALID_POSITION", "whole": true}])
		return

	build_queue._o5ed7b7e9(Time.get_ticks_msec())
	game.interface.housing._o51ffc3d3(blueprint_name, grid_position, _ob16c2a44)

	active_tool = _o4798a34b

	ghost_layer._ocf0b3394([])
	refresh_tool_state()


func track_paste_cursor() -> void :
	var grid_position: Vector2i = MapParser._o459270e2(game._oe99c4a46())

	ghost_layer._ocf0b3394([Rect2i(grid_position, Vector2i.ONE)])





func show_paste_refusals(refused: Array) -> void :
	if refused.is_empty():
		return

	var reason: String = Utils._o21becd7d(str(refused[0].reason))


	if refused[0].get("whole", false):
		game.interface.handle_banner(reason, _o1b3ec8ee, _o79f56acf)
		return

	game.interface.handle_banner(tr("HOUSING_PASTE_REFUSED_ONE" if refused.size() == 1 else "HOUSING_PASTE_REFUSED") % ([reason] if refused.size() == 1 else [refused.size(), reason]), _o1b3ec8ee, _o79f56acf)


func refresh_tool_state() -> void :
	refresh_pointer_claim()

	tools_changed.emit({
		"can_undo": can_step_history() and _o6e2f37eb.can_undo(), 
		"can_redo": can_step_history() and _o6e2f37eb.can_redo(), 
		"active_tool": active_tool, 
		"removing": is_removing_piece, 
		"grid_shown": layer_overlay.grid_shown, 
		"dim_layers": layer_overlay.dim_layers, 
		"pieces": build_source == _odfc5c39e
	})



func _o99998734() -> void :
	var building_pieces: bool = Modules._o5e6ea8bc and build_source == _odfc5c39e and (is_removing_piece or not _o5fdf0ac6.is_empty())
	var pieces: Array = game.interface.housing.pieces if game != null and game.interface != null else []

	layer_overlay.refresh(pieces, current_build_layer if building_pieces and (_o3eaf2272 or is_placing) else -1, Modules._o5e6ea8bc)


func _o6fba89fa() -> void :
	wreath_layer.refresh(game.interface.housing.pieces if game != null and game.interface != null else [])






func _o0c89bded(delta: Vector2) -> void :
	game._o964ebcf1(game.build_pan + delta)






func _oca2240ec(event: InputEvent) -> bool:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_MIDDLE:
		if event.pressed:
			middle_pressed = true
			_od6e97b78 = false
			_oe8e4cc41 = event.position
			_o10105110 = game.build_pan
		elif middle_pressed:
			middle_pressed = false

			if not _od6e97b78:
				pick_at(MapParser._o459270e2(game._oe99c4a46()))

		return true


	if event is InputEventMouseMotion and middle_pressed and not event.button_mask & MOUSE_BUTTON_MASK_MIDDLE:
		middle_pressed = false
		_od6e97b78 = false

		return false

	if event is InputEventMouseMotion and middle_pressed:
		var moved: Vector2 = event.position - _oe8e4cc41

		if not _od6e97b78 and moved.length() < _od749e818:
			return true

		_od6e97b78 = true

		game._o964ebcf1(_o10105110 - moved / maxf(game.camera.zoom.x, 0.001))

		return true

	return false






func _oef5a244e() -> void :
	if UIManager._o7e35155a() or InputDeviceManager._o3b483040() or _o510208df():
		return

	if Input.is_action_just_pressed("build_undo"):
		undo()
	elif Input.is_action_just_pressed("build_redo"):
		redo()
	elif Input.is_action_just_pressed("build_grid"):
		handle_tool_requested(_o0be46e19)
	elif InputDeviceManager._ode4fd6e0() and Input.is_action_just_pressed("build_eyedropper"):
		pick_at(MapParser._o459270e2(game._oe99c4a46()))





func _exit_tree() -> void :
	Modules._o071b90d0 = false





func _process(_delta: float) -> void :

	process_build_queue()

	if not Modules._o5e6ea8bc:
		return

	_oef5a244e()



	var on_world: bool = not _odfd062ec()

	if on_world and is_removing_piece and Cursor._ode739e02 != "remove":
		Cursor.update("remove")
	elif on_world and is_placing and Cursor._ode739e02 != "crafting":
		Cursor.update("crafting")

	if is_removing_piece:
		track_removal_cursor()
		return

	if active_tool == _o1ce4c288:
		track_paste_cursor()
		return

	if not is_placing:
		return


	if placement_reason.visible:
		place_placement_reason()



	if Modules._o8fc0f70e or _o8b139fc2:
		return

	_o5e72d6cc()
