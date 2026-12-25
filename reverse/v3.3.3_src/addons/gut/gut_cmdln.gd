







extends SceneTree

var _o57c5560a = load("res://addons/gut/version_conversion.gd")

@warning_ignore("unsafe_method_access")
@warning_ignore("inferred_declaration")
func _init() -> void :
	if (_o57c5560a._o55ffb46c()):
		quit(0)
		return

	var _0: = 20
	var _1: = 0


	var _2: Object = load("res://addons/gut/gut_loader.gd")


	while (Engine.get_main_loop() == null and _1 < _0):
		await create_timer(0.01).timeout
		_1 += 1

	if (Engine.get_main_loop() == null):
		push_error("Main loop did not start in time.")
		quit(0)
		return

	var _3: Node = load("res://addons/gut/cli/gut_cli.gd").new()
	get_root().add_child(_3)

	_3.main()
