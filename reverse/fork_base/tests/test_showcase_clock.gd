extends GutTest










const WORLD: int = 1000000
const LOCAL: int = 5000


const _odb4daf9c: int = 1000


const _o67831618: float = 0.001








func feed(clock: ShowcaseClock, jitters: Array) -> void :
	for index in jitters.size():
		clock._o8578c224(WORLD + index * _odb4daf9c, LOCAL + index * _odb4daf9c + jitters[index])




func _o254cd479() -> void :
	var clock: ShowcaseClock = ShowcaseClock.new()

	clock._o8578c224(WORLD, LOCAL)

	assert_true(clock.started)
	assert_eq(clock.delay, ShowcaseClock._o6ac8c03f, "it starts at 1.5 s")
	assert_almost_eq(clock._o3d6ca2fe(LOCAL), WORLD - 1500.0, _o67831618, "1.5 s behind at arrival")
	assert_almost_eq(clock._o3d6ca2fe(LOCAL + 1500), float(WORLD), _o67831618, "its last sample shows 1.5 s later")


func _oe1c96227() -> void :
	var clock: ShowcaseClock = ShowcaseClock.new()

	clock._o8578c224(WORLD, LOCAL)

	assert_almost_eq(clock._o3d6ca2fe(LOCAL + 700) - clock._o3d6ca2fe(LOCAL), 700.0, _o67831618)




func _o85e2811a() -> void :
	var clock: ShowcaseClock = ShowcaseClock.new()

	feed(clock, [0, 0, 0])

	assert_almost_eq(clock.delay, ShowcaseClock._o1d4b7c23, _o67831618, "no jitter, the shortest delay")

	var before: float = clock._o33686b9e

	clock.advance(1.0)

	assert_almost_eq(clock._o33686b9e - before, 50.0, _o67831618, "one second of real time moves it 50 ms")

	for step in 20:
		clock.advance(1.0)

	assert_almost_eq(clock._o33686b9e, clock._ob19af6c0, _o67831618, "it arrives and stops there")
	assert_almost_eq(clock._ob19af6c0, WORLD - LOCAL - ShowcaseClock._o1d4b7c23, _o67831618, "1.2 s behind the arrivals")


func _of34758fc() -> void :
	var clock: ShowcaseClock = ShowcaseClock.new()

	feed(clock, [0, 900])

	var before: float = clock._o33686b9e

	clock.advance(0.016)

	assert_true(absf(clock._o33686b9e - before) <= 0.05 * 16.0 + _o67831618, "at most 0.8 ms over a 16 ms frame")




func _of0e966fe() -> void :
	var clock: ShowcaseClock = ShowcaseClock.new()

	feed(clock, [0, 200, 0, 200])

	assert_almost_eq(clock.get_jitter(), 100.0, _o67831618, "a mean deviation of 100 ms")
	assert_almost_eq(clock.delay, ShowcaseClock._o20172e20 + 200.0, _o67831618, "1.2 s plus twice the jitter")


func _o3b1cdd78() -> void :
	var clock: ShowcaseClock = ShowcaseClock.new()

	feed(clock, [0, 1500, 0, 1500])

	assert_eq(clock.delay, ShowcaseClock._o229cbcb1)


func _oe8c1faa7() -> void :
	var clock: ShowcaseClock = ShowcaseClock.new()
	var jitters: Array = [0, 600, 0, 600]

	for step in ShowcaseClock._od3a22e9a:
		jitters.append(300)

	feed(clock, jitters)

	assert_almost_eq(clock.delay, ShowcaseClock._o1d4b7c23, _o67831618)




func _o3fecb6bd() -> void :
	var clock: ShowcaseClock = ShowcaseClock.new()

	feed(clock, [0, 1500, 0])
	clock.reset()

	assert_false(clock.started)
	assert_eq(clock._o262f6916(LOCAL), -1, "no chunk yet")
	assert_eq(clock.delay, ShowcaseClock._o6ac8c03f)

	clock._o8578c224(WORLD * 2, LOCAL)

	assert_almost_eq(clock._o3d6ca2fe(LOCAL), WORLD * 2 - 1500.0, _o67831618, "mapped from the new world")


func _o44bc59ac() -> void :
	var clock: ShowcaseClock = ShowcaseClock.new()

	feed(clock, [0, 0])

	assert_eq(clock._o262f6916(LOCAL + _odb4daf9c + 2500), 2500)
