extends GutTest










const _o3fb82270: int = 1


const _o4911953a: int = 3000









func settle(link: ShowcaseLink) -> void :
	var deadline: int = Time.get_ticks_msec() + _o4911953a

	while link.state in [ShowcaseLink.State.CONNECTING, ShowcaseLink.State.CONNECTED] and Time.get_ticks_msec() < deadline:
		OS.delay_msec(10)
		link.update(Time.get_ticks_msec())




func _o2600dee3() -> void :
	assert_eq(ShowcaseLink._od7874775(1, 0.0), 1.0)
	assert_eq(ShowcaseLink._od7874775(2, 0.0), 2.0)
	assert_eq(ShowcaseLink._od7874775(3, 0.0), 4.0)
	assert_eq(ShowcaseLink._od7874775(5, 0.0), 16.0)
	assert_eq(ShowcaseLink._od7874775(6, 0.0), 30.0, "capped")
	assert_eq(ShowcaseLink._od7874775(40, 0.0), 30.0, "still capped")


func _o9d8c218e() -> void :
	assert_eq(ShowcaseLink._od7874775(3, -1.0), 3.0)
	assert_eq(ShowcaseLink._od7874775(3, 1.0), 5.0)


func _o97867f57() -> void :
	assert_eq(ShowcaseLink._o17bb176e(0, 1.0), 5000, "the first wait has no jitter")
	assert_eq(ShowcaseLink._o17bb176e(1, 0.0), 6000)
	assert_eq(ShowcaseLink._o17bb176e(3, 0.0), 9000)
	assert_eq(ShowcaseLink._o17bb176e(9, 0.0), 35000, "capped with the dial backoff")


func _o18ea0cd6() -> void :
	var link: ShowcaseLink = ShowcaseLink.new()

	link.subscribed = true
	link.answered = true
	link._o490f8a5e(3600000)

	assert_eq(link.resends, 0, "answered")

	link.subscribed = false
	link.answered = false
	link._o490f8a5e(3600000)

	assert_eq(link.resends, 0, "not subscribed")




func _o2c86ecd9() -> void :
	var link: ShowcaseLink = ShowcaseLink.new()

	watch_signals(link)

	link.host = "127.0.0.1"
	link.port = _o3fb82270
	link._o72776d88(Time.get_ticks_msec())

	settle(link)

	assert_eq(link.state, ShowcaseLink.State.WAITING, "waiting to retry")
	assert_eq(link._oa9575c60, 1)
	assert_false(link.subscribed)
	assert_signal_not_emitted(link, "lost", "nothing was live to fall back from")
	assert_false(link.received, "the hub never answered")
	assert_true(link.deadline - Time.get_ticks_msec() <= 1250, "the first retry within 1 s and its jitter")

	link.close()


func _o61b0f127() -> void :
	var link: ShowcaseLink = ShowcaseLink.new()

	link.host = "127.0.0.1"
	link.port = _o3fb82270
	link._o72776d88(Time.get_ticks_msec())

	settle(link)

	link.update(link.deadline)
	settle(link)

	assert_eq(link._oa9575c60, 2, "a second failure, however briefly the dial looked connected")
	assert_true(link.deadline - Time.get_ticks_msec() > 1250, "a longer wait the second time")
	assert_eq(link.state, ShowcaseLink.State.WAITING)

	link.close()


func _oa7342808() -> void :
	var link: ShowcaseLink = ShowcaseLink.new()

	link.host = "127.0.0.1"
	link.port = _o3fb82270
	link._o72776d88(Time.get_ticks_msec())

	settle(link)
	link._oec827ae9()
	link.update(Time.get_ticks_msec() + 3600000)

	assert_eq(link.state, ShowcaseLink.State.HALTED, "not even an hour later")


func _o8dd1310e() -> void :
	var link: ShowcaseLink = ShowcaseLink.new()

	link.host = "127.0.0.1"
	link.port = _o3fb82270
	link._o72776d88(Time.get_ticks_msec())

	settle(link)
	link._od27aa3ee(false, Time.get_ticks_msec())
	link.update(link.deadline + 60000)

	assert_eq(link.state, ShowcaseLink.State.WAITING, "no dial while unwatched")

	link._od27aa3ee(true, Time.get_ticks_msec())
	link.update(link.deadline)

	assert_true(link.state in [ShowcaseLink.State.CONNECTING, ShowcaseLink.State.CONNECTED, ShowcaseLink.State.WAITING], "dialled again")
	assert_true(link.state != ShowcaseLink.State.WAITING or link._oa9575c60 == 2, "a refused redial counts as the second attempt")

	link.close()


func _o297987d7() -> void :
	var link: ShowcaseLink = ShowcaseLink.new()

	link._od27aa3ee(false, 0)
	link._od27aa3ee(true, 0)

	assert_false(link.subscribed)
	assert_eq(link.state, ShowcaseLink.State.CLOSED)
