extends SceneTree














var capture_dir: String = ""






const _of38103f0: Array[String] = ["rat", "cat", "frostwolf", "fox", "wrinkles"]



const _o261ca6dd: Vector2 = Vector2(352, 240)


const _o3145953d: float = 12.5
const _oa78ca7f3: float = 11.0


const _o17b37e19: float = 11.0


const _o4c06cebc: String = "res://data/pets.json"


const _oa9e98bfa: String = "res://scripts/gui/abstracts/PetFormationPreview.gd"
const _o1daa49bd: String = "res://scripts/entity/PetFormation.gd"






func run_capture() -> void :
	for _0 in OS.get_cmdline_user_args():

		if _0.begins_with("--capture="):
			capture_dir = _0.trim_prefix("--capture=")


	if capture_dir.is_empty():
		push_error("pass -- --capture=<dir>")
		quit(1)
		return

	root.content_scale_mode = Window.CONTENT_SCALE_MODE_DISABLED
	root.transparent_bg = true


	var _1: Control = load(_oa9e98bfa).new()
	var _2: Array[String] = []
	var _3: Dictionary = load(_o1daa49bd)._ob9d2774b(JSON.parse_string(FileAccess.get_file_as_string(_o4c06cebc)))

	_2.assign(_of38103f0)
	_1.size = _o261ca6dd
	_1.set_process(false)
	root.add_child(_1)

	await process_frame

	for _4 in _3:
		var _5: String = capture_dir.path_join(_4)
		var _6: float = 1.0 / _o3145953d

		DirAccess.make_dir_recursive_absolute(_5)
		_1.display(_3[_4], _2)

		for _7 in int(_o17b37e19 * _o3145953d):
			_1.step(_6)

		for _8 in int(_oa78ca7f3 * _o3145953d):
			_1.step(_6)
			_1.queue_redraw()

			await _o37ed7911(_5.path_join("%03d.png" % _8))

		print("%s: %d frames" % [_4, int(_oa78ca7f3 * _o3145953d)])

	quit(0)




func _o37ed7911(_9: String) -> void :
	await process_frame

	RenderingServer.force_draw()

	var _10: Image = root.get_texture().get_image()

	_10.get_region(Rect2i(Vector2i.ZERO, Vector2i(_o261ca6dd))).save_png(_9)


func _initialize() -> void :
	run_capture.call_deferred()
