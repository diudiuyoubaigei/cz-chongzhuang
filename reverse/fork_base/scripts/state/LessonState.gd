class_name LessonState

extends GameState










var seen: Dictionary = {}


var pending: Array[String] = []



var listed: bool = false








signal lesson_requested(id: String)




signal fact_reported(fact: String)



signal seen_listed()



signal cleared()


signal definitions_replaced()






func apply(info: Dictionary) -> void :
	match info.opcode:
		Opcodes.Lesson.List:
			seen.clear()

			for id in info.ids:
				seen[str(id)] = true

			listed = true

			seen_listed.emit()
			emit_changed()

		Opcodes.Lesson.Play:
			pending.append(str(info.id))

			lesson_requested.emit(str(info.id))

		Opcodes.Lesson.Definitions:

			if info.lessons.is_empty():
				return Log.error("Refused reloaded lessons that did not parse.", "Lessons")

			LessonBook.replace(info.lessons)

			definitions_replaced.emit()




func _obc2be6f8(id: String) -> bool:
	return seen.has(id)


func _oea025579() -> String:
	return pending.pop_front() if not pending.is_empty() else ""




func _o6a65d5af(id: String) -> void :
	if seen.has(id):
		return

	seen[id] = true

	LessonHandler._oa42ded26(id)

	emit_changed()





func report(fact: String) -> void :
	fact_reported.emit(fact)


func clear() -> void :
	seen.clear()
	pending.clear()

	listed = false

	cleared.emit()
