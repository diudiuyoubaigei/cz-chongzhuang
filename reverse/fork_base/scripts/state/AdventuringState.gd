class_name AdventuringState

extends GameState













var tokens: int = 0


var refresh_cost: int = 0


var difficulty: int = 1


var group_mode: bool = false


var offers: Array = []


var favours: Array = []


var active_task: Dictionary = {}


var weekly_challenge_done: bool = false
var monthly_challenge_done: bool = false


var member: bool = false
var daily_tasks_used: int = 0
var daily_task_limit: int = 0


















func apply(_0: Dictionary) -> void :
	match _0.opcode:
		Opcodes.Adventuring.Open:
			apply_open(_0)
		Opcodes.Adventuring.Accept:
			active_task = _0.task
			offers.clear()
			daily_tasks_used = _0.get("daily_tasks_used", daily_tasks_used)
		Opcodes.Adventuring.Progress:
			apply_progress(_0)
		Opcodes.Adventuring.Complete:
			if _o4e08eec3():
				active_task.completed = true
		Opcodes.Adventuring.Claim:
			tokens += _0.get("tokens", 0)
			active_task = {}
			offers = _0.get("offers", [])
		Opcodes.Adventuring.Cancel:
			active_task = {}
			offers = _0.get("offers", [])
		Opcodes.Adventuring.Refresh:
			tokens = _0.get("tokens", tokens)
			offers = _0.get("offers", [])
		Opcodes.Adventuring.FavourInfo:
			set_favour(_0)
		Opcodes.Adventuring.ToggleGroup:
			apply_toggle_group(_0)
		_:
			return

	emit_changed()


func apply_open(_1: Dictionary) -> void :

	group_mode = false

	tokens = _1.tokens
	refresh_cost = _1.get("refresh_cost", refresh_cost)
	difficulty = _1.get("difficulty", 1)
	offers = _1.get("offers", [])
	favours = _1.get("favours", [])
	active_task = _1.active_task if _1.has("active_task") else {}
	weekly_challenge_done = _1.get("weekly_challenge_done", false)
	monthly_challenge_done = _1.get("monthly_challenge_done", false)


	member = _1.get("member", false)
	daily_tasks_used = _1.get("daily_tasks_used", 0)
	daily_task_limit = _1.get("daily_task_limit", daily_task_limit)


func apply_progress(_2: Dictionary) -> void :
	if not _o4e08eec3():
		return

	active_task.current_count = _2.current_count
	active_task.required_count = _2.required_count
	active_task.completed = _2.completed

	if "personal_contribution" in _2:
		active_task.personal_contribution = _2.personal_contribution


func set_favour(_3: Dictionary) -> void :
	var _4: Dictionary = {
		"category": _3.category, 
		"favour_amount": _3.favour_amount, 
		"tasks_completed": _3.tasks_completed, 
		"tier": _3.tier, 
		"experience_bonus": _3.get("experience_bonus", 0)
	}

	for _5 in range(favours.size()):
		if favours[_5].category == _3.category:
			favours[_5] = _4
			return

	favours.append(_4)



func apply_toggle_group(_6: Dictionary) -> void :
	if not _6.get("success", false):
		return

	group_mode = _6.group_mode
	tokens = _6.get("tokens", tokens)
	offers = _6.get("offers", [])





func _o648ae505(_7: int) -> void :
	difficulty = _7


func _o4e08eec3() -> bool:
	return active_task.size() > 0 and active_task.get("task_key", "") != ""



func clear() -> void :
	tokens = 0
	refresh_cost = 0
	difficulty = 1
	group_mode = false
	offers = []
	favours = []
	active_task = {}
	weekly_challenge_done = false
	monthly_challenge_done = false
	member = false
	daily_tasks_used = 0
	daily_task_limit = 0

	emit_changed()
