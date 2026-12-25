class_name MapBench

extends Node2D




































var options: Dictionary = {}


var results: Dictionary = {}


var map: Map = null


var _o6e04e6ad: Array = []


var crossing: Dictionary = {}


var _o5984f51c: Array = []


var _od76c2c91: int = 0


var previous_frame_start_usec: int = 0


var simulating: bool = false







const _oe564b908: int = 5


const _of90d894c: String = "user://bench_results"


const _oc7ffe96a: int = 8



const _o0fd70c40: int = 5


const _oe9a46a2a: int = 3000






func _ready() -> void :
	parse_options()

	var engine_info: Dictionary = Engine.get_version_info()

	results = {
		label = options.get("label", "run-%d" % int(Time.get_unix_time_from_system())), 
		captured_at = Time.get_datetime_string_from_system(), 
		engine = engine_info.get("string", "?"), 
		headless = DisplayServer.get_name() == "headless", 
		cache_file = Storage._o2c674de5("map.kd")
	}

	print("=== MapBench: %s (engine %s, %s) ===" % [
		results.label, results.engine, "headless" if results.headless else DisplayServer.get_name()
	])

	if not "skip-micro" in options:
		run_micro_bench()

	if "skip-sim" in options:
		finish()
		return

	start_simulation()




func _o2a3fe8cb() -> void :
	if not simulating or crossing.is_empty():
		return

	var busy: int = Time.get_ticks_usec() - _od76c2c91
	var wall: int = _od76c2c91 - previous_frame_start_usec if previous_frame_start_usec > 0 else 0

	crossing.frames += 1
	crossing.busy_samples.append(busy)

	if wall > 0:
		crossing.wall_max_usec = maxi(crossing.wall_max_usec, wall)

	if crossing.frames > _oe9a46a2a:
		push_error("MapBench: crossing to region %d never drained; aborting." % crossing.region)
		finish(1)
		return


	if not map._o8b5631f4():
		crossing.settle = _o0fd70c40
		return

	crossing.settle -= 1

	if crossing.settle <= 0:
		finish_crossing()




func run_micro_bench() -> void :
	var iterations: int = int(options.get("iterations", _oe564b908))

	var load_start: int = Time.get_ticks_usec()
	var cache: Dictionary = Storage.load(false, "map.kd")
	var load_usec: int = Time.get_ticks_usec() - load_start

	if cache.is_empty() or (cache.get("blobs", {}) as Dictionary).is_empty():
		print("MapBench: no cached regions in user://%s -- play a session first." % results.cache_file)
		return



	var parser: Map = Map.new()

	var decode_start: int = Time.get_ticks_usec()
	var blobs: Dictionary = parser._o3834af92(cache.get("blobs", {}))
	var decode_usec: int = Time.get_ticks_usec() - decode_start

	var region_ids: Array = blobs.keys()

	region_ids.sort()

	var iteration_totals: Array = []
	var region_details: Array = []
	var tiles_total: int = 0

	for iteration in iterations:
		var totals: Dictionary = {decompress = 0, parse = 0, sort = 0, batch = 0}
		var last_pass: bool = iteration == iterations - 1

		if last_pass:
			region_details.clear()
			tiles_total = 0

		for region_id in region_ids:
			var detail: Dictionary = _o46a69b49(parser, region_id, blobs[region_id])

			for stage in totals:
				totals[stage] += detail[stage]

			if last_pass:
				tiles_total += detail.tiles
				region_details.append(detail)

		totals.total = totals.decompress + totals.parse + totals.sort + totals.batch
		iteration_totals.append(totals)

	parser.free()

	results.micro = {
		iterations = iterations, 
		load_usec = load_usec, 
		decode_usec = decode_usec, 
		regions = region_ids.size(), 
		tiles_total = tiles_total, 
		best = _o3af8ca78(iteration_totals), 
		mean = _od926dacb(iteration_totals), 
		worst_regions = worst_regions(region_details)
	}

	_o96c6c06d()


func _o46a69b49(parser: Map, region_id: int, blob: Dictionary) -> Dictionary:
	var start: int = Time.get_ticks_usec()
	var raw: PackedByteArray = blob.d

	if blob.c:
		raw = blob.d.decompress(blob.s, FileAccess.COMPRESSION_GZIP)

	var decompress_usec: int = Time.get_ticks_usec() - start


	start = Time.get_ticks_usec()

	var tiles: Array = Map._o26874d98(raw, parser._o3ae6c90a())

	var parse_usec: int = Time.get_ticks_usec() - start

	var focus: Vector2i = MapParser._o3bae5b39(region_id).get_center()

	start = Time.get_ticks_usec()

	var ordered: Array = Map._od488f3da(tiles, focus)

	var sort_usec: int = Time.get_ticks_usec() - start

	start = Time.get_ticks_usec()

	var batches: Array = parser._oedfe8529(ordered)

	var batch_usec: int = Time.get_ticks_usec() - start

	return {
		region = region_id, 
		tiles = tiles.size(), 
		batches = batches.size(), 
		bytes_stored = blob.d.size(), 
		bytes_raw = raw.size(), 
		decompress = decompress_usec, 
		parse = parse_usec, 
		sort = sort_usec, 
		batch = batch_usec
	}


func _o3af8ca78(iteration_totals: Array) -> Dictionary:
	var best: Dictionary = iteration_totals[0]

	for totals in iteration_totals:
		if totals.total < best.total:
			best = totals

	return best


func _od926dacb(iteration_totals: Array) -> Dictionary:
	var mean: Dictionary = {decompress = 0, parse = 0, sort = 0, batch = 0, total = 0}

	for totals in iteration_totals:
		for stage in mean:
			mean[stage] += totals[stage]

	for stage in mean:
		mean[stage] = mean[stage] / iteration_totals.size()

	return mean


func worst_regions(region_details: Array) -> Array:
	var ranked: Array = region_details.duplicate()

	ranked.sort_custom( func(a: Dictionary, b: Dictionary) -> bool:
		return _of8ffad1f(a) > _of8ffad1f(b))

	return ranked.slice(0, 5)


func _of8ffad1f(detail: Dictionary) -> int:
	return detail.decompress + detail.parse + detail.sort + detail.batch


func _o96c6c06d() -> void :
	var micro: Dictionary = results.micro

	print("")
	print("--- Stage micro-bench: %d regions, %d tiles, best of %d iterations ---" % [
		micro.regions, micro.tiles_total, micro.iterations
	])
	print("  cache file read + JSON parse : %8.2f ms  (one-off at login)" % (micro.load_usec / 1000.0))
	print("  base64 blob decode           : %8.2f ms  (one-off at login)" % (micro.decode_usec / 1000.0))

	for stage in ["decompress", "parse", "sort", "batch"]:
		print("  %-29s: %8.2f ms  (mean %.2f ms)" % [
			stage + " (all regions)", micro.best[stage] / 1000.0, micro.mean[stage] / 1000.0
		])

	print("  %-29s: %8.2f ms" % ["TOTAL per full replay", micro.best.total / 1000.0])
	print("  worst regions (one pass):")

	for detail in micro.worst_regions:
		print("    region %-5d %5d tiles  %6d B raw  decompress %5d us  parse %6d us  sort %5d us  batch %5d us" % [
			detail.region, detail.tiles, detail.bytes_raw, 
			detail.decompress, detail.parse, detail.sort, detail.batch
		])




func start_simulation() -> void :



	Modules.GameSettings.reset_cache = false
	Modules.USERNAME = str(Modules.GameSettings.get("region_cache_user", ""))

	map = Map.new()
	map.name = "Map"

	add_child(map)


	var probe: FrameEndProbe = FrameEndProbe.new(self)
	probe.name = "FrameEndProbe"

	add_child(probe)

	await map.cache_loaded

	if map._o0abb2599.is_empty():
		print("MapBench: the mounted Map found no retained regions; skipping the simulation.")
		finish()
		return

	var region_ids: Array = map._o0abb2599.keys()

	region_ids.sort()







	var count: int = int(options.get("crossings", _oc7ffe96a))
	var start: int = window_start(region_ids, count)

	_o6e04e6ad = region_ids.slice(start, start + count)
	simulating = true

	print("")
	print("--- Streaming simulation: walking %d cached regions ---" % _o6e04e6ad.size())

	_obc3fc6d4()










func window_start(region_ids: Array, count: int) -> int:
	if region_ids.size() <= count:
		return 0

	var heaviest: int = 0
	var heaviest_size: int = -1

	for index in range(region_ids.size()):
		var blob = map._o0abb2599[region_ids[index]]

		if typeof(blob) != TYPE_DICTIONARY or not "s" in blob:
			continue

		var size: int = int(blob.s)

		if size > heaviest_size:
			heaviest_size = size
			heaviest = index

	return clampi(heaviest - count / 2, 0, region_ids.size() - count)


func _obc3fc6d4() -> void :
	if _o6e04e6ad.is_empty():
		simulating = false
		_oba721917()
		finish()
		return

	var region_id: int = _o6e04e6ad.pop_front()

	crossing = {
		region = region_id, 
		started_usec = Time.get_ticks_usec(), 
		frames = 0, 
		busy_samples = [], 
		wall_max_usec = 0, 
		settle = _o0fd70c40
	}

	map._oc9fb0d76(region_id)


func finish_crossing() -> void :
	var samples: Array = crossing.busy_samples

	samples.sort()

	var total_busy: int = 0

	for sample in samples:
		total_busy += sample

	_o5984f51c.append({
		region = crossing.region, 
		frames = crossing.frames, 
		wall_usec = Time.get_ticks_usec() - crossing.started_usec, 
		busy_total_usec = total_busy, 
		busy_max_usec = samples[-1] if not samples.is_empty() else 0, 
		busy_p95_usec = _o6a6bdd7d(samples, 0.95), 
		wall_max_usec = crossing.wall_max_usec
	})

	crossing = {}

	_obc3fc6d4()


func _o6a6bdd7d(sorted_samples: Array, fraction: float) -> int:
	if sorted_samples.is_empty():
		return 0

	return sorted_samples[mini(int(sorted_samples.size() * fraction), sorted_samples.size() - 1)]


func _oba721917() -> void :
	var busy_max: int = 0
	var frames_total: int = 0

	for entry in _o5984f51c:
		busy_max = maxi(busy_max, entry.busy_max_usec)
		frames_total += entry.frames

	results.sim = {
		crossings = _o5984f51c, 
		busy_max_usec = busy_max, 
		frames_total = frames_total
	}

	print("")
	print("--- Simulation results (Map busy time per frame; fill/evict budgets are %d/%d us) ---" % [
		Map._o6dc346fc, Map._o07219674
	])

	for entry in _o5984f51c:
		print("  region %-5d drained in %4d frames  busy max %6d us  p95 %6d us  total %8.2f ms  frame-wall max %6d us" % [
			entry.region, entry.frames, entry.busy_max_usec, entry.busy_p95_usec, 
			entry.busy_total_usec / 1000.0, entry.wall_max_usec
		])

	print("  worst Map frame overall: %d us across %d measured frames" % [busy_max, frames_total])

	if results.headless:
		print("  (headless: rendering quadrant rebuild cost is not included; run windowed for that.)")




func finish(exit_code: int = 0) -> void :
	simulating = false

	DirAccess.make_dir_recursive_absolute(_of90d894c)

	var path: String = "%s/%s.json" % [_of90d894c, results.label]
	var file: FileAccess = FileAccess.open(path, FileAccess.WRITE)

	if file:
		file.store_string(JSON.stringify(results, "\t"))
		file.close()

		print("")
		print("Results written to %s" % ProjectSettings.globalize_path(path))

	if "baseline" in options:
		compare_to_baseline(str(options.baseline))

	get_tree().quit(exit_code)


func compare_to_baseline(label: String) -> void :
	var path: String = "%s/%s.json" % [_of90d894c, label]
	var file: FileAccess = FileAccess.open(path, FileAccess.READ)

	if file == null:
		print("MapBench: no baseline capture named %s." % label)
		return

	var baseline: Variant = JSON.parse_string(file.get_as_text())

	if not baseline is Dictionary:
		print("MapBench: baseline %s is unreadable." % label)
		return

	print("")
	print("--- vs baseline \"%s\" ---" % label)

	if "micro" in results and "micro" in baseline:
		for stage in ["decompress", "parse", "sort", "batch", "total"]:
			print_delta(stage, baseline.micro.best.get(stage, 0), results.micro.best[stage])

	if "sim" in results and "sim" in baseline:
		print_delta("sim busy max", baseline.sim.get("busy_max_usec", 0), results.sim.busy_max_usec)
		print_delta("sim frames", baseline.sim.get("frames_total", 0), results.sim.frames_total)


func print_delta(stage: String, before: float, after: float) -> void :
	var change: String = "n/a"

	if before > 0:
		change = "%+.1f%%" % ((after - before) / before * 100.0)

	print("  %-14s: %10.2f -> %10.2f  (%s)" % [stage, before, after, change])




func parse_options() -> void :
	for argument in OS.get_cmdline_user_args():
		if not argument.begins_with("--"):
			continue

		var body: String = argument.substr(2)
		var separator: int = body.find("=")

		if separator == -1:
			options[body] = true
		else:
			options[body.substr(0, separator)] = body.substr(separator + 1)




func _process(_delta: float) -> void :
	previous_frame_start_usec = _od76c2c91
	_od76c2c91 = Time.get_ticks_usec()









class FrameEndProbe:
	extends Node

	var bench: MapBench

	func _init(target: MapBench) -> void :
		bench = target

	func _process(_delta: float) -> void :
		bench._o2a3fe8cb()
