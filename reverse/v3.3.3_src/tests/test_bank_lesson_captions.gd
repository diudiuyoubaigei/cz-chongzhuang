extends GutTest










var saved_touch: bool = false
var _o9d2d93ef: Vector2i = Vector2i.ZERO






const _o162a3d4c = preload("res://tests/test_grant_moment.gd")






func _o7594f807() -> void :
	saved_touch = Platform._o8fc0f70e
	_o9d2d93ef = get_window().size


func _o8d502f94() -> void :
	Platform._o8fc0f70e = saved_touch
	Modules._o8fc0f70e = saved_touch
	get_window().size = _o9d2d93ef


func _oef295612() -> void :
	await _ob4b69571(false, Vector2i(1280, 720))


func _oe1f45183() -> void :
	await _ob4b69571(true, Vector2i(800, 450))






func _ob4b69571(touch: bool, window: Vector2i) -> void :
	Platform._o8fc0f70e = touch
	Modules._o8fc0f70e = touch
	get_window().size = window

	var holder: Node2D = _o162a3d4c.PlayerHolder.new()
	var gui: GUI = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	add_child_autofree(holder)
	holder.add_child(gui)

	await wait_process_frames(5)

	gui.inventory.open()
	gui.bank.open()

	await wait_process_frames(10)

	var runner: LessonRunner = gui.lesson_runner
	var controls: Dictionary = {
		"the bank": gui.bank.frame, 
		"the close button": gui.bank.get_node("Container/Close Button"), 
		"the amount buttons": gui.inventory.buttons_frame
	}

	for step in [[gui.inventory.scroll, "lessons:BANK_DEPOSIT"], [gui.bank.scroll, "lessons:BANK_WITHDRAW"]]:
		var target: Control = step[0]
		var placed: Rect2 = place(runner, target, step[1])

		for label in controls:
			var control: Control = controls[label]


			if control.is_ancestor_of(target):
				var outside: bool = not placed.intersects(_oed4aa2b6(runner, control))

				assert_true(outside, "%s: the %s caption stands outside its panel" % [window, step[1]])

				continue

			assert_false(placed.intersects(_oed4aa2b6(runner, control)), "%s: the %s caption clears %s" % [window, step[1], label])






func place(runner: LessonRunner, target: Control, text: String) -> Rect2:
	var caption: LessonCaption = runner.caption

	caption.visible = true
	caption._o43030e4e(tr(text), [], null)
	caption._o3d076ba4(_oed4aa2b6(runner, target), Rect2(Vector2.ZERO, runner._o84628250()), runner.get_blocks())

	return caption.get_rect()





func _oed4aa2b6(runner: LessonRunner, control: Control) -> Rect2:
	return runner.get_global_transform().affine_inverse() * control.get_global_rect()
