extends GutTest











var saved_rtt: int


var _o0b3dd654: int


var _ob0af1a32: int


var _o5dc07a0e: bool


var _o4dd05548: bool


var saved_server_time: int






func _o7594f807() -> void :
	saved_rtt = Network.rtt
	_o0b3dd654 = Network.jitter
	_ob0af1a32 = Network._o4dc6462a
	_o5dc07a0e = Network._oe5397216
	_o4dd05548 = Network.server_time_rtt_calibrated
	saved_server_time = Modules._oa0f5cfbb
	Network._o063d38e8()


func _o8d502f94() -> void :
	Network.rtt = saved_rtt
	Network.jitter = _o0b3dd654
	Network._o4dc6462a = _ob0af1a32
	Network._oe5397216 = _o5dc07a0e
	Network.server_time_rtt_calibrated = _o4dd05548
	Modules._oa0f5cfbb = saved_server_time


func _o394fe3c4() -> void :
	Network._o26ab98a5(80)

	assert_eq(Network.rtt, 80, "first RTT sample should initialize the smoothed value")
	assert_eq(Network.jitter, 0, "one sample cannot establish variation")
	assert_eq(Network._o4dc6462a, 80, "raw sample should be retained for the next delta")


func _o42bc9b74() -> void :
	Network._o26ab98a5(80)
	Network._o26ab98a5(120)

	assert_eq(Network.rtt, 88, "RTT should use the configured 80/20 exponential average")
	assert_eq(Network.jitter, 40, "jitter should reflect consecutive server RTT samples")


func _o4eceeac8() -> void :
	Network._o26ab98a5(-1)

	assert_eq(Network.rtt, 0, "negative RTT should clamp to zero")
	assert_eq(Network._o4dc6462a, 0, "stored raw RTT should also remain non-negative")


func _oa24dc301() -> void :
	Network._o26ab98a5(80)
	Network._oa50f2291(1000, 2000)

	assert_eq(Modules._oa0f5cfbb, 960, "offset should subtract the estimated 40ms one-way transit")
	assert_almost_eq(Network._o8b3f8ebb(1040), 2.0, 0.0001, 
		"mapped server timestamp should land on the local monotonic timeline")


func _oc4df90cb() -> void :
	Network._oa50f2291(1000, 2000)
	assert_eq(Modules._oa0f5cfbb, 1000, "login sample should establish a provisional receive-time offset")

	Network._o26ab98a5(80)
	Network._oa50f2291(1100, 2100)

	assert_eq(Modules._oa0f5cfbb, 960, "first RTT-aware sample should replace, not smooth, the provisional offset")
	assert_true(Network.server_time_rtt_calibrated, "replacement sample should mark the clock calibrated")


func _obb6afb14() -> void :
	assert_true(MovementController.is_sequence_newer(0, 32767), "zero should follow the maximum sequence")
	assert_false(MovementController.is_sequence_newer(32767, 0), "maximum should be stale after zero")
	assert_false(MovementController.is_sequence_newer(42, 42), "duplicate sequence should be rejected")


func _oa545fed7() -> void :
	var _0: MovementController = MovementController.new()
	var _1: CharacterBody2D = CharacterBody2D.new()

	_1.position = Vector2(10.0, 20.0)
	_0.entity = _1
	_0._o84887acc = 42
	_0._od9b7c0cd(42, Vector2(10.1, 20.2), false)
	_0._o2ec7214e(1.0)

	assert_eq(_1.position, Vector2(10.1, 20.2), 
		"duplicate-ack idle snapshot should settle at its exact authoritative position")

	_1.free()


func _o4b6c11bd() -> void :
	var _2: MovementController = MovementController.new()

	_2._o84887acc = 32766
	_2.last_correction_seq = 32766
	_2._od9b7c0cd(32767, Vector2.ZERO, true)
	_2._od9b7c0cd(0, Vector2.ZERO, true)

	assert_eq(_2._o84887acc, 0, "owner acknowledgement should cross wrap")
	assert_eq(_2.last_correction_seq, 0, "correction baseline should follow accepted owner responses")


func _o98f693f7() -> void :
	Network.rtt = 100
	Network.jitter = 20

	var _3: MovementController = MovementController.new()

	assert_almost_eq(_3._obe4333ef(), 0.18, 0.0001, 
		"delay should include 100ms cadence, 50ms one-way latency, and 30ms jitter margin")
