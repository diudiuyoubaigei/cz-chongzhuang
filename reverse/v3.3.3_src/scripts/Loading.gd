extends Control
























@onready var progress: Label = $"Progress"






var _ofe9abaed: int = 0


var warm_up_cursor: int = 0



var entered_at: int = 0


var reassured: bool = false


var _o8f562465: int = 0






var _o75c03bc8: int = 0


var _oed20ce26: float = _of37015b8






var _o548862c4: Array = []






const _o7698adc0 = "res://scenes/game.tscn"


const _oaef26564: int = 4000







const _o77e74cf7: float = 12.0







const _o7bacf0a4: float = 45.0





const _of37015b8: float = 5.0






const _o71d65db1: int = 250000






const _ocf993a70: bool = true




const _o7eab20d8: Array[Shader] = [
	preload("res://shaders/ability_vfx.gdshader"), 
	preload("res://shaders/ability_vfx_earth_cracks.gdshader"), 
	preload("res://shaders/cast_range.gdshader"), 
	preload("res://shaders/character_shadow.gdshader"), 
	preload("res://shaders/charge_ring.gdshader"), 
	preload("res://shaders/click_marker.gdshader"), 
	preload("res://shaders/fire.gdshader"), 
	preload("res://shaders/gradient_tint.gdshader"), 
	preload("res://shaders/greyscale.gdshader"), 
	preload("res://shaders/hit_flash.gdshader"), 
	preload("res://shaders/orb.gdshader"), 
	preload("res://shaders/outline.gdshader"), 
	preload("res://shaders/overlay_blizzard.gdshader"), 
	preload("res://shaders/overlay_lava.gdshader"), 
	preload("res://shaders/overlay_snowfall.gdshader"), 
	preload("res://shaders/overlay_underwater.gdshader"), 
	preload("res://shaders/sheet_split.gdshader"), 
	preload("res://shaders/status_aura.gdshader"), 
	preload("res://shaders/target_reticle.gdshader"), 
	preload("res://shaders/telegraph_circle.gdshader"), 
	preload("res://shaders/telegraph_cone.gdshader"), 
	preload("res://shaders/telegraph_hemisphere.gdshader"), 
	preload("res://shaders/telegraph_impact.gdshader"), 
	preload("res://shaders/telegraph_line.gdshader"), 
	preload("res://shaders/telegraph_ring.gdshader"), 
]






func _ready() -> void :
	entered_at = Time.get_ticks_msec()
	_o8f562465 = Engine.get_process_frames()
	_o75c03bc8 = Engine.get_frames_drawn()



	CrashReporter.set_boot_phase("loading_screen", true)

	uncap_frame_rate()



	progress.text = tr("GAME_IS_LOADING_PLAIN")

	Network._on_data.connect(handle_data)
	Network._on_connection_failed.connect(handle_connection_failed)




	var error: int = OK

	if ResourceLoader.load_threaded_get_status(_o7698adc0) == ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
		error = ResourceLoader.load_threaded_request(_o7698adc0)


	if error != OK:
		Log.error("load_threaded_request(%s) refused the request (error %d)." % [_o7698adc0, error], "Loading")

		close("loadfailed")




func process_shader_warm_up() -> void :
	if warm_up_cursor >= _o7eab20d8.size():
		return

	var budget_end: int = Time.get_ticks_usec() + _oaef26564

	while warm_up_cursor < _o7eab20d8.size() and Time.get_ticks_usec() < budget_end:
		var started_at: int = Time.get_ticks_usec()

		RenderingServer.shader_warm_up(_o7eab20d8[warm_up_cursor].get_rid())

		var warm_up_usec: int = Time.get_ticks_usec() - started_at

		if warm_up_usec >= _o71d65db1:
			Log.warning("%s took %.0f ms to warm." % [_o7eab20d8[warm_up_cursor].resource_path, warm_up_usec / 1000.0], "Loading")

		warm_up_cursor += 1

	if warm_up_cursor >= _o7eab20d8.size():
		Log.info("shaders warmed: %d / %d" % [warm_up_cursor, _o7eab20d8.size()], "Loading")




func handle_connection_failed(is_clean: bool) -> void :
	if not is_clean and Network.unhandled_reason.is_empty():
		return close("error")

	close(Network.unhandled_reason)


func close(reason: String) -> void :


	set_process(false)


	restore_frame_rate()

	Network.unhandled_reason = reason
	Network.unhandled_queue = []

	get_tree().change_scene_to_file("res://scenes/main.tscn")


func handle_data(packet: IncomingPacket) -> void :
	Network._oce3cda77(packet)


func elapsed_seconds() -> float:
	return (Time.get_ticks_msec() - entered_at) / 1000.0











func uncap_frame_rate() -> void :
	if not _ocf993a70:
		return

	Platform._odd9925e1 = true

	Engine.max_fps = 0

	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)


func restore_frame_rate() -> void :
	Platform._o52b10a3b()


func _o12eac2d5() -> float:
	return _o548862c4[0] if not _o548862c4.is_empty() else 0.0


func _o614f624c() -> Array[int]:
	return [Engine.get_process_frames() - _o8f562465, Engine.get_frames_drawn() - _o75c03bc8]


func _o5432232a() -> void :
	if elapsed_seconds() < _oed20ce26:
		return

	_oed20ce26 += _of37015b8

	var frames: Array[int] = _o614f624c()

	Log.info("%.0f%% at %.0fs (%d processed / %d drawn)" % [_o12eac2d5() * 100.0, elapsed_seconds(), frames[0], frames[1]], "Loading")


func _odcf3ce53(dependency: String) -> String:
	var parts: PackedStringArray = dependency.split("::")

	for index in range(parts.size() - 1, -1, -1):
		if parts[index].begins_with("res://"):
			return parts[index]

	return dependency






func _o90525fab() -> PackedStringArray:
	var pending: PackedStringArray = []

	for dependency in ResourceLoader.get_dependencies(_o7698adc0):
		var path: String = _odcf3ce53(dependency)

		if not ResourceLoader.has_cached(path):
			pending.append(path)

	return pending


func _o98ff05a5() -> void :
	var fraction: float = _o12eac2d5()
	var frames: Array[int] = _o614f624c()
	var pending: PackedStringArray = _o90525fab()

	Log.error("Game scene still loading after %.1fs (%.0f%%, %d / %d shaders warmed); returning to the menu."
		%[elapsed_seconds(), fraction * 100.0, warm_up_cursor, _o7eab20d8.size()], "Loading")

	Log.error("  frames since entry: %d processed / %d drawn" % [frames[0], frames[1]], "Loading")

	Log.error("  unresolved dependencies: %d of %d -- %s" % [pending.size(), 
		ResourceLoader.get_dependencies(_o7698adc0).size(), ", ".join(pending.slice(0, 10))], "Loading")

	CrashReporter._od6174743("loading", "threaded_load_stalled", {
		"elapsed": elapsed_seconds(), 
		"progress": fraction, 
		"shaders_warmed": warm_up_cursor, 
		"frames_processed": frames[0], 
		"frames_drawn": frames[1], 
		"unresolved": ", ".join(pending.slice(0, 10))
	})

	close("loadfailed")


func _process(_delta: float) -> void :
	process_shader_warm_up()

	_ofe9abaed = ResourceLoader.load_threaded_get_status(_o7698adc0, _o548862c4)



	if not reassured and elapsed_seconds() >= _o77e74cf7:
		reassured = true

		progress.text = tr("GAME_IS_LOADING_SLOW")

	if _ofe9abaed == ResourceLoader.THREAD_LOAD_LOADED:
		var scene: PackedScene = ResourceLoader.load_threaded_get(_o7698adc0)

		if scene == null:
			Log.error("load_threaded_get(%s) returned null after reporting LOADED; returning to the menu." % _o7698adc0, "Loading")

			return close("loadfailed")



		CrashReporter.set_boot_phase("game_scene_swap", true)

		get_tree().change_scene_to_packed(scene)

		return

	if _ofe9abaed == ResourceLoader.THREAD_LOAD_IN_PROGRESS:




		RenderingServer.force_sync()




		_o5432232a()

		if elapsed_seconds() >= _o7bacf0a4:
			return _o98ff05a5()

		return



	Log.error("Game scene failed to load (status " + str(_ofe9abaed) + "); returning to the menu.", "Loading")

	close("loadfailed")
