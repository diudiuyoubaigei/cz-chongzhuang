class_name Quests

extends Menu





























@onready var _o6da73897: Label = $"Frame/Container/Header/Elements/Title"


@onready var _oea9fc0a6: Label = $"Frame/Container/Header/Elements/Points"





@onready var _oe205746f: TextureButton = $"Frame/Container/Header/Elements/Left"
@onready var _ofb678a60: TextureButton = $"Frame/Container/Header/Elements/Right"


@onready var _o2f971324: Control = $"Frame/Container/Content/Panels/Journal"


@onready var _o895dfc11: Achievements = $"Frame/Container/Content/Panels/Achievements"




@onready var search_field: LineEdit = $"Frame/Container/Content/Panels/Journal/List/Inner/Search"


@onready var scroll: ScrollContainer = $"Frame/Container/Content/Panels/Journal/List/Inner/Scroll"


@onready var search_empty_label: Label = $"Frame/Container/Content/Panels/Journal/List/Inner/Empty"


@onready var _o84715fc6: Button = $"Frame/Container/Content/Panels/Journal/List/Inner/Scroll/List/In Progress"
@onready var _o0e88f1a6: Button = $"Frame/Container/Content/Panels/Journal/List/Inner/Scroll/List/Available"
@onready var _o1d6140c8: Button = $"Frame/Container/Content/Panels/Journal/List/Inner/Scroll/List/Completed"


@onready var _o4f5d20cb: Label = $"Frame/Container/Content/Panels/Journal/List/Inner/Scroll/List/In Progress Empty"
@onready var _o72e0612b: Label = $"Frame/Container/Content/Panels/Journal/List/Inner/Scroll/List/Available Empty"
@onready var _of1a5a59d: Label = $"Frame/Container/Content/Panels/Journal/List/Inner/Scroll/List/Completed Empty"


@onready var in_progress: VBoxContainer = $"Frame/Container/Content/Panels/Journal/List/Inner/Scroll/List/In Progress Quests"
@onready var available: VBoxContainer = $"Frame/Container/Content/Panels/Journal/List/Inner/Scroll/List/Available Quests"
@onready var completed: VBoxContainer = $"Frame/Container/Content/Panels/Journal/List/Inner/Scroll/List/Completed Quests"




@onready var _o3ec86bc9: ScrollContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll"


@onready var title_label: Label = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Title"


@onready var difficulty_label: Label = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Meta/Difficulty"
@onready var _oc5bfc6ef: Label = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Meta/Length"
@onready var _o21299ad0: Label = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Meta/Points"
@onready var _o5c37cd17: Label = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Meta/Combat"


@onready var _oa3488cd6: PanelContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Objectives"
@onready var _o651994eb: VBoxContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Objectives/Content/List"
@onready var _ob2beec24: HBoxContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Objectives/Content/Objective Template"


@onready var progress_section: PanelContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Progress"
@onready var step_label: Label = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Progress/Content/Step"
@onready var progress_bar: ProgressBar = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Progress/Content/Bar"
@onready var _o5707549f: StyleBoxFlat = progress_bar.get_theme_stylebox("fill")


@onready var _o2f35144e: PanelContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Start"
@onready var _o87becf41: Label = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Start/Content/Speak To"
@onready var _o5e079232: Label = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Start/Content/Area"


@onready var _o18820986: PanelContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Requirements"
@onready var _o4e72adfb: VBoxContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Requirements/Content/List"
@onready var _oda4b9954: Label = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Requirements/Content/Requirement Template"


@onready var _oa6d1c762: PanelContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Items"
@onready var _oc883df6f: VBoxContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Items/Content/List"
@onready var _od73d7e40: HBoxContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Items/Content/Item Template"


@onready var _o2c73922c: PanelContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Description"
@onready var description_text: Label = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Description/Content/Text"


@onready var rewards_list: VBoxContainer = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Rewards/Content/List"
@onready var _o3fa8bee4: Label = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Rewards/Content/Reward Template"


@onready var track_button: Button = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Buttons/Track"
@onready var _o9aad0781: Button = $"Frame/Container/Content/Panels/Journal/Detail/Scroll/Margin/Sections/Buttons/Show On Map"






var quest_element: PackedScene = preload("res://resources/quest_element.tscn")


var section_panes: Array[Control] = []


var selected_section: int = Section.QUESTS


var loaded: bool = false


var rows: Array[QuestElement] = []


var rows_by_key: Dictionary = {}


var _o8fdac737: Dictionary = {}


var last_selected_quest: QuestElement



var detail_scroll_offsets: Dictionary = {}


var tracked_keys: Array = []


var skill_levels: Dictionary = {}


var search_query: String = ""






enum Section{QUESTS, ACHIEVEMENTS}


const _oe14aae55: Array[String] = ["QUESTS", "ACHIEVEMENTS"]




const _o09555cdd: Texture2D = preload("res://images/interface/checkmarks/checkmark-checked.png")
const _o5b577627: Texture2D = preload("res://images/interface/checkmarks/checkmark-intermediate.png")
const _o2013df6f: Texture2D = preload("res://images/interface/checkmarks/checkmark.png")
const _obf9d284a: Texture2D = preload("res://images/interface/lock/lock_greyscale_transparent.png")


const _o756faae8: Color = Color("#00a800")
const _o8e5dc8da: Color = Color("#e0e000")
const _oc71a1bbe: Color = Color("#e00000")
const _o3450fc69: Color = Color("#808080")


const _ob2c90237: Color = Color(0.8, 0.8, 0.8, 1)


enum Group{IN_PROGRESS, AVAILABLE, COMPLETED, LOCKED}



const _obbf3c098: Array[String] = [
	"Q_DIFFICULTY_NOVICE", 
	"Q_DIFFICULTY_INTERMEDIATE", 
	"Q_DIFFICULTY_EXPERIENCED", 
	"Q_DIFFICULTY_MASTER"
]

const _o6adf20c7: Array[String] = [
	"Q_LENGTH_SHORT", 
	"Q_LENGTH_MEDIUM", 
	"Q_LENGTH_LONG"
]



const _o9d106901: String = "Container/Status"
const _ocd800980: String = "Container/Text/Meta"
const _od42dfd6e: String = "Container/Progress"


const _o8c2d19c8: int = 12






signal updated(key: String, npc_positions: Array)


signal request_requirement_update


signal quest_progressed(quest_name: String, description: String, complete: bool)


signal show_on_map_requested(key: String)






func _ready() -> void :


	NetEvents.quest_tracked.connect(_o213a74b4)


	Network._on_connection_failed.connect(handle_connection_failed)


	_o895dfc11.has_loaded.connect(_o38ae5c3b)
	_o895dfc11.has_upated.connect(_o1de2db98)

	section_panes = [_o2f971324, _o895dfc11]

	select_section(Section.QUESTS)
	_od9684caf()






func select_section(index: int) -> void :
	selected_section = index

	for pane_index in section_panes.size():
		section_panes[pane_index].visible = pane_index == index

	_o6da73897.text = _oe14aae55[index]


	_oea9fc0a6.visible = index == Section.QUESTS






func _od2f5c703(info: Array) -> void :


	clear_rows()

	for quest_info in info:
		create_quest(quest_info)

	loaded = true

	_o9477cf36()
	_o43ef7322()
	_od9684caf()
	_oc8c66f3a()

	request_requirement_update.emit()




func _o5bd42967(info: Dictionary) -> void :
	if not "key" in info:
		return

	var quest: QuestElement = _o7e45072e(info.key)

	if not quest:
		return


	var previous_stage: int = quest.stage
	var was_finished: bool = quest.is_finished()
	var previous_group: Group = get_group(quest)
	var previous_positions: Array = quest.npc_positions

	quest.update(info)

	updated.emit(quest.key, quest.npc_positions)

	var stage_changed: bool = quest.stage != previous_stage
	var group_changed: bool = get_group(quest) != previous_group

	if group_changed:

		update_quest_ui(quest)
		_o9477cf36()
		_o43ef7322()
		_od9684caf()
	elif stage_changed:

		paint_row(quest)


	if group_changed or stage_changed or quest.npc_positions != previous_positions:
		request_requirement_update.emit()


	if last_selected_quest == quest:
		handle_quest_select(quest)


	if quest.is_finished() and not was_finished:
		quest_progressed.emit(quest.quest_name, "", true)
	elif quest.stage > previous_stage:
		quest_progressed.emit(quest.quest_name, quest._obe8103e9(), false)






func _o62c9ea2b(key: String, stage: int) -> void :
	var quest: QuestElement = _o7e45072e(key)


	if not quest:
		return

	quest._o0089b675(stage)
	paint_row(quest)

	updated.emit(quest.key, quest.npc_positions)


	if last_selected_quest == quest:
		handle_quest_select(quest)




func create_quest(info: Dictionary) -> void :
	var quest: QuestElement = quest_element.instantiate() as QuestElement


	available.add_child(quest)

	quest.update(info)
	quest.pressed.connect(handle_quest_select.bind(quest))

	rows.append(quest)
	_o3f6d4eba(quest)


	if not quest.key in rows_by_key:
		rows_by_key[quest.key] = quest

	_o8fdac737[quest.key] = quest.quest_name

	updated.emit(quest.key, quest.npc_positions)

	update_quest_ui(quest)


func clear_rows() -> void :


	for row in rows:
		row.get_parent().remove_child(row)
		row.queue_free()

	rows.clear()
	rows_by_key.clear()
	_o8fdac737.clear()

	last_selected_quest = null




func update_quest_ui(quest: QuestElement) -> void :
	var bucket: VBoxContainer = available

	if quest.is_finished():
		bucket = completed
	elif quest.is_started():
		bucket = in_progress

	if quest.get_parent() != bucket:
		quest.reparent(bucket)

	paint_row(quest)









func paint_row(quest: QuestElement) -> void :
	var definition: Dictionary = Utils._oc3c1aff9(quest.key)
	var status: TextureRect = quest.get_node(_o9d106901)
	var meta: Label = quest.get_node(_ocd800980)
	var progress: Label = quest.get_node(_od42dfd6e)

	var colour: Color = _oc71a1bbe
	var pip: Texture2D = _o2013df6f

	if quest.is_finished():
		colour = _o756faae8
		pip = _o09555cdd
	elif quest.is_started():
		colour = _o8e5dc8da
		pip = _o5b577627
	elif not quest._ob4c6a33b:

		colour = _o3450fc69
		pip = _obf9d284a

	status.texture = pip

	quest.name_label.add_theme_color_override("font_color", colour)

	meta.text = tr("QUESTS_ROW_META") % [
		tr(_obbf3c098[get_difficulty(definition)]), 
		tr(_o6adf20c7[get_length(definition)])
	]

	progress.text = tr("QUESTS_ROW_PROGRESS") % [
		str(mini(quest.stage, quest.stage_count)), 
		str(quest.stage_count)
	]


func _o9477cf36() -> void :


	rows.sort_custom(_od3b1ad6b)


	var indices: Dictionary = {}

	for row in rows:
		var bucket: Node = row.get_parent()
		var index: int = indices.get(bucket, 0)

		bucket.move_child(row, index)

		indices[bucket] = index + 1




func _od3b1ad6b(first: QuestElement, second: QuestElement) -> bool:
	if first._oeec6713a != second._oeec6713a:
		return first._oeec6713a < second._oeec6713a

	return first._o06d40d80.naturalnocasecmp_to(second._o06d40d80) < 0




func _o3f6d4eba(quest: QuestElement) -> void :
	quest._oeec6713a = get_difficulty(Utils._oc3c1aff9(quest.key))
	quest._o06d40d80 = tr(quest.quest_name)
	quest._od9b3e060 = quest._o06d40d80.to_lower()





func get_group(quest: QuestElement) -> Group:
	if quest.is_finished():
		return Group.COMPLETED

	if quest.is_started():
		return Group.IN_PROGRESS


	if not quest._ob4c6a33b:
		return Group.LOCKED

	return Group.AVAILABLE


func _o43ef7322() -> void :
	var visible_count: int = 0

	for row in rows:
		var matches: bool = search_query.is_empty() or row._od9b3e060.contains(search_query)

		row.visible = matches

		if matches:
			visible_count += 1

	_o002db829(in_progress, _o4f5d20cb)
	_o002db829(available, _o72e0612b)
	_o002db829(completed, _of1a5a59d)



	var nothing_matched: bool = visible_count == 0 and not search_query.is_empty()

	scroll.visible = not nothing_matched
	search_empty_label.visible = nothing_matched





func _o002db829(bucket: VBoxContainer, empty_label: Label) -> void :
	var populated: bool = false

	for row in bucket.get_children():
		if row.visible:
			populated = true
			break

	empty_label.visible = not populated and search_query.is_empty() and bucket.visible


func _oc8c66f3a() -> void :
	for bucket in [in_progress, available, completed]:
		for row in bucket.get_children():
			if row.visible:
				handle_quest_select(row as QuestElement)
				return




func _o7e45072e(key: String) -> QuestElement:
	return rows_by_key.get(key, null)



func _of20ccf65() -> bool:
	var tutorial: QuestElement = _o7e45072e(QuestTracker._ofbd13ea4)

	return tutorial != null and not tutorial.is_finished()




func _o391d0829(key: String) -> String:
	if not key in _o8fdac737:
		return tr("UNKNOWN_QUEST")

	return _o8fdac737[key]






func handle_quest_select(quest: QuestElement) -> void :
	if last_selected_quest:

		detail_scroll_offsets[last_selected_quest.key] = _o3ec86bc9.scroll_vertical

		if last_selected_quest != quest:
			last_selected_quest.set_pressed_no_signal(false)

	last_selected_quest = quest

	quest.set_pressed_no_signal(true)
	quest._oabf663c3()

	var definition: Dictionary = Utils._oc3c1aff9(quest.key)

	title_label.text = Utils._o21becd7d(quest.quest_name)


	description_text.text = quest.long_description if not quest.long_description.is_empty() else quest.short_description
	_o2c73922c.visible = not description_text.text.is_empty()

	_o6237cb55(definition)
	_ocac996d0(quest, definition)
	_oe7b01a13(quest)
	_of112464c(quest, definition)
	update_requirement_list(quest)
	update_items(definition)
	_o02bc0bbc(quest)
	update_buttons(quest, definition)

	_o04522e16(quest.key)








func _o04522e16(key: String) -> void :
	await get_tree().process_frame

	_o3ec86bc9.scroll_vertical = detail_scroll_offsets.get(key, 0)




func _o6237cb55(definition: Dictionary) -> void :
	difficulty_label.text = tr(_obbf3c098[get_difficulty(definition)])
	_oc5bfc6ef.text = tr(_o6adf20c7[get_length(definition)])
	_o21299ad0.text = tr("QUESTS_POINTS_VALUE") % [str(_o537ef467(definition))]


	_o5c37cd17.visible = bool(definition.get("combat", false))









func _ocac996d0(quest: QuestElement, definition: Dictionary) -> void :
	clear_list(_o651994eb)


	_oa3488cd6.visible = quest.is_started()

	if not _oa3488cd6.visible:
		return

	var stages: Array = definition.get("stages", [])
	var total: int = maxi(quest.stage_count, 1)
	var current: int = clampi(quest.stage, 0, total - 1)


	if quest.is_finished():
		for index in range(total):
			add_objective(_od2d05540(stages, index, ""), _o09555cdd, true, false)

		return

	for index in range(current):
		add_objective(_od2d05540(stages, index, ""), _o09555cdd, true, false)


	if quest._ob53bc0be():
		add_objective_lines(quest, stages, current)
	else:
		add_current_objective(quest, stages, current)

	var remaining: int = total - current - 1

	if remaining > 0:
		add_objective(_o7e0a6d91(remaining), null, true, false)









func add_current_objective(quest: QuestElement, stages: Array, current: int) -> void :
	var authored: String = _o595e3e05(stages, current)
	var text: String = ""




	if authored.is_empty():
		text = _od2d05540(stages, current, quest._obe8103e9())
	elif quest.objectives.is_empty():

		text = authored
	else:
		text = authored + quest._o87e74286(0)

	add_objective(text, _o5b577627, false, false)







func add_objective_lines(quest: QuestElement, stages: Array, current: int) -> void :
	var summary: String = _o595e3e05(stages, current)


	if not summary.is_empty():
		add_objective(summary, _o5b577627, false, false)

	for index in range(quest.objectives.size()):
		var done: bool = quest._o4da88e9b(index)
		var text: String = quest._ob2297cab(index)


		if text == "":
			continue

		add_objective(text, _o09555cdd if done else _o2013df6f, done, not summary.is_empty())







func add_objective(text: String, pip: Texture2D, dimmed: bool, indented: bool) -> void :
	var line: HBoxContainer = _ob2beec24.duplicate() as HBoxContainer
	var status: TextureRect = line.get_node("Status")
	var indent: Control = line.get_node("Indent")


	indent.custom_minimum_size = Vector2(_o8c2d19c8, 0)
	indent.visible = indented

	line.get_node("Text").text = text

	status.texture = pip
	status.visible = pip != null

	line.modulate = _ob2c90237 if dimmed else Color(1, 1, 1, 1)

	_o651994eb.add_child(line)

	line.show()






func _o595e3e05(stages: Array, index: int) -> String:
	if index >= stages.size() or not "objective" in stages[index]:
		return ""

	return Utils._o21becd7d(stages[index].objective)







func _od2d05540(stages: Array, index: int, fallback: String) -> String:
	var authored: String = _o595e3e05(stages, index)

	if not authored.is_empty():
		return authored

	if not fallback.is_empty():
		return fallback

	return tr("QUESTS_OBJECTIVE_UNKNOWN") % [str(index + 1)]





func _o7e0a6d91(remaining: int) -> String:
	if remaining == 1:
		return tr("QUESTS_STEP_REMAINING")

	return tr("QUESTS_STEPS_REMAINING") % [str(remaining)]




func _oe7b01a13(quest: QuestElement) -> void :
	progress_section.visible = quest.is_started() and not quest.is_finished()

	if not progress_section.visible:
		return

	var total: int = maxi(quest.stage_count, 1)
	var step: int = clampi(quest.stage + 1, 1, total)

	step_label.text = tr("QUESTS_STEP_OF") % [str(step), str(total)]

	var progress: float = float(step) / float(total)

	progress_bar.value = progress
	_o5707549f.bg_color = Utils._o1788ee7d(progress)





func _of112464c(quest: QuestElement, definition: Dictionary) -> void :
	var start_npc: String = definition.get("startNPC", "")
	var start_area: String = definition.get("startArea", "")

	_o2f35144e.visible = not quest.is_started() and not start_npc.is_empty()

	if not _o2f35144e.visible:
		return

	_o87becf41.text = tr("QUESTS_START_SPEAK_TO") % [Utils._o1538c7b6(start_npc).name]

	_o5e079232.text = Utils._o21becd7d(start_area)
	_o5e079232.visible = not start_area.is_empty()




func update_requirement_list(quest: QuestElement) -> void :
	clear_list(_o4e72adfb)

	_o18820986.visible = (
		quest.quest_requirements.size() > 0
		or quest.achievement_requirements.size() > 0
		or quest.skill_requirements.size() > 0
	)

	if not _o18820986.visible:
		return

	for key in quest.quest_requirements:
		var requirement: QuestElement = _o7e45072e(key)
		var met: bool = requirement != null and requirement.is_finished()


		add_requirement(tr("MUST_COMPLETED_QUEST") % [Utils._o21becd7d(_o391d0829(key))], 
			_o756faae8 if met else _oc71a1bbe)

	for key in quest.achievement_requirements:

		add_requirement(tr("MUST_COMPLETED_ACHIEVEMENT") % [_od4ae1ad4(key)], 
			_o756faae8 if _o7722fb89(key) else _oc71a1bbe)

	for key in quest.skill_requirements:
		var level: int = int(quest.skill_requirements[key])
		var colour: Color = Color(Utils._oa2599323(level - _ofc06c341(key)))

		add_requirement(tr("MUST_HAVE_LEVEL") % [tr(key.to_upper() + "_NAME"), str(level)], colour)





func add_requirement(text: String, colour: Color) -> void :
	var line: Label = _oda4b9954.duplicate() as Label

	line.text = text


	line.modulate = colour

	_o4e72adfb.add_child(line)

	line.show()




func update_items(definition: Dictionary) -> void :
	clear_list(_oc883df6f)

	var items: Array = definition.get("itemsRequired", [])

	_oa6d1c762.visible = items.size() > 0

	for item in items:
		var line: HBoxContainer = _od73d7e40.duplicate() as HBoxContainer
		var item_definition: Dictionary = Utils._o18db31c8(item.key)

		line.get_node("Icon").texture = Resources.get_item_icon(item.key)
		line.get_node("Name").text = item_definition.get("name", item.key)
		line.get_node("Count").text = "x" + str(int(item.count))

		_oc883df6f.add_child(line)

		line.show()







func _o02bc0bbc(quest: QuestElement) -> void :
	clear_list(rewards_list)

	if quest.raw_rewards.is_empty():
		add_reward(tr("NO_REWARDS"))
		return

	for reward in quest.raw_rewards:
		add_reward(Utils._o21becd7d(reward))




func add_reward(text: String) -> void :
	var line: Label = _o3fa8bee4.duplicate() as Label

	line.text = text

	rewards_list.add_child(line)

	line.show()





func update_buttons(quest: QuestElement, definition: Dictionary) -> void :
	track_button.disabled = not quest.is_started() or quest.is_finished()
	track_button.text = tr("QUESTS_UNTRACK") if quest.key in tracked_keys else tr("QUESTS_TRACK")



	var has_position: bool = not definition.get("startNPC", "").is_empty() or not quest.npc_positions.is_empty()

	_o9aad0781.disabled = quest.is_finished() or not has_position




func clear_list(container: Node) -> void :
	for child in container.get_children():
		container.remove_child(child)
		child.queue_free()









func _oca15dd08(levels: Dictionary) -> void :
	skill_levels = levels

	for row in rows:
		var met: bool = _o980ebee6(row)


		if met != row._ob4c6a33b:
			row._ob4c6a33b = met

			paint_row(row)


	if last_selected_quest:
		update_requirement_list(last_selected_quest)

	_o86a7b535()





func _o980ebee6(quest: QuestElement) -> bool:

	if not skill_levels.is_empty():
		for key in quest.skill_requirements:
			if _ofc06c341(key) < int(quest.skill_requirements[key]):
				return false

	for key in quest.quest_requirements:
		var requirement: QuestElement = _o7e45072e(key)

		if not requirement or not requirement.is_finished():
			return false

	for key in quest.achievement_requirements:
		if not _o7722fb89(key):
			return false

	return true





func _ofc06c341(key: String) -> int:
	return int(skill_levels.get(key.to_lower(), 0))





func _o7722fb89(key: String) -> bool:
	var achievement: AchievementElement = _o895dfc11._o7e45072e(key)

	return achievement != null and achievement.is_finished()





func _od4ae1ad4(key: String) -> String:
	return Utils._o21becd7d(Utils._o8076586a(key).get("name", key))




func _o28ea1ec1() -> Array:
	var markers: Array = []

	for row in rows:
		if row.is_finished() or not row._ob4c6a33b:
			continue

		markers.append(row)

	return markers



func _o86a7b535() -> void :
	var markers: Dictionary = {}

	for quest in _o28ea1ec1():
		var positions: Array = quest.npc_positions


		if positions.has(Vector2i.ZERO):
			continue

		for index in positions.size():
			var tile: Vector2i = positions[index]

			markers[get_quest_marker_key(quest.key, index)] = {
				"category": Enums.MarkerCategory.Quest, 
				"scope": Enums.MarkerScope.Personal, 
				"icon": MarkerConstants._o88fdbad8, 
				"label": quest.quest_name, 
				"x": tile.x, 
				"y": tile.y, 
				"progress": MarkerConstants._ob5b77931, 
				"flags": 0, 
				"entity": "", 
				"quest": quest.key
			}

	StateHub.markers._o576601d6(MarkerConstants._oe2d0cb05, markers)



static func get_quest_marker_key(quest_key: String, index: int) -> String:

	if index == 0:
		return MarkerConstants._oe2d0cb05 + quest_key

	return MarkerConstants._oe2d0cb05 + quest_key + MarkerConstants._o40de8cf8 + str(index)








func get_difficulty(definition: Dictionary) -> int:
	return clampi(int(definition.get("difficulty", 0)), 0, _obbf3c098.size() - 1)




func get_length(definition: Dictionary) -> int:
	return clampi(int(definition.get("length", 0)), 0, _o6adf20c7.size() - 1)






func _o537ef467(definition: Dictionary) -> int:
	return int(definition.get("questPoints", 0))







func _od9684caf() -> void :
	var total: int = 0
	var earned: int = 0

	for row in rows:
		var points: int = _o537ef467(Utils._oc3c1aff9(row.key))

		total += points

		if row.is_finished():
			earned += points

	_oea9fc0a6.text = tr("QUESTS_POINTS") % [str(earned), str(total)]






func _o23f6bf13(key: String) -> void :
	select_section(Section.QUESTS)

	open()

	var quest: QuestElement = _o7e45072e(key)

	if quest:
		handle_quest_select(quest)


func _o8cc36fb3() -> void :
	if not loaded:
		return

	for row in rows:
		row._oabf663c3()
		_o3f6d4eba(row)

		paint_row(row)


	_o9477cf36()
	_o43ef7322()
	_od9684caf()




func handle_section_left() -> void :
	select_section((selected_section - 1 + section_panes.size()) % section_panes.size())


func handle_section_right() -> void :
	select_section((selected_section + 1) % section_panes.size())




func _o213a74b4(keys: Array) -> void :


	tracked_keys = keys.duplicate()

	if last_selected_quest:
		update_buttons(last_selected_quest, Utils._oc3c1aff9(last_selected_quest.key))


func _o38ae5c3b() -> void :
	request_requirement_update.emit()




func _o1de2db98(key: String) -> void :

	if _o7722fb89(key):
		request_requirement_update.emit()



func handle_track_pressed() -> void :
	if not last_selected_quest:
		return

	var key: String = last_selected_quest.key

	QuestHandler._oc1e43c70(key)


	if key in tracked_keys:
		tracked_keys.erase(key)
	else:
		tracked_keys.append(key)

	update_buttons(last_selected_quest, Utils._oc3c1aff9(last_selected_quest.key))


func handle_show_on_map_pressed() -> void :
	if not last_selected_quest:
		return

	show_on_map_requested.emit(last_selected_quest.key)




func handle_search_changed(query: String) -> void :
	search_query = query.strip_edges().to_lower()

	_o43ef7322()


func handle_in_progress_toggled(toggled_on: bool) -> void :
	in_progress.visible = toggled_on

	_o43ef7322()


func handle_available_toggled(toggled_on: bool) -> void :
	available.visible = toggled_on

	_o43ef7322()


func handle_completed_toggled(toggled_on: bool) -> void :
	completed.visible = toggled_on

	_o43ef7322()


func handle_visibility_changed() -> void :
	if not visible:
		return

	_o8cc36fb3()

	if last_selected_quest:
		handle_quest_select(last_selected_quest)


func handle_connection_failed(_is_clean: bool) -> void :
	loaded = false


	search_field.clear()

	search_query = ""




func _exit_tree() -> void :
	NetEvents.quest_tracked.disconnect(_o213a74b4)
	Network._on_connection_failed.disconnect(handle_connection_failed)
