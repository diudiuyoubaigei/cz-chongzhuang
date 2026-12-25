class_name QuestTracker

extends DraggableTracker





























@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"


@onready var pager: HBoxContainer = $"Frame/Container/Header/Elements/Pager"


@onready var _ofe62277c: Label = $"Frame/Container/Header/Elements/Pager/Page"


@onready var _o2f73af5f: PanelContainer = $"Frame/Container/Content"


@onready var _o94e66d44: VBoxContainer = $"Frame/Container/Content/Sections/Quest"




@onready var quest_name_button: Button = $"Frame/Container/Content/Sections/Quest/Name"


@onready var step_label: Label = $"Frame/Container/Content/Sections/Quest/Step"


@onready var _o694fccd3: Label = $"Frame/Container/Content/Sections/Quest/Counter"


@onready var separator: ColorRect = $"Frame/Container/Content/Sections/Separator"


@onready var _o0ccfa9ab: VBoxContainer = $"Frame/Container/Content/Sections/Task"


@onready var empty_label: Label = $"Frame/Container/Content/Sections/Empty"


@onready var _o113fae16: Label = $"Frame/Container/Content/Sections/Task/Header/Name"


@onready var task_description_label: Label = $"Frame/Container/Content/Sections/Task/Description"






var quests: Quests


var achievements: Achievements


var tracked_keys: Array = []


var tracked_key: String = ""


var _of40e3741: int = -1


var _o0dea0f87: bool = false


var current_task: String = ""


var beginner: bool = false


var _o4e5fb1c0: bool = false


var completion_hold: bool = false


var pending_keys: Array = []


var flash_tween: Tween








const _ofbd13ea4: String = "tutorial"


const _obc419f81: String = "#e0e000"


const _ofc78ab0a: String = "#00a800"


const _o03db6d28: float = 3.0


const _obe3015d1: float = 0.25


const _o6cfd5e59: Color = Color(1.6, 1.6, 1.6, 1)






signal quest_pressed(key: String)






func _ready() -> void :
	NetEvents.quest_tracked.connect(_o213a74b4)

	super ()


func _o432a0940(new_quests: Quests) -> void :
	quests = new_quests

	quests.updated.connect(_o91fc8fb9)


func _ob8e06547(new_achievements: Achievements) -> void :
	achievements = new_achievements

	_o242e5b28()


func _o242e5b28() -> void :
	achievements.has_loaded.connect(_o4d2a44c7)
	achievements.has_upated.connect(_oa34f556c)





func _o2d8a275c() -> void :
	beginner = true

	_o4d2a44c7()


func _o4d2a44c7() -> void :
	if not beginner or not achievements:
		return

	var first_task: AchievementElement = achievements._o2d74e2b5()

	if first_task:
		current_task = first_task.key
		task_description_label.text = first_task.description
	else:
		current_task = ""
		task_description_label.text = ""

	refresh_visibility()


func _oa34f556c(key: String) -> void :
	if key != current_task:
		return

	_o4d2a44c7()


func handle_dismiss_button() -> void :
	beginner = false
	current_task = ""

	Network.send(Packets.Settings, Opcodes.Settings.BeginnerAchievements)

	refresh_visibility()




func _o213a74b4(keys: Array) -> void :

	if completion_hold:
		pending_keys = keys
		return

	apply_tracked(keys)








func apply_tracked(keys: Array) -> void :
	keys = _od234daf9(keys)

	var arrived: String = ""

	for key in keys:
		if not key in tracked_keys:
			arrived = key

	var index: int = tracked_keys.find(tracked_key)

	tracked_keys = keys

	if arrived != "":
		show_tracked(arrived)
		return

	if tracked_key in keys:
		refresh_page()
		return

	show_tracked("" if keys.is_empty() else keys[clampi(index, 0, keys.size() - 1)])






func _od234daf9(keys: Array) -> Array:

	if not keys.is_empty() or quests == null or not quests._of20ccf65():
		return keys

	return [_ofbd13ea4]




func show_tracked(key: String) -> void :
	tracked_key = key
	_of40e3741 = -1

	refresh_page()
	refresh_quest()


func handle_page_left() -> void :
	turn_page(-1)


func handle_page_right() -> void :
	turn_page(1)





func turn_page(step: int) -> void :
	if tracked_keys.size() < 2:
		return

	var index: int = tracked_keys.find(tracked_key)

	show_tracked(tracked_keys[wrapi(index + step, 0, tracked_keys.size())])



func refresh_page() -> void :
	pager.visible = tracked_keys.size() > 1 and not collapsed

	if not pager.visible:
		return

	_ofe62277c.text = "%d/%d" % [tracked_keys.find(tracked_key) + 1, tracked_keys.size()]



func _o91fc8fb9(key: String, _npc_positions: Array) -> void :

	if key == _ofbd13ea4 and tracked_keys.is_empty() and not completion_hold:
		apply_tracked(tracked_keys)

		return

	if key != tracked_key:
		return

	var element: QuestElement = _o72e49080()


	if element and _of40e3741 >= 0 and element.stage == _of40e3741 and element.is_finished() == _o0dea0f87:
		apply_quest_step(element)
		return

	refresh_quest()


func refresh_quest() -> void :
	var element: QuestElement = _o72e49080()

	if not element:
		refresh_visibility()
		return

	_obba9b6a1(element)



	if _of40e3741 >= 0 and element.stage > _of40e3741:
		if element.is_finished():
			hold_completed_quest()
		else:
			flash()

	_of40e3741 = element.stage
	_o0dea0f87 = element.is_finished()

	_oa5be831f(element)
	apply_quest_step(element)



	_o694fccd3.text = "%d / %d" % [mini(element.stage + 1, element.stage_count), element.stage_count]

	refresh_visibility()




func apply_quest_step(element: QuestElement) -> void :

	if element._ob53bc0be():
		step_label.text = "\n".join(element._o330e8dbf())
	else:
		step_label.text = element._obe8103e9()











func _obba9b6a1(element: QuestElement) -> void :
	if _o4e5fb1c0 or element.key != _ofbd13ea4 or element.is_started():
		return

	_o4e5fb1c0 = true

	if collapsed:
		set_collapsed(false)







func _o72e49080() -> QuestElement:
	if tracked_key == "" or not quests:
		return null

	return quests._o7e45072e(tracked_key)





func _oe76e6a1e() -> bool:
	var element: QuestElement = _o72e49080()

	if not element:
		return false

	return completion_hold or not element.is_finished()









func _oa5be831f(element: QuestElement) -> void :
	quest_name_button.text = tr(element.quest_name)

	var colour: String = _ofc78ab0a if element.is_finished() else _obc419f81

	quest_name_button.add_theme_color_override("font_color", Color(colour))


func hold_completed_quest() -> void :
	completion_hold = true
	pending_keys = tracked_keys

	get_tree().create_timer(_o03db6d28).timeout.connect(_o1987577c)



func _o1987577c() -> void :
	completion_hold = false

	apply_tracked(pending_keys)


func flash() -> void :
	if flash_tween:
		flash_tween.kill()

	container.modulate = _o6cfd5e59

	flash_tween = create_tween()
	flash_tween.tween_property(container, "modulate", Menu._o6a98f8eb, _obe3015d1)


func handle_name_pressed() -> void :
	if tracked_key == "":
		return

	quest_pressed.emit(tracked_key)


func refresh_visibility() -> void :

	if not enabled:
		if visible:
			close()

		return

	var has_quest: bool = _oe76e6a1e()
	var has_task: bool = beginner and current_task != ""

	_o94e66d44.visible = has_quest and not collapsed
	_o0ccfa9ab.visible = has_task and not collapsed
	separator.visible = has_quest and has_task and not collapsed




	empty_label.visible = not has_quest and not has_task and not collapsed


	_o2f73af5f.visible = _o94e66d44.visible or _o0ccfa9ab.visible or empty_label.visible


	refresh_page()



	if not visible or fading_out:
		open()


func _exit_tree() -> void :
	if NetEvents.quest_tracked.is_connected(_o213a74b4):
		NetEvents.quest_tracked.disconnect(_o213a74b4)



func _notification(what: int) -> void :


	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		refresh_quest()
