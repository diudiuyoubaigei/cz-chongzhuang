class_name AbilityWorkbench

extends Menu
























@onready var _o57820a45: Button = %"Health Button"
@onready var _o2b10fc3b: Button = %"Melee Button"
@onready var _oe46b7909: Button = %"Archery Button"
@onready var _o618e299e: Button = %"Magic Button"
@onready var _o7e4736f2: Button = %"Wayfarer Button"




@onready var _o47d75a27: Label = %"Tree Title"
@onready var _o5e58f78d: Label = %"Shape Hint"
@onready var tree_progress: Label = %"Tree Progress"






@onready var _o61a8add4: ScrollContainer = %"Tree Nodes"


@onready var _o36696176: Label = %"Points Summary"
@onready var _o3d8838b7: Label = %"Free Resets Value"
@onready var next_free_value: Label = %"Next Free Value"


@onready var _o4818e5a3: TextureRect = %"Detail Icon Frame"
@onready var _o14f7ee19: TextureRect = %"Detail Icon"
@onready var _o5e65d130: TextureRect = %"Detail Lock Overlay"
@onready var detail_name: Label = %"Detail Name"
@onready var _obd7a1b9d: Label = %"Detail Meta"
@onready var _o935a7c62: Label = %"Detail Description"
@onready var _o01ef9fd0: Label = %"Detail Requirements"
@onready var _oca04a9a1: VBoxContainer = %"Rank Ladder"
@onready var allocate_button: Button = %"Allocate Button"
@onready var respec_button: Button = %"Respec Button"








var _ocf26b050: PackedScene = preload("res://resources/abilities/ability_branch_tree.tscn")



var _ob621c36c: PackedScene = preload("res://resources/abilities/rank_row.tscn")


var _o40857e79: PackedScene = preload("res://resources/teaching/free_rank_marker.tscn")



var allocations: Dictionary = {}



var free: bool = true


var total_points: int = 0


var unspent_points: int = 0



var respecs_remaining: int = 0



var last_respec_at_ms: int = 0


var selected_ability: String = ""



var workbench_instance: String = ""



var current_branch: int = 0


var node_instances: Dictionary = {}



var _o7648bfaf: Dictionary = {}




var built: bool = false


var branch_buttons: Array[Button] = []





var _oe40451f8: float = 0.0


var pulse_keys: Array[String] = []






const _o89855627: int = 5


const _oaea0ec46: String = "Free Rank Marker"



const _o116e2fc9: Color = Color(0.65, 0.65, 0.65, 1.0)


const _of40e9630: Color = Color(0.5, 0.5, 0.5, 0.6)


const _o468a6b15: int = 6 * 60 * 60 * 1000






func _ready() -> void :

	tab_rail = $"Frame/Container/Content/Left Rail/Branches Panel/Branch List"

	branch_buttons = [_o57820a45, _o2b10fc3b, _oe46b7909, _o618e299e, _o7e4736f2]



	for branch in branch_buttons.size():
		branch_buttons[branch].pressed.connect(_oc35452dc.bind(branch))







func _ocdcd0984() -> void :


	if selected_ability.is_empty():
		selected_ability = _o65138a48(current_branch)

	_o6b8d1d7a()
	_o21b15972()
	_o4e079a57()
	sync_branch_toggles()







func _o34acd417(info: Dictionary) -> void :
	workbench_instance = info.get("workbench_instance", "")

	_o075fa9b9(info)

	open()



func _o075fa9b9(info: Dictionary) -> void :
	respecs_remaining = info.get("respecs_remaining", 0)
	last_respec_at_ms = info.get("last_respec_at_ms", 0)
	total_points = info.get("total_points", 0)
	unspent_points = info.get("unspent_points", 0)
	allocations = info.get("allocations", {}).duplicate()
	free = info.get("free", true)

	_o6b8d1d7a()
	_o21b15972()
	_o4e079a57()




func _o03acdfe5(info: Dictionary) -> void :
	var key: String = info.get("key", "")
	var new_rank: int = info.get("new_rank", 0)

	if key.is_empty():
		return

	var old_rank: int = allocations.get(key, 0)

	allocations[key] = new_rank
	unspent_points = info.get("unspent_points", unspent_points)

	_o6b8d1d7a()
	_o21b15972()
	_o4e079a57()




	if new_rank > old_rank:
		var instance: Control = node_instances.get(key) as Control

		if instance != null:
			var rank_counters: RankCounters = instance.get_node("Rank Counters")

			if rank_counters != null:
				rank_counters._od5ee6ff9(_o5ecb88e5(key) - 1)



func _o6dbaeedd(info: Dictionary) -> void :
	total_points = info.get("total_points", total_points)
	unspent_points = info.get("unspent_points", unspent_points)

	_o21b15972()
	_o4e079a57()






func handle_allocate_pressed() -> void :
	if selected_ability.is_empty() or not _od6ea2cfe(selected_ability):
		return

	Network.send(Packets.Ability, Opcodes.Ability.AllocateTalent, {
		"key_string": selected_ability
	})




func handle_respec_pressed() -> void :
	if not _ocfceacaf():
		return



	if _o15cf9e58() <= 0:
		return

	ask_confirmation(tr("RESET_POINTS_CONFIRM"), _o037c7c0d, "CONFIRM")




func _o037c7c0d() -> void :

	if not _ocfceacaf() or _o15cf9e58() <= 0:
		return

	Network.send(Packets.Ability, Opcodes.Ability.Respec)







func _o65138a48(branch: int) -> String:
	var positions: Dictionary = AbilityCatalog._o9edf3305(branch).get("positions", {})
	var vertical: bool = AbilityCatalog._o54d26612(branch)
	var first_key: String = ""
	var first_cell: int = 0

	for key in positions:
		if AbilityCatalog.get_entry(key).get("tier", 1) != 1:
			continue

		var cell: Dictionary = positions[key]
		var cell_idx: int = cell.get("col", 0) if vertical else cell.get("row", 0)

		if first_key.is_empty() or cell_idx < first_cell:
			first_key = key
			first_cell = cell_idx

	return first_key




func _oc35452dc(branch: int) -> void :
	if branch == current_branch:


		sync_branch_toggles()
		return

	current_branch = branch



	selected_ability = _o65138a48(current_branch)

	_o6b8d1d7a()
	_o4e079a57()
	sync_branch_toggles()










func _o1a0b668f(key: String) -> void :
	stop_node_pulse(key)

	if key == selected_ability and _od6ea2cfe(key):
		handle_allocate_pressed()
		return

	selected_ability = key

	_o6b8d1d7a()
	_o4e079a57()





func _o5ecb88e5(key: String) -> int:
	var max_rank: int = AbilityCatalog.get_entry(key).get("maxRank", _o89855627)

	return mini(allocations.get(key, 0) + _ob773e441(key), max_rank)



func _ob773e441(key: String) -> int:
	return AbilityCatalog._ob773e441(key) if free else 0





func _o8a08a4a0(branch: int) -> int:
	var total: int = 0

	for key in allocations.keys():
		if AbilityCatalog.get_branch(key) != branch:
			continue

		total += allocations[key] * AbilityCatalog.get_cost(key)

	return total






func _o15cf9e58() -> int:
	var total: int = 0

	for key in allocations.keys():
		total += allocations[key] * AbilityCatalog.get_cost(key)

	return total







func _o640ed5e0(branch: int, tier: int) -> int:
	var total: int = 0

	for key in allocations.keys():
		var entry: Dictionary = AbilityCatalog.get_entry(key)

		if AbilityCatalog.get_branch(key) != branch:
			continue
		if entry.get("tier", 1) != tier:
			continue

		total += allocations[key] * entry.get("cost", 1)

	return total




func _o250ec1df(key: String) -> String:
	var entry: Dictionary = AbilityCatalog.get_entry(key)

	if entry.is_empty():
		return ""

	var mutex: String = entry.get("mutex", "")

	if mutex.is_empty():
		return ""

	for other_key in allocations.keys():
		if allocations[other_key] < 1:
			continue
		if other_key == key:
			continue

		var sibling: Dictionary = AbilityCatalog.get_entry(other_key)

		if sibling.is_empty():
			continue
		if sibling.get("mutex", "") == mutex:
			return other_key

	return ""




func _o2e8cb606(key: String) -> bool:
	var entry: Dictionary = AbilityCatalog.get_entry(key)

	if entry.is_empty():
		return false

	var tier: int = entry.get("tier", 1)
	var branch: int = AbilityCatalog.get_branch(key)


	if tier > 1:
		if _o640ed5e0(branch, tier - 1) < AbilityCatalog._o021ceec4:
			return false


	if not _o250ec1df(key).is_empty():
		return false

	return true


func _od6ea2cfe(key: String) -> bool:
	var entry: Dictionary = AbilityCatalog.get_entry(key)

	if entry.is_empty():
		return false

	var cost: int = entry.get("cost", 1)
	var max_rank: int = entry.get("maxRank", _o89855627)

	if unspent_points < cost:
		return false

	if _o5ecb88e5(key) >= max_rank:
		return false

	return _o2e8cb606(key)



func _ocfceacaf() -> bool:
	return int(Time.get_unix_time_from_system() * 1000) - last_respec_at_ms >= _o468a6b15








func build_tree() -> void :
	if built:
		return

	built = true

	for branch_value in [Modules.AbilityBranch.HealthStamina, Modules.AbilityBranch.Melee, 
			Modules.AbilityBranch.Archery, Modules.AbilityBranch.Magic, Modules.AbilityBranch.Wayfarer]:
		var branch_tree: AbilityBranchTree = _ocf26b050.instantiate()

		branch_tree.visible = (branch_value == current_branch)
		_o7648bfaf[branch_value] = branch_tree

		_o61a8add4.add_child(branch_tree)
		branch_tree.build(branch_value)



		for key in branch_tree.node_instances:
			node_instances[key] = branch_tree.node_instances[key]

		branch_tree.ability_pressed.connect(_o1a0b668f)




func _o6b8d1d7a() -> void :
	for branch_value in _o7648bfaf:
		(_o7648bfaf[branch_value] as Control).visible = (branch_value == current_branch)

	for key in node_instances:
		refresh_node(key)

	_off42cc36()




func refresh_node(key: String) -> void :
	var instance: Control = node_instances.get(key) as Control

	if instance == null:
		return

	var entry: Dictionary = AbilityCatalog.get_entry(key)
	var rank: int = _o5ecb88e5(key)
	var unlocked: bool = _o2e8cb606(key)
	var mutex_blocked: bool = not _o250ec1df(key).is_empty() and rank == 0
	var tier_locked: bool = not unlocked and rank == 0 and not mutex_blocked
	var selected: bool = key == selected_ability







	var slot: AbilitySlotElement = instance.get_child(0) as AbilitySlotElement
	var capstone_glyph: Label = instance.get_node("Capstone Glyph")
	var rank_counters: RankCounters = instance.get_node("Rank Counters")

	capstone_glyph.visible = false






	slot._o8b3f5bcd( not (tier_locked or mutex_blocked))




	if mutex_blocked:
		slot.modulate = _of40e9630
	elif rank == 0 and not unlocked:
		slot.modulate = _o116e2fc9
	else:
		slot.modulate = Color.WHITE




	slot.set_selected(selected)




	var icon: TextureRect = slot.get_node("Container/Icon") as TextureRect

	if icon:
		icon.visible = true



	var max_rank: int = entry.get("maxRank", _o89855627)
	var show_counters: bool = not mutex_blocked and not tier_locked

	rank_counters.visible = show_counters

	if show_counters:
		rank_counters._o56d99039(rank, max_rank)

	_o718e6e76(slot, key)





func _o718e6e76(slot: Control, key: String) -> void :

	if _ob773e441(key) <= 0 or slot.has_node(_oaea0ec46):
		return

	var marker: Control = _o40857e79.instantiate() as Control

	marker.name = _oaea0ec46

	slot.add_child(marker)



func _off42cc36() -> void :
	if _o47d75a27 == null:
		return

	var branch_label: String = _o8f1ae827(current_branch)

	_o47d75a27.text = branch_label.to_upper()


	var total: int = _o8a08a4a0(current_branch)
	var next_locked_tier: int = -1
	var invested_in_previous_tier: int = 0

	for depth in range(1, 5):
		var previous_tier_spent: int = _o640ed5e0(current_branch, depth)

		if previous_tier_spent < AbilityCatalog._o021ceec4:
			next_locked_tier = depth + 1
			invested_in_previous_tier = previous_tier_spent
			break

	if next_locked_tier == -1:
		tree_progress.text = tr("abilities:TREE_PROGRESS_ALL") % total
	else:
		tree_progress.text = tr("abilities:TREE_PROGRESS_GATE") % [total, invested_in_previous_tier, AbilityCatalog._o021ceec4, next_locked_tier - 1, next_locked_tier]


func _o8f1ae827(branch: int) -> String:
	match branch:
		0: return tr("abilities:BRANCH_HEALTH_STAMINA")
		1: return tr("abilities:BRANCH_MELEE")
		2: return tr("abilities:BRANCH_ARCHERY")
		3: return tr("abilities:BRANCH_MAGIC")
		4: return tr("abilities:BRANCH_WAYFARER")

	return ""



func sync_branch_toggles() -> void :
	for i in branch_buttons.size():
		var button: Button = branch_buttons[i]

		if button != null:
			button.set_pressed_no_signal(i == current_branch)




func _o21b15972() -> void :
	if _o36696176 == null:
		return

	_o36696176.text = tr("abilities:SUMMARY_POINTS") % [unspent_points, total_points]


	_o3d8838b7.text = tr("abilities:SUMMARY_RESET_LIMIT")



	_oc0a7f874()





func _oc0a7f874() -> void :
	if next_free_value == null:
		return

	if _ocfceacaf():
		next_free_value.text = tr("abilities:SUMMARY_RESPEC_AVAILABLE")
	else:
		next_free_value.text = _ob532a0cc()

	if respec_button:
		respec_button.disabled = not _ocfceacaf() or _o15cf9e58() <= 0



func _ob532a0cc() -> String:
	var now_ms: int = int(Time.get_unix_time_from_system() * 1000)
	var elapsed: int = now_ms - last_respec_at_ms
	var remaining: int = _o468a6b15 - elapsed

	if remaining <= 0:
		return tr("abilities:SUMMARY_RESPEC_AVAILABLE")

	var hours: int = remaining / (60 * 60 * 1000)
	var minutes: int = (remaining / (60 * 1000)) % 60

	return tr("abilities:RESPEC_COOLDOWN_FORMAT") % [hours, minutes]






func _o4e079a57() -> void :
	if detail_name == null:
		return

	if selected_ability.is_empty():
		render_empty_detail()
		return

	var entry: Dictionary = AbilityCatalog.get_entry(selected_ability)

	if entry.is_empty():
		render_empty_detail()
		return

	var rank: int = _o5ecb88e5(selected_ability)
	var max_rank: int = entry.get("maxRank", _o89855627)
	var cost: int = entry.get("cost", 1)







	var tier: int = entry.get("tier", 1)
	var branch: int = AbilityCatalog.get_branch(selected_ability)

	if rank == 0 and tier > 1 and _o640ed5e0(branch, tier - 1) < AbilityCatalog._o021ceec4:
		render_locked_detail(entry)
		return

	detail_name.text = tr("description:ability." + selected_ability + ".name")




	_o14f7ee19.texture = _oab8bbfba(selected_ability)




	var locked: bool = rank == 0 and not _o2e8cb606(selected_ability)
	_o14f7ee19.modulate = _o116e2fc9 if locked else Color.WHITE
	_o5e65d130.visible = locked
	_o4818e5a3.texture = Resources._o3d2e505f(entry.get("tier", 1))


	var meta: String = tr("abilities:DETAIL_META") % [entry.get("tier", 1), rank, max_rank]

	if cost > 1:
		meta += tr("abilities:DETAIL_META_COST") % cost


	if _ob773e441(selected_ability) > 0:
		meta += "\n" + tr("abilities:FREE_RANK")

	_obd7a1b9d.text = meta
	_o935a7c62.text = tr("description:ability." + selected_ability + ".description")
	_o01ef9fd0.text = _o444d79df(entry)

	_o141a3fbd(entry, rank)
	_o2813658e(selected_ability, rank, entry)





func render_locked_detail(entry: Dictionary) -> void :
	var tier: int = entry.get("tier", 1)
	var branch: int = AbilityCatalog.get_branch(selected_ability)
	var spent: int = _o640ed5e0(branch, tier - 1)
	var needed: int = AbilityCatalog._o021ceec4
	var deficit: int = max(0, needed - spent)

	detail_name.text = tr("abilities:LOCKED_NAME")


	_o14f7ee19.texture = _oab8bbfba(selected_ability)
	_o14f7ee19.modulate = _o116e2fc9
	_o5e65d130.visible = true
	_o4818e5a3.texture = Resources._o3d2e505f(tier)
	_obd7a1b9d.text = tr("abilities:LOCKED_META") % tier


	var locked_key: String = "abilities:LOCKED_DESCRIPTION_ONE" if deficit == 1 else "abilities:LOCKED_DESCRIPTION_MANY"

	_o935a7c62.text = tr(locked_key) % [deficit, tier - 1]
	_o01ef9fd0.text = tr("abilities:LOCKED_REQUIREMENTS") % [tier, spent, needed, tier - 1]


	for child in _oca04a9a1.get_children():
		child.queue_free()



	set_allocate_action(tr("abilities:ALLOCATE_LOCKED"), true)


func render_empty_detail() -> void :
	detail_name.text = tr("abilities:DETAIL_EMPTY_NAME")
	_obd7a1b9d.text = tr("abilities:DETAIL_EMPTY_META")
	_o935a7c62.text = tr("abilities:DETAIL_EMPTY_DESCRIPTION")
	_o01ef9fd0.text = ""
	_o14f7ee19.texture = null
	_o14f7ee19.modulate = Color.WHITE
	_o5e65d130.visible = false
	_o4818e5a3.texture = Resources._o3d2e505f(1)



	for child in _oca04a9a1.get_children():
		child.queue_free()

	set_allocate_action(tr("abilities:ALLOCATE_SELECT"), true)



func _o444d79df(entry: Dictionary) -> String:
	var lines: Array[String] = []

	var tier: int = entry.get("tier", 1)
	var branch: int = AbilityCatalog.get_branch(selected_ability)

	if tier > 1:
		var spent: int = _o640ed5e0(branch, tier - 1)
		var needed: int = AbilityCatalog._o021ceec4
		var met: bool = spent >= needed
		var gate_key: String = "abilities:REQ_TIER_GATE_MET" if met else "abilities:REQ_TIER_GATE_FAIL"

		lines.append(tr(gate_key) % [tier, spent, needed, tier - 1])
	else:
		lines.append(tr("abilities:REQ_BRANCH_ENTRY"))

	var blocker_key: String = _o250ec1df(selected_ability)

	if not blocker_key.is_empty():
		var blocker_name: String = tr("description:ability." + blocker_key + ".name")

		lines.append(tr("abilities:REQ_MUTEX_BLOCKER") % blocker_name)

	var weapons: Array = entry.get("weapons", [])

	if weapons.size() > 0:
		lines.append(tr("abilities:REQ_WEAPONS") % ", ".join(weapons))

	return "\n".join(lines)







func _o141a3fbd(entry: Dictionary, _current_rank: int) -> void :
	for child in _oca04a9a1.get_children():
		child.queue_free()

	var max_rank: int = entry.get("maxRank", _o89855627)

	for i in max_rank:
		var row: PanelContainer = _ob621c36c.instantiate() as PanelContainer
		var rank_key: String = "description:ability." + selected_ability + ".rank." + str(i + 1)
		var scaling: String = tr(rank_key)



		if scaling == rank_key:
			scaling = tr("abilities:RANK_LADDER_FALLBACK") % (i + 1)

		row.get_node("Content/Rank Label").text = tr("abilities:RANK_LADDER_LABEL") % (i + 1)
		row.get_node("Content/Scaling Label").text = scaling

		_oca04a9a1.add_child(row)






func _o2813658e(key: String, rank: int, entry: Dictionary) -> void :
	if allocate_button == null:
		return

	var max_rank: int = entry.get("maxRank", _o89855627)
	var cost: int = entry.get("cost", 1)

	if rank >= max_rank:
		set_allocate_action(tr("abilities:ALLOCATE_MAX_RANK"), true)
		return

	if not _o2e8cb606(key):


		if not _o250ec1df(key).is_empty():
			set_allocate_action(tr("abilities:ALLOCATE_BLOCKED"), true)
			return

		set_allocate_action(tr("abilities:ALLOCATE_LOCKED"), true)
		return


	if unspent_points < cost:
		var need_key: String = "abilities:ALLOCATE_NEED_POINTS_ONE" if cost == 1 else "abilities:ALLOCATE_NEED_POINTS_MANY"

		set_allocate_action(tr(need_key) % cost, true)
		return

	set_allocate_action(tr("abilities:ALLOCATE"), false)




func set_allocate_action(caption: String, disabled: bool) -> void :
	allocate_button.text = caption
	allocate_button.disabled = disabled





func open() -> void :
	build_tree()


	if not pulse_keys.is_empty():
		current_branch = AbilityCatalog.get_branch(pulse_keys[0])
		selected_ability = pulse_keys[0]

	_ocdcd0984()

	super.open()

	_ofe2a3489()




func _o2042e67b(key: String) -> void :
	if not pulse_keys.has(key):
		pulse_keys.append(key)


func _ofe2a3489() -> void :
	for key in pulse_keys:
		var instance: Control = node_instances.get(key) as Control

		if instance != null:
			ControlFlash.pulse(instance.get_child(0) as Control)




func stop_node_pulse(key: String) -> void :
	if not pulse_keys.has(key):
		return

	pulse_keys.erase(key)

	var instance: Control = node_instances.get(key) as Control

	if instance != null:
		ControlFlash.stop(instance.get_child(0) as Control)



func close(_unused = null) -> void :

	retract_confirmation(_o037c7c0d)

	workbench_instance = ""
	selected_ability = ""

	super.close()



func _of9676708() -> bool:
	return visible




func _oc07dff3b() -> bool:
	return true









func _oab8bbfba(key: String) -> Texture2D:
	var real: Texture = Resources._o4dc705bd(key)

	if real != null:
		return real as Texture2D

	return Resources._ofda864d3(key) as Texture2D







func _process(delta: float) -> void :
	if not visible:
		return

	_oe40451f8 += delta

	if _oe40451f8 < 1.0:
		return

	_oe40451f8 = 0.0
	_oc0a7f874()
