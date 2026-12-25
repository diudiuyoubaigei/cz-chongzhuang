class_name PartyTrackerRow

extends PanelContainer






























@onready var content: VBoxContainer = $"Content"


@onready var crown: TextureRect = $"Content/Top/Crown"


@onready var name_label: Label = $"Content/Top/Name"


@onready var level_label: Label = $"Content/Top/Level"



@onready var shield: Tooltip = $"Content/Top/Shield"


@onready var _o3a0eb8ed: TextureRect = $"Content/Top/Shield/Icon"


@onready var _o5a484dc0: TextureRect = $"Content/Top/Status"


@onready var bar: ProgressBar = $"Content/Bar"



@onready var bar_fill: StyleBoxFlat = bar.get_theme_stylebox("fill")


@onready var _o67ac75dc: Label = $"Content/Location"






var id: String = ""


var _ofcce8681: int = Shield.UNKNOWN


var _od4b2f343: Color = Menu._o6a98f8eb


var flash_tween: Tween






enum Shield{UNKNOWN, OFF, SHARING, BLOCKED}







signal context_requested(id: String, at: Vector2)






func _ready() -> void :
	gui_input.connect(_o18b9c298)






func set_member(member: Dictionary, is_leader: bool, experience_share: bool) -> void :
	id = member.get("id", "")

	var flags: int = int(member.get("flags", 0))




	var synced: bool = flags != 0
	var alive: bool = not synced or flags & Modules.PartyFlag.Alive != 0
	var here: bool = not synced or flags & Modules.PartyFlag.SameInstance != 0

	crown.visible = is_leader

	name_label.text = str(member.get("name", ""))
	level_label.text = str(int(member.get("level", 0)))
	_o67ac75dc.text = StateHub.party._o27576706(member)

	_obc753549(member, alive, here)
	render_status(member)


	_od4b2f343 = Menu._o6a98f8eb if alive and here else Menu._o8efdd8d0


	if flash_tween == null or not flash_tween.is_running():
		content.modulate = _od4b2f343

	_ob451072e(flags, experience_share)









func _obc753549(member: Dictionary, alive: bool, here: bool) -> void :
	bar.visible = here


	if not here:
		return


	var maximum: float = maxf(float(member.get("max_health", 0)), 1.0)
	var ratio: float = 0.0


	if alive:
		ratio = clampf(float(member.get("health", 0)) / maximum, 0.0, 1.0)

	bar.value = ratio
	bar_fill.bg_color = Utils._o1788ee7d(ratio)







func render_status(member: Dictionary) -> void :
	var answer: int = int(member.get("ready", PartyState.READY_UNANSWERED))

	_o5a484dc0.visible = StateHub.party._oc3b0dcdd() and answer != PartyState.READY_UNANSWERED


	if not _o5a484dc0.visible:
		return

	_o5a484dc0.texture = PartyState._ofee1f20b if answer == PartyState._o0deb74d9 else PartyState._ofb47d445





func _ob451072e(flags: int, experience_share: bool) -> void :


	if flags == 0:
		return

	var state: int = Shield.OFF


	if experience_share:
		state = Shield.SHARING if flags & Modules.PartyFlag.Eligible != 0 else Shield.BLOCKED

	_o3a0eb8ed.texture = PartyState._o3e7cace0 if state == Shield.SHARING else PartyState._o94a13b3c
	_o3a0eb8ed.modulate = PartyState._o221ad5e1 if state == Shield.BLOCKED else Menu._o6a98f8eb

	shield.set_text(StateHub.party._o849a12dc(id))


	var moved: bool = _ofcce8681 != Shield.UNKNOWN and _ofcce8681 != state

	_ofcce8681 = state


	if moved:
		flash()


func flash() -> void :

	if flash_tween:
		flash_tween.kill()

	content.modulate = QuestTracker._o6cfd5e59

	flash_tween = create_tween()
	flash_tween.tween_property(content, "modulate", _od4b2f343, QuestTracker._obe3015d1)






func _o2679aeba() -> void :
	mouse_filter = Control.MOUSE_FILTER_PASS
	shield.mouse_filter = Control.MOUSE_FILTER_PASS







func _o18b9c298(event: InputEvent) -> void :

	if not event is InputEventMouseButton:
		return

	var click: InputEventMouseButton = event as InputEventMouseButton


	if click.button_index != MOUSE_BUTTON_RIGHT or not click.pressed:
		return

	context_requested.emit(id, click.global_position)
