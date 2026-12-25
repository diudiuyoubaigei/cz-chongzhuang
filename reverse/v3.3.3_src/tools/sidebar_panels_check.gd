extends SceneTree














var failures: int = 0





const FRAME: String = "Control/Inventory/Frame"





func run_check() -> void :


	var _0: Node = root.get_node("Modules")
	var _1: Dictionary = _0.GameSettings.hud_layout.duplicate(true)

	_0.GameSettings.hud_layout = {}

	var _2: Node = load("res://scenes/gui/gui.tscn").instantiate()

	root.add_child(_2)

	await process_frame
	await process_frame

	var _3: Control = _2.get_node("Control")
	var _4: Node = _2.sidebar
	var _5: Control = _2.get_node(FRAME)


	var _6: float = _5.global_position.x

	_2._o726562a5()

	await process_frame

	report("authored", _3, _4, _5)

	check(absf(_5.global_position.x - _6) <= 0.5, 
		"a refresh leaves the panel on its authored side (%.1f)" % _5.global_position.x)

	check(_5.global_position.x + _5.size.x <= _3.size.x + 0.5, "the panel starts on screen")


	_o4a43b9af(_4)



	await process_frame
	await process_frame

	_2._o726562a5()

	await process_frame

	report("docked left", _3, _4, _5)

	var _7: Vector2 = _4._o27192f6b()
	var _8: float = _3.size.x + _7.y

	check(_5.global_position.x >= -0.5, "the panel is not off the left edge (%.1f)" % _5.global_position.x)
	check(_5.global_position.x + _5.size.x <= _3.size.x + 0.5, 
		"the panel is not off the right edge (%.1f)" % (_5.global_position.x + _5.size.x))


	var _9: float = _4._o15053817() - 40.0

	check(absf(_5.global_position.x - (_8 + _9)) <= 0.5, 
		"the panel opens against the column (%.1f, column ends %.1f)" % [_5.global_position.x, _8])

	_0.GameSettings.hud_layout = _1

	print("")
	print("%d failed" % failures)

	quit(1 if failures > 0 else 0)


func _o4a43b9af(_10: Node) -> void :
	var _11: Control = _10.container

	_11.anchor_left = 0.0
	_11.anchor_right = 0.0
	_11.grow_horizontal = Control.GROW_DIRECTION_END
	_11.offset_left = _11.pivot_offset.x * (_11.scale.x - 1.0)
	_11.offset_right = _11.offset_left + _10.container_width

	_10.handle_hud_recached()
	_10._o6bfeb4de()


func report(_12: String, _13: Control, _14: Node, _15: Control) -> void :
	var _16: Vector2 = _14._o27192f6b()

	print("%-12s screen %.0f | column [%.1f, %.1f] | panel [%.1f, %.1f]" % [
		_12, _13.size.x, _13.size.x + _16.x, _13.size.x + _16.y, 
		_15.global_position.x, _15.global_position.x + _15.size.x])

func check(_17: bool, _18: String) -> void :
	if _17:
		print("  ok    %s" % _18)

		return

	failures += 1

	print("  FAIL  %s" % _18)

func _initialize() -> void :
	run_check.call_deferred()
