extends GutTest








var driver: Node = null






const AGENT_DRIVER: GDScript = preload("res://scripts/tools/AgentDriver.gd")


const _ob31fd474: float = 1000.0 / 30.0






func _o7594f807() -> void :
	driver = autofree(AGENT_DRIVER.new())


func _oe54e0d5c() -> void :
	var _0: int = driver._oc7e2a6eb(180, Vector2i(2560, 1440))
	var _1: int = driver._oc7e2a6eb(1000, Vector2i(2752, 2064))

	assert_eq(_0, 180 * 2560 * 1440 * 4)
	assert_lt(_0, AGENT_DRIVER._o49cf8266)
	assert_gt(_1, AGENT_DRIVER._o49cf8266)


func _oa71b69bf() -> void :
	var _2: Array = [{"frame_ms": 33.2}, {"frame_ms": 33.6}, {"frame_ms": 34.9}]
	var _3: Dictionary = driver._oeeb0d864(_2, _ob31fd474)

	assert_false(_3.dropped)
	assert_eq(_3.slow_frames, 0)
	assert_almost_eq(_3.longest_ms, 34.9, 0.001)


func _o2af5d58d() -> void :
	var _4: Array = [{"frame_ms": 33.3}, {"frame_ms": 66.7}, {"frame_ms": 33.3}]
	var _5: Dictionary = driver._oeeb0d864(_4, _ob31fd474)

	assert_true(_5.dropped)
	assert_eq(_5.slow_frames, 1)
	assert_almost_eq(_5.longest_ms, 66.7, 0.001)
