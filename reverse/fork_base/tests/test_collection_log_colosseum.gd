extends GutTest










var log_panel: CollectionLog






func _o7594f807() -> void :
	log_panel = CollectionLog.new()


func _o8d502f94() -> void :
	log_panel.free()


func put_int(bytes: PackedByteArray, value: int) -> void :
	for shift in [24, 16, 8, 0]:
		bytes.append((value >> shift) & 255)


func put_long(bytes: PackedByteArray, value: int) -> void :
	for shift in [56, 48, 40, 32, 24, 16, 8, 0]:
		bytes.append((value >> shift) & 255)


func put_string(bytes: PackedByteArray, text: String) -> void :
	var raw: PackedByteArray = text.to_utf8_buffer()

	bytes.append((raw.size() >> 8) & 255)
	bytes.append(raw.size() & 255)
	bytes.append_array(raw)


func _o99c1e4fd(bytes: PackedByteArray, pairs: Dictionary) -> void :
	put_int(bytes, pairs.size())

	for stat in pairs:
		put_string(bytes, stat)
		put_long(bytes, pairs[stat])


func _of505db17(opcode: int) -> PackedByteArray:
	var bytes: PackedByteArray = PackedByteArray([0, opcode])

	return bytes


func _obfb9e199(bytes: PackedByteArray) -> void :
	put_long(bytes, 100)
	put_long(bytes, 200)
	put_int(bytes, 1)
	put_int(bytes, 2)
	put_int(bytes, 3)
	put_long(bytes, 400)


	put_int(bytes, 0)
	put_int(bytes, 0)
	bytes.append_array(PackedByteArray([0, 0]))
	put_int(bytes, 0)
	put_int(bytes, 0)
	put_int(bytes, 0)
	put_int(bytes, 0)
	put_int(bytes, 0)


func _oe1bf70d2() -> void :
	var bytes: PackedByteArray = _of505db17(Opcodes.CollectionLog.Colosseum)

	_o99c1e4fd(bytes, {"colosseum_runs_started": 12, "colosseum_best_peril": 40})

	var info: Dictionary = CollectionLogHandler.read(IncomingPacket.new(bytes))

	assert_eq(info.opcode, Opcodes.CollectionLog.Colosseum)
	assert_eq(info.colosseum, {"colosseum_runs_started": 12, "colosseum_best_peril": 40})


func _o84ec2cdb() -> void :
	var bytes: PackedByteArray = _of505db17(Opcodes.CollectionLog.Statistics)

	_obfb9e199(bytes)
	_o99c1e4fd(bytes, {"colosseum_completions": 3})

	var info: Dictionary = CollectionLogHandler.read(IncomingPacket.new(bytes))

	assert_eq(info.time_played, 100)
	assert_eq(info.colosseum, {"colosseum_completions": 3})


func _o03dd8309() -> void :
	var bytes: PackedByteArray = _of505db17(Opcodes.CollectionLog.Statistics)

	_obfb9e199(bytes)

	var info: Dictionary = CollectionLogHandler.read(IncomingPacket.new(bytes))

	assert_eq(info.created_at, 400)
	assert_false(info.has("colosseum"))


func _oef035d10() -> void :
	var bytes: PackedByteArray = _of505db17(Opcodes.CollectionLog.Colosseum)

	_o99c1e4fd(bytes, {})

	assert_eq(CollectionLogHandler.read(IncomingPacket.new(bytes)).colosseum, {})


func _o56bf678b() -> void :
	assert_eq(log_panel._o4ea5f729("colosseum_runs_started"), "COLOSSEUM_STAT_RUNS_STARTED")


func _oeb65d872() -> void :
	for group in CollectionLog._o97e910b1:
		for stat in group[1]:
			assert_ne(tr(log_panel._o4ea5f729(stat)), log_panel._o4ea5f729(stat), stat)

	log_panel.colosseum_stats = {"colosseum_made_up": 5}

	assert_eq(log_panel._ob38256da(["colosseum_runs_%s"], "mage"), "")

	log_panel.colosseum_stats = {"colosseum_runs_mage": 5}

	assert_eq(log_panel._ob38256da(["colosseum_runs_%s"], "mage"), "colosseum_runs_mage")


func _o43816d4c() -> void :
	log_panel.colosseum_stats = {"colosseum_mage_completions": 2}

	assert_eq(log_panel._ob38256da(CollectionLog._o3d57712b[3][1], "mage"), "colosseum_mage_completions")


func _obcc31d65() -> void :
	assert_eq(log_panel._od8a08c89(0), "-")
	assert_eq(log_panel._od8a08c89(65), "1:05")
	assert_eq(log_panel._od8a08c89(3599), "59:59")
	assert_eq(log_panel._od8a08c89(3661), "1:01:01")


func _o3ef1dd0b() -> void :
	assert_eq(log_panel._o77490456("colosseum_best_peril", 25), "+25%")


func _od6511ef4() -> void :
	var gui: GUI = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	var panel: CollectionLog = gui.collection_log

	panel.select_rail_section("colosseum")
	panel._o04c696e9({"colosseum_runs_started": 9, "colosseum_fastest_clear": 125, "colosseum_runs_mage": 4, "colosseum_unknown": 1})
	await wait_frames(2)

	assert_true(panel._o4dc07720.visible)

	assert_eq(panel._oe65beb7f.get_child_count(), 3)

	panel._o04c696e9({"colosseum_unknown": 1})
	await wait_frames(2)


	assert_eq(panel._oe65beb7f.get_child_count(), 1)
	assert_true(panel._oe65beb7f.get_child(0) is Label)
