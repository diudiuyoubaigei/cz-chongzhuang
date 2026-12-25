extends GutTest










var holder: Node2D
var gui: GUI


var saved_fade_duration: float = 0.0
var _o3a8359c0: Variant = null






const DASH: String = "dash"






func _o7594f807() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

	var definition: Dictionary = Utils._o8051c615(DASH)

	_o3a8359c0 = definition.get("freeRanks")
	definition["freeRanks"] = 1

	holder = PlayerHolder.new()

	add_child(holder)

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	holder.add_child(gui)


func _o8d502f94() -> void :
	holder.free()

	Modules.GameSettings.fade_duration = saved_fade_duration

	var definition: Dictionary = Utils._o8051c615(DASH)

	if _o3a8359c0 == null:
		definition.erase("freeRanks")
	else:
		definition["freeRanks"] = _o3a8359c0


func _oc8b7fc6d() -> void :
	var slot: Control = gui.hotbar.grid.get_child(0)

	gui._o4036abd1(DASH, 0)

	var flight: GrantFlight = _o1c459238()

	assert_not_null(flight, "a flight started")

	watch_signals(flight)

	var end: Vector2 = flight.get_end_point()

	assert_eq(end, slot.get_global_rect().get_center(), "aimed at the slot middle")

	flight._o802ad729(1.0)

	assert_almost_eq(flight.icon.global_position + flight.icon.size * 0.5, end, Vector2(0.5, 0.5), "the curve ends on the slot")

	await wait_seconds(GrantFlight._o44399f77 + GrantFlight._o6bede5e5 + GrantFlight._ob9e4b4de + 0.3)

	assert_false(is_instance_valid(flight), "the flight is over")
	assert_true(slot.has_meta(ControlFlash._ob99b4f47), "the slot pulses until used")
	assert_not_null(_o2170d1a5(slot, SlotRing), "and rang")

	gui.hotbar.handle_slot_pressed(0)

	assert_false(slot.has_meta(ControlFlash._ob99b4f47), "using it stops the pulse")


func _o1575a690() -> void :
	gui._o4036abd1(DASH, -1)

	assert_null(_o1c459238(), "nothing flies")
	assert_eq(gui.ability_workbench.pulse_keys, [DASH], "the workbench remembers it")

	gui.ability_workbench.open()

	var instance: Control = gui.ability_workbench.node_instances.get(DASH) as Control

	assert_not_null(instance, "the dash node exists")
	assert_true(instance.get_child(0).has_meta(ControlFlash._ob99b4f47), "and pulses on open")
	assert_eq(gui.ability_workbench.selected_ability, DASH, "selected, on its branch")

	gui.ability_workbench._o1a0b668f(DASH)

	assert_false(instance.get_child(0).has_meta(ControlFlash._ob99b4f47), "picking it stops the pulse")
	assert_eq(gui.ability_workbench.pulse_keys.size(), 0, "and forgets it")


func _o9dbaa343() -> void :
	var workbench: AbilityWorkbench = gui.ability_workbench


	workbench.allocations = {}
	workbench.open()

	assert_eq(workbench._o5ecb88e5(DASH), 1, "the free rank counts in the rank")
	assert_eq(workbench._o15cf9e58(), 0, "but nothing is spent")

	var slot: Control = (workbench.node_instances[DASH] as Control).get_child(0)

	assert_not_null(slot.get_node_or_null(AbilityWorkbench._oaea0ec46), "the node wears the marker")

	workbench.selected_ability = DASH
	workbench._o4e079a57()

	assert_string_contains(workbench._obd7a1b9d.text, tr("abilities:FREE_RANK"), "the detail says the first rank was free")

	workbench.allocations = {DASH: 2}

	assert_eq(workbench._o5ecb88e5(DASH), 3, "two paid ranks and the free one")
	assert_eq(workbench._o15cf9e58(), 2 * AbilityCatalog.get_cost(DASH), "the paid ranks are spent as sent")
	assert_eq(workbench._o8a08a4a0(AbilityCatalog.get_branch(DASH)), 2 * AbilityCatalog.get_cost(DASH), "in its branch too")
	assert_eq(
		workbench._o640ed5e0(AbilityCatalog.get_branch(DASH), AbilityCatalog.get_entry(DASH).get("tier", 1)), 
		2 * int(AbilityCatalog.get_entry(DASH).get("cost", 1)), 
		"and in its tier"
	)

	workbench.allocations = {DASH: 5}

	assert_eq(workbench._o5ecb88e5(DASH), AbilityCatalog.get_entry(DASH).get("maxRank", AbilityWorkbench._o89855627), "capped at the max rank")


func _o1c459238() -> GrantFlight:
	return _o2170d1a5(gui, GrantFlight) as GrantFlight





func _o2170d1a5(parent: Node, type: Variant) -> Node:
	for child in parent.get_children():
		if is_instance_of(child, type):
			return child

	return null






class PlayerHolder extends Node2D:

	var player: Node2D


	func _ready() -> void :
		player = Node2D.new()
		player.position = Vector2(400, 225)

		add_child(player)
