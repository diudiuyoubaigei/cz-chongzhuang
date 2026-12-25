extends GutTest









const _o56a1d159: String = "res://scenes/gui/elements/skill_tracker.tscn"


const _o7aefa5ad: float = 120.0






func _o45e549b7() -> DraggableTracker:
	var _0: DraggableTracker = (load(_o56a1d159) as PackedScene).instantiate() as DraggableTracker

	add_child_autofree(_0)

	await wait_process_frames(2)


	_0.show()

	return _0




func grow(_1: DraggableTracker) -> void :
	var _2: Control = Control.new()

	_2.custom_minimum_size = Vector2(0.0, _o7aefa5ad)
	_1.container.add_child(_2)

	await wait_process_frames(2)

func _oda3ae9e0() -> void :
	var _3: DraggableTracker = await _o45e549b7()
	var _4: float = _3.frame.size.y

	await grow(_3)

	assert_gt(_3.frame.size.y, _4, "the frame grew with its content")

	var _5: Vector2 = _3.frame.position

	_3._o7869b4b7()

	assert_eq(_3.frame.position, _5, "the fraction was taken at the grown size, so it does not drift")

func _oae97ceb8() -> void :
	var _6: DraggableTracker = await _o45e549b7()

	await grow(_6)

	var _7: Vector2 = _6._o3f5c7578()

	assert_almost_eq(_6.position_ratio.y * _7.y, _6.frame.position.y, 0.5)

func _oc3d68342() -> void :
	var _8: DraggableTracker = await _o45e549b7()

	_8.handle_hud_scaled(200)

	var _9: Vector2 = _8._o7d7ede33()
	var _10: Vector2 = _8._od25041f5()

	assert_eq(_9, _8.frame.size * 2.0, "measured as drawn")
	assert_almost_eq(_8._o3f5c7578().x, maxf(_10.x - _9.x, 0.0), 0.01)

	_8.frame.position = _8._oc9a09368(_10)

	assert_lte(_8.frame.position.x + _9.x, _10.x + 0.5, "its right edge on screen")
	assert_lte(_8.frame.position.y + _9.y, _10.y + 0.5, "its bottom edge on screen")

func _o4b32c21d() -> void :
	var _11: DraggableTracker = await _o45e549b7()


	_11.position_ratio = Vector2(1.0, 0.0)
	_11.apply_position_ratio()

	_11.handle_hud_scaled(150)

	var _12: float = _11.frame.position.x + _11._o7d7ede33().x

	assert_almost_eq(_12, _11._od25041f5().x, 0.5)

	_11.handle_hud_reset()

	assert_eq(_11.frame.scale, Vector2.ONE)
	assert_almost_eq(_11.frame.position.x + _11.frame.size.x, _11._od25041f5().x, 0.5)


func _o398aaa6c() -> void :
	var _13: DraggableTracker = await _o45e549b7()
	var _14: HudSlot = HudSlot.new("test_scale_only", _13.frame, true, null, false, true)
	var _15: Dictionary = Modules.GameSettings.hud_layout

	assert_false(_14._o3ff1f1aa, "never hidden by the mode")

	_15["test_scale_only"] = {"scale": 150}

	_14.apply()

	_15.erase("test_scale_only")

	assert_eq(_13.frame.scale, Vector2(1.5, 1.5))
	assert_false(_14.adopted, "the tracker keeps placing it")
	assert_eq(_14._ob7b347b9(), 150)
