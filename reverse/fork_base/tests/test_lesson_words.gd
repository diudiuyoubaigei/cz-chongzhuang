extends GutTest










var _o5bceda73: Dictionary = {}






func _o7594f807() -> void :
	LessonBook.ensure_loaded()

	_o5bceda73 = LessonBook.lessons.duplicate(true)


func _o8d502f94() -> void :
	LessonBook.use(_o5bceda73)


func _o1826dea0() -> void :
	assert_gt(LessonBook.get_ids().size(), 0, "the lessons are packed")

	for id in LessonBook.get_ids():
		var lesson: Dictionary = LessonBook._o4baf6903(id)

		assert_true(LessonBook._off50b81a(lesson), "%s has text for every key" % id)


		if lesson.get("enabled", true):
			assert_true(LessonBook.is_enabled(id), "%s may play" % id)


func _o17c4cf81() -> void :
	var written: Dictionary = LessonBook._o4baf6903("bank")
	var unwritten: Dictionary = written.duplicate(true)

	unwritten["title"] = "lessons:NO_SUCH_TITLE"

	LessonBook.use({"bank": written, "early": unwritten})

	assert_true(LessonBook.is_enabled("bank"), "a written lesson plays")
	assert_false(LessonBook.is_enabled("early"), "one ahead of its words does not")

	var list: LessonReplayList = _o9d6c9c73()

	assert_true(list._o13a2dc41().has("bank"), "the written one is listed")
	assert_false(list._o13a2dc41().has("early"), "the other is not")

	list.free()


func _o44742c71() -> void :
	assert_true(LessonBook._off50b81a({"title": "Hello there", "steps": [{"caption": "x"}]}), "plain words pass")


func _o9d6c9c73() -> LessonReplayList:
	var list: VBoxContainer = VBoxContainer.new()
	var empty: Label = Label.new()

	empty.name = "Empty"
	list.add_child(empty)
	list.set_script(load("res://scripts/teaching/LessonReplayList.gd"))

	add_child(list)

	return list as LessonReplayList
