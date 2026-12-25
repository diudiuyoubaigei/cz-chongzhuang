extends Control








@onready var video: VideoStreamPlayer = $"Video"


@onready var transition: Transition = $"Transition"







var _o0c31177c: bool = false






const _od40c9430: String = "res://scenes/updater.tscn"


const _o46b6d901: float = 0.1


const _o02f727ab: float = 1.5


const _o25ff15cb: float = 15.0






func _ready() -> void :
	video.set_volume_db(Modules.GameSettings.music_offset)
	video.play()

	_o95b7f62d()



	ResourceLoader.load_threaded_request(_od40c9430)


func handle_video_finished() -> void :
	begin_handoff()


func begin_handoff() -> void :
	if _o0c31177c:
		return

	_o0c31177c = true

	transition.start(true, true, false)








func _o95b7f62d() -> void :
	var _0: float = video.get_stream_length()

	await get_tree().create_timer((_0 if _0 > 0.0 else _o25ff15cb) + _o02f727ab).timeout

	if _o0c31177c:
		return

	Log.warning("Splash video never reported finished after %.1fs; handing off anyway." % _0, "Splash")

	begin_handoff()


func handle_transition_finished() -> void :
	var _1: Array = []



	if ResourceLoader.load_threaded_get_status(_od40c9430, _1) == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
		transition._o6a23d225("Loading...")

		while ResourceLoader.load_threaded_get_status(_od40c9430, _1) == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
			transition._occ2e05a1(_1[0] if not _1.is_empty() else 0.0)

			await get_tree().create_timer(_o46b6d901).timeout

	var _2: PackedScene = ResourceLoader.load_threaded_get(_od40c9430)


	if _2 == null:
		get_tree().change_scene_to_file(_od40c9430)

		return

	get_tree().change_scene_to_packed(_2)
