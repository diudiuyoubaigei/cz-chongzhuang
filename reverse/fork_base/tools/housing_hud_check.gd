extends SceneTree




















var failures: int = 0





const _o44f0728d: String = "res://images/interface/slices/inner-container.png"


const _o7ad94e01: float = 192.0



const _odc755440: Array[String] = [
	"frame", "container", "header", "collapse_button", "expand_button", 
	"owner_label", "mode_label", "elements_panel", "elements_list", "layer_label", 
	"placement_row", "layer_pick_button", "back_button", "list_header", "list_title", "footer", 
	"scroll_container", "tool_row", "stop_button", "search_input"
]


const _o4b450a2d: Array[String] = ["back_button", "footer"]


const SETTINGS: Array[String] = [
	"housing_hud_position_x", "housing_hud_position_y", "housing_hud_collapsed"
]





func run_check() -> void :
	var _0: Node = load("res://scenes/gui/gui.tscn").instantiate()

	root.add_child(_0)

	await process_frame
	await process_frame

	var _1: Node = _0.housing_hud

	_o62b2a706()
	_o560d3ae9(_1)
	_o37800c80(_1)

	await _ofe72c19d(_1)
	await _o965d68b2(_1)
	await _o7b1ce0e0(_1)
	await _o905a3c66(_1)
	await _o7bab175a(_1)

	print("")
	print("%d failed" % failures)

	quit(1 if failures > 0 else 0)


func _o62b2a706() -> void :
	var _2: Dictionary = root.get_node("Modules").GameSettings

	for _3 in SETTINGS:
		check(_3 in _2, "%s is a stored setting" % _3)


func _o560d3ae9(_4: Node) -> void :
	for _5 in _odc755440:
		check(_4.get(_5) != null, "%s resolves" % _5)


func _o37800c80(_6: Node) -> void :
	var _7: Control = _6.frame

	check(_7 is NinePatchRect, "the frame is a nine patch the base can size")
	check(_7.texture != null and _7.texture.resource_path == _o44f0728d, 
		"the frame is %s" % _o44f0728d)



	var _8: Vector2 = _6._o482e8742()

	check(_8.x >= 1.0 and _8.y >= 1.0, "the container is inset from the frame (%s)" % _8)
	check(_6.header is PanelContainer, "the header is the grab handle plate")
	check(_7.custom_minimum_size.x >= _o7ad94e01, 
		"the frame will not go under %.0f px wide (%.0f)" % [_o7ad94e01, _7.custom_minimum_size.x])


func _ofe72c19d(_9: Node) -> void :
	_9._o1abd56e3("Someone", true, false)

	await process_frame
	await process_frame

	var _10: float = _9.frame.size.y

	_9.set_build_mode(true)

	await process_frame
	await process_frame

	var _11: float = _9.frame.size.y

	check(_11 > _10, "the catalog grows the frame (%.0f from %.0f)" % [_11, _10])

	_9.set_build_mode(false)

	await process_frame
	await process_frame

	check(is_equal_approx(_9.frame.size.y, _10), 
		"and closing it shrinks the frame back (%.0f, was %.0f)" % [_9.frame.size.y, _10])
	check(_9.frame.size.x >= _o7ad94e01, 
		"the closed panel keeps its floor width (%.0f)" % _9.frame.size.x)


func _o965d68b2(_12: Node) -> void :
	_12._o1abd56e3("Someone", true, false)
	_12.set_build_mode(true)

	await process_frame
	await process_frame

	var _13: float = _12.frame.size.x

	_12._odadfca1d(true, -1)

	await process_frame
	await process_frame

	check(is_equal_approx(_12.frame.size.x, _13), "the removing line keeps the width (%.0f, was %.0f)" % [_12.frame.size.x, _13])

	_12.clear_mode_override()
	_12._o2f4e81d8("decoration", "Granite Bird Fountain With A Long Name", 0)
	_12.back_button.show()

	await process_frame
	await process_frame

	check(is_equal_approx(_12.frame.size.x, _13), "a long placing line and the back button keep it too (%.0f)" % _12.frame.size.x)

	_12.clear_mode_override()
	_12.set_build_mode(false)



func _o7b1ce0e0(_14: Node) -> void :
	_14._o1abd56e3("Someone", true, false)

	check(_14.mode_label.text.ends_with(_14.tr("MODE_OWNER")), "the owner is not shown as visiting (%s)" % _14.mode_label.text)

	_14.set_build_mode(true)
	_14.collapsed = true
	_14.refresh_visibility()

	check(_14.building, "folding the panel keeps build mode")
	check( not _14.elements_panel.visible and not _14.footer.visible, "and puts the catalog and tools away")
	check(_14.expand_button.visible and _14.stop_button.visible, "with a way back and a way out")

	_14.collapsed = false
	_14.refresh_visibility()

	check(_14.elements_panel.visible and not _14.expand_button.visible, "unfolding brings the catalog back")

	_14.set_build_mode(false)


func _o905a3c66(_15: Node) -> void :
	check(_15.header.mouse_filter == Control.MOUSE_FILTER_STOP, "the header takes presses")
	check(_15.frame.mouse_filter == Control.MOUSE_FILTER_STOP, 
		"and the frame still swallows the ones that miss it")
	check(_15.scroll_container.mouse_filter == Control.MOUSE_FILTER_STOP, 
		"the catalog kept its scrolling")
	check(_15.collapse_button.mouse_filter != Control.MOUSE_FILTER_IGNORE, 
		"the header buttons kept their presses")
	check(_15.search_input.mouse_filter == Control.MOUSE_FILTER_STOP, "the search field takes clicks")



	check(_15.elements_panel.mouse_filter == Control.MOUSE_FILTER_IGNORE, 
		"the body is not a handle")

	var _16: InputEventMouseButton = InputEventMouseButton.new()
	var _17: Vector2 = _15.header.get_global_transform_with_canvas() * (_15.header.size * 0.5)

	_16.button_index = MOUSE_BUTTON_LEFT
	_16.pressed = true
	_16.global_position = _17

	_15.handle_panel_input(_16)

	check(_15.armed, "a press on the header arms a drag")


	var _18: InputEventMouseMotion = InputEventMouseMotion.new()
	var _19: Vector2 = _15.frame.position

	_18.global_position = _17 + Vector2(64.0, 48.0)

	_15._input(_18)

	await process_frame

	check(_15.dragging, "and travelling past the slop starts the move")
	check( not _15.frame.position.is_equal_approx(_19), 
		"the frame followed the pointer (%s from %s)" % [_15.frame.position, _19])

	_16.pressed = false

	_15.handle_panel_input(_16)

	check( not _15.dragging and not _15.armed, "the release ends the drag")

	_15._o5870c17d()





func _o7bab175a(_20: Node) -> void :
	_20._o1abd56e3("Someone", false, false)

	await process_frame

	for _21 in _o4b450a2d:
		check( not (_20.get(_21) as Control).visible, "%s is away while visiting" % _21)

	check(_20.mode_label.visible, "the mode readout stays up")
	check( not _20.elements_panel.visible, "the catalog is away while visiting")

func check(_22: bool, _23: String) -> void :
	if _22:
		print("  ok    %s" % _23)

		return

	failures += 1

	print("  FAIL  %s" % _23)

func _initialize() -> void :
	run_check.call_deferred()
