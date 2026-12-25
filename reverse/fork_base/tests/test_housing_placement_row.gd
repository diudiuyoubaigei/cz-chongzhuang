extends GutTest














var gui: GUI


var hud: HousingHUD


var saved_touch: bool = false
var _oa023d994: bool = false





func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	_oa023d994 = Modules._o5e6ea8bc

func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch
	Modules._o8fc0f70e = saved_touch
	Modules._o5e6ea8bc = _oa023d994


func _o0c7c4caf() -> void :
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	hud = gui.housing_hud

	hud._o1abd56e3("Someone", true, false)
	hud.set_build_mode(true)

	await settle()


func settle() -> void :
	for frame in 4:
		await get_tree().process_frame

	while hud.is_building:
		await get_tree().process_frame

	await get_tree().process_frame



func _ocf313b7f() -> void :
	await _o0c7c4caf()

	var height: float = hud.frame.size.y

	assert_true(hud.layer_label.visible, "the readout shows while nothing is being placed")
	assert_false(hud.placement_row.visible, "and the row does not")

	hud._o2f4e81d8("decoration", "Oak Table", 0)

	await settle()

	assert_true(hud.placement_row.visible, "placing shows the row")
	assert_false(hud.layer_label.visible, "in the readout's place")
	assert_almost_eq(hud.frame.size.y, height, 0.5, "and the panel is no taller")

	for button in hud._ocbf40854:
		assert_false(button.disabled, "%s works while placing" % button.name)

	hud.clear_mode_override()

	await settle()

	assert_false(hud.placement_row.visible, "the row goes when the placement ends")
	assert_true(hud.layer_label.visible, "and the readout comes back")

func _o28f5452e() -> void :
	await _o0c7c4caf()

	assert_null(hud.get_node_or_null("Placement Buttons"), "no strip across the top of the screen")

func _o4a1a17ee() -> void :
	await _o0c7c4caf()

	hud._odadfca1d(true, 1)

	await settle()

	assert_true(hud.placement_row.visible, "a removal shows the row too")

	for button in hud._ocbf40854:
		assert_true(button.disabled, "%s is put out for a removal" % button.name)

	assert_false(hud.layer_pick_button.disabled, "the layer still changes")
	assert_false(hud.placement_row.get_node("Cancel").disabled, "and the removal still cancels")

	hud.clear_mode_override()

func _o9e4c3325() -> void :
	await _o0c7c4caf()

	hud._o2f4e81d8("decoration", "Oak Table", 0)

	watch_signals(hud)

	var verbs: Dictionary = {
		"Flip": "flip_requested", 
		"Rotate": "rotate_requested", 
		"Pivot": "pivot_requested", 
		"Layer": "layer_cycle_requested", 
		"Cancel": "cancel_mode_requested", 
		"Place": "place_requested"
	}

	for node_name in verbs:
		(hud.placement_row.get_node(node_name) as BaseButton).pressed.emit()

		assert_signal_emitted(hud, verbs[node_name], "%s asks for %s" % [node_name, verbs[node_name]])

	hud.clear_mode_override()

func _o0e4ea38d() -> void :
	await _o0c7c4caf()

	hud._o7e0609ac(2)

	assert_eq(hud.layer_pick_button.texture_normal, HousingHUD.LAYER_PICK_TEXTURES[2][0], "the top slab is lit for layer 3")
	assert_false(hud.layer_pick_button.disabled)
	assert_string_contains(hud._o4ec68f5b.text, "3", "and the hint names it")

	hud._o7e0609ac(0, true)

	assert_true(hud.layer_pick_button.disabled, "a kit piece picks its own layer, so the button is put out")

func _o3abca4d4() -> void :
	await _o0c7c4caf()

	hud.guild_mode = true
	hud._o2f4e81d8("decoration", "Oak Table", 0)

	await settle()

	assert_true(hud.placement_row.visible)
	assert_false(hud.layer_pick_button.visible, "a guild area is one ground layer")
	assert_false(hud.layer_label.visible)

	hud.clear_mode_override()
	hud.guild_mode = false

func _o50e9e473() -> void :
	await _o0c7c4caf()

	hud.collapsed = true
	hud.refresh_visibility()

	assert_false(hud.footer.visible, "folded, the tools are away")

	hud._o2f4e81d8("decoration", "Oak Table", 0)

	assert_true(hud.footer.visible and hud.placement_row.visible, "but a placement keeps them, so a finger can still place")

	hud.clear_mode_override()

	assert_false(hud.footer.visible, "and they go again with it")

	hud.collapsed = false
	hud.refresh_visibility()

func _o5f03f399() -> void :
	await _o0c7c4caf()

	var strip: PromptStrip = gui.get_node("Control/Prompt Strip") as PromptStrip

	Modules._o5e6ea8bc = true

	hud._o2f4e81d8("decoration", "Oak Table", 0)

	var verbs: Array = strip._ob5709522().map( func(prompt: Dictionary) -> String: return prompt.verb)

	for key in ["PLACE", "CANCEL", "FLIP", "PIVOT", "LAYER"]:
		assert_has(verbs, tr(key), "placing names %s" % key)

	hud.clear_mode_override()
	hud._odadfca1d(true, 0)

	verbs = strip._ob5709522().map( func(prompt: Dictionary) -> String: return prompt.verb)

	assert_eq(verbs, [tr("CANCEL"), tr("LAYER")], "a removal names only what it can do")

	hud.clear_mode_override()



func _o9c3c3411() -> void :
	Platform._o8fc0f70e = true
	Modules._o8fc0f70e = true

	await _o0c7c4caf()

	var entries: Array[Node] = hud.elements_list.find_children("*", "BaseButton", true, false)

	assert_gt(entries.size(), 0, "the catalog has entries")

	var entry: BaseButton = entries[0] as BaseButton
	var press: InputEventMouseButton = InputEventMouseButton.new()

	press.button_index = MOUSE_BUTTON_LEFT
	press.pressed = true

	hud._oac1a4a20(press)

	assert_ne(hud.scroll_container.mouse_filter, Control.MOUSE_FILTER_IGNORE, "a touch leaves the scroll listening, so a drag scrolls")

	watch_signals(hud)

	hud.scroll_container.scroll_started.emit()
	entry.pressed.emit()

	assert_eq(hud.current_kit_material, "", "the lift after a scroll opens no page")
	assert_signal_not_emitted(hud, "piece_placement_requested")
	assert_signal_not_emitted(hud, "decoration_placement_requested")

	hud.scroll_container.scroll_ended.emit()

	assert_false(hud.catalog_scrolling, "once the glide ends, the next touch is a tap")

	hud._oac1a4a20(press)
	hud.scroll_container.scroll_started.emit()
	hud._oac1a4a20(press)

	assert_false(hud.catalog_scrolling, "and a new touch is a tap whatever became of the last drag")

func _o582daa19() -> void :
	await _o0c7c4caf()

	var row: float = hud._ocebcc63d()
	var bar: VScrollBar = hud.scroll_container.get_v_scroll_bar()

	assert_gt(row, 24.0, "a row is a card high")

	if bar.max_value - bar.page < row:
		pending("the fixture catalog is too short to scroll")
		return

	hud.scroll_container.scroll_vertical = 0

	var wheel: InputEventMouseButton = InputEventMouseButton.new()

	wheel.button_index = MOUSE_BUTTON_WHEEL_DOWN
	wheel.pressed = true
	wheel.factor = 1.0

	hud._o59b035e4(wheel)

	assert_almost_eq(float(hud.scroll_container.scroll_vertical), row, 1.0, "one notch, one row")


func _oa856fe0b() -> void :
	await _o0c7c4caf()

	var row: float = hud._ocebcc63d()
	var bar: VScrollBar = hud.scroll_container.get_v_scroll_bar()

	if bar.max_value - bar.page < row * 2.0:
		pending("the fixture catalog is too short to scroll")
		return

	hud.scroll_container.scroll_vertical = int(row)

	var wheel: InputEventMouseButton = InputEventMouseButton.new()

	wheel.button_index = MOUSE_BUTTON_WHEEL_UP
	wheel.pressed = true
	wheel.factor = 1.0

	hud._o59b035e4(wheel)

	assert_eq(hud.scroll_container.scroll_vertical, 0, "up goes back up")

func _o6d549640() -> void :
	await _o0c7c4caf()

	var popup: PopupMenu = hud.material_filter_dropdown.get_popup()

	Platform._o8fc0f70e = true
	Modules._o8fc0f70e = true

	hud._o2cf685ed(popup)

	assert_eq(_o14c167fb(popup).custom_minimum_size.x, HousingHUD._o7267d16a, "wide on a touch screen")

	Platform._o8fc0f70e = false
	Modules._o8fc0f70e = false

	hud._o2cf685ed(popup)

	assert_eq(_o14c167fb(popup).custom_minimum_size.x, 0.0, "the theme's own width under a mouse")


func _o14c167fb(popup: PopupMenu) -> VScrollBar:
	var pending_nodes: Array[Node] = [popup]

	while not pending_nodes.is_empty():
		var node: Node = pending_nodes.pop_back()

		if node is VScrollBar:
			return node

		pending_nodes.append_array(node.get_children(true))

	return null
