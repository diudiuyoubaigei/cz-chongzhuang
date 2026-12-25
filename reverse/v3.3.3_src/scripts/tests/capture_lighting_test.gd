extends SceneTree















var frames: int = 0


var scene: Node = null






const _o0fd70c40: int = 60









func _initialize() -> void :
	scene = (load("res://scenes/tests/lighting_test.tscn") as PackedScene).instantiate()

	root.add_child(scene)


func _process(_0: float) -> bool:
	frames += 1





	if frames == 2 and OS.get_cmdline_user_args().has("cone"):
		scene.call("toggle_preview_cone")






		(scene.get("preview_cone") as Node2D).position += Vector2(130.0, -30.0)

	if frames < _o0fd70c40:
		return false

	var _1: PackedStringArray = OS.get_cmdline_user_args()
	var _2: String = _1[0] if _1.size() > 0 else "user://lighting_test.png"
	var _3: bool = _1.size() > 1 and _1[1] == "pair"

	if frames == _o0fd70c40:
		root.get_texture().get_image().save_png(ProjectSettings.globalize_path(_2))
		print("capture saved: ", ProjectSettings.globalize_path(_2))

		if not _3:
			quit()

			return true



		(scene.get_node("Glow") as CanvasLayer).visible = false
		(scene.get_node("Lights") as Node2D).visible = false

		return false

	if frames < _o0fd70c40 + 3:
		return false

	root.get_texture().get_image().save_png(ProjectSettings.globalize_path(_2 + ".off.png"))
	print("capture saved: ", ProjectSettings.globalize_path(_2 + ".off.png"))

	quit()

	return true
