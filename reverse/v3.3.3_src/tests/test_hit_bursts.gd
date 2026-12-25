extends GutTest








const _o0438d570: Dictionary = {
	Enums.Hits.Critical: Enums.Effects.Critical, 
	Enums.Hits.Cleave: Enums.Effects.Cleave, 
	Enums.Hits.Splash: Enums.Effects.Splash, 
	Enums.Hits.Burning: Enums.Effects.FlameBurst, 
	Enums.Hits.Freezing: Enums.Effects.FrostBurst
}






func _ocb34d062() -> void :
	assert_eq(Modules._ob3bd3650.size(), _o0438d570.size())

	for _0 in _o0438d570:
		assert_eq(Modules._ob3bd3650.get(_0), _o0438d570[_0], Enums.Hits.keys()[_0])


func _o313f7bf0() -> void :
	for _1 in Modules._ob3bd3650.values():
		var _2: Dictionary = Modules._o23cccf32.get(_1, {})

		assert_true(_2.get("one_shot", false), Enums.Effects.keys()[_1])


func _o940f4071() -> void :
	assert_true(Modules._o7c2ce4f0.has(Modules.Hits.Splash))
