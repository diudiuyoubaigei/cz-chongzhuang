class_name PartyMemberElement

extends Button

















@onready var _o8a4dedbf: TextureRect = $"Container/Crown"


@onready var name_label: Label = $"Container/Name"


@onready var level_label: Label = $"Container/Level"


@onready var _o67ac75dc: Label = $"Container/Location"


@onready var _o18ec7e27: Tooltip = $"Container/Shield"


@onready var _o3a0eb8ed: TextureRect = $"Container/Shield/Icon"


@onready var ready_icon: TextureRect = $"Container/Ready"






var key: String = ""


var display_name: String = ""








signal context_requested(member_id: String, position: Vector2)






func _ready() -> void :
	LongPress.watch(self, _o804758e6)


	pressed.connect(_o838523fd)



func _o838523fd() -> void :

	if Modules._o8fc0f70e:
		return

	context_requested.emit(key, _o605d491b())





func populate(data: Dictionary) -> void :
	key = str(data.get("id", ""))
	display_name = str(data.get("name", ""))

	name_label.text = display_name
	level_label.text = tr("P_MEMBER_LEVEL") % int(data.get("level", 0))

	_o8a4dedbf.visible = bool(data.get("is_leader", false))

	_o67ac75dc.text = StateHub.party._o27576706(data)

	_o42262f5a(bool(data.get("experience_share", false)), int(data.get("failed_gate", 0)))
	apply_ready(bool(data.get("ready_check", false)), int(data.get("ready", PartyState.READY_UNANSWERED)))





func _o42262f5a(experience_share: bool, failed_gate: int) -> void :
	var blocked: bool = experience_share and failed_gate != 0

	_o3a0eb8ed.texture = PartyState._o3e7cace0 if experience_share and not blocked else PartyState._o94a13b3c
	_o3a0eb8ed.modulate = PartyState._o221ad5e1 if blocked else Menu._o6a98f8eb

	_o18ec7e27.set_text(StateHub.party._o849a12dc(key))





func apply_ready(ready_check: bool, answer: int) -> void :
	ready_icon.visible = ready_check and answer != PartyState.READY_UNANSWERED


	if not ready_icon.visible:
		return

	ready_icon.texture = PartyState._ofee1f20b if answer == PartyState._o0deb74d9 else PartyState._ofb47d445




func _o804758e6(touch_position: Vector2) -> void :
	context_requested.emit(key, touch_position)



func _o605d491b() -> Vector2:
	return global_position + Vector2(size.x * 0.5, size.y)






func _gui_input(event: InputEvent) -> void :

	if has_focus() and event.is_action_pressed("ui_context"):
		context_requested.emit(key, _o605d491b())
		accept_event()

		return


	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
		context_requested.emit(key, event.global_position)
