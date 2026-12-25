extends GutTest



















func _ocd8e4c52(phase: int) -> Dictionary:
	return {
		"opcode": Opcodes.Minigame.Update, 
		"participant": true, 
		"draft_pending": true, 
		"practice": false, 
		"phase": phase, 
		"wave": 5, 
		"max_waves": 40, 
		"act": 2, 
		"environment": "colosseum", 
		"difficulty": Modules.ColosseumDifficulty.Normal, 
		"peril": 10, 
		"tokens": 24, 
		"laurels": 300, 
		"streak": 0, 
		"intermission": 1800, 
		"mutator": Modules.ColosseumMutator.None, 
		"class": Modules.ColosseumClass.Warrior, 
		"points": 1, 
		"modifiers": {}, 
		"boons": [], 
		"levels": {}, 
		"axes": []
	}


func _od737071e() -> Dictionary:
	return {
		"opcode": Opcodes.Minigame.Draft, 
		"drafter": "alice", 
		"drafter_name": "Alice", 
		"yours": true, 
		"offers": [{"modifier": 0, "rank": 1, "peril": 5, "laurels": 50}]
	}


func _o11272eba() -> Dictionary:
	return {
		"opcode": Opcodes.Minigame.Hub, 
		"seconds": 1800, 
		"tokens": 24, 
		"points": 1, 
		"ready": false, 
		"rerolled": false, 
		"fallen": false, 
		"ready_count": 0, 
		"alive_count": 1, 
		"levels": {}, 
		"axes": [], 
		"offer": [], 
		"alchemist": [], 
		"general": [], 
		"point_price": 10, 
		"revive_price": 50, 
		"reroll_price": 25
	}


func _o45c3c4fc() -> Dictionary:
	return {
		"opcode": Opcodes.Minigame.Profile, 
		"completions": 3, 
		"best_laurels": 900, 
		"best_party_laurels": 400, 
		"best_wave": 11, 
		"best_peril": 30, 
		"fastest_clear": 1200, 
		"veteran_required": 2, 
		"champion_required": 9, 
		"warrior_completions": 1, 
		"mage_completions": 1, 
		"ranger_completions": 1, 
		"class": Modules.ColosseumClass.Mage, 
		"runs_left": 4, 
		"daily_runs": 10, 
		"learner": true, 
		"best_act": 3
	}


func _o8de2523a() -> Dictionary:
	return {
		"opcode": Opcodes.Minigame.Result, 
		"outcome": Modules.ColosseumOutcome.CashedOut, 
		"tokens": 24, 
		"laurels": 300, 
		"waves": 5, 
		"kills": 21, 
		"peril": 10, 
		"seconds": 332, 
		"class": Modules.ColosseumClass.Warrior, 
		"boons": 0, 
		"spent": 0
	}





func _odc64bb51() -> void :
	var state: ColosseumState = ColosseumState.new()

	state.apply(_o45c3c4fc())
	state.apply(_o8de2523a())
	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission))
	state.apply(_od737071e())
	state.apply(_o11272eba())
	state.apply({"opcode": Opcodes.Minigame.Spectate, "instances": [{"key": "bob"}]})
	state._o42500e34(true)

	watch_signals(state)

	state.clear()

	assert_true(state.run.is_empty(), "the run is gone")
	assert_true(state.draft.is_empty(), "the Peril offer is gone")
	assert_true(state.hub.is_empty(), "the hub is gone")
	assert_true(state.result.is_empty(), "the result is gone")
	assert_true(state.spectate_instances.is_empty(), "the spectate list is gone")
	assert_false(state._oe74a7bdf, "no hub panel is counted as open")
	assert_eq(state.break_ends_ms, 0, "no break is being counted down")
	assert_false(state._ocec188a3(), "the HUD has no run to show")

	assert_false(state.profile_loaded, "the panel waits for a fresh profile")
	assert_eq(state.completions, 0, "completions reset")
	assert_eq(state.best_laurels, 0, "best Laurels reset")
	assert_eq(state.best_party_laurels, 0, "best party Laurels reset")
	assert_eq(state.best_wave, 0, "best wave reset")
	assert_eq(state.best_peril, 0, "best Peril reset")
	assert_eq(state.fastest_clear, 0, "fastest clear reset")
	assert_eq(state.veteran_required, ColosseumState._offbcdb9d, "Veteran threshold reset")
	assert_eq(state.champion_required, ColosseumState._o69e99085, "Champion threshold reset")
	assert_eq(state._o88aeac62, [0, 0, 0, 0] as Array[int], "class clears reset")
	assert_eq(state.selected_class, Modules.ColosseumClass.None, "remembered class reset")
	assert_eq(state.runs_left, 0, "runs left reset")
	assert_eq(state.daily_runs, 0, "daily runs reset")
	assert_false(state.learner, "learner flag reset")
	assert_eq(state.best_act, 1, "practice opens at act 1 again")

	assert_signal_emit_count(state, "changed", 1, "clear emits changed exactly once for binders")


func _o4c5cc9bf() -> void :
	var state: ColosseumState = ColosseumState.new()
	var fresh: ColosseumState = ColosseumState.new()

	state.apply(_o45c3c4fc())
	state.clear()

	assert_eq(state.veteran_required, fresh.veteran_required, "Veteran threshold matches a fresh state")
	assert_eq(state.champion_required, fresh.champion_required, "Champion threshold matches a fresh state")
	assert_eq(state.best_act, fresh.best_act, "best act matches a fresh state")
	assert_eq(state._o88aeac62, fresh._o88aeac62, "class clears match a fresh state")





func _occ4bd532() -> void :
	var state: ColosseumState = ColosseumState.new()

	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission))
	state.apply(_od737071e())
	state.apply(_o11272eba())

	assert_true(state._o35459ac9(), "precondition: a live hub")

	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Ended))

	assert_true(state.run.is_empty(), "the run is gone")
	assert_true(state.draft.is_empty(), "the Peril offer is gone")
	assert_true(state.hub.is_empty(), "the hub is gone")
	assert_false(state._ocec188a3(), "not in a run")





func _o8f030dd3() -> void :
	var state: ColosseumState = ColosseumState.new()

	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission))

	assert_true(state._odfcd3ae6(), "the run is between acts")
	assert_true(state._oa6d15260(), "the member still holds a seat")
	assert_false(state._o35459ac9(), "no hub payload, no hub")



func _obfc5a901() -> void :
	var state: ColosseumState = ColosseumState.new()
	var update: Dictionary = _ocd8e4c52(Modules.ColosseumPhase.Combat)

	state.apply(update)

	assert_true(state._o86cb2269(), "precondition: a standing member fights")
	assert_true(state._o2335fb9f(), "precondition: a standing warrior sees the arena skills")
	assert_true(state._o6f7eabf6(), "precondition: a standing member is on the floor")

	update.fallen = true
	update.levels = {Modules.Skills.Health: 40}

	state.apply(update)

	assert_true(state._oa6d15260(), "the member still holds a seat")
	assert_false(state._o86cb2269(), "a fallen member is not fighting")
	assert_false(state._o2335fb9f(), "their real skills show again")
	assert_false(state._o6f7eabf6(), "they respawned off the floor")
	assert_true(state._o73f50fb1.is_empty(), "no arena level stands in for theirs")

	update.fallen = false

	state.apply(update)

	assert_true(state._o86cb2269(), "a revive seats them again")


func _oe032ef07() -> void :
	var state: ColosseumState = ColosseumState.new()

	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Combat))

	assert_false(state.run.fallen, "no flag, not fallen")
	assert_true(state._o86cb2269(), "a member without the flag fights")


func _o8ee6737d() -> void :
	var state: ColosseumState = ColosseumState.new()

	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission))
	state.apply(_o11272eba())

	assert_true(state._o35459ac9(), "a hub payload in a break is a hub to act in")


func _o7eac57a4() -> void :
	var state: ColosseumState = ColosseumState.new()

	watch_signals(state)

	state._o42500e34(true)
	state._o42500e34(true)
	state._o42500e34(false)

	assert_false(state._oe74a7bdf, "the last report wins")
	assert_signal_emit_count(state, "hub_shown_changed", 2, "a repeat report is not news")
	assert_signal_emit_count(state, "changed", 0, "the panels are not redrawn for a visibility report")





func _o96f8d98d() -> void :
	var state: ColosseumState = ColosseumState.new()
	var hub: Dictionary = _o11272eba()

	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission))

	hub.seconds = 1650

	state.apply(hub)

	assert_lte(state.break_ends_ms, Time.get_ticks_msec() + 1650 * 1000, "the end is no later than the hub says")
	assert_lte(state._o0572a043(), 1650 * 1000, "what is left is no more than the hub says")


func _ofc37f03b() -> void :
	var state: ColosseumState = ColosseumState.new()

	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission))
	state.apply(_o11272eba())

	var anchored: int = state.break_ends_ms

	state._o42500e34(true)
	state._o42500e34(false)
	state._oc9551021()

	assert_eq(state.break_ends_ms, anchored, "the end of the break did not move")



func _o44d59d8b() -> void :
	var state: ColosseumState = ColosseumState.new()
	var update: Dictionary = _ocd8e4c52(Modules.ColosseumPhase.Combat)

	state.apply(update)

	assert_false(state._o26dbc54b(), "no clock reported, none runs")

	update.wave_seconds = 420

	state.apply(update)

	assert_true(state._o26dbc54b(), "a wave with a clock")
	assert_lte(state._o0eb233cd(), 420 * 1000, "no more left than the update says")
	assert_gt(state._o0eb233cd(), 410 * 1000, "and about what it says")

	var intermission: Dictionary = _ocd8e4c52(Modules.ColosseumPhase.Intermission)

	intermission.wave_seconds = 420

	state.apply(intermission)

	assert_false(state._o26dbc54b(), "a break has no wave clock")

	state.apply(update)
	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Ended))

	assert_false(state._o26dbc54b(), "an ended run has no wave clock")

	state.apply(update)
	state.clear()

	assert_false(state._o26dbc54b(), "clear stops the wave clock")


func _od2e6fe8d() -> void :
	var state: ColosseumState = ColosseumState.new()

	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission))
	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Combat))

	assert_eq(state.break_ends_ms, 0, "a wave has no break end")

	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission))
	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Ended))

	assert_eq(state.break_ends_ms, 0, "an ended run has no break end")

	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission))
	state.apply(_o8de2523a())

	assert_eq(state.break_ends_ms, 0, "a result has no break end")

	state.apply(_ocd8e4c52(Modules.ColosseumPhase.Intermission))
	state.clear()

	assert_eq(state.break_ends_ms, 0, "clear resets the break end")




func _o821f7b8c() -> void :
	var state: ColosseumState = ColosseumState.new()

	assert_true(state._of556b47f("misc:COLOSSEUM_WAVE_CLEARED;wave=5\nmisc:COLOSSEUM_REWARD_POINTS;points=3;levels=3"), "a wave")
	assert_true(state._of556b47f("misc:COLOSSEUM_ACT_CLEARED;act=1\nmisc:COLOSSEUM_REWARD_RANK;name=Cleave;rank=2"), "an act")
	assert_false(state._of556b47f("misc:LEVEL_UP;skill=Strength"), "any other banner")
	assert_false(state._of556b47f("Wave 5 cleared"), "plain text")




func _of3532142() -> void :
	assert_eq(ColosseumState._o238beca1.size(), Modules.ColosseumBoon.size(), "one stem per boon")

	for boon in Modules.ColosseumBoon.size():
		var key: String = ColosseumState.new()._o6a568388(boon)

		assert_ne(tr(key), key, "the boon %s has a name row" % key)
		assert_ne(tr(key + "_DESC"), key + "_DESC", "and a description row")



func _o14eefba7() -> void :
	var state: ColosseumState = ColosseumState.new()
	var axes: Array[int] = [
		Modules.Skills.Strength, Modules.Skills.Archery, Modules.Skills.Magic, Modules.Skills.Accuracy, 
		Modules.Skills.Defense, Modules.Skills.Health, Modules.Skills.Divinity
	]

	for skill in axes:
		var key: String = state._obfdf3e85(skill)

		assert_ne(key, "", "the axis %d has a hint key" % skill)
		assert_ne(tr(key), key, "and the hint %s has a row" % key)

	assert_eq(state._obfdf3e85(Modules.Skills.Athletics), "", "Athletics takes no points, so no hint")


func _of1712eed() -> void :
	assert_not_null(Utils._oa1d66526(Modules.Effects.Rally), "Rally wears the War Cry icon")
	assert_not_null(Utils._oa1d66526(Modules.Effects.StunWard), "Stun Ward has an icon")
