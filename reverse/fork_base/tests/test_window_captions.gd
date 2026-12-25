extends GutTest











var saved_touch: bool = false
var _o9d2d93ef: Vector2i = Vector2i.ZERO


var saved_fade_duration: float = 0.0






const _o162a3d4c = preload("res://tests/test_grant_moment.gd")






func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	_o9d2d93ef = get_window().size


func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch
	Modules._o8fc0f70e = saved_touch
	get_window().size = _o9d2d93ef


func _ob5196d37() -> void :
	await _ob4b69571(false, Vector2i(1280, 720), true)


func _obcc2e59a() -> void :
	await _ob4b69571(true, Vector2i(800, 450), false)


func _odf4a9d23() -> void :
	var holder: Node2D = _o162a3d4c.PlayerHolder.new()
	var gui: GUI = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	add_child_autofree(holder)
	holder.add_child(gui)

	await wait_process_frames(5)

	assert_null(gui.lesson_runner._oafa8bad6(null), "a world target")
	assert_null(gui.lesson_runner._oafa8bad6(gui.top_buttons), "a HUD button row")







func _ob4b69571(touch: bool, window: Vector2i, outside: bool) -> void :
	Platform._o8fc0f70e = touch
	Modules._o8fc0f70e = touch
	get_window().size = window

	var holder: Node2D = _o162a3d4c.PlayerHolder.new()
	var gui: GUI = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	add_child_autofree(holder)
	holder.add_child(gui)

	await wait_process_frames(5)

	var runner: LessonRunner = gui.lesson_runner

	gui.profile.show()

	await wait_process_frames(5)

	var strip: Control = LessonTargets._o2b136e48(ProfileEquipment._ocf627a6b)

	assert_not_null(strip, "the toolbelt strip is on screen")

	if strip != null:
		var placed: Rect2 = await place(runner, strip, "lessons:TOOLBELT_OUT")

		_o2c1b0a82(placed, _oed4aa2b6(runner, strip), _oed4aa2b6(runner, gui.profile.get_node("Frame")), outside, 
			"%s: the toolbelt caption" % window)

	gui.profile.hide()
	gui.crafting.show()

	await wait_process_frames(5)

	var scroll: Control = gui.crafting.recipe_scroll
	var placed_craft: Rect2 = await place(runner, scroll, "lessons:CRAFT_PICK")

	_o2c1b0a82(placed_craft, _oed4aa2b6(runner, scroll), _oed4aa2b6(runner, gui.crafting.get_node("Frame")), outside, 
		"%s: the craft caption" % window)








func _o2c1b0a82(placed: Rect2, target: Rect2, frame: Rect2, outside: bool, label: String) -> void :
	assert_false(placed.intersects(target), "%s does not cover its target" % label)

	if outside:
		assert_false(placed.intersects(frame), "%s stands outside the window" % label)






func place(runner: LessonRunner, target: Control, text: String) -> Rect2:
	var caption: LessonCaption = runner.caption

	caption.visible = true
	caption._o43030e4e(tr(text), [], null)


	await wait_process_frames(2)

	runner._o0885534c(_oed4aa2b6(runner, target), target)

	return caption.get_rect()





func _oed4aa2b6(runner: LessonRunner, control: Control) -> Rect2:
	return runner.get_global_transform().affine_inverse() * control.get_global_rect()
