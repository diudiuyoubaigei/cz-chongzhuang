extends Node






















var install_id: String = ""


var _o4fdd10c4: String = ""


var upload_queue: Array[String] = []


var uploaded_count: int = 0
var _ocfff99aa: int = 0


var backoff_seconds: float = _oba21d3eb
var pending_retry_after: float = -1.0


var running: bool = false


var uuid_regex: RegEx


var active_context: Dictionary = {}
var active_breadcrumbs: Array[Dictionary] = []


var reporter_status: Dictionary = {}


var upload_enabled: bool = true










var enabled: bool = true



var _of9dcad6a: bool = false


var _oeb7d560c: int = 0



var owns_session_lock: bool = false


var _odb31674f: Timer







enum Outcome{SUCCESS, PERMANENT, TRANSIENT, INVALID_ACK}



const _o05388f0a: String = "user://crash_reports"




const _o894007fd: String = "active-"



const _o6f501a77: String = "pending"


const _o988edad3: String = "invalid"



const _o13d52be5: String = "status-"



const _o72627ab8: String = "user://crash_reports/status-archive.json"


const _oe89ba47b: String = "user://crash_reports/status.json"




const _ob695de29: String = "session-"



const _o236fd22f: String = ".claim-"



const _o5263d72a: String = "invalid_ack_count"
const _oef9709d2: String = "quarantine_fail_count"


const _o204934da: String = "user://crash_reports/install_id"


const _o251f122f: String = ".complete"


const _o62927476: String = "native.json"


const _of6ce812c: String = "context.json"


const _o85027bdb: String = "breadcrumbs.jsonl"


const _of9572f55: String = "script_backtrace.txt"


const _oa6ad8477: String = "crash.dmp"


const CRASH_SCHEMA: int = 1


const _o86769837: String = "/api/v1/client-crashes/"


const ARTIFACT_MAX_BYTES: int = 16 * 1024 * 1024


const NATIVE_METADATA_MAX_BYTES: int = 16 * 1024
const CONTEXT_MAX_BYTES: int = 32 * 1024
const BREADCRUMBS_MAX_BYTES: int = 32 * 1024
const SCRIPT_BACKTRACE_MAX_BYTES: int = 16 * 1024
const _o6a24dc98: int = 16 * 1024
const _od2568bb2: int = 128 * 1024
const _o3e8045d1: int = 2 * 1024
const _o17ef4e4c: int = 512



const _obc2dbd53: int = 20
const _ob7e12e2b: int = 64 * 1024 * 1024


const _o067b77ac: int = 20
const _o7b08d650: int = 64 * 1024 * 1024
const _o4eab857b: int = 5
const _obadacaa0: int = 20
const _o29d1bef5: int = 7 * 24 * 60 * 60



const _o36a468e3: Array[String] = [
	"unclean_exit_count", "dropped_reports", "migrated_temp_reports", "pruned_incomplete_reports"
]




const _od45b89eb: int = 30 * 24 * 60 * 60


const _o36106c4d: int = 200


const _o6b29044b: float = 2.0



const _o51e689a9: int = 64


const _o38f0ecd6: Array[String] = [
	"boot_phase", "network_phase", "release_channel", "minor_version", "build_number", "patch"
]
const _o4b0c8819: Array[String] = [
	"major", "revision", "file", "sha256", "baseline_build", "mount_source", "boot_pending"
]
const _oc4a8f458: Array[String] = [
	"lifecycle", 
	"scene", 
	"patch", 
	"updater", 
	"resource", 
	"network", 
	"packet", 
	"authentication", 
	"renderer", 
	"window", 
	"error_boundary"
]
const _oae2329a3: Array[String] = [
	"engine_start", 
	"patch_boot_mount", 
	"autoload_start", 
	"splash", 
	"updater_manifest", 
	"updater_download", 
	"updater_verify", 
	"updater_runtime_mount", 
	"updater_runtime_refresh", 
	"menu_loading", 
	"menu_ready", 
	"authenticating", 
	"world_connecting", 
	"world_loading", 
	"in_game", 
	"logout", 
	"shutdown"
]
const _oe4320128: Array[String] = [
	"token", 
	"password", 
	"secret", 
	"authorization", 
	"credential", 
	"cookie", 
	"email", 
	"chat", 
	"message", 
	"content", 
	"payload", 
	"raw", 
	"key", 
	"iv"
]


const _o395a5518: Array[String] = ["crash", "hang"]
const _o4e6c1811: Array[String] = ["seh", "watchdog"]
const _o2654c6a2: Array[String] = ["x86_64", "x86_32", "arm64", "arm32"]
const _ob7f0fe3f: Array[String] = ["written", "failed", "oversize"]


const _o42ab3ba9: String = "crash"
const _o584a3cf6: String = "seh"


const _ob2f2f27f: String = "minidump"
const _o2ebcf586: String = "none"


const _o5bdc555c: float = 8.0


const _oa500cf85: float = 30.0


const _oba21d3eb: float = 5.0
const _oa87a197d: float = 900.0
const _o52adb938: int = 4



const _oe05400ad: int = 5
const _o18275291: int = 10


const _o7982ea25: String = "CrashReporter"






func _ready() -> void :


	uuid_regex = RegEx.new()
	uuid_regex.compile("^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$")


	enabled = OS.get_name() == "Windows"

	if not enabled:
		return


	_oeb7d560c = OS.get_process_id()


	_o92d45434()
	_oa6b8d95d()


	install_id = _oefdfc131()


	_o4fdd10c4 = str(ClientEnvironment.get_value(ClientEnvironment._o5a84fe93, ""))
	upload_enabled = bool(ClientEnvironment.get_value(ClientEnvironment._o43c085cc, true))


	if OS.has_feature("editor") and not bool(ClientEnvironment.get_value(ClientEnvironment._oe6d1473e, false)):
		upload_enabled = false



	_o8774e224()
	_o18867612()



	_oca16246a()
	_o4f80d0b8()
	_o0b6c82a0()
	_o39901bf6()

	_o5a1d62ff()
	_odb31674f = Timer.new()
	_odb31674f.wait_time = _o6b29044b
	_odb31674f.autostart = true
	_odb31674f.timeout.connect(flush_active_state)
	add_child(_odb31674f)
	flush_active_state()

	update_reporter_status(
		{
			"reporter_version": 2, 
			"run_started_at": active_context.run_started_at, 
			"upload_enabled": upload_enabled, 
			"last_start_status": "ready"
		}
	)


	_o40672f33()




func _oa9158162() -> String:
	return _o894007fd + str(_oeb7d560c)


func _o9b10ec8c() -> String:
	return _o05388f0a.path_join(_oa9158162())


func _o706584ca() -> String:
	return _o9b10ec8c().path_join(_of6ce812c)


func _of73a0785() -> String:
	return _o9b10ec8c().path_join(_o85027bdb)


func _odb6f9076(pid: int) -> String:
	return _o05388f0a.path_join(_ob695de29 + str(pid) + ".lock")


func _o5ca69446(pid: int) -> String:
	return _o05388f0a.path_join(_o13d52be5 + str(pid) + ".json")



func _of7fc8869(file_name: String, prefix: String, suffix: String) -> int:
	if not file_name.begins_with(prefix) or not file_name.ends_with(suffix):
		return -1

	var middle: String = file_name.substr(prefix.length(), file_name.length() - prefix.length() - suffix.length())

	if middle.is_empty() or not middle.is_valid_int():
		return -1

	return middle.to_int()








func _oca16246a() -> void :
	var dir: DirAccess = DirAccess.open(_o05388f0a)

	if dir == null:
		return

	var lock_names: Array[String] = []

	dir.list_dir_begin()
	var entry: String = dir.get_next()

	while not entry.is_empty():
		if not dir.current_is_dir() and _of7fc8869(entry, _ob695de29, ".lock") >= 0:
			lock_names.append(entry)

		entry = dir.get_next()

	dir.list_dir_end()

	for lock_name in lock_names:
		var pid: int = _of7fc8869(lock_name, _ob695de29, ".lock")

		if pid == _oeb7d560c:
			continue

		var lock_path: String = _o05388f0a.path_join(lock_name)


		if not FileAccess.file_exists(lock_path):
			continue

		if DirAccess.remove_absolute(lock_path) != OK:
			continue

		_o2d7b7cc8(pid)




func _o2d7b7cc8(pid: int) -> void :
	var archive: Dictionary = _o23bee924()
	var source_status: Variant = _oc49d7546(_o5ca69446(pid), CONTEXT_MAX_BYTES)

	if typeof(source_status) == TYPE_DICTIONARY:
		merge_status(archive, source_status)



	if not _o19282676(pid):
		archive["unclean_exit_count"] = int(archive.get("unclean_exit_count", 0)) + 1
		archive["last_unclean_exit_at"] = current_utc_iso8601()
		_of9dcad6a = true

	archive["schema"] = 1
	archive["updated_at"] = current_utc_iso8601()
	_o75f35049(archive)

	_oab1a884d(pid)
	_o2c3ade83(pid)
	_o879963e9(_o05388f0a.path_join(_o6f501a77), pid)


func _o19282676(pid: int) -> bool:
	return (
		_o6fa88acc(_o05388f0a.path_join(_o6f501a77), pid)
		or _o6fa88acc(_o05388f0a.path_join(_o988edad3), pid)
	)


func _o6fa88acc(root: String, pid: int) -> bool:
	var dir: DirAccess = DirAccess.open(root)

	if dir == null:
		return false

	dir.list_dir_begin()
	var entry: String = dir.get_next()

	while not entry.is_empty():
		if dir.current_is_dir():
			var native: Variant = _oc49d7546(
				root.path_join(entry).path_join(_o62927476), NATIVE_METADATA_MAX_BYTES
			)

			if typeof(native) == TYPE_DICTIONARY and int(native.get("process_id", -1)) == pid:
				dir.list_dir_end()
				return true

		entry = dir.get_next()

	dir.list_dir_end()
	return false



func _o879963e9(pending_root: String, pid: int) -> void :
	var dir: DirAccess = DirAccess.open(pending_root)

	if dir == null:
		return

	var suffix: String = _o236fd22f + str(pid)
	var claims: Array[String] = []

	dir.list_dir_begin()
	var entry: String = dir.get_next()

	while not entry.is_empty():
		if dir.current_is_dir() and entry.ends_with(suffix):
			claims.append(entry)

		entry = dir.get_next()

	dir.list_dir_end()

	for claim_name in claims:
		var uuid: String = claim_name.substr(0, claim_name.length() - suffix.length())

		if not _o39f3ed15(uuid):
			continue

		var restored: String = pending_root.path_join(uuid)

		if not DirAccess.dir_exists_absolute(restored):
			DirAccess.rename_absolute(pending_root.path_join(claim_name), restored)


func _oab1a884d(pid: int) -> void :
	for suffix in ["", ".bak", ".tmp"]:
		var path: String = _o5ca69446(pid) + suffix

		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(path)



func _o2c3ade83(pid: int) -> void :
	var dir_name: String = _o894007fd + str(pid)

	remove_report_dir(_o05388f0a.path_join(dir_name))

	if OS.get_name() == "Windows":
		var temp_root: String = _of04974ab()

		if not temp_root.is_empty():
			remove_report_dir(temp_root.path_join(dir_name))



func _o4f80d0b8() -> void :
	var dir: DirAccess = DirAccess.open(_o05388f0a)

	if dir == null:
		return

	var cutoff: int = int(Time.get_unix_time_from_system()) - _od45b89eb
	var stale_dirs: Array[String] = []
	var stale_files: Array[String] = []

	dir.list_dir_begin()
	var entry: String = dir.get_next()

	while not entry.is_empty():
		if dir.current_is_dir():
			var dir_pid: int = _of7fc8869(entry, _o894007fd, "")

			if dir_pid >= 0 and dir_pid != _oeb7d560c:
				var path: String = _o05388f0a.path_join(entry)

				if report_modified_time(path) < cutoff:
					stale_dirs.append(path)
		else:
			var file_pid: int = _of7fc8869(entry, _o13d52be5, ".json")

			if file_pid >= 0 and file_pid != _oeb7d560c:
				var path: String = _o05388f0a.path_join(entry)

				if int(FileAccess.get_modified_time(path)) < cutoff:
					stale_files.append(path)

		entry = dir.get_next()

	dir.list_dir_end()

	for path in stale_dirs:
		remove_report_dir(path)

	for path in stale_files:
		DirAccess.remove_absolute(path)






func _o0b6c82a0(lock_path: String = _odb6f9076(_oeb7d560c)) -> void :
	if FileAccess.file_exists(lock_path):
		owns_session_lock = false
		return

	var file: FileAccess = FileAccess.open(lock_path, FileAccess.WRITE)

	if file != null:
		file.store_string(str(_oeb7d560c))
		file.flush()
		file.close()
		owns_session_lock = true



func _o90dca319() -> void :
	if not owns_session_lock:
		return

	var path: String = _odb6f9076(_oeb7d560c)

	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)


func _o40672f33() -> void :
	await get_tree().create_timer(_o5bdc555c).timeout

	if not upload_enabled:
		update_reporter_status({"last_upload_status": "disabled"})
		return

	_ob82ae0ad()




func _ob82ae0ad() -> void :
	if running:
		return

	running = true

	_o39901bf6()
	build_queue()
	update_reporter_status(
		{"last_scan_at": current_utc_iso8601(), "pending_count": upload_queue.size()}
	)

	if not upload_queue.is_empty():
		Log.info("Found %d pending crash report(s) to upload." % upload_queue.size(), _o7982ea25)
		await _o2a6dd3e3()

	running = false
	update_reporter_status({"pending_count": count_completed_reports()})


func build_queue() -> void :
	upload_queue.clear()

	var pending_root: String = _o05388f0a.path_join(_o6f501a77)
	var dir: DirAccess = DirAccess.open(pending_root)

	if dir == null:
		return




	var entries: Array = []

	dir.list_dir_begin()

	var entry: String = dir.get_next()

	while not entry.is_empty():
		if dir.current_is_dir() and _o39f3ed15(entry):
			var report_path: String = pending_root.path_join(entry)
			var marker: String = report_path.path_join(_o251f122f)


			if FileAccess.file_exists(marker):
				entries.append({"path": report_path, "mtime": FileAccess.get_modified_time(marker)})

		entry = dir.get_next()

	dir.list_dir_end()


	entries.sort_custom( func(a, b): return a.mtime < b.mtime)

	for item in entries:
		upload_queue.append(item.path)

	if not entries.is_empty():
		var newest: Dictionary = entries[entries.size() - 1]
		update_reporter_status(
			{
				"last_capture_detected_at":
				Time.get_datetime_string_from_unix_time(int(newest.mtime)) + "Z", 
				"last_capture_report_id": String(newest.path).get_file()
			}
		)



func _o2a6dd3e3() -> void :
	var endpoint: String = _o3c95766e()


	if endpoint.is_empty():
		Log.notice(
			"No API endpoint resolved; deferring crash uploads to a later launch.", _o7982ea25
		)
		update_reporter_status(
			{"last_upload_status": "deferred", "last_error": "endpoint-unavailable"}
		)
		return

	while not upload_queue.is_empty():

		if (
			uploaded_count >= _obc2dbd53
			or _ocfff99aa >= _ob7e12e2b
		):
			Log.notice(
				"Crash-upload session cap reached; %d report(s) deferred." % upload_queue.size(), 
				_o7982ea25
			)
			return

		var original: String = upload_queue[0]

		upload_queue.remove_at(0)




		var dir: String = _of908bfb1(original)

		if dir.is_empty():
			continue

		var report: Dictionary = _o393a5085(dir)
		var report_id: String = _o7cf0ed62(dir.get_file())


		if report.is_empty():
			Log.warning("Quarantining unreadable crash report %s." % report_id, _o7982ea25)
			quarantine_or_expire(dir, "invalid-metadata")
			continue

		var outcome: Outcome = await _ob3dc4561(endpoint, report)

		if outcome == Outcome.SUCCESS:
			uploaded_count += 1
			_ocfff99aa += int(report.artifact_size)
			if not remove_report_dir(dir):


				update_reporter_status(
					{
						"last_upload_status": "acknowledged-cleanup-failed", 
						"last_error": "Could not remove acknowledged report " + report_id
					}
				)
			continue

		if outcome == Outcome.PERMANENT:
			quarantine_or_expire(dir, "server-rejected")
			continue




		if outcome == Outcome.INVALID_ACK:
			var invalid_acks: int = _o58082629(dir, _o5263d72a)

			if invalid_acks > _oe05400ad:
				Log.warning(
					(
						"Crash report %s unacknowledged after %d attempts; quarantining."
						%[report_id, invalid_acks]
					), 
					_o7982ea25
				)
				quarantine_or_expire(dir, "invalid-acknowledgement")
			else:

				release_claim(dir)
				update_reporter_status(
					{
						"last_upload_status": "invalid-acknowledgement", 
						"invalid_ack_attempts": invalid_acks
					}
				)

			continue



		release_claim(dir)
		Log.notice(
			(
				"Crash-upload retries exhausted this session; %d report(s) deferred."
				%(upload_queue.size() + 1)
			), 
			_o7982ea25
		)
		update_reporter_status({"last_upload_status": "retries-exhausted"})
		return






func _of908bfb1(dir: String) -> String:
	var claimed: String = dir + _o236fd22f + str(_oeb7d560c)

	if DirAccess.rename_absolute(dir, claimed) != OK:
		return ""

	return claimed



func release_claim(claimed: String) -> String:
	var suffix: String = _o236fd22f + str(_oeb7d560c)
	var original: String = claimed.substr(0, claimed.length() - suffix.length())

	if DirAccess.rename_absolute(claimed, original) != OK:
		return ""

	return original


func _o7cf0ed62(dir_name: String) -> String:
	var claim_position: int = dir_name.find(_o236fd22f)

	return dir_name.substr(0, claim_position) if claim_position != -1 else dir_name






func _ob3dc4561(endpoint: String, report: Dictionary) -> Outcome:

	backoff_seconds = _oba21d3eb
	pending_retry_after = -1.0


	for attempt in range(_o52adb938 + 1):
		var outcome: Outcome = await _o979e595e(endpoint, report)

		if outcome != Outcome.TRANSIENT:
			return outcome


		if attempt < _o52adb938:
			await get_tree().create_timer(_oe359bef4()).timeout


	return Outcome.TRANSIENT


func _o979e595e(endpoint: String, report: Dictionary) -> Outcome:
	var uuid: String = report.uuid
	var has_artifact: bool = report.artifact_format == _ob2f2f27f


	var metadata_json: String = _o76cf13ce(uuid, report)

	if metadata_json.to_utf8_buffer().size() > _od2568bb2:
		Log.error("Crash metadata exceeded the local request ceiling for %s." % uuid, _o7982ea25)
		update_reporter_status(
			{
				"last_upload_status": "invalid-local-metadata", 
				"last_error": "metadata-too-large", 
				"last_report_id": uuid
			}
		)
		return Outcome.PERMANENT


	var boundary: String = _o0bf12a98()
	var body: PackedByteArray = _oc679268e(
		boundary, metadata_json, report.artifact_bytes, has_artifact
	)
	var headers: PackedStringArray = _o825fd8e3(boundary, report.artifact_sha, has_artifact)
	var url: String = endpoint + _o86769837 + uuid

	var request: HTTPRequest = HTTPRequest.new()

	request.use_threads = true
	request.timeout = _oa500cf85

	add_child(request)


	if request.request_raw(url, headers, HTTPClient.METHOD_PUT, body) != OK:
		Log.warning("Could not start crash upload for %s." % uuid, _o7982ea25)
		update_reporter_status(
			{
				"last_upload_attempt_at": current_utc_iso8601(), 
				"last_upload_status": "request-start-failed", 
				"last_report_id": uuid
			}
		)
		request.queue_free()
		return Outcome.TRANSIENT

	var response: Array = await request.request_completed

	request.queue_free()

	return _o258a4426(response[0], response[1], response[2], response[3], uuid)



func _o258a4426(
	result: int, code: int, headers: PackedStringArray, body: PackedByteArray, uuid: String
) -> Outcome:
	update_reporter_status(
		{
			"last_upload_attempt_at": current_utc_iso8601(), 
			"last_http_status": code, 
			"last_report_id": uuid
		}
	)


	if result != HTTPRequest.RESULT_SUCCESS:
		Log.warning(
			"Crash upload transport failure (result %d) for %s." % [result, uuid], _o7982ea25
		)
		update_reporter_status(
			{"last_upload_status": "transport-failed", "last_error": "transport-result-%d" % result}
		)
		return Outcome.TRANSIENT




	if code >= 200 and code < 300:
		if _o8b544c9c(body, uuid):
			Log.info("Crash report %s accepted by the server." % uuid, _o7982ea25)
			update_reporter_status(
				{
					"last_upload_status": "acknowledged", 
					"last_upload_at": current_utc_iso8601(), 
					"last_error": ""
				}
			)
			return Outcome.SUCCESS

		Log.warning(
			"Crash upload for %s returned an invalid HTTP %d acknowledgement." % [uuid, code], 
			_o7982ea25
		)
		update_reporter_status(
			{
				"last_upload_status": "invalid-acknowledgement", 
				"last_error": "2xx-without-matching-ack"
			}
		)


		return Outcome.INVALID_ACK


	if code == 429:
		pending_retry_after = _o55866a61(headers)
		Log.notice(
			"Crash upload rate limited; retrying %s after %d s." % [uuid, int(pending_retry_after)], 
			_o7982ea25
		)
		update_reporter_status(
			{"last_upload_status": "rate-limited", "next_retry_seconds": int(pending_retry_after)}
		)
		return Outcome.TRANSIENT



	if code == 400 or code == 409 or code == 413 or code == 415:
		Log.error("Crash report %s permanently rejected (HTTP %d)." % [uuid, code], _o7982ea25)
		update_reporter_status(
			{"last_upload_status": "permanently-rejected", "last_error": "http-%d" % code}
		)
		return Outcome.PERMANENT


	Log.warning("Crash upload for %s returned HTTP %d; will retry." % [uuid, code], _o7982ea25)
	update_reporter_status({"last_upload_status": "http-failed", "last_error": "http-%d" % code})
	return Outcome.TRANSIENT


func _o8b544c9c(body: PackedByteArray, uuid: String) -> bool:
	if body.is_empty() or body.size() > _o6a24dc98:
		return false

	var parsed: Variant = JSON.parse_string(body.get_string_from_utf8())

	if typeof(parsed) != TYPE_DICTIONARY:
		return false

	if String(parsed.get("reportId", "")).to_lower() != uuid:
		return false

	var accepted: Variant = parsed.get("accepted", false)
	var is_duplicate: Variant = parsed.get("duplicate", false)

	if typeof(accepted) != TYPE_BOOL or typeof(is_duplicate) != TYPE_BOOL:
		return false

	return bool(accepted) or bool(is_duplicate)



func _oe359bef4() -> float:
	if pending_retry_after >= 0.0:
		var directed: float = pending_retry_after
		pending_retry_after = -1.0
		return directed

	var base: float = minf(backoff_seconds, _oa87a197d)

	backoff_seconds = minf(backoff_seconds * 2.0, _oa87a197d)


	return base + randf() * (base * 0.25)


func _o55866a61(headers: PackedStringArray) -> float:
	for header in headers:
		if header.to_lower().begins_with("retry-after:"):
			var value: String = header.substr(header.find(":") + 1).strip_edges()

			if value.is_valid_int():
				return float(value.to_int())

	return _oba21d3eb



func _o3c95766e() -> String:
	var endpoint: String = ""

	if Modules != null and Modules.Network.has("SERVER_API_ENDPOINT"):
		endpoint = String(Modules.Network.SERVER_API_ENDPOINT)

	if endpoint.is_empty():
		endpoint = _o4fdd10c4

	return endpoint.strip_edges().trim_suffix("/")



func _o9781aaa8() -> String:
	if Network == null:
		return ""

	return Network.game_access_token





func _o76cf13ce(uuid: String, report: Dictionary) -> String:
	var native: Dictionary = report.native
	var context: Dictionary = report.context

	var metadata: Dictionary = {
		"report_id": uuid, 
		"schema": CRASH_SCHEMA, 
		"report_kind": String(native.get("report_kind", _o42ab3ba9)), 
		"capture_source": String(native.get("capture_source", _o584a3cf6)), 
		"artifact_format": report.artifact_format, 
		"occurred_at": String(native.get("occurred_at", current_utc_iso8601())), 
		"platform": String(context.get("platform", OS.get_name())), 
		"architecture": resolve_architecture(native, context), 
		"os_version": String(context.get("os_version", OS.get_version())), 
		"game_version": String(context.get("game_version", "")), 
		"build_number": int(context.get("build_number", 0)), 
		"release_channel": String(context.get("release_channel", "")), 
		"engine_version": String(native.get("engine_version", context.get("engine_version", ""))), 
		"engine_commit": String(native.get("engine_commit", "")), 
		"boot_phase": String(context.get("boot_phase", "")), 
		"scene": String(context.get("scene", "")), 
		"reported_player_name": String(context.get("player_display_name", "")), 
		"reported_position": String(context.get("player_position", "")), 
		"reported_world": int(context.get("player_world", 0)), 
		"exception_code": String(native.get("exception_code", "")), 
		"exception_address": String(native.get("exception_address", "")), 
		"native_metadata": native, 
		"client_context": context, 
		"breadcrumbs": report.breadcrumbs
	}


	if native.has("thread_id"):
		metadata["thread_id"] = int(native.thread_id)


	if context.has("patch") and typeof(context.patch) == TYPE_DICTIONARY:
		metadata["patch"] = context.patch


	if not String(report.script_backtrace).is_empty():
		metadata["script_backtrace"] = report.script_backtrace

	var encoded: String = JSON.stringify(metadata)



	while (
		encoded.to_utf8_buffer().size() > _od2568bb2 and not metadata.breadcrumbs.is_empty()
	):
		metadata.breadcrumbs.remove_at(0)
		encoded = JSON.stringify(metadata)

	if encoded.to_utf8_buffer().size() > _od2568bb2:
		metadata.erase("script_backtrace")
		encoded = JSON.stringify(metadata)

	if encoded.to_utf8_buffer().size() > _od2568bb2:
		metadata["client_context"] = {}
		encoded = JSON.stringify(metadata)

	return encoded



func resolve_architecture(native: Dictionary, context: Dictionary) -> String:
	if native.has("architecture"):
		return String(native.architecture)

	if context.has("architecture"):
		return String(context.architecture)

	if OS.has_feature("arm64"):
		return "arm64"

	if OS.has_feature("x86_64"):
		return "x86_64"

	if OS.has_feature("arm32"):
		return "arm32"

	if OS.has_feature("x86_32"):
		return "x86_32"

	return ""



func _oc679268e(
	boundary: String, metadata_json: String, artifact_bytes: PackedByteArray, has_artifact: bool
) -> PackedByteArray:
	var body: PackedByteArray = PackedByteArray()
	var delimiter: String = "--" + boundary + "\r\n"


	body.append_array(delimiter.to_utf8_buffer())
	body.append_array("Content-Disposition: form-data; name=\"metadata\"\r\n".to_utf8_buffer())
	body.append_array("Content-Type: application/json\r\n\r\n".to_utf8_buffer())
	body.append_array(metadata_json.to_utf8_buffer())
	body.append_array("\r\n".to_utf8_buffer())


	if has_artifact:
		body.append_array(delimiter.to_utf8_buffer())
		body.append_array(
			(
				(
					"Content-Disposition: form-data; name=\"artifact\"; filename=\""
					+ _oa6ad8477
					+ "\"\r\n"
				)
				.to_utf8_buffer()
			)
		)
		body.append_array("Content-Type: application/octet-stream\r\n\r\n".to_utf8_buffer())
		body.append_array(artifact_bytes)
		body.append_array("\r\n".to_utf8_buffer())


	body.append_array(("--" + boundary + "--\r\n").to_utf8_buffer())

	return body



func _o825fd8e3(boundary: String, artifact_sha: String, has_artifact: bool) -> PackedStringArray:
	var headers: PackedStringArray = PackedStringArray()

	headers.append("Content-Type: multipart/form-data; boundary=" + boundary)
	headers.append("X-Crash-Install-Id: " + install_id)
	headers.append("X-Crash-Schema: " + str(CRASH_SCHEMA))

	if has_artifact:
		headers.append("X-Crash-Artifact-Sha256: " + artifact_sha)

	var token: String = _o9781aaa8()

	if not token.is_empty():
		headers.append("Authorization: Bearer " + token)

	return headers


func _o0bf12a98() -> String:
	return "----KaetramCrash" + Crypto.new().generate_random_bytes(16).hex_encode()





func _o393a5085(dir: String) -> Dictionary:

	var uuid: String = _o7cf0ed62(dir.get_file())


	var native: Variant = _oc49d7546(
		dir.path_join(_o62927476), NATIVE_METADATA_MAX_BYTES
	)

	if typeof(native) != TYPE_DICTIONARY or not _o25cbc352(native, uuid):
		return {}


	var context: Variant = _oc49d7546(dir.path_join(_of6ce812c), CONTEXT_MAX_BYTES)

	if typeof(context) != TYPE_DICTIONARY:
		context = {}
	else:
		context = _oc025bb3c(context)

	var breadcrumbs: Array = _o502a10cf(dir.path_join(_o85027bdb))
	var script_backtrace: String = _ode61ae51(
		dir.path_join(_of9572f55), SCRIPT_BACKTRACE_MAX_BYTES
	)



	var artifact_format: String = _o2ebcf586
	var artifact_bytes: PackedByteArray = PackedByteArray()
	var artifact_sha: String = ""
	var artifact_path: String = dir.path_join(_oa6ad8477)

	if String(native.dump_status) == "written" and FileAccess.file_exists(artifact_path):
		var artifact_size: int = _oc1ec5841(artifact_path, ARTIFACT_MAX_BYTES, 4)

		if artifact_size >= 4:
			var bytes: PackedByteArray = _o1cc96baf(
				artifact_path, ARTIFACT_MAX_BYTES, 4
			)

			if _o77cd684d(bytes):
				artifact_format = _ob2f2f27f
				artifact_bytes = bytes
				artifact_sha = _of0d637b3(bytes)
			else:
				Log.warning("Discarding malformed crash artifact for %s." % uuid, _o7982ea25)
		else:
			Log.warning("Discarding out-of-bounds crash artifact for %s." % uuid, _o7982ea25)



	if String(native.dump_status) == "written" and artifact_format != _ob2f2f27f:
		return {}

	return {
		"uuid": uuid, 
		"native": native, 
		"context": context, 
		"breadcrumbs": breadcrumbs, 
		"script_backtrace": script_backtrace, 
		"artifact_format": artifact_format, 
		"artifact_bytes": artifact_bytes, 
		"artifact_sha": artifact_sha, 
		"artifact_size": artifact_bytes.size()
	}


func _o502a10cf(path: String) -> Array:
	var entries: Array = []
	var file_size: int = _oc1ec5841(path, BREADCRUMBS_MAX_BYTES)

	if file_size < 0:
		return entries

	var file: FileAccess = FileAccess.open(path, FileAccess.READ)

	if file == null:
		return entries

	var bytes_read: int = 0

	while not file.eof_reached() and entries.size() < _o36106c4d:
		var line: String = file.get_line().strip_edges()
		var line_bytes: int = line.to_utf8_buffer().size()
		bytes_read += line_bytes + 1

		if bytes_read > BREADCRUMBS_MAX_BYTES:
			break

		if line.is_empty() or line_bytes > _o3e8045d1:
			continue

		var parsed: Variant = JSON.parse_string(line)

		if typeof(parsed) == TYPE_DICTIONARY:
			var safe: Dictionary = _o0aa0b7bb(parsed)

			if not safe.is_empty():
				entries.append(safe)

	file.close()

	return entries


func _oc025bb3c(context: Dictionary) -> Dictionary:
	var safe: Dictionary = {}
	var direct_keys: Array[String] = [
		"schema", 
		"run_started_at", 
		"game_version", 
		"build_number", 
		"minor_version", 
		"release_channel", 
		"engine_version", 
		"platform", 
		"architecture", 
		"os_version", 
		"renderer", 
		"graphics_adapter", 
		"boot_phase", 
		"scene", 
		"network_phase", 
		"dropped_reports", 
		"unclean_exit", 
		"player_display_name", 
		"player_position", 
		"player_world", 
		"node_count", 
		"orphan_node_count", 
		"object_count", 
		"resource_count", 
		"texture_memory_mb"
	]

	for key in direct_keys:
		if context.has(key):
			safe[key] = _oe01037e2(context[key])

	if context.has("patch") and typeof(context.patch) == TYPE_DICTIONARY:
		safe["patch"] = _oc35ce188(context.patch)

	return safe


func _o0aa0b7bb(entry: Dictionary) -> Dictionary:
	var category: String = String(entry.get("category", ""))
	var event: String = String(entry.get("event", ""))

	if category not in _oc4a8f458 or event.is_empty():
		return {}

	var safe: Dictionary = {
		"at": truncate_utf8(String(entry.get("at", "")), 40), 
		"uptime_ms": maxi(int(entry.get("uptime_ms", 0)), 0), 
		"category": category, 
		"event": truncate_utf8(event, 96), 
		"data": {}
	}

	if entry.has("data") and typeof(entry.data) == TYPE_DICTIONARY:
		safe["data"] = sanitize_breadcrumb_data(entry.data)

	if JSON.stringify(safe).to_utf8_buffer().size() > _o3e8045d1:
		safe["data"] = {}

	return safe


func _o25cbc352(native: Dictionary, uuid: String) -> bool:
	if int(native.get("schema", 0)) != CRASH_SCHEMA:
		return false

	if String(native.get("report_id", "")).to_lower() != uuid or not _o39f3ed15(uuid):
		return false

	var report_kind: String = String(native.get("report_kind", ""))
	var capture_source: String = String(native.get("capture_source", ""))
	var architecture: String = String(native.get("architecture", ""))
	var dump_status: String = String(native.get("dump_status", ""))

	if report_kind not in _o395a5518 or capture_source not in _o4e6c1811:
		return false

	if architecture not in _o2654c6a2 or dump_status not in _ob7f0fe3f:
		return false

	if (report_kind == "hang") != (capture_source == "watchdog"):
		return false

	var occurred_at: String = String(native.get("occurred_at", ""))

	if occurred_at.is_empty() or occurred_at.length() > 40:
		return false



	for numeric_key in ["process_uptime_ms", "process_id", "thread_id"]:
		if not native.has(numeric_key) or not _o65b1d257(native[numeric_key]):
			return false

	for address_key in ["exception_code", "exception_address"]:
		var value: String = String(native.get(address_key, ""))

		if value.length() < 3 or value.length() > 20 or not value.begins_with("0x"):
			return false

	return true



func _o65b1d257(value: Variant) -> bool:
	if typeof(value) == TYPE_INT:
		return int(value) >= 0

	if typeof(value) == TYPE_FLOAT:
		var number: float = value

		return number >= 0.0 and number == floorf(number)

	return false


func _o77cd684d(bytes: PackedByteArray) -> bool:
	if bytes.size() < 4 or bytes.size() > ARTIFACT_MAX_BYTES:
		return false

	return bytes.slice(0, 4).get_string_from_ascii() == "MDMP"


func _of0d637b3(bytes: PackedByteArray) -> String:
	var context: HashingContext = HashingContext.new()

	context.start(HashingContext.HASH_SHA256)
	context.update(bytes)

	return context.finish().hex_encode()




func _o92d45434() -> void :
	DirAccess.make_dir_recursive_absolute(_o05388f0a.path_join(_o6f501a77))
	DirAccess.make_dir_recursive_absolute(_o05388f0a.path_join(_o988edad3))
	DirAccess.make_dir_recursive_absolute(_o9b10ec8c())




func quarantine_or_expire(dir: String, reason: String) -> void :
	if _of96b1a91(dir, reason):
		return

	var failures: int = _o58082629(dir, _oef9709d2)

	if failures > _o18275291 and remove_report_dir(dir):
		update_reporter_status(
			{
				"last_upload_status": "quarantine-failed-deleted", 
				"last_error": "Deleted repeatedly-unquarantinable " + dir.get_file()
			}
		)
		return

	update_reporter_status(
		{
			"last_upload_status": "quarantine-failed", 
			"last_error": "Could not quarantine " + dir.get_file()
		}
	)


func _o356b9476(dir: String, filename: String) -> int:
	var value: String = _ode61ae51(dir.path_join(filename), 32).strip_edges()

	return maxi(value.to_int(), 0) if value.is_valid_int() else 0


func _o58082629(dir: String, filename: String) -> int:
	var next: int = _o356b9476(dir, filename) + 1
	var file: FileAccess = FileAccess.open(dir.path_join(filename), FileAccess.WRITE)

	if file != null:
		file.store_string(str(next))
		file.flush()
		file.close()

	return next



func _of96b1a91(dir: String, reason: String) -> bool:
	var invalid_root: String = _o05388f0a.path_join(_o988edad3)

	DirAccess.make_dir_recursive_absolute(invalid_root)


	var dest: String = invalid_root.path_join(_o7cf0ed62(dir.get_file()))


	if DirAccess.dir_exists_absolute(dest):
		dest += "-%d" % Time.get_unix_time_from_system()

	if DirAccess.rename_absolute(dir, dest) != OK:
		return false

	var reason_file: FileAccess = FileAccess.open(dest.path_join("reason.txt"), FileAccess.WRITE)

	if reason_file != null:
		reason_file.store_string(truncate_utf8(reason, _o17ef4e4c))
		reason_file.flush()
		reason_file.close()

	update_reporter_status(
		{
			"last_quarantine_at": current_utc_iso8601(), 
			"last_quarantine_reason": truncate_utf8(reason, 128), 
			"invalid_count": collect_report_directories(invalid_root, false).size()
		}
	)

	return true


func remove_report_dir(dir: String) -> bool:
	var handle: DirAccess = DirAccess.open(dir)

	if handle == null:
		return not DirAccess.dir_exists_absolute(dir)

	var success: bool = true

	handle.list_dir_begin()

	var entry: String = handle.get_next()

	while not entry.is_empty():
		if handle.current_is_dir():

			success = false
		elif DirAccess.remove_absolute(dir.path_join(entry)) != OK:
			success = false

		entry = handle.get_next()

	handle.list_dir_end()

	if success and DirAccess.remove_absolute(dir) != OK:
		success = false

	return success




func _of04974ab() -> String:
	var temp_root: String = OS.get_temp_dir().strip_edges()

	if temp_root.is_empty():
		temp_root = OS.get_environment("TEMP").strip_edges()

	if temp_root.is_empty():
		temp_root = OS.get_environment("TMP").strip_edges()

	if temp_root.is_empty():
		return ""

	return temp_root.path_join(OS.get_executable_path().get_file().get_basename() + "-crash-reports")


func _o8774e224() -> void :
	if OS.get_name() != "Windows":
		return

	var fallback_root: String = _of04974ab()

	if fallback_root.is_empty():
		return

	var source_root: String = fallback_root.path_join(_o6f501a77)
	var source: DirAccess = DirAccess.open(source_root)

	if source == null:
		return

	var destination_root: String = _o05388f0a.path_join(_o6f501a77)
	source.list_dir_begin()

	var entry: String = source.get_next()
	var migrated: int = 0

	while not entry.is_empty():
		if source.current_is_dir() and _o39f3ed15(entry):
			var source_report: String = source_root.path_join(entry)
			var destination_report: String = destination_root.path_join(entry)

			if FileAccess.file_exists(source_report.path_join(_o251f122f)):
				if DirAccess.dir_exists_absolute(destination_report):
					if (
						FileAccess.file_exists(destination_report.path_join(_o251f122f))
						and _ob05d97a9(source_report, destination_report)
					):
						remove_report_dir(source_report)
				elif DirAccess.rename_absolute(source_report, destination_report) == OK:
					migrated += 1
				elif _oe0df6bfc(source_report, destination_report):
					migrated += 1
					remove_report_dir(source_report)

		entry = source.get_next()

	source.list_dir_end()

	if migrated > 0:
		update_reporter_status(
			{
				"last_temp_migration_at": current_utc_iso8601(), 
				"migrated_temp_reports":
				int(reporter_status.get("migrated_temp_reports", 0)) + migrated
			}
		)


func _ob05d97a9(source: String, destination: String) -> bool:
	var source_native: PackedByteArray = _o1cc96baf(
		source.path_join(_o62927476), NATIVE_METADATA_MAX_BYTES, 1
	)
	var destination_native: PackedByteArray = _o1cc96baf(
		destination.path_join(_o62927476), NATIVE_METADATA_MAX_BYTES, 1
	)

	if source_native.is_empty() or source_native != destination_native:
		return false

	var source_artifact: String = source.path_join(_oa6ad8477)
	var destination_artifact: String = destination.path_join(_oa6ad8477)
	var source_has_artifact: bool = FileAccess.file_exists(source_artifact)
	var destination_has_artifact: bool = FileAccess.file_exists(destination_artifact)

	if source_has_artifact != destination_has_artifact:
		return false
	if source_has_artifact:
		var source_size: int = _oc1ec5841(source_artifact, ARTIFACT_MAX_BYTES, 4)
		var destination_size: int = _oc1ec5841(
			destination_artifact, ARTIFACT_MAX_BYTES, 4
		)

		if source_size < 0 or source_size != destination_size:
			return false

	return (
		not source_has_artifact
		or FileAccess.get_sha256(source_artifact) == FileAccess.get_sha256(destination_artifact)
	)


func _oe0df6bfc(source: String, destination: String) -> bool:
	var temporary: String = destination + ".migrating"

	if DirAccess.dir_exists_absolute(temporary) and not remove_report_dir(temporary):
		return false

	if DirAccess.make_dir_recursive_absolute(temporary) != OK:
		return false

	var limits: Dictionary = {
		_o62927476: NATIVE_METADATA_MAX_BYTES, 
		_of6ce812c: CONTEXT_MAX_BYTES, 
		_o85027bdb: BREADCRUMBS_MAX_BYTES, 
		_of9572f55: SCRIPT_BACKTRACE_MAX_BYTES, 
		_oa6ad8477: ARTIFACT_MAX_BYTES
	}


	if (
		_oc1ec5841(source.path_join(_o62927476), NATIVE_METADATA_MAX_BYTES, 1)
		< 1
	):
		remove_report_dir(temporary)
		return false

	for filename in limits:
		var source_file: String = source.path_join(filename)

		if not FileAccess.file_exists(source_file):
			continue

		if _oc1ec5841(source_file, int(limits[filename])) < 0:
			continue

		if DirAccess.copy_absolute(source_file, temporary.path_join(filename)) != OK:
			remove_report_dir(temporary)
			return false

	if (
		DirAccess.copy_absolute(source.path_join(_o251f122f), temporary.path_join(_o251f122f))
		!= OK
	):
		remove_report_dir(temporary)
		return false

	if DirAccess.rename_absolute(temporary, destination) != OK:
		remove_report_dir(temporary)
		return false

	return true


func _o39901bf6() -> void :
	prune_stale_incomplete_reports()
	_o049e2dde()
	_o2c39148e()


func prune_stale_incomplete_reports() -> void :
	var root: String = _o05388f0a.path_join(_o6f501a77)
	var dir: DirAccess = DirAccess.open(root)

	if dir == null:
		return

	var cutoff: int = int(Time.get_unix_time_from_system()) - _o29d1bef5
	var pruned: int = 0
	dir.list_dir_begin()

	var entry: String = dir.get_next()

	while not entry.is_empty():
		if dir.current_is_dir() and (_o39f3ed15(entry) or entry.ends_with(".migrating")):
			var path: String = root.path_join(entry)

			if (
				not FileAccess.file_exists(path.path_join(_o251f122f))
				and report_modified_time(path) < cutoff
			):
				if remove_report_dir(path):
					pruned += 1

		entry = dir.get_next()

	dir.list_dir_end()

	if pruned > 0:
		update_reporter_status(
			{
				"pruned_incomplete_reports":
				int(reporter_status.get("pruned_incomplete_reports", 0)) + pruned
			}
		)


func _o049e2dde() -> void :
	var entries: Array = collect_report_directories(_o05388f0a.path_join(_o6f501a77), true)
	entries.sort_custom( func(a, b): return a.mtime < b.mtime)

	var total_bytes: int = 0

	for item in entries:
		total_bytes += int(item.size)

	var dropped: int = 0

	while (
		entries.size() > _o4eab857b
		and (entries.size() > _o067b77ac or total_bytes > _o7b08d650)
	):
		var oldest: Dictionary = entries[0]

		if not remove_report_dir(String(oldest.path)):
			break

		total_bytes -= int(oldest.size)
		entries.remove_at(0)
		dropped += 1

	if dropped > 0:
		var total_dropped: int = int(reporter_status.get("dropped_reports", 0)) + dropped
		reporter_status["dropped_reports"] = total_dropped
		active_context["dropped_reports"] = total_dropped
		update_reporter_status({"dropped_reports": total_dropped})


func _o2c39148e() -> void :
	var entries: Array = collect_report_directories(_o05388f0a.path_join(_o988edad3), false)
	entries.sort_custom( func(a, b): return a.mtime < b.mtime)

	while entries.size() > _obadacaa0:
		if not remove_report_dir(String(entries[0].path)):
			break

		entries.remove_at(0)


func collect_report_directories(root: String, require_complete: bool) -> Array:
	var result: Array = []
	var dir: DirAccess = DirAccess.open(root)

	if dir == null:
		return result

	dir.list_dir_begin()
	var entry: String = dir.get_next()

	while not entry.is_empty():
		if dir.current_is_dir():
			var path: String = root.path_join(entry)

			if (
				not require_complete
				or (_o39f3ed15(entry) and FileAccess.file_exists(path.path_join(_o251f122f)))
			):
				result.append(
					{
						"path": path, 
						"mtime": report_modified_time(path), 
						"size": report_directory_size(path)
					}
				)

		entry = dir.get_next()

	dir.list_dir_end()
	return result


func report_modified_time(path: String) -> int:
	var newest: int = 0
	var dir: DirAccess = DirAccess.open(path)

	if dir == null:
		return newest

	dir.list_dir_begin()
	var entry: String = dir.get_next()

	while not entry.is_empty():
		if not dir.current_is_dir():
			newest = maxi(newest, int(FileAccess.get_modified_time(path.path_join(entry))))

		entry = dir.get_next()

	dir.list_dir_end()
	return newest


func report_directory_size(path: String) -> int:
	var total: int = 0
	var dir: DirAccess = DirAccess.open(path)

	if dir == null:
		return total

	dir.list_dir_begin()
	var entry: String = dir.get_next()

	while not entry.is_empty():
		if not dir.current_is_dir():
			var file: FileAccess = FileAccess.open(path.path_join(entry), FileAccess.READ)

			if file != null:
				total += file.get_length()
				file.close()

		entry = dir.get_next()

	dir.list_dir_end()
	return total


func count_completed_reports() -> int:
	return collect_report_directories(_o05388f0a.path_join(_o6f501a77), true).size()




func _o5a1d62ff() -> void :
	var build: Dictionary = ClientEnvironment._ofdb7b04d()
	var version: Dictionary = Engine.get_version_info()
	var game_version: String = str(build["game_version"])


	if game_version.is_empty():
		game_version = str(ClientEnvironment.get_value(ClientEnvironment._of6b00b60, ProjectSettings.get_setting("application/config/version", "")))

	active_context = {
		"schema": CRASH_SCHEMA, 
		"run_started_at": current_utc_iso8601(), 
		"game_version": game_version, 
		"build_number": int(build["build_number"]), 
		"minor_version": str(build["minor_version"]), 
		"release_channel": "production" if ClientEnvironment._oa9e1f100() else "development", 
		"engine_version": String(version.get("string", "")), 
		"platform": OS.get_name(), 
		"architecture": resolve_architecture({}, {}), 
		"os_version": OS.get_version(), 
		"renderer": String(ProjectSettings.get_setting("rendering/renderer/rendering_method", "")), 
		"graphics_adapter": RenderingServer.get_video_adapter_name(), 
		"boot_phase": "autoload_start", 
		"scene": "", 
		"network_phase": "disconnected", 
		"dropped_reports": int(_o27292308().get("dropped_reports", 0))
	}

	active_breadcrumbs.clear()
	_od6174743("lifecycle", "crash_reporter_ready")


	if _of9dcad6a:
		active_context["unclean_exit"] = true
		_od6174743("lifecycle", "unclean_exit")


func _oee990043(values: Dictionary, flush_immediately: bool = false) -> void :
	if not enabled:
		return

	for key_variant in values:
		var key: String = String(key_variant)

		if key not in _o38f0ecd6:
			continue

		if key == "patch":
			if typeof(values[key_variant]) == TYPE_DICTIONARY:
				active_context[key] = _oc35ce188(values[key_variant])
			continue

		if key == "boot_phase":
			var phase: String = String(values[key_variant])

			if phase in _oae2329a3:
				active_context[key] = phase
			continue

		active_context[key] = _oe01037e2(values[key_variant])

	if flush_immediately:
		flush_active_state()


func set_boot_phase(phase: String, flush_immediately: bool = false) -> void :
	if not enabled:
		return

	var sanitized: String = truncate_utf8(phase.strip_edges(), 64)

	if sanitized not in _oae2329a3:
		return

	active_context["boot_phase"] = sanitized
	_od6174743("lifecycle", "boot_phase", {"phase": sanitized})

	if flush_immediately:
		flush_active_state()


func _od6174743(category: String, event: String, data: Dictionary = {}) -> void :
	if not enabled:
		return

	if category not in _oc4a8f458:
		return

	var safe_event: String = truncate_utf8(event.strip_edges(), 96)

	if safe_event.is_empty():
		return

	var entry: Dictionary = {
		"at": current_utc_iso8601(), 
		"uptime_ms": Time.get_ticks_msec(), 
		"category": category, 
		"event": safe_event, 
		"data": sanitize_breadcrumb_data(data)
	}

	if JSON.stringify(entry).to_utf8_buffer().size() > _o3e8045d1:
		entry["data"] = {}

	active_breadcrumbs.append(entry)

	while active_breadcrumbs.size() > _o36106c4d:
		active_breadcrumbs.remove_at(0)









func _o7c0a0cef(list_name: String, count: int) -> void :
	if count < _o51e689a9:
		return

	_od6174743("scene", "bulk_build", {"list": list_name, "count": count})
	flush_active_state()


func flush_active_state() -> void :
	if active_context.is_empty():
		return

	if is_inside_tree():
		var tree: SceneTree = get_tree()

		if tree.current_scene != null:
			active_context["scene"] = truncate_utf8(tree.current_scene.scene_file_path, 512)

		_o44b984f3(tree)

	_of38f22d5()

	var context_json: String = JSON.stringify(active_context)

	if context_json.to_utf8_buffer().size() > CONTEXT_MAX_BYTES:
		update_reporter_status({"last_error": "active-context-too-large"})
		return

	var lines: Array[String] = []
	var total_bytes: int = 0


	for index in range(active_breadcrumbs.size() - 1, -1, -1):
		var line: String = JSON.stringify(active_breadcrumbs[index])
		var line_size: int = line.to_utf8_buffer().size() + 1

		if total_bytes + line_size > BREADCRUMBS_MAX_BYTES:
			break

		lines.push_front(line)
		total_bytes += line_size

	write_atomic_text(_o706584ca(), context_json)
	write_atomic_text(
		_of73a0785(), "\n".join(lines) + ("\n" if not lines.is_empty() else "")
	)





func _o44b984f3(tree: SceneTree) -> void :
	var game: GameBase = tree.current_scene as GameBase

	if game == null or game.player == null:
		active_context.erase("player_display_name")
		active_context.erase("player_position")
		active_context.erase("player_world")
		return

	active_context["player_display_name"] = truncate_utf8(game.player.display_name, 64)
	active_context["player_position"] = (
		str(game.player.grid_position.x) + ", " + str(game.player.grid_position.y)
	)
	active_context["player_world"] = Modules._o883cb6b7






func _of38f22d5() -> void :
	active_context["node_count"] = int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT))
	active_context["orphan_node_count"] = int(
		Performance.get_monitor(Performance.OBJECT_ORPHAN_NODE_COUNT)
	)
	active_context["object_count"] = int(Performance.get_monitor(Performance.OBJECT_COUNT))
	active_context["resource_count"] = int(Performance.get_monitor(Performance.OBJECT_RESOURCE_COUNT))
	active_context["texture_memory_mb"] = int(
		RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TEXTURE_MEM_USED) / 1048576
	)


func _oc35ce188(patch: Dictionary) -> Dictionary:
	var safe: Dictionary = {}

	for key_variant in patch:
		var key: String = String(key_variant)

		if key in _o4b0c8819:
			safe[key] = _oe01037e2(patch[key_variant])

	return safe


func sanitize_breadcrumb_data(data: Dictionary, depth: int = 0) -> Dictionary:
	var safe: Dictionary = {}

	if depth > 2:
		return safe

	for key_variant in data:
		if safe.size() >= 16:
			break

		var key: String = truncate_utf8(String(key_variant).strip_edges(), 48)

		if key.is_empty() or _ob8372e6d(key):
			continue

		var value: Variant = data[key_variant]

		if typeof(value) == TYPE_DICTIONARY:
			safe[key] = sanitize_breadcrumb_data(value, depth + 1)
		elif typeof(value) in [TYPE_STRING, TYPE_STRING_NAME, TYPE_INT, TYPE_FLOAT, TYPE_BOOL]:
			safe[key] = _oe01037e2(value)

	return safe


func _oe01037e2(value: Variant) -> Variant:
	if typeof(value) not in [TYPE_STRING, TYPE_STRING_NAME]:
		return value if typeof(value) in [TYPE_INT, TYPE_FLOAT, TYPE_BOOL] else ""

	var text: String = String(value)
	var lower: String = text.to_lower()

	if lower.contains("bearer ") or lower.contains("authorization:"):
		return "[redacted]"

	if lower.begins_with("/users/") or lower.contains(":\\users\\"):
		return "[redacted-path]"


	var pieces: PackedStringArray = text.split(".")

	if pieces.size() == 3 and pieces[0].length() > 8 and pieces[1].length() > 8:
		return "[redacted]"

	return truncate_utf8(text, _o17ef4e4c)


func _ob8372e6d(key: String) -> bool:
	var lower: String = key.to_lower()

	for fragment in _oe4320128:
		if lower.contains(fragment):
			return true

	return false


func truncate_utf8(value: String, maximum_bytes: int) -> String:
	if value.to_utf8_buffer().size() <= maximum_bytes:
		return value

	var low: int = 0
	var high: int = value.length()

	while low < high:
		var middle: int = (low + high + 1) / 2

		if value.left(middle).to_utf8_buffer().size() <= maximum_bytes:
			low = middle
		else:
			high = middle - 1

	return value.left(low)



func _oa6b8d95d() -> void :
	var parsed: Variant = _oc49d7546(_o5ca69446(_oeb7d560c), CONTEXT_MAX_BYTES)

	if typeof(parsed) != TYPE_DICTIONARY:
		parsed = _oc49d7546(_o5ca69446(_oeb7d560c) + ".bak", CONTEXT_MAX_BYTES)

	reporter_status = parsed if typeof(parsed) == TYPE_DICTIONARY else {}



func update_reporter_status(changes: Dictionary) -> void :
	for key in changes:
		reporter_status[key] = changes[key]

	reporter_status["schema"] = 1
	reporter_status["updated_at"] = current_utc_iso8601()
	write_atomic_text(_o5ca69446(_oeb7d560c), JSON.stringify(reporter_status))


func _o23bee924(path: String = _o72627ab8) -> Dictionary:
	var parsed: Variant = _oc49d7546(path, CONTEXT_MAX_BYTES)

	if typeof(parsed) != TYPE_DICTIONARY:
		parsed = _oc49d7546(path + ".bak", CONTEXT_MAX_BYTES)

	return parsed if typeof(parsed) == TYPE_DICTIONARY else {}


func _o75f35049(archive: Dictionary, path: String = _o72627ab8) -> void :
	write_atomic_text(path, JSON.stringify(archive))



func merge_status(into: Dictionary, other: Dictionary) -> void :
	for key_variant in other:
		var key: String = String(key_variant)
		var value: Variant = other[key_variant]

		if key in _o36a468e3:
			into[key] = int(into.get(key, 0)) + int(value)
		elif key.ends_with("_at"):
			if String(value) > String(into.get(key, "")):
				into[key] = value
		elif not into.has(key):
			into[key] = value



func _o27292308() -> Dictionary:
	var result: Dictionary = _o23bee924()

	merge_status(result, reporter_status)

	var dir: DirAccess = DirAccess.open(_o05388f0a)

	if dir == null:
		return result

	dir.list_dir_begin()
	var entry: String = dir.get_next()

	while not entry.is_empty():
		var pid: int = _of7fc8869(entry, _o13d52be5, ".json")

		if not dir.current_is_dir() and pid >= 0 and pid != _oeb7d560c:
			var other: Variant = _oc49d7546(_o05388f0a.path_join(entry), CONTEXT_MAX_BYTES)

			if typeof(other) == TYPE_DICTIONARY:
				merge_status(result, other)

		entry = dir.get_next()

	dir.list_dir_end()
	return result



func _o18867612(
	legacy_path: String = _oe89ba47b, archive_path: String = _o72627ab8
) -> void :
	if not FileAccess.file_exists(legacy_path):
		return

	var claim: String = legacy_path + ".migrating"

	if DirAccess.rename_absolute(legacy_path, claim) != OK:
		return

	var parsed: Variant = _oc49d7546(claim, CONTEXT_MAX_BYTES)

	if typeof(parsed) == TYPE_DICTIONARY:
		var archive: Dictionary = _o23bee924(archive_path)

		merge_status(archive, parsed)
		archive["schema"] = 1
		archive["updated_at"] = current_utc_iso8601()
		_o75f35049(archive, archive_path)

	DirAccess.remove_absolute(claim)

	if FileAccess.file_exists(legacy_path + ".bak"):
		DirAccess.remove_absolute(legacy_path + ".bak")



func _oefdfc131() -> String:
	var value: String = _ode61ae51(_o204934da, 64).strip_edges()

	if not value.is_empty() and uuid_regex.search(value) != null:
		return value


	var fresh: String = _o21833b2d()
	var file: FileAccess = FileAccess.open(_o204934da, FileAccess.WRITE)

	if file != null:
		file.store_string(fresh)
		file.flush()
		file.close()

	return fresh


func _o21833b2d() -> String:
	var bytes: PackedByteArray = Crypto.new().generate_random_bytes(16)


	bytes[6] = (bytes[6] & 15) | 64
	bytes[8] = (bytes[8] & 63) | 128

	var hex: String = bytes.hex_encode()

	return (
		"%s-%s-%s-%s-%s"
		%[
			hex.substr(0, 8), 
			hex.substr(8, 4), 
			hex.substr(12, 4), 
			hex.substr(16, 4), 
			hex.substr(20, 12)
		]
	)


func _o39f3ed15(value: String) -> bool:
	return uuid_regex.search(value) != null


func _oc1ec5841(path: String, maximum_bytes: int, minimum_bytes: int = 0) -> int:
	if not FileAccess.file_exists(path):
		return -1

	var file: FileAccess = FileAccess.open(path, FileAccess.READ)

	if file == null:
		return -1

	var size: int = file.get_length()
	file.close()

	return size if size >= minimum_bytes and size <= maximum_bytes else -1


func _o1cc96baf(
	path: String, maximum_bytes: int, minimum_bytes: int = 0
) -> PackedByteArray:
	var size: int = _oc1ec5841(path, maximum_bytes, minimum_bytes)

	if size < 0:
		return PackedByteArray()

	var file: FileAccess = FileAccess.open(path, FileAccess.READ)

	if file == null:
		return PackedByteArray()

	var bytes: PackedByteArray = file.get_buffer(size)
	file.close()

	return bytes if bytes.size() == size else PackedByteArray()


func _oc49d7546(path: String, maximum_bytes: int) -> Variant:
	var bytes: PackedByteArray = _o1cc96baf(path, maximum_bytes, 1)

	if bytes.is_empty():
		return null

	return JSON.parse_string(bytes.get_string_from_utf8())


func _ode61ae51(path: String, maximum_bytes: int) -> String:
	var bytes: PackedByteArray = _o1cc96baf(path, maximum_bytes)

	return bytes.get_string_from_utf8() if not bytes.is_empty() else ""


func write_atomic_text(path: String, contents: String) -> bool:
	var temporary: String = path + ".tmp"
	var backup: String = path + ".bak"

	if FileAccess.file_exists(temporary):
		DirAccess.remove_absolute(temporary)

	var file: FileAccess = FileAccess.open(temporary, FileAccess.WRITE)

	if file == null:
		return false

	file.store_string(contents)
	file.flush()
	file.close()

	if FileAccess.file_exists(backup):
		DirAccess.remove_absolute(backup)

	var had_original: bool = FileAccess.file_exists(path)

	if had_original and DirAccess.rename_absolute(path, backup) != OK:
		DirAccess.remove_absolute(temporary)
		return false

	if DirAccess.rename_absolute(temporary, path) != OK:
		if had_original:
			DirAccess.rename_absolute(backup, path)
		return false

	if had_original:
		DirAccess.remove_absolute(backup)

	return true



func current_utc_iso8601() -> String:
	return Time.get_datetime_string_from_system(true) + "Z"




func _notification(what: int) -> void :
	if what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_PREDELETE:
		set_boot_phase("shutdown", true)
		_o90dca319()
