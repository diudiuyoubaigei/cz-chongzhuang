class_name ControlArrow

extends Node2D











var target: Control








func follow(control: Control) -> void :
	target = control

	refresh()


func refresh() -> void :

	if not is_instance_valid(target):
		queue_free()

		return

	visible = target.is_inside_tree() and target.is_visible_in_tree() and ControlFlash._obe4c902c(target)

	if visible:
		ControlFlash._o5df86b6f(self, target)


func _o5093d451() -> bool:
	return visible and not is_queued_for_deletion() and is_instance_valid(target) and target.is_visible_in_tree()


func _process(_delta: float) -> void :
	refresh()
