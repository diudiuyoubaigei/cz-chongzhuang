extends GutTest












var board: Adventuring






const _o3fa2d311: PackedScene = preload("res://scenes/gui/elements/adventuring.tscn")


const _of81cd066: int = 5





func _o7594f807() -> void :
	board = _o3fa2d311.instantiate() as Adventuring

	add_child_autofree(board)

	board.active_task = {}
	board._o25889c3f = []

	for category in _of81cd066:
		board._o25889c3f.append(_off014a99(category))





func _off014a99(category: int) -> Dictionary:
	return {
		"task_key": "task_%d" % category, 
		"category": category, 
		"target_key": "rat", 
		"required_count": 5, 
		"featured": false, 
		"bonus_multiplier": 1.0, 
		"preview_experience": 10, 
		"preview_tokens": 1, 
		"preview_favour": 1
	}




func _od24fba37() -> int:
	return board.offers_container.get_children().filter( func(child: Node) -> bool: return not child.is_queued_for_deletion()).size()


func _oce5cdc07() -> void :
	assert_eq(Utils._oc5cdc485(Modules.Skills.Mining, "worm_basic"), tr("CRAFTING_GERUND_DIG_WORMS"))
	assert_eq(Utils._oc5cdc485(Modules.Skills.Mining, "sand"), tr("CRAFTING_GERUND_DIG"))
	assert_eq(Utils._oc5cdc485(Modules.Skills.Mining), tr("CRAFTING_GERUND_DIG"))
	assert_ne(tr("CRAFTING_GERUND_DIG_WORMS"), "CRAFTING_GERUND_DIG_WORMS", "the label is translated")


func _o6796efb9() -> void :
	board.category_button.pressed.emit()

	await wait_process_frames(2)





func tap(target: ListStaticCheckboxElement) -> void :
	for pressed in [true, false]:
		var event: InputEventMouseButton = InputEventMouseButton.new()

		event.button_index = MOUSE_BUTTON_LEFT
		event.pressed = pressed
		event.position = target.size / 2.0

		target._o18b9c298(event)





func _obb32878b(point: Vector2, pressed: bool) -> void :
	var event: InputEventMouseButton = InputEventMouseButton.new()

	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = pressed
	event.position = point
	event.global_position = point

	board.get_viewport().push_input(event)




func row(category: int) -> ListStaticCheckboxElement:
	return board._o5dead668(category)


func _o1715a5cb() -> void :
	await _o6796efb9()

	tap(row(0))
	tap(row(3))

	assert_eq(board.selected_categories, [0, 3] as Array[int])
	assert_eq(_od24fba37(), 2, "killing and fetch offers show")
	assert_eq(board.category_button.text, tr("A_CATEGORIES_PICKED") % 2)
	assert_true(row(0)._o976519b6(), "killing is ticked")
	assert_true(row(3)._o976519b6(), "fetch is ticked")
	assert_false(row(-1)._o976519b6(), "all is not")
	assert_true(board.category_picker.visible, "the picker stays up while ticking")


func _o8a96d7a7() -> void :
	await _o6796efb9()

	tap(row(0))
	tap(row(3))
	tap(row(0))

	assert_eq(board.selected_categories, [3] as Array[int])
	assert_eq(_od24fba37(), 1, "only fetch shows")
	assert_eq(board.category_button.text, row(3).text)


func _o61de7969() -> void :
	await _o6796efb9()

	row(2).checkmark.button_pressed = true

	assert_eq(board.selected_categories, [2] as Array[int])
	assert_eq(board.category_button.text, row(2).text)


func _o317baba8() -> void :
	await _o6796efb9()

	tap(row(1))
	tap(row(-1))

	assert_true(board.selected_categories.is_empty())
	assert_eq(_od24fba37(), _of81cd066, "every offer shows")
	assert_true(row(-1)._o976519b6(), "all is ticked")
	assert_false(row(1)._o976519b6(), "processing is not")
	assert_eq(board.category_button.text, row(-1).text)

	tap(row(-1))

	assert_true(row(-1)._o976519b6(), "all stays ticked with nothing else ticked")


func _o5afcd164() -> void :
	var labels: Array[String] = ["ALL", "ADVENTURING_KILLING", "ADVENTURING_PROCESSING", "GATHERING", "ADVENTURING_FETCH", 
		"ADVENTURING_RETRIEVAL"]

	assert_eq(board._o69eb2f9e.get_child_count(), _of81cd066 + 1)

	for index in labels.size():
		assert_eq(row(index - 1).text, labels[index], "row %d" % index)


func _o5ab802a7() -> void :
	await _o6796efb9()

	board.category_button.pressed.emit()

	assert_false(board.category_picker.visible, "the button closes it")

	await _o6796efb9()


	_obb32878b(Vector2(2, 2), true)
	_obb32878b(Vector2(2, 2), false)

	assert_false(board.category_picker.visible, "a tap outside closes it")

	await _o6796efb9()

	var escape: InputEventAction = InputEventAction.new()

	escape.action = "close"
	escape.pressed = true

	board.get_viewport().push_input(escape)

	assert_false(board.category_picker.visible, "escape closes it")
	assert_true(MenuPopup._ob6e169ca(), "the panel keeps that escape from closing it too")
