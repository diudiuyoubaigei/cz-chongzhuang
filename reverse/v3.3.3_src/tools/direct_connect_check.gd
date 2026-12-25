extends SceneTree














var failures: int = 0





func run_check() -> void :
	var _0: Node = load("res://scenes/main.tscn").instantiate()

	root.add_child(_0)

	await process_frame
	await process_frame

	var _1: Node = root.get_node("Modules")
	var _2: Dictionary = _1.Network.duplicate(true)


	_1._o84ccface = false

	check( not _0._o3d4ee728(shortcut()), "ignored while debugging is off")

	_1._o84ccface = true

	check(_0._o3d4ee728(shortcut()), "taken while debugging is on")

	await process_frame

	check(_0._odde37a26.visible, "the screen is up")
	check( not _0.login_container.visible, "the login screen stepped aside")
	check(_0.direct_connect_address.text == str(_2.HOST), 
		"seeded with the current host (%s)" % _0.direct_connect_address.text)


	_0.direct_connect_address.text = "10.0.0.7:9123"
	_0._o03c403b4.text = ""

	_0.handle_direct_connect()



	var _3: bool = not _0._odde37a26.visible

	check(_1.Network.HOST == "10.0.0.7", "host taken from the address (%s)" % _1.Network.HOST)
	check(_1.Network.PORT == 9123, "port taken from the address (%d)" % _1.Network.PORT)
	check(_0._o1751a46a.get("host", "") == "10.0.0.7", "the world to play on is the one entered")
	check(_0._o1751a46a.get("port", 0) == 9123, "with the port entered")
	check(_1.Network.DIRECT_CONNECTION == _2.DIRECT_CONNECTION, 
		"how the player signs in is left alone")
	check(_0._o9bde8424 == tr("DIRECT_CONNECT_WORLD"), 
		"the selected world reads as custom (%s)" % _0._o9bde8424)
	check(_3, "the screen closed itself")


	_0.direct_connect_address.text = "example.test"
	_0._o03c403b4.text = "70000"

	_0.handle_direct_connect()

	check(_1.Network.HOST == "10.0.0.7", "a bad port changes nothing")




	_0._of0389cc3()

	var _4: bool = _0._odde37a26.visible
	var _5: bool = _0._o3d4ee728(shortcut())

	check(_4, "the shortcut opens it again")
	check(_5, "the second press is taken")
	check( not _0._odde37a26.visible, "and closes the screen")

	_1.Network.HOST = _2.HOST
	_1.Network.PORT = _2.PORT
	_1.Network.DIRECT_CONNECTION = _2.DIRECT_CONNECTION

	print("")
	print("%d failed" % failures)

	quit(1 if failures > 0 else 0)


func shortcut() -> InputEventKey:
	var _6: InputEventKey = InputEventKey.new()

	_6.keycode = KEY_8
	_6.pressed = true
	_6.alt_pressed = true

	return _6

func check(_7: bool, _8: String) -> void :
	if _7:
		print("  ok    %s" % _8)

		return

	failures += 1

	print("  FAIL  %s" % _8)

func _initialize() -> void :
	run_check.call_deferred()
