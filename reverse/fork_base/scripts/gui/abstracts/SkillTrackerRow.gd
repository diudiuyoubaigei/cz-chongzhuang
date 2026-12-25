class_name SkillTrackerRow

extends PanelContainer



















@onready var icon: TextureRect = $"Content/Top/Icon"


@onready var name_label: Label = $"Content/Top/Name"


@onready var _o8dd4ff85: Label = $"Content/Totals/Gained"


@onready var _ob8367584: Label = $"Content/Totals/Levels"


@onready var _o6fe64b29: Label = $"Content/Rates/Rate"


@onready var _o6b80b005: Label = $"Content/Rates/Idle"


@onready var _o9525fcba: Label = $"Content/Rates/Next"


@onready var bar: ProgressBar = $"Content/Bar"



@onready var bar_fill: StyleBoxFlat = bar.get_theme_stylebox("fill")






var type: int = -1







const _obbeef15f: String = "-"






signal reset_pressed(type: int)


signal unpin_pressed(type: int)








func set_skill(new_type: int) -> void :
	type = new_type
	name = Modules._occbfc01c[type]

	if type in Resources._o85e94027:
		icon.texture = Resources._o85e94027[type]

	name_label.text = _o830c29c2()





func display(state: SkillTrackerState, now_ms: int) -> void :
	var session: Dictionary = state.get_session(type)

	if session.is_empty():
		return

	_o8dd4ff85.text = _o1c902a71(state)
	_o6fe64b29.text = _od84a0345(state)
	_o6b80b005.visible = state._o49f7ddfd(type, now_ms)

	var levels: int = state._o38b710d1(type)

	_ob8367584.visible = levels > 0
	_ob8367584.text = _oca69bbca(levels)



	var remaining: int = state._o753075ba(type)

	_o9525fcba.visible = remaining > 0
	_o9525fcba.text = _o9c000a4b(state)

	var progress: float = clampf(session.percentage, 0.0, 1.0)

	bar.value = progress
	bar_fill.bg_color = Utils._o1788ee7d(progress)


func _o830c29c2() -> String:
	return tr(Modules._occbfc01c[type].to_upper() + "_NAME")





func _o1c902a71(state: SkillTrackerState) -> String:
	return tr("SKILL_TRACKER_GAINED") % Utils._odaa9ab7d(state._o437c3c9a(type))





func _oca69bbca(levels: int) -> String:
	var key: String = "SKILL_TRACKER_LEVEL_GAINED" if levels == 1 else "SKILL_TRACKER_LEVELS_GAINED"

	return tr(key) % str(levels)




func _od84a0345(state: SkillTrackerState) -> String:
	var rate: float = state._o0c4c12e2(type)
	var value: String = _obbeef15f if rate <= 0.0 else Utils._odaa9ab7d(int(rate))

	return tr("SKILL_TRACKER_RATE") % value








func _o9c000a4b(state: SkillTrackerState) -> String:
	var seconds: float = state._oc57233e5(type)
	var estimate: String = _obbeef15f

	if seconds > 0.0:
		estimate = SkillTrackerState._oae91a6b2(seconds)

	return tr("SKILL_TRACKER_NEXT_LEVEL") % estimate


func handle_reset_button() -> void :
	reset_pressed.emit(type)


func handle_unpin_button() -> void :
	unpin_pressed.emit(type)



func _notification(what: int) -> void :
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready() and type >= 0:
		name_label.text = _o830c29c2()
