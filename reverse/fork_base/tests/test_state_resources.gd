extends GutTest



















const CLOSED_SEASON: String = "2026-08"
const PAYING_BOARD: String = "fish_caught"
const POSTS_AT: int = 1788221100000


const _o70945782: Dictionary = {"season": CLOSED_SEASON, "board": PAYING_BOARD, "rank": 12, "tokens": 63}








func _of6191935() -> void :
	var player: PlayerState = PlayerState.new()

	watch_signals(player)

	player.apply({
		"username": "alice", 
		"name": "Alice", 
		"pvp": true, 
		"rank": 2, 
		"health": 50, 
		"max_health": 99, 
		"mana": 10, 
		"max_mana": 20
	})

	assert_eq(player.username, "alice", "username is the immutable login id")
	assert_eq(player.display_name, "Alice", "display_name is the case-preserved name")
	assert_true(player.pvp, "pvp flag folded")
	assert_eq(player.rank, 2, "rank folded")
	assert_eq(player.health, 50, "current health folded")
	assert_eq(player.max_health, 99, "max health folded")
	assert_eq(player.mana, 10, "current mana folded")
	assert_signal_emitted(player, "changed", "apply emits changed exactly once for binders")


func _ocdbcf9ad() -> void :
	var player: PlayerState = PlayerState.new()

	player._ocaa6dcdb(Modules.PointsType.Mana, 5, 30)

	assert_eq(player.mana, 5, "mana value set from the point packet")
	assert_eq(player.max_mana, 30, "max mana set from the point packet")
	assert_eq(player.health, 0, "an unrelated pool is untouched")




func _o8669e8d7() -> void :
	var inventory: InventoryState = InventoryState.new()

	inventory.apply({
		"type": Modules.ContainerType.Inventory, 
		"opcode": Opcodes.ContainerOpcode.Batch, 
		"slots": [
			{"index": 0, "key": "sword", "count": 1, "locked": false}, 
			{"index": 2, "key": "shield", "count": 1, "locked": false}
		]
	})

	assert_eq(inventory._o85a26e9e(0), "sword", "slot 0 holds the sword")
	assert_eq(inventory._o85a26e9e(1), "", "an unaddressed slot stays empty")
	assert_eq(inventory._o85a26e9e(2), "shield", "slot 2 holds the shield")
	assert_eq(inventory._o74bdc216(), 2, "only the two filled slots count")


func _o79e0409c() -> void :
	var inventory: InventoryState = InventoryState.new()

	inventory.apply({
		"type": Modules.ContainerType.Inventory, 
		"opcode": Opcodes.ContainerOpcode.Batch, 
		"slots": [{"index": 0, "key": "sword", "count": 1, "locked": false}]
	})

	inventory.apply({
		"type": Modules.ContainerType.Bank, 
		"opcode": Opcodes.ContainerOpcode.Batch, 
		"slots": [{"index": 0, "key": "gold", "count": 999, "locked": false}]
	})

	assert_eq(inventory._o85a26e9e(0), "sword", "the bank batch did not overwrite the inventory")



func _o2f148154() -> void :
	var inventory: InventoryState = InventoryState.new()

	inventory.apply({
		"type": Modules.ContainerType.Inventory, 
		"opcode": Opcodes.ContainerOpcode.Batch, 
		"slots": [{"index": 0, "key": "potion_mana", "count": 3, "locked": false}]
	})

	inventory.apply({
		"type": Modules.ContainerType.Inventory, 
		"opcode": Opcodes.ContainerOpcode.Update, 
		"updates": [
			{"flag": Modules.ContainerUpdateFlag.Purge}, 
			{"flag": Modules.ContainerUpdateFlag.Update, "slot": {"index": 0, "key": "explamplarge1", "count": 1, "locked": false}}
		]
	})

	assert_eq(inventory._o85a26e9e(0), "explamplarge1", "the lamp after the purge was dropped")
	assert_eq(inventory._o74bdc216(), 1, "the purge left the run potions behind")




func _o2c5e8ea5() -> void :
	var skills: SkillsState = SkillsState.new()

	skills.apply({
		"opcode": Opcodes.Skill.Batch, 
		"combat_level": 3, 
		"total_level": 15, 
		"total_experience": 500, 
		"skills": [{"type": 0, "level": 5, "experience": 100, "percentage": 0.5, "next_experience": 200}]
	})

	assert_eq(skills.combat_level, 3, "combat level set from the batch")
	assert_eq(skills.total_level, 15, "total level set from the batch")
	assert_eq(skills.get_level(0), 5, "the skill level is readable by type")

	skills.apply({
		"opcode": Opcodes.Skill.Update, 
		"type": 0, 
		"level": 6, 
		"experience": 250, 
		"percentage": 0.1, 
		"next_experience": 400
	})

	assert_eq(skills.get_level(0), 6, "the single-skill update patched the level in place")


func _o6cd2f60c() -> void :
	var skills: SkillsState = SkillsState.new()

	assert_eq(skills.get_level(99), 1, "an unloaded skill floors at level 1")




func _oe1398f41() -> void :
	var fishing: FishingState = FishingState.new()

	watch_signals(fishing)

	fishing.apply({
		"opcode": Opcodes.Fishing.Bite, 
		"window": 1200
	})

	assert_eq(fishing.phase, FishingState._o0e1135df, "a bite opens the reaction window")
	assert_eq(fishing.window, 1200, "the window is folded for the client-side timer")
	assert_signal_emitted(fishing, "changed", "apply emits changed exactly once for binders")


func _o05a165f1() -> void :
	var fishing: FishingState = FishingState.new()

	fishing.apply({
		"opcode": Opcodes.Fishing.Fight, 
		"run": true, 
		"progress": 40, 
		"tension": 80
	})

	assert_eq(fishing.phase, FishingState._o308855c8, "a fight update moves into the fight")
	assert_true(fishing.run, "the run segment folded")
	assert_eq(fishing.progress, 40, "progress folded")
	assert_true(fishing._o9c6df411(), "tension past the red line warns of a snap")


func _o4463eff8() -> void :
	var fishing: FishingState = FishingState.new()

	fishing.apply({
		"opcode": Opcodes.Fishing.Fight, 
		"run": false, 
		"progress": 99, 
		"tension": 10
	})

	fishing.apply({
		"opcode": Opcodes.Fishing.Result, 
		"caught": true, 
		"key": "rawtuna", 
		"weight": 1840, 
		"trophy": false, 
		"variant": "", 
		"clean": true
	})

	assert_false(fishing._of1e79e38(), "a resolved cast returns to idle")
	assert_eq(fishing.progress, 0, "the fight meters reset with the cast")
	assert_eq(fishing.last_catch.key, "rawtuna", "the catch is kept for the payoff effect")


func _o5e574384() -> void :
	var fishing: FishingState = FishingState.new()

	fishing.apply({
		"opcode": Opcodes.Fishing.Float, 
		"caster": "caster-1", 
		"x": 10, 
		"y": 20, 
		"state": FishingConstants._o4aadb91f
	})

	assert_true(fishing.casters.has("caster-1"), "a visible caster renders a line")

	fishing.apply({
		"opcode": Opcodes.Fishing.Float, 
		"caster": "caster-1", 
		"x": 10, 
		"y": 20, 
		"state": FishingConstants._oa8f71cf2
	})

	assert_false(fishing.casters.has("caster-1"), "the gone state stops rendering the line")


func _o13d06683() -> void :
	var fishing: FishingState = FishingState.new()

	watch_signals(fishing)

	fishing.apply(_o9b375242(false, [_o70945782]))

	assert_eq(fishing.owed.size(), 1, "the unclaimed placing is kept for the claim block")
	assert_eq(fishing.last_season, CLOSED_SEASON, "the closed season is the one the server names")
	assert_eq(fishing.posts_at, POSTS_AT, "when its rewards are due is kept for the countdown")
	assert_false(fishing.posted, "nothing has gone out yet")
	assert_signal_emitted(fishing, "changed", "apply emits changed exactly once for binders")


func _o048b8589() -> void :
	var fishing: FishingState = FishingState.new()
	var share: Dictionary = {
		"season": CLOSED_SEASON, 
		"board": FishingConstants._o6855b656 + PAYING_BOARD, 
		"rank": 1, 
		"tokens": 150
	}

	fishing.apply(_o9b375242(true, [share, _o70945782]))

	assert_eq(fishing._o84594344(CLOSED_SEASON, PAYING_BOARD).rank, 12, "the placing, not the share ahead of it")
	assert_true(fishing._o84594344("2026-07", PAYING_BOARD).is_empty(), "another season owes nothing here")



func _o5dc46a40() -> void :
	var fishing: FishingState = FishingState.new()
	var early: int = POSTS_AT - 60000

	assert_eq(fishing._of94cecdd(true, early), FishingState._o37731527, "no push has named a season")

	fishing.apply(_o9b375242(false, []))

	assert_eq(fishing._of94cecdd(false, early), FishingState._o37731527, "nobody placed in it")
	assert_eq(fishing._of94cecdd(true, early), FishingState._o96045e77, "a minute out counts down")
	assert_eq(fishing._of94cecdd(true, POSTS_AT - 1), FishingState._o96045e77, 
		"so does the last millisecond")
	assert_eq(fishing._of94cecdd(true, POSTS_AT), FishingState._oe680db91, "due and unpaid waits")
	assert_eq(fishing._of94cecdd(true, POSTS_AT + 600000), FishingState._oe680db91, 
		"however long it runs over")

	fishing.apply(_o9b375242(true, [_o70945782]))

	assert_eq(fishing._of94cecdd(true, early), FishingState._offb201a2, 
		"a post ends it, whatever the clock says")



func _o1ec029d7() -> void :
	var normal: int = Modules.AccountType.Normal
	var ironman: int = Modules.AccountType.Ironman

	assert_eq(FishingState._o840656f4(0, normal), 0, "no placing pays nothing")
	assert_eq(FishingState._o840656f4(1, normal), FishingConstants._oc3606548, 
		"first is on the podium")
	assert_eq(FishingState._o840656f4(3, normal), FishingConstants._oc3606548, 
		"so is third")
	assert_eq(FishingState._o840656f4(4, normal), FishingConstants._o375ca5d7, 
		"fourth drops a band")
	assert_eq(FishingState._o840656f4(25, normal), FishingConstants._o75491c90, 
		"twenty fifth is the last of the top band")
	assert_eq(FishingState._o840656f4(26, normal), FishingConstants._o3f96e7b5, 
		"anyone below is paid for taking part")
	assert_eq(FishingState._o840656f4(1, ironman), 375, "an ironman podium is a quarter more")
	assert_eq(FishingState._o840656f4(12, ironman), 63, "a half token rounds up, as the server does")
	assert_eq(FishingState._o840656f4(40, ironman), 13, "down to the smallest band")





func _o9b375242(posted: bool, owed: Array) -> Dictionary:
	return {
		"opcode": Opcodes.Fishing.Records, 
		"owed": owed, 
		"last_season": CLOSED_SEASON, 
		"posts_at": POSTS_AT, 
		"posted": posted
	}




func _od7ced86e() -> void :
	var vehicle: VehicleState = VehicleState.new()

	watch_signals(vehicle)

	vehicle.apply({
		"opcode": Opcodes.Vehicle.State, 
		"instance": "boat-1", 
		"x": 10.5, 
		"y": 20.5, 
		"heading": PI, 
		"driver": "player-1", 
		"sequence": 7
	})

	assert_true(vehicle.hulls.has("boat-1"), "the hull is tracked by instance")
	assert_eq(vehicle.hulls["boat-1"].position, Vector2(10.5, 20.5), "the position folded")
	assert_eq(vehicle.hulls["boat-1"].heading, PI, "the bearing folded")
	assert_eq(vehicle.hulls["boat-1"].driver, "player-1", "the driver folded")
	assert_eq(vehicle.hulls["boat-1"].sequence, 7, "the steer sequence it answers folded")
	assert_signal_emitted(vehicle, "changed", "apply emits changed exactly once for binders")


func _o79c9bc31() -> void :
	var vehicle: VehicleState = VehicleState.new()

	vehicle.apply({"opcode": Opcodes.Vehicle.Boarded, "instance": "boat-1"})

	assert_true(vehicle._oc2444c2a(), "boarding records the hull carrying us")
	assert_eq(vehicle.boarded, "boat-1", "the hull instance is kept for deck input")

	vehicle.apply({"opcode": Opcodes.Vehicle.Ashore})

	assert_false(vehicle._oc2444c2a(), "stepping ashore releases the hull")


func _o89b9d7fd() -> void :
	var vehicle: VehicleState = VehicleState.new()

	vehicle.apply({
		"opcode": Opcodes.Vehicle.Riders, 
		"instance": "boat-1", 
		"riders": [{"instance": "player-1", "offset": Vector2(1.75, 0.25)}]
	})

	var roster: Array = vehicle._o02cb9b7c("boat-1")

	assert_eq(roster.size(), 1, "the roster folded")
	assert_eq(roster[0].offset, Vector2(1.75, 0.25), "offsets stay deck local, never world tiles")


func _o9724d339() -> void :
	var vehicle: VehicleState = VehicleState.new()

	vehicle.apply({"opcode": Opcodes.Vehicle.Boarded, "instance": "boat-1"})
	vehicle.apply({
		"opcode": Opcodes.Vehicle.Riders, 
		"instance": "boat-1", 
		"riders": [{"instance": "player-1", "offset": Vector2.ZERO}]
	})

	vehicle._o4c47dd50("boat-1")

	assert_false(vehicle._oc2444c2a(), "a despawned hull puts us ashore")
	assert_eq(vehicle._o02cb9b7c("boat-1").size(), 0, "the roster does not outlive the hull")




func _obeb61662() -> void :
	var guild: GuildState = GuildState.new()

	guild.apply({"opcode": Opcodes.Guild.Experience, "level": 8, "percentage": 0.25, 
		"experience": 14325, "level_experience": 893, "level_requirement": 3573})

	guild.apply({"opcode": Opcodes.Guild.Experience, "level": 9, "percentage": 0.5, 
		"experience": 18970, "level_experience": 1965, "level_requirement": 3931})

	assert_eq(guild.level, 9, "the level follows the push")
	assert_eq(guild.level_experience, 1965, "the earned half of the readout follows the push")
	assert_eq(guild.level_requirement, 3931, "the needed half of the readout follows the push")
