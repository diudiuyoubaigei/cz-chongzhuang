class_name ListStaticOrderedCheckboxElement

extends ListStaticCheckboxElement










var draggable: bool = false


var _o91c56a7b: bool = false






const _o818266d4: float = 0.75






signal dropped(key: Variant, target: Variant)


signal carry_pressed(key: Variant)






func _ready() -> void :
	super._ready()

	checkmark.gui_input.connect(_o1d49906b)



	LongPress.watch(self, Callable())




func set_draggable(ordered: bool) -> void :
	draggable = ordered




func _o85f865df(lifted: bool) -> void :
	modulate.a = SlotElement._oe6c8aab6 if lifted else 1.0





func _o1d49906b(event: InputEvent) -> void :

	if not event.is_action_pressed("ui_pick_up") and not (_o91c56a7b and event.is_action_pressed("ui_accept")):
		return

	checkmark.accept_event()
	carry_pressed.emit(key)




func _get_drag_data(_at_position: Vector2) -> Variant:

	if not draggable or not LongPress._obc653593(self):
		return null

	var preview: Control = Control.new()
	var copy: Control = duplicate(0) as Control

	copy.size = size
	preview.modulate.a = _o818266d4
	preview.add_child(copy)

	set_drag_preview(preview)

	return {"ordered_row": self}





func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:

	if not draggable or not data is Dictionary or not data.get("ordered_row") is ListStaticOrderedCheckboxElement:
		return false

	return (data.ordered_row as Node).get_parent() == get_parent()





func _drop_data(_at_position: Vector2, data: Variant) -> void :
	dropped.emit((data.ordered_row as ListStaticOrderedCheckboxElement).key, key)
