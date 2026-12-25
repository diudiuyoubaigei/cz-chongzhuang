class_name SkillTracker

extends DraggableTracker

























@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"


@onready var _o7700d057: Label = $"Frame/Container/Header/Elements/Duration"


@onready var rows_container: VBoxContainer = $"Frame/Container/Content/Rows"


@onready var _o2f73af5f: PanelContainer = $"Frame/Container/Content"






var state: SkillTrackerState = SkillTrackerState.new()


var row_scene: PackedScene = preload("res://resources/skill_tracker_row.tscn")


var rows: Dictionary = {}


var refresh_elapsed: float = 0.0









const _odec53043: float = 1.0






func _ready() -> void :
	NetEvents.skill_updated.connect(_o5fbecbf2)

	state.changed.connect(refresh_rows)
	state.pins_changed.connect(_o1fe400b2)


	enabled = Modules.GameSettings.show_skill_tracker

	super ()




func _o5fbecbf2(info: Dictionary) -> void :
	state.apply(info)








func _o57c8b62b(entries: Array) -> void :
	state._o57c8b62b(entries, StateHub.skills.skills)







func _od1b1184f(type: int) -> bool:
	if not state.pin(type, StateHub.skills._oc82a004c(type)):
		return false

	send_pins()

	return true





func unpin_skill(type: int) -> bool:
	if not state._o83f05314(type):
		return false

	send_pins()

	return true


func _of8f2dc99(type: int) -> bool:
	return state._of8f2dc99(type)





func send_pins() -> void :
	var entries: Array = state._o42df0591()
	var data: Dictionary = {"count_byte": entries.size()}



	for i in entries.size():
		data["type_%d_byte" % i] = entries[i].type
		data["experience_%d_int" % i] = entries[i].experience

	Network.send(Packets.Settings, Opcodes.Settings.SkillTrackerPins, data)


func _o1fe400b2() -> void :
	build_rows()

	refresh_visibility()


func build_rows() -> void :


	for existing in rows_container.get_children():
		rows_container.remove_child(existing)
		existing.queue_free()

	rows.clear()

	for type in state.pins:
		var row: SkillTrackerRow = row_scene.instantiate() as SkillTrackerRow


		rows_container.add_child(row)

		row.set_skill(type)
		row.reset_pressed.connect(_o1d3af5f3)
		row.unpin_pressed.connect(_o8a31020e)

		rows[type] = row



	_o46b8768c()
	refresh_rows()


func refresh_rows() -> void :
	var now_ms: int = Time.get_ticks_msec()

	_o7700d057.text = SkillTrackerState._oae91a6b2(state._obda4809f(now_ms))

	for type in rows:
		rows[type].display(state, now_ms)




func _o1d3af5f3(type: int) -> void :
	if state.reset(type):
		send_pins()




func _o8a31020e(type: int) -> void :
	unpin_skill(type)


func handle_reset_all_button() -> void :
	if state._od2ff3339():
		send_pins()



func refresh_visibility() -> void :

	if not enabled:
		if visible:
			close()

		set_process(false)

		return

	var has_pins: bool = not state.pins.is_empty()




	if not has_pins:
		if visible:
			close()

		set_process(false)

		return

	rows_container.visible = not collapsed
	_o2f73af5f.visible = rows_container.visible


	set_process(true)



	if not visible or fading_out:
		open()


func _exit_tree() -> void :
	if NetEvents.skill_updated.is_connected(_o5fbecbf2):
		NetEvents.skill_updated.disconnect(_o5fbecbf2)




func _process(delta: float) -> void :
	refresh_elapsed += delta

	if refresh_elapsed < _odec53043:
		return

	refresh_elapsed = 0.0

	refresh_rows()
