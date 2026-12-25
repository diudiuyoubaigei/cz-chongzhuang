extends GutTest












var reporter: Node = null





const REPORT_ID: String = "123e4567-e89b-42d3-a456-426614174000"
const _o51149706: String = "res://.godot/crash-reporter-bounded-read.fixture"






func before_all() -> void :
	reporter = CrashReporter.implementation

	if reporter == null:
		reporter = load("res://scripts/CrashReporterImpl.gd").new()


		add_child(reporter)


func after_all() -> void :
	if reporter != CrashReporter.implementation and is_instance_valid(reporter):
		reporter.free()


func _o8d502f94() -> void :
	if FileAccess.file_exists(_o51149706):
		DirAccess.remove_absolute(_o51149706)


func _oafb6dd9b() -> void :
	var _0: PackedByteArray = (
		JSON
		.stringify({"reportId": REPORT_ID, "accepted": true, "duplicate": false})
		.to_utf8_buffer()
	)

	assert_true(reporter._o8b544c9c(_0, REPORT_ID))
	assert_false(
		reporter._o8b544c9c(_0, "223e4567-e89b-42d3-a456-426614174000")
	)


func _o37d7f328() -> void :
	var _1: PackedByteArray = (
		JSON
		.stringify({"reportId": REPORT_ID, "accepted": false, "duplicate": true})
		.to_utf8_buffer()
	)
	var _2: PackedByteArray = JSON.stringify({"success": true}).to_utf8_buffer()

	assert_true(reporter._o8b544c9c(_1, REPORT_ID))
	assert_false(reporter._o8b544c9c(_2, REPORT_ID))


func _obe13b638() -> void :
	var _3: Dictionary = {
		"schema": 1, 
		"report_id": REPORT_ID, 
		"occurred_at": "2026-07-21T12:00:00.000Z", 
		"process_uptime_ms": 100, 
		"process_id": 10, 
		"thread_id": 11, 
		"exception_code": "0xc0000005", 
		"exception_address": "0x0000000000001234", 
		"architecture": "x86_64", 
		"report_kind": "crash", 
		"capture_source": "seh", 
		"dump_status": "written"
	}

	assert_true(reporter._o25cbc352(_3, REPORT_ID))

	_3["capture_source"] = "watchdog"
	assert_false(
		reporter._o25cbc352(_3, REPORT_ID), 
		"a watchdog source must be paired with a hang report"
	)



func _oe94a326a() -> void :
	var _4: Dictionary = {
		"schema": 1, 
		"report_id": REPORT_ID, 
		"occurred_at": "2026-07-21T12:00:00.000Z", 
		"process_uptime_ms": 100, 
		"process_id": 10, 
		"thread_id": 11, 
		"exception_code": "0xc0000005", 
		"exception_address": "0x0000000000001234", 
		"architecture": "x86_64", 
		"report_kind": "crash", 
		"capture_source": "seh", 
		"dump_status": "written"
	}
	var _5: Variant = JSON.parse_string(JSON.stringify(_4))

	assert_eq(typeof(_5), TYPE_DICTIONARY)
	assert_eq(
		typeof(_5.get("process_id")), TYPE_FLOAT, "JSON numbers must arrive as floats here"
	)
	assert_true(
		reporter._o25cbc352(_5, REPORT_ID), 
		"a disk-loaded report with float-typed numbers must validate"
	)


func _oe5f37bd2() -> void :
	var _6: FileAccess = FileAccess.open(_o51149706, FileAccess.WRITE)
	var _7: PackedByteArray = PackedByteArray()

	_7.resize(1025)
	_6.store_buffer(_7)
	_6.close()

	assert_eq(reporter._oc1ec5841(_o51149706, 1024), -1)
	assert_true(reporter._o1cc96baf(_o51149706, 1024).is_empty())


func _of6ff621b() -> void :
	var _8: Dictionary = reporter.sanitize_breadcrumb_data(
		{"revision": 7, "access_token": "do-not-store", "state": "Bearer do-not-store"}
	)

	assert_eq(_8.get("revision"), 7)
	assert_false(_8.has("access_token"))
	assert_eq(_8.get("state"), "[redacted]")



func _ob46d1be0() -> void :
	var _9: PackedByteArray = JSON.stringify({"success": true}).to_utf8_buffer()
	var _10: PackedByteArray = (
		JSON
		.stringify({"reportId": REPORT_ID, "accepted": true, "duplicate": false})
		.to_utf8_buffer()
	)
	var _11: PackedStringArray = PackedStringArray()

	var _12: int = reporter._o258a4426(
		HTTPRequest.RESULT_SUCCESS, 200, _11, _9, REPORT_ID
	)

	assert_eq(_12, reporter.Outcome.INVALID_ACK)
	assert_ne(_12, reporter.Outcome.SUCCESS, "an invalid ack must not delete the report")
	assert_ne(_12, reporter.Outcome.TRANSIENT, "an invalid ack must not block the queue")

	assert_eq(
		reporter._o258a4426(HTTPRequest.RESULT_SUCCESS, 200, _11, _10, REPORT_ID), 
		reporter.Outcome.SUCCESS, 
		"a matching acknowledgement is durable success"
	)
	assert_eq(
		reporter._o258a4426(
			HTTPRequest.RESULT_CANT_CONNECT, 0, _11, PackedByteArray(), REPORT_ID
		), 
		reporter.Outcome.TRANSIENT, 
		"a genuine transport failure stays transient"
	)



func _o296e226c() -> void :
	var _13: String = "user://crash-reporter-counter-test"

	DirAccess.make_dir_recursive_absolute(_13)

	var _14: int = 0

	for _15 in range(reporter._oe05400ad + 1):
		_14 = reporter._o58082629(
			_13, reporter._o5263d72a
		)

		assert_eq(
			reporter._o356b9476(_13, reporter._o5263d72a), _14
		)

	assert_gt(
		_14, reporter._oe05400ad, "counter must exceed the quarantine threshold"
	)

	DirAccess.remove_absolute(_13.path_join(reporter._o5263d72a))
	DirAccess.remove_absolute(_13)



func _oa9001de6() -> void :
	var _16: String = "user://crash-reporter-pid-test"
	var _17: String = _16.path_join(REPORT_ID)

	DirAccess.make_dir_recursive_absolute(_17)
	_o9b5198a4(_17.path_join(reporter._o62927476), {"process_id": 4242})

	assert_true(
		reporter._o6fa88acc(_16, 4242), 
		"a report stamped with the pid must be found so the exit is not double-counted"
	)
	assert_false(
		reporter._o6fa88acc(_16, 9999), 
		"a pid with no report ended silently and is counted as an unclean exit"
	)

	DirAccess.remove_absolute(_17.path_join(reporter._o62927476))
	DirAccess.remove_absolute(_17)
	DirAccess.remove_absolute(_16)



func _oab67bcf1() -> void :
	var _18: String = "user://crash-reporter-reap-test"
	var _19: int = 777001
	var _20: String = _18.path_join(REPORT_ID + reporter._o236fd22f + str(_19))

	DirAccess.make_dir_recursive_absolute(_20)
	reporter._o879963e9(_18, _19)

	assert_true(
		DirAccess.dir_exists_absolute(_18.path_join(REPORT_ID)), 
		"a dead instance's claim must be renamed back to the bare report UUID"
	)
	assert_false(DirAccess.dir_exists_absolute(_20), "the claimed name must no longer exist")


	var _21: Dictionary = {"dropped_reports": 4}
	reporter.merge_status(_21, {"dropped_reports": 3, "unclean_exit_count": 1})

	assert_eq(int(_21.dropped_reports), 7, "folding sums the dead instance's dropped total")
	assert_eq(int(_21.unclean_exit_count), 1, "a counter absent from the archive is taken in")

	DirAccess.remove_absolute(_18.path_join(REPORT_ID))
	DirAccess.remove_absolute(_18)



func _o5a67bd33() -> void :
	var _22: String = "user://crash-reporter-claim-test"
	var _23: String = _22.path_join(REPORT_ID)

	DirAccess.make_dir_recursive_absolute(_23)

	var _24: String = reporter._of908bfb1(_23)

	assert_ne(_24, "", "the first claim must succeed")
	assert_true(DirAccess.dir_exists_absolute(_24), "the report is renamed to the claimed path")
	assert_false(DirAccess.dir_exists_absolute(_23), "the bare UUID no longer exists once claimed")
	assert_eq(
		reporter._of908bfb1(_23), "", "a second instance claiming the same report must fail"
	)

	var _25: String = reporter.release_claim(_24)

	assert_eq(_25, _23, "releasing a claim renames it back to the bare report UUID")
	assert_true(DirAccess.dir_exists_absolute(_23), "the released report is queueable again")

	DirAccess.remove_absolute(_23)
	DirAccess.remove_absolute(_22)



func _ofc5c4c0c() -> void :
	var _26: Dictionary = {
		"dropped_reports": 2, 
		"unclean_exit_count": 1, 
		"updated_at": "2026-01-01T00:00:00Z", 
		"last_upload_status": "ok"
	}
	var _27: Dictionary = {
		"dropped_reports": 3, 
		"unclean_exit_count": 4, 
		"updated_at": "2026-07-21T00:00:00Z", 
		"last_error": "boom"
	}

	reporter.merge_status(_26, _27)

	assert_eq(int(_26.dropped_reports), 5, "counters are summed across instances")
	assert_eq(int(_26.unclean_exit_count), 5, "every aggregate counter is summed")
	assert_eq(String(_26.updated_at), "2026-07-21T00:00:00Z", "the newest timestamp wins")
	assert_eq(String(_26.last_error), "boom", "a field absent from the destination is taken in")
	assert_eq(String(_26.last_upload_status), "ok", "an existing non-counter field is preserved")



func _o79474654() -> void :
	var _28: String = "user://crash-reporter-legacy-test.json"
	var _29: String = "user://crash-reporter-archive-test.json"

	_o9b5198a4(_28, {"dropped_reports": 7, "unclean_exit_count": 2})
	reporter._o18867612(_28, _29)

	assert_false(FileAccess.file_exists(_28), "the legacy file is consumed by the migration")

	var _30: Dictionary = reporter._o23bee924(_29)

	assert_eq(int(_30.dropped_reports), 7, "legacy counters land in the archive")
	assert_eq(int(_30.unclean_exit_count), 2)


	reporter._o18867612(_28, _29)

	var _31: Dictionary = reporter._o23bee924(_29)

	assert_eq(int(_31.dropped_reports), 7, "migration is idempotent once the legacy file is gone")

	for _32 in ["", ".bak", ".tmp"]:
		if FileAccess.file_exists(_29 + _32):
			DirAccess.remove_absolute(_29 + _32)



func _o25164bd1() -> void :
	var _33: String = "user://crash-reporter-sentinel-test.lock"
	var _34: bool = reporter.owns_session_lock

	if FileAccess.file_exists(_33):
		DirAccess.remove_absolute(_33)

	reporter._o0b6c82a0(_33)

	assert_true(FileAccess.file_exists(_33), "a fallback sentinel is created when none exists")
	assert_true(reporter.owns_session_lock, "the client records that it owns the fallback sentinel")


	var _35: FileAccess = FileAccess.open(_33, FileAccess.WRITE)
	_35.store_string("engine-owned")
	_35.close()

	reporter._o0b6c82a0(_33)

	assert_eq(
		FileAccess.get_file_as_string(_33), 
		"engine-owned", 
		"a native-owned sentinel is never rewritten by the client"
	)
	assert_false(
		reporter.owns_session_lock, "the client does not claim ownership of a native sentinel"
	)

	DirAccess.remove_absolute(_33)
	reporter.owns_session_lock = _34


func _o9b5198a4(_36: String, _37: Dictionary) -> void :
	var _38: FileAccess = FileAccess.open(_36, FileAccess.WRITE)

	_38.store_string(JSON.stringify(_37))
	_38.close()
