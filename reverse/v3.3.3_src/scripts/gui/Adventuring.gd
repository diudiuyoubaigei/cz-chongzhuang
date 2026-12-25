class_name Adventuring

extends Menu









@onready var offers_panel: NinePatchRect = $"Frame/Container/Content/Panels/Board/Offers Pane"


@onready var offers_container: VBoxContainer = $"Frame/Container/Content/Panels/Board/Offers Pane/Scroll/List"



@onready var _of7398316: Label = $"Frame/Container/Content/Panels/Board/Offers Pane/Empty"
@onready var _o6ba1252f: Label = $"Frame/Container/Content/Panels/Board/Offers Pane/Filter Empty"


@onready var active_task_container: NinePatchRect = $"Frame/Container/Content/Panels/Board/Active Task Pane"


@onready var task_category_icon: TextureRect = $"Frame/Container/Content/Panels/Board/Active Task Pane/Page/Task/Row/Category Icon"
@onready var _o113fae16: Label = $"Frame/Container/Content/Panels/Board/Active Task Pane/Page/Task/Row/Name"
@onready var task_description_label: Label = $"Frame/Container/Content/Panels/Board/Active Task Pane/Page/Description/Content/Label"
@onready var task_progress_label: Label = $"Frame/Container/Content/Panels/Board/Active Task Pane/Page/Progress/Content/Label"
@onready var task_progress_bar: TextureProgressBar = $"Frame/Container/Content/Panels/Board/Active Task Pane/Page/Progress/Content/Track/Fill"


@onready var tokens_label: Label = $"Frame/Container/Header/Elements/Tokens"


@onready var _o9cfd9443: Label = $"Frame/Container/Header/Elements/Daily Tasks"


@onready var _of1c8e9f6: VBoxContainer = $"Frame/Container/Content/Panels/Favour Column/Favour Pane/Scroll/List"
@onready var _o5f2928dd: Label = $"Frame/Container/Content/Panels/Favour Column/Favour Pane/Empty"


@onready var milestone_plate: PanelContainer = $"Frame/Container/Content/Panels/Favour Column/Milestone"
@onready var milestone_label: Label = $"Frame/Container/Content/Panels/Favour Column/Milestone/Label"


@onready var claim_button: Button = $"Frame/Container/Content/Panels/Board/Active Task Pane/Page/Actions/Claim"
@onready var cancel_button: Button = $"Frame/Container/Content/Panels/Board/Active Task Pane/Page/Actions/Cancel"
@onready var turn_in_button: Button = $"Frame/Container/Content/Panels/Board/Active Task Pane/Page/Actions/Turn In"
@onready var refresh_button: Button = $"Frame/Container/Content/Panels/Board/Refresh"



@onready var category_button: Button = $"Frame/Container/Content/Filters/Row/Category/Picker"
@onready var category_picker: MenuPopup = $"Category Picker Popup"
@onready var _o69eb2f9e: VBoxContainer = $"Category Picker Popup/Frame/Container/Content/Body"


@onready var difficulty_dropdown: OptionButton = $"Frame/Container/Content/Filters/Row/Difficulty/Dropdown"


@onready var group_toggle_container: HBoxContainer = $"Frame/Container/Content/Filters/Row/Group"
@onready var group_toggle: Checkmark = $"Frame/Container/Content/Filters/Row/Group/Checkmark"






var _o41b39d68: PackedScene = preload("res://resources/adventuring_offer_element.tscn")
var _o74553076: PackedScene = preload("res://resources/adventuring_favor_element.tscn")


var adventuring_tokens: int = 0
var _o4513696d: bool = false
var daily_tasks_used: int = 0
var daily_task_limit: int = 0
var refresh_cost: int = 0
var _o25889c3f: Array = []
var active_task: Dictionary = {}
var _o41fc76ce: Array = []


var _o9dcddc81: int = 1


var weekly_challenge_done: bool = false


var monthly_challenge_done: bool = false


var selected_categories: Array[int] = []


var group_mode: bool = false






const _o2d7dfd47: float = 3.0






func _ready() -> void :

	if claim_button:
		claim_button.pressed.connect(handle_claim_pressed)
	if cancel_button:
		cancel_button.pressed.connect(handle_cancel_pressed)
	if turn_in_button:
		turn_in_button.pressed.connect(_ocdb483e9)
	if refresh_button:
		refresh_button.pressed.connect(handle_refresh_pressed)



	_o4f4acb2b()


	StateHub.adventuring.changed.connect(refresh_from_state)
	refresh_from_state()




func refresh_from_state() -> void :
	var state: AdventuringState = StateHub.adventuring


	var offers_replaced: bool = not is_same(_o25889c3f, state.offers)

	adventuring_tokens = state.tokens
	refresh_cost = state.refresh_cost
	_o9dcddc81 = state.difficulty
	_o25889c3f = state.offers
	_o41fc76ce = state.favours
	active_task = state.active_task
	weekly_challenge_done = state.weekly_challenge_done
	monthly_challenge_done = state.monthly_challenge_done
	group_mode = state.group_mode
	_o4513696d = state.member
	daily_tasks_used = state.daily_tasks_used
	daily_task_limit = state.daily_task_limit

	_o8c5662f3(offers_replaced)

	if group_toggle:
		group_toggle.set_pressed_no_signal(state.group_mode)
		group_toggle.refresh_texture()

	_od4e8940f()
	_oafa5ee51()
	_o0e1092b0()
	_o149c674c()


func _o149c674c() -> void :
	clear_offers()



	if _o4e08eec3():
		offers_panel.hide()
		refresh_button.hide()
		if group_toggle_container:
			group_toggle_container.visible = false
		_od9368411()
	else:
		active_task_container.hide()
		offers_panel.show()
		refresh_button.show()
		if group_toggle_container:
			group_toggle_container.visible = true
		_oe665711e()


	_o77e92734()


func _od4e8940f() -> void :
	if tokens_label:
		tokens_label.text = tr("ADVENTURING_TOKENS") % [adventuring_tokens]


func _oafa5ee51() -> void :
	if not _o9cfd9443:
		return

	_o9cfd9443.visible = not _o4513696d
	_o9cfd9443.text = tr("ADVENTURING_DAILY_TASKS") % [daily_tasks_used, daily_task_limit]


func _oc7ee3718(count: int) -> void :
	adventuring_tokens = count
	_od4e8940f()


func _o4e08eec3() -> bool:
	return active_task.size() > 0 and active_task.has("task_key") and active_task.task_key != ""




func clear_offers() -> void :
	for child in offers_container.get_children():
		offers_container.remove_child(child)
		child.queue_free()


func _oe665711e() -> void :
	var shown: int = 0

	for i in range(_o25889c3f.size()):
		var offer: Dictionary = _o25889c3f[i]


		if not selected_categories.is_empty() and not int(offer.get("category", -1)) in selected_categories:
			continue

		_odc3c251c(offer, i)

		shown += 1


	_of7398316.visible = _o25889c3f.is_empty()
	_o6ba1252f.visible = not _o25889c3f.is_empty() and shown == 0


func _odc3c251c(offer: Dictionary, index: int) -> void :
	if not _o41b39d68:
		Log.error("Adventuring offer element scene not found.", "Adventuring")
		return

	var element: AdventuringOfferElement = _o41b39d68.instantiate()
	offers_container.add_child(element)


	element.update(offer, index)

	element.accept_pressed.connect(_o11074d7c.bind(index))


func _od9368411() -> void :
	active_task_container.show()

	var category: int = active_task.get("category", -1)
	var target_key: String = active_task.get("target_key", "")
	var current_count: int = active_task.get("current_count", 0)
	var required_count: int = active_task.get("required_count", 0)
	var featured: bool = active_task.get("featured", false)
	var timed: bool = active_task.get("timed", false)
	var group_task: bool = active_task.get("group_task", false)
	var chain_length: int = active_task.get("chain_length", 0)
	var chain_step: int = active_task.get("chain_step", 0)


	var target_name: String = _odd1b320c(target_key)

	if category in Resources._o7f13c891:
		task_category_icon.texture = Resources._o7f13c891[category]


	_o113fae16.text = target_name
	task_description_label.text = _od7516c17(category, required_count, target_name)


	var hint: String = active_task.get("hint", "")
	if category == Modules.AdventuringTaskCategory.Retrieval and hint != "":
		task_description_label.text += "\n" + hint


	if chain_length > 0:
		task_description_label.text += " " + tr("ADVENTURING_CHAIN_STEP") % [chain_step, chain_length]


	if group_task:
		task_description_label.text += " " + tr("ADVENTURING_GROUP_TAG")


	if featured and timed:
		active_task_container.modulate = Color(1.0, 0.975, 0.75)
	elif featured:
		active_task_container.modulate = Color(1.0, 0.95, 0.7)
	elif timed:
		active_task_container.modulate = Color(0.8, 1.0, 0.8)
	elif group_task:
		active_task_container.modulate = Color(0.9, 0.8, 1.0)
	else:
		active_task_container.modulate = Color.WHITE


	var personal_contribution: int = active_task.get("personal_contribution", 0)
	_o042509ca(current_count, required_count, group_task, personal_contribution)

	_ob9aba0c4()


func _ob9aba0c4() -> void :
	var is_completed: bool = active_task.get("completed", false)
	var category: int = active_task.get("category", -1)
	var is_fetch: bool = category == Modules.AdventuringTaskCategory.Fetch


	claim_button.disabled = not is_completed


	cancel_button.disabled = is_completed


	if turn_in_button:
		turn_in_button.disabled = not is_fetch or is_completed






func _o77e92734() -> void :

	var valid_favors: Array = _o41fc76ce.filter( func(f): return f.get("favour_amount", 0) > 0)


	_o5f2928dd.visible = valid_favors.size() == 0


	var favors_by_category: Dictionary = {}
	for favor in valid_favors:
		favors_by_category[favor.category] = favor



	var rendered_categories: Dictionary = {}
	for child in _of1c8e9f6.get_children():
		if not (child is AdventuringFavorElement):
			continue

		var element: AdventuringFavorElement = child

		if favors_by_category.has(element.category):
			element.update(favors_by_category[element.category])
			rendered_categories[element.category] = true
		else:
			element.queue_free()


	for favor in valid_favors:
		if rendered_categories.has(favor.category):
			continue

		_of8498e5e(favor)


	_oe05d877c()


func _of8498e5e(favor: Dictionary) -> void :
	if not _o74553076:
		Log.error("Adventuring favor element scene not found.", "Adventuring")
		return

	var element = _o74553076.instantiate()
	_of1c8e9f6.add_child(element)


	element.update(favor)


func _oe05d877c() -> void :
	if not milestone_label: return

	if _o41fc76ce.size() == 0:
		milestone_plate.visible = false
		return

	var milestone_keys: Array[String] = ["ADVENTURING_MILESTONE_NOVICE", "ADVENTURING_MILESTONE_SEASONED", "ADVENTURING_MILESTONE_MASTER", "ADVENTURING_MILESTONE_GRAND"]


	for milestone_index in range(milestone_keys.size()):
		var required_tier: int = milestone_index + 1
		var count: int = 0

		for favor in _o41fc76ce:
			if favor.get("tier", 0) >= required_tier:
				count += 1


		if count < 5:
			milestone_label.text = tr("ADVENTURING_MILESTONE_PROGRESS") % [tr(milestone_keys[milestone_index]), count]
			milestone_plate.visible = true
			return


	milestone_plate.visible = false



func _o8c5662f3(offers_replaced: bool) -> void :

	if offers_replaced or _o4e08eec3():
		retract_confirmation(_o1fecb353)
		retract_confirmation(_od770225a)


	if not _o4e08eec3() or active_task.get("completed", false):
		retract_confirmation(_o5424641d)


func _o3e0250e0() -> void :
	show_notification(tr("ADVENTURING_DAILY_LIMIT"))


func _o11074d7c(index: int) -> void :

	var confirm_text: String

	if index < _o25889c3f.size() and _o25889c3f[index].get("group_task", false):
		confirm_text = tr("ADVENTURING_ACCEPT_CONFIRM_GROUP")
	else:
		confirm_text = tr("ADVENTURING_ACCEPT_CONFIRM")


	ask_confirmation(confirm_text, _o1fecb353.bind(index), "CONFIRM")


func handle_complete(_info: Dictionary) -> void :
	if not _o4e08eec3():
		return

	active_task.completed = true


	var required_count: int = active_task.get("required_count", 0)
	var is_group: bool = active_task.get("group_task", false)
	var contribution: int = active_task.get("personal_contribution", 0)
	_o042509ca(required_count, required_count, is_group, contribution)

	_ob9aba0c4()


func _ofc845a1a(info: Dictionary) -> void :
	if not _o4e08eec3() or not active_task.get("timed", false):
		return

	var remaining_ms: int = info.get("remaining_ms", 0)


	var category: int = active_task.get("category", -1)
	var required_count: int = active_task.get("required_count", 0)
	var target_name: String = _odd1b320c(active_task.get("target_key", ""))

	task_description_label.text = _od7516c17(category, required_count, target_name)


	var hint: String = active_task.get("hint", "")
	if category == Modules.AdventuringTaskCategory.Retrieval and hint != "":
		task_description_label.text += "\n" + hint

	if remaining_ms > 0:
		task_description_label.text += " (%s)" % [Utils._of3bb28bf(remaining_ms)]



func _o4f4acb2b() -> void :
	for index in _o69eb2f9e.get_child_count():
		var row: ListStaticCheckboxElement = _o69eb2f9e.get_child(index) as ListStaticCheckboxElement

		row.key = index - 1
		row.ticked.connect(_o80db0156)

	register_popups([category_picker])


	_o068b0d11[category_picker] = (_o69eb2f9e.get_child(0) as ListStaticCheckboxElement).checkmark

	visibility_changed.connect(handle_visibility_changed)

	_o69deb101()


func _o69deb101() -> void :
	for child in _o69eb2f9e.get_children():
		var row: ListStaticCheckboxElement = child as ListStaticCheckboxElement


		row._ob046165a(selected_categories.is_empty() if row.key < 0 else row.key in selected_categories)


	match selected_categories.size():
		0:
			category_button.text = _o5dead668(-1).text
		1:
			category_button.text = _o5dead668(selected_categories[0]).text
		_:
			category_button.text = tr("A_CATEGORIES_PICKED") % selected_categories.size()




func _o5dead668(category: int) -> ListStaticCheckboxElement:
	return _o69eb2f9e.get_child(category + 1) as ListStaticCheckboxElement


func handle_category_pressed() -> void :
	if category_picker.visible:
		category_picker.close()
	else:
		category_picker.open()





func _o80db0156(key: Variant, granted: bool) -> void :
	var category: int = int(key)


	if category < 0:
		selected_categories.clear()

	elif granted and not category in selected_categories:
		selected_categories.append(category)

	elif not granted:
		selected_categories.erase(category)

	_o69deb101()


	if not _o4e08eec3():
		clear_offers()
		_oe665711e()


func handle_visibility_changed() -> void :
	if not visible:
		category_picker.close()



func _o042509ca(current_count: int, required_count: int, is_group: bool = false, contribution: int = 0) -> void :
	if is_group and required_count > 0:
		var fair_share: float = required_count / _o2d7dfd47
		var contribution_pct: int = clampi(int(float(contribution) / fair_share * 100), 0, 100)
		task_progress_label.text = tr("ADVENTURING_PROGRESS_GROUP") % [current_count, required_count, contribution_pct]
	else:
		task_progress_label.text = "%d / %d" % [current_count, required_count]


	if required_count > 0:
		task_progress_bar.value = (float(current_count) / float(required_count)) * 100.0
	else:
		task_progress_bar.value = 0.0


func _odd1b320c(target_key: String) -> String:
	if target_key in Utils.mob_definitions and "name" in Utils.mob_definitions[target_key]:
		return Utils.mob_definitions[target_key].name

	if target_key in Utils.item_definitions and "name" in Utils.item_definitions[target_key]:
		return Utils.item_definitions[target_key].name

	if target_key in Utils.resource_definitions and "name" in Utils.resource_definitions[target_key]:
		return Utils.resource_definitions[target_key].name


	return target_key.capitalize().replace("_", " ")


func _od7516c17(category: int, required_count: int, target_name: String) -> String:
	match category:
		Modules.AdventuringTaskCategory.Killing:
			return tr("ADVENTURING_TASK_KILL") % [required_count, target_name]
		Modules.AdventuringTaskCategory.Gathering:
			return tr("ADVENTURING_TASK_GATHER") % [required_count, target_name]
		Modules.AdventuringTaskCategory.Processing:
			return tr("ADVENTURING_TASK_PROCESS") % [required_count, target_name]
		Modules.AdventuringTaskCategory.Fetch:
			return tr("ADVENTURING_TASK_FETCH") % [required_count, target_name]
		Modules.AdventuringTaskCategory.Retrieval:
			return tr("ADVENTURING_TASK_RETRIEVE") % target_name
		_:
			return tr("ADVENTURING_TASK_GENERIC") % [required_count, target_name]




func handle_claim_pressed() -> void :
	Network.send(Packets.Adventuring, Opcodes.Adventuring.Claim, {})


func handle_cancel_pressed() -> void :
	ask_confirmation(tr("ADVENTURING_CANCEL_CONFIRM"), _o5424641d, "CONFIRM")


func _o5424641d() -> void :
	Network.send(Packets.Adventuring, Opcodes.Adventuring.Cancel, {})


func _o1fecb353(index: int) -> void :
	Network.send(Packets.Adventuring, Opcodes.Adventuring.Accept, {
		"index_byte": index
	})


func _ocdb483e9() -> void :

	if not _o4e08eec3():
		return

	var item_key: String = active_task.get("target_key", "")
	var remaining: int = active_task.get("required_count", 0) - active_task.get("current_count", 0)

	if item_key == "" or remaining <= 0:
		return

	Network.send(Packets.Adventuring, Opcodes.Adventuring.TurnIn, {
		"turn_in_string": item_key, 
		"turn_in_int": remaining
	})


func handle_refresh_pressed() -> void :

	ask_confirmation(tr("ADVENTURING_REFRESH_CONFIRM") % refresh_cost, _od770225a, "CONFIRM")


func _od770225a() -> void :
	Network.send(Packets.Adventuring, Opcodes.Adventuring.Refresh, {})


func handle_store_pressed() -> void :
	Network.send(Packets.Adventuring, Opcodes.Adventuring.Store, {})



func set_difficulty(difficulty: int) -> void :
	if difficulty < 0 or difficulty > 2:
		return

	_o9dcddc81 = difficulty
	StateHub.adventuring._o648ae505(difficulty)
	Network.send(Packets.Adventuring, Opcodes.Adventuring.SetDifficulty, {
		"difficulty_byte": difficulty
	})


func _o0e1092b0() -> void :
	if difficulty_dropdown:
		difficulty_dropdown.selected = _o9dcddc81


func handle_difficulty_selected(index: int) -> void :
	set_difficulty(index)



func handle_group_toggle_pressed(toggled_on: bool) -> void :
	group_toggle.set_pressed_no_signal( !toggled_on)
	group_toggle.refresh_texture()

	Network.send(Packets.Adventuring, Opcodes.Adventuring.ToggleGroup, {})


func _od7073b89(info: Dictionary) -> void :
	var success: bool = info.get("success", false)

	if not success:

		var reason: String = info.get("reason", "")


		if reason != "":
			show_notification(reason)

		return

	group_mode = info.group_mode


	if group_toggle:
		group_toggle.set_pressed_no_signal(group_mode)
		group_toggle.refresh_texture()


	adventuring_tokens = info.get("tokens", adventuring_tokens)
	_od4e8940f()


	_o25889c3f = info.get("offers", [])

	clear_offers()
	_oe665711e()
