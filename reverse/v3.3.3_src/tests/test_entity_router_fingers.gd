extends GutTest













var router: EntityInputRouter


var previous_router: EntityInputRouter = null






func _o7594f807() -> void :
	previous_router = EntityInputRouter.active
	router = add_child_autofree(EntityInputRouter.new()) as EntityInputRouter


func _o8d502f94() -> void :
	EntityInputRouter.active = previous_router






func _oad00f0bf(_0: int, _1: bool, _2: bool = false) -> InputEventScreenTouch:
	var _3: InputEventScreenTouch = InputEventScreenTouch.new()

	_3.index = _0
	_3.pressed = _1
	_3.long_press = _2

	return _3


func _o493b6865() -> void :
	router.process_raw_touch(_oad00f0bf(0, true))
	router.process_raw_touch(_oad00f0bf(0, true, true))

	assert_eq(router.fingers_down.size(), 1, "one finger while it rests")
	assert_eq(router.primary_touch_index, 0, "still the primary")

	router.process_raw_touch(_oad00f0bf(0, false))

	assert_true(router.fingers_down.is_empty(), "none once it lifts")
	assert_eq(router.primary_touch_index, -1, "and no primary")

	router.process_raw_touch(_oad00f0bf(0, true))

	assert_eq(router.fingers_down.size(), 1, "the next tap is one finger, not a pinch")


func _o6c30e5c5() -> void :
	router.process_raw_touch(_oad00f0bf(0, true))
	router.process_raw_touch(_oad00f0bf(1, true))

	assert_eq(router.fingers_down.size(), 2, "two fingers down")

	router.process_raw_touch(_oad00f0bf(1, false))

	assert_eq(router.fingers_down.keys(), [0], "the first finger is left")


func _oa3f79baa() -> void :
	var _4: InputEventScreenTouch = _oad00f0bf(0, false)

	_4.canceled = true

	router.process_raw_touch(_oad00f0bf(0, true))
	router.process_raw_touch(_4)
	router.process_raw_touch(_oad00f0bf(0, true, true))

	assert_eq(router.fingers_down.size(), 1, "one finger")

	router.process_raw_touch(_oad00f0bf(0, false, true))

	assert_true(router.fingers_down.is_empty(), "none once it lifts")


func _o75dfaf69() -> void :
	router.process_raw_touch(_oad00f0bf(0, true))
	router.process_raw_touch(_oad00f0bf(1, true))
	router.notification(NOTIFICATION_APPLICATION_FOCUS_OUT)

	assert_true(router.fingers_down.is_empty(), "no finger left")
