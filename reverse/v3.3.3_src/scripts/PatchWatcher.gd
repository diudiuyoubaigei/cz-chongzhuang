extends Node











var _off149fc0: bool = false


var polling: bool = false


var busy: bool = false


var timer: Timer






const _o46b6d901: float = 120.0


const _o6143e246: float = 30.0



const _o77377aec: int = 12






signal update_ready






func _ready() -> void :
	timer = Timer.new()
	timer.one_shot = false
	timer.wait_time = _o6143e246
	timer.timeout.connect(_o20122163)

	add_child(timer)

	timer.start()



func _o20122163() -> void :
	if _off149fc0:
		timer.stop()
		return

	if not _oac3cb4d3():

		polling = false

		if timer.wait_time != _o6143e246:
			timer.wait_time = _o6143e246
			timer.start()

		return


	if not polling:
		polling = true
		timer.wait_time = _o46b6d901
		timer.start()

	_ocddd9627()


func _oac3cb4d3() -> bool:
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return false

	return Modules.Network.HUB_ENABLED and not Modules.Network.BYPASS_UPDATER




func _od92e6b89() -> String:
	var persisted: String = Modules.Network.get("PATCH_URL_BASE", "")

	if not persisted.is_empty():
		return persisted

	var api: String = Modules.Network.SERVER_API_ENDPOINT

	if api.is_empty():
		return ""

	return api.trim_suffix("/") + "/api/v1/patches"


func _ocddd9627() -> void :
	if busy:
		return

	var base: String = _od92e6b89()

	if base.is_empty():
		return

	var major: String = Modules.Network.GAME_VERSION

	if major.is_empty():
		return

	busy = true

	var url: String = base + "/" + major + "/manifest.json"
	var request: HTTPRequest = HTTPRequest.new()

	request.use_threads = true

	add_child(request)

	request.request_completed.connect(_obddc30cd.bind(request))

	if request.request(url) != OK:
		Log.error("Failed to start background patch manifest check.", "PatchWatcher")
		request.queue_free()
		busy = false



func _obddc30cd(result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray, request: HTTPRequest) -> void :
	request.queue_free()

	if result != HTTPRequest.RESULT_SUCCESS or response_code != 200:
		busy = false
		return

	var parsed = JSON.parse_string(body.get_string_from_utf8())

	if typeof(parsed) != TYPE_DICTIONARY:
		busy = false
		return

	if not _o08dcadc0(parsed):
		busy = false





func _o08dcadc0(manifest: Dictionary) -> bool:


	var patch: Dictionary = PatchManifest.select(manifest, _oa74c896d(), Platform._o410ec2bc)

	if patch.is_empty():
		return false

	var file_name: String = patch.get("file", "")
	var url: String = patch.get("url", "")
	var sha256: String = patch.get("sha256", "")

	if file_name.is_empty() or url.is_empty():
		return false



	var app_build: int = _oa74c896d()

	if not patch.has("baseline_build") or int(patch.get("baseline_build")) <= 0 or int(patch.get("baseline_build")) != app_build:
		return false


	var dest: String = "user://patches".path_join(file_name)

	if FileAccess.file_exists(dest) and FileAccess.get_sha256(dest) == sha256:
		return false





	var incoming_dir: String = "user://patches/incoming".path_join(str(OS.get_process_id()))
	DirAccess.make_dir_recursive_absolute(incoming_dir)

	var tmp: String = incoming_dir.path_join(file_name)
	var request: HTTPRequest = HTTPRequest.new()
	request.use_threads = true

	add_child(request)

	request.download_file = tmp
	request.request_completed.connect(_o08946ea6.bind(request, tmp, patch))

	if request.request(url) != OK:
		Log.error("Failed to start background patch download.", "PatchWatcher")
		request.queue_free()
		return false

	return true





func _o08946ea6(result: int, response_code: int, _headers: PackedStringArray, _body: PackedByteArray, request: HTTPRequest, tmp: String, patch: Dictionary) -> void :
	request.queue_free()
	busy = false

	if result != HTTPRequest.RESULT_SUCCESS or response_code != 200:
		Log.error("Background patch download failed (result " + str(result) + ", code " + str(response_code) + ").", "PatchWatcher")
		_oc526e9b1(tmp)
		return


	if FileAccess.get_sha256(tmp) != patch.get("sha256", ""):
		Log.error("Background patch hash mismatch; discarding.", "PatchWatcher")
		_oc526e9b1(tmp)
		return

	var file_name: String = patch.get("file", "")
	var dest: String = "user://patches".path_join(file_name)







	var lock_held: bool = await _o7dc5a927()
	var staged: bool = _o6dae2e60(tmp, dest, patch)
	if lock_held:
		ProjectSettings.release_patches_lock()

	_oc526e9b1(tmp)

	if not staged:
		return

	_off149fc0 = true
	timer.stop()

	Log.info("Background patch " + file_name + " staged; startup will apply it before the menu.", "PatchWatcher")

	_od55b9ccd()
	update_ready.emit()







func _o6dae2e60(tmp: String, dest: String, patch: Dictionary) -> bool:


	var sig: FileAccess = FileAccess.open(dest + ".sig", FileAccess.WRITE)

	if sig == null:
		Log.error("Could not write background patch signature; keeping the current patch.", "PatchWatcher")
		return false

	sig.store_buffer(Marshalls.base64_to_raw(patch.get("signature", "")))
	sig.close()



	if DirAccess.rename_absolute(tmp, dest) != OK:
		Log.error("Could not stage background patch pack; keeping the current patch.", "PatchWatcher")
		DirAccess.remove_absolute(dest + ".sig")
		return false











	var build_marker: FileAccess = FileAccess.open("user://patches/.staged_build", FileAccess.WRITE)

	if build_marker != null:
		build_marker.store_string(str(_oa74c896d()))
		build_marker.close()

	return true







func _o7dc5a927() -> bool:
	for attempt in range(25):
		if ProjectSettings.try_acquire_patches_lock():
			return true
		await get_tree().create_timer(0.05).timeout

	Log.warning("Could not acquire the user://patches lock (held by another client?); proceeding without it.", "PatchWatcher")
	return false





func _oc526e9b1(tmp: String) -> void :
	DirAccess.remove_absolute(tmp)
	DirAccess.remove_absolute(tmp.get_base_dir())



func _od55b9ccd() -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	game.interface.handle_banner(tr("PATCH_UPDATE_READY_BANNER"), "gold", _o77377aec)
	game.interface.chatbox._o469bd163({
		"source": "SERVER", 
		"message": tr("PATCH_UPDATE_READY_CHAT"), 
		"colour": "gold", 
		"chat_type": Modules.ChatType.Game, 
		"target": ""
	})


func _oa74c896d() -> int:
	return int(Modules.Network.BUILD_NUMBER)
