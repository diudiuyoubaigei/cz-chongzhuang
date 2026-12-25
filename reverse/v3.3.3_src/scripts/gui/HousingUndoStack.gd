class_name HousingUndoStack

extends RefCounted












var undo_steps: Array[Dictionary] = []


var redo_steps: Array[Dictionary] = []






const _oeebcd44a: int = 50
















static func _o43f97e25(changes: Array, resolve: Callable = Callable()) -> Array[Dictionary]:
	var ops: Array[Dictionary] = []

	for index in range(changes.size() - 1, -1, -1):
		var change: Dictionary = changes[index]
		var before: Variant = change.before
		var after: Variant = change.after
		var standing: Variant = after if after == null or not resolve.is_valid() else resolve.call(after)
		var op: Dictionary

		if before == null:
			op = HousingBuildQueue._oe52c5498(standing)
		elif after == null:
			op = HousingBuildQueue._o07d07e29(str(before.key), Vector2i(int(before.x), int(before.y)), int(before.layer), bool(before.flipped))
		elif int(before.id) == int(after.id):
			op = HousingBuildQueue._o2cf3b553(standing, Vector2i(int(before.x), int(before.y)), int(before.layer), bool(before.flipped))
		else:
			op = HousingBuildQueue._o100f51e8(standing, str(before.key), bool(before.flipped))

		op["undoes"] = change
		ops.append(op)

	return ops





static func _o3f0519de(piece: Dictionary, builder: String) -> bool:
	return str(piece.get("placed_by", "")) == builder









func record(changes: Array, purpose: String, gesture: int) -> void :
	if purpose == HousingBuildQueue._od10a8f1f or purpose == HousingBuildQueue.PURPOSE_PASTE:
		redo_steps.clear()

	if changes.is_empty():
		return

	var steps: Array[Dictionary] = redo_steps if purpose == HousingBuildQueue._o1668981b else undo_steps

	if not steps.is_empty() and int(steps.back().gesture) == gesture:
		steps.back().changes.append_array(changes)
		return

	steps.append({"gesture": gesture, "changes": changes.duplicate()})

	if steps.size() > _oeebcd44a:
		steps.pop_front()








func _o000b5a6b(refused: Array, purpose: String, gesture: int) -> void :
	if purpose != HousingBuildQueue._o1668981b and purpose != HousingBuildQueue._o03f386bd:
		return

	var changes: Array = []

	for entry in refused:
		if entry.op.has("undoes"):
			changes.push_front(entry.op.undoes)

	if changes.is_empty():
		return

	var steps: Array[Dictionary] = undo_steps if purpose == HousingBuildQueue._o1668981b else redo_steps

	steps.append({"gesture": gesture, "changes": changes})




func _o5fbbc004() -> Dictionary:
	return {} if undo_steps.is_empty() else undo_steps.pop_back()




func _o797baf56() -> Dictionary:
	return {} if redo_steps.is_empty() else redo_steps.pop_back()


func can_undo() -> bool:
	return not undo_steps.is_empty()


func can_redo() -> bool:
	return not redo_steps.is_empty()


func clear() -> void :
	undo_steps.clear()
	redo_steps.clear()
