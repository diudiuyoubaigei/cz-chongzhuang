class_name AdventuringTaskElement

extends Panel








@onready var category_icon: TextureRect = $"Content/Category Icon"


@onready var name_label: Label = $"Content/Info/Name"


@onready var description_label: Label = $"Content/Info/Description"


@onready var progress_label: Label = $"Content/Progress/Label"


@onready var progress_bar: TextureProgressBar = $"Content/Progress/Bar"


@onready var featured_badge: Control = $"Content/Featured Badge"






var task_key: String = ""


var category: int = 0


var target_key: String = ""


var required_count: int = 0


var current_count: int = 0


var completed: bool = false


var featured: bool = false


var bonus_multiplier: float = 1.0


var group_task: bool = false


var personal_contribution: int = 0


var chain_key: String = ""


var chain_step: int = 0


var chain_length: int = 0




var target_x: int = -1


var target_y: int = -1






func update(task: Dictionary) -> void :
	task_key = task.task_key
	category = task.category
	target_key = task.target_key
	required_count = task.required_count
	current_count = task.current_count
	completed = task.completed
	featured = task.get("featured", false)
	bonus_multiplier = task.get("bonus_multiplier", 1.0)
	target_x = task.get("target_x", -1)
	target_y = task.get("target_y", -1)
	group_task = task.get("group_task", false)
	personal_contribution = task.get("personal_contribution", 0)
	chain_key = task.get("chain_key", "")
	chain_step = task.get("chain_step", 0)
	chain_length = task.get("chain_length", 0)

	_ofe56edde()


func _ofe56edde() -> void :
	var target_name: String = AdventuringElementFormatter._odd1b320c(target_key, true)

	if name_label:
		name_label.text = target_name

	if description_label:
		description_label.text = _od7516c17()

	if category in Resources._o7f13c891:
		category_icon.texture = Resources._o7f13c891[category]

	_oe7b01a13(current_count, required_count, completed)

	if featured_badge:
		featured_badge.visible = featured

	_o08590ca2()


func _o36322f67() -> String:
	return AdventuringElementFormatter._o36322f67(category)


func _oe7b01a13(current: int, required: int, is_completed: bool) -> void :
	current_count = current
	required_count = required
	completed = is_completed

	if progress_label:
		if _o0d5f0dd3():
			progress_label.text = tr("ADVENTURING_DIG_TO_FIND")
		elif group_task and required_count > 0:
			var contribution_pct: int = clampi(int(float(personal_contribution) / required_count * 100), 0, 100)
			progress_label.text = tr("ADVENTURING_PROGRESS_GROUP") % [current_count, required_count, contribution_pct]
		else:
			progress_label.text = "%d / %d" % [current_count, required_count]

	if progress_bar:
		if _o0d5f0dd3():
			progress_bar.hide()
		else:
			progress_bar.show()
			progress_bar.max_value = required_count
			progress_bar.value = current_count

	_o08590ca2()


func _o08590ca2() -> void :
	modulate = AdventuringElementFormatter._oe1be21de(completed, featured, group_task)


func _o86e05c1c() -> void :
	completed = true
	_oe7b01a13(current_count, required_count, true)


func _od7516c17() -> String:
	var target_name: String = AdventuringElementFormatter._odd1b320c(target_key, true)
	var base_description: String = ""

	match category:
		Modules.AdventuringTaskCategory.Killing:
			base_description = tr("ADVENTURING_DESC_KILLING") % [required_count, target_name]
		Modules.AdventuringTaskCategory.Gathering:
			base_description = tr("ADVENTURING_DESC_GATHERING") % [required_count, target_name]
		Modules.AdventuringTaskCategory.Processing:
			base_description = tr("ADVENTURING_DESC_PROCESSING") % [required_count, target_name]
		Modules.AdventuringTaskCategory.Fetch:
			base_description = tr("ADVENTURING_DESC_FETCH") % [required_count, target_name]
		Modules.AdventuringTaskCategory.Retrieval:
			base_description = tr("ADVENTURING_DESC_RETRIEVAL")
		_:
			base_description = tr("ADVENTURING_DESC_DEFAULT") % [required_count, target_name]


	if chain_length > 0:
		base_description = tr("ADVENTURING_DESC_STEP") % [base_description, chain_step, chain_length]

	if group_task:
		base_description = tr("ADVENTURING_DESC_GROUP") % [base_description]

	return base_description


func _o0d5f0dd3() -> bool:
	return category == Modules.AdventuringTaskCategory.Retrieval
