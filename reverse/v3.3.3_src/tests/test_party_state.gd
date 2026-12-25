extends GutTest

















var previous_username: String = ""
var _od12e3314: String = ""
var _o2a5c8839: int = 0








func _o7594f807() -> void :
	previous_username = Modules.USERNAME
	_od12e3314 = Modules.DISPLAY_NAME
	_o2a5c8839 = StateHub.skills.combat_level

	Modules.USERNAME = "alice"
	Modules.DISPLAY_NAME = "Alice"


func _o8d502f94() -> void :
	Modules.USERNAME = previous_username
	Modules.DISPLAY_NAME = _od12e3314
	StateHub.skills.combat_level = _o2a5c8839


func _o4f32fea0() -> Dictionary:
	return {
		"opcode": Opcodes.Party.Roster, 
		"party_id": "party-1", 
		"leader_id": "alice", 
		"experience_share": true, 
		"loot_mode": Modules.PartyLootMode.RoundRobin, 
		"members": [
			{"id": "alice", "name": "Alice", "level": 60, "joined_at": 1000}, 
			{"id": "bob", "name": "Bob", "level": 50, "joined_at": 2000}, 
			{"id": "carol", "name": "Carol", "level": 40, "joined_at": 3000}
		]
	}




func _o139c5116() -> void :
	var party: PartyState = PartyState.new()

	watch_signals(party)

	party.apply(_o4f32fea0())

	assert_true(party.in_party, "a roster naming us puts us in a party")
	assert_eq(party.id, "party-1", "the party id folded")
	assert_eq(party.leader_id, "alice", "the leader folded")
	assert_eq(",".join(party.order), "alice,bob,carol", "members land in join order")
	assert_eq(party._o52722c65("bob").name, "Bob", "the display name folded")
	assert_eq(party._o52722c65("carol").level, 40, "the combat level folded")
	assert_true(party.experience_share, "experience share folded")
	assert_eq(party.loot_mode, Modules.PartyLootMode.RoundRobin, "the loot mode folded")
	assert_true(party.is_leader(), "the local player leads this party")
	assert_eq(party._o09ac4ba7(), "Alice", "the leader resolves to a display name")
	assert_signal_emit_count(party, "changed", 1, "apply emits changed exactly once for binders")


func _o1f8b84a3() -> void :
	var party: PartyState = PartyState.new()

	party.apply(_o4f32fea0())

	party.apply({
		"opcode": Opcodes.Party.Roster, 
		"party_id": "party-1", 
		"leader_id": "bob", 
		"experience_share": true, 
		"loot_mode": Modules.PartyLootMode.RoundRobin, 
		"members": [
			{"id": "bob", "name": "Bob", "level": 50, "joined_at": 2000}, 
			{"id": "carol", "name": "Carol", "level": 40, "joined_at": 3000}
		]
	})

	assert_false(party.in_party, "a roster without us ends the party for us")
	assert_eq(party.members.size(), 0, "the membership is dropped with it")
	assert_eq(party.order.size(), 0, "the render order is dropped with it")
	assert_eq(party.leader_id, "", "the leader is dropped with it")





func _ob19f8be6() -> void :
	var party: PartyState = PartyState.new()

	party.apply(_o4f32fea0())

	party.apply({
		"opcode": Opcodes.Party.Sync, 
		"sync": [
			{
				"id": "carol", 
				"health": 12, 
				"max_health": 80, 
				"level": 40, 
				"location": "aynor", 
				"flags": Modules.PartyFlag.Eligible
			}, 
			{
				"id": "alice", 
				"health": 55, 
				"max_health": 99, 
				"level": 60, 
				"location": "mudwich", 
				"flags": Modules.PartyFlag.Eligible
			}
		]
	})

	assert_eq(",".join(party.order), "alice,bob,carol", "a sync never reshuffles the rows")
	assert_eq(party._o52722c65("carol").health, 12, "health folded in place")
	assert_eq(party._o52722c65("carol").location, "aynor", "the location key folded")
	assert_eq(party._o52722c65("bob").health, 0, "a member the sync skipped is untouched")


func _o9b31b06a() -> void :
	var party: PartyState = PartyState.new()

	party.apply(_o4f32fea0())

	party.apply({
		"opcode": Opcodes.Party.Sync, 
		"sync": [{
			"id": "mallory", 
			"health": 1, 
			"max_health": 1, 
			"level": 1, 
			"location": "", 
			"flags": 0
		}]
	})

	assert_eq(party.members.size(), 3, "a sync never adds a member")
	assert_false(party._o4513696d("mallory"), "the unknown member was dropped")





func _o9205e8fe() -> void :
	var party: PartyState = PartyState.new()

	Modules.USERNAME = ""

	assert_false(party.is_leader(), "an empty id never leads an empty party")

	Modules.USERNAME = "alice"

	assert_false(party.is_leader(), "a logged-in player with no party leads nothing")


func _o631166b4() -> void :
	var party: PartyState = PartyState.new()

	party.apply(_o4f32fea0())
	party.apply({"opcode": Opcodes.Party.Promote, "leader_id": "bob"})

	assert_eq(party.leader_id, "bob", "the leader moved")
	assert_eq(party._o09ac4ba7(), "Bob", "the new leader resolves to a display name")
	assert_false(party.is_leader(), "the local player no longer leads")
	assert_eq(party.order.size(), 3, "the membership is untouched by a promote")




func _o0702a86c() -> void :
	var party: PartyState = PartyState.new()

	party.apply(_o4f32fea0())

	var passing: int = Modules.PartyFlag.Eligible | Modules.PartyFlag.InRange | Modules.PartyFlag.LevelOk\
	| Modules.PartyFlag.Active | Modules.PartyFlag.SameInstance | Modules.PartyFlag.Alive

	party.apply({
		"opcode": Opcodes.Party.Sync, 
		"sync": [
			{
				"id": "bob", 
				"health": 10, 
				"max_health": 10, 
				"level": 50, 
				"location": "", 
				"flags": passing
			}, 
			{
				"id": "carol", 
				"health": 10, 
				"max_health": 10, 
				"level": 40, 
				"location": "", 
				"flags": passing & ~ (Modules.PartyFlag.Eligible | Modules.PartyFlag.LevelOk | Modules.PartyFlag.Alive)
			}
		]
	})

	assert_true(party._o33d7385a("bob"), "a member passing every gate is eligible")
	assert_eq(party.failed_gate("bob"), 0, "a member passing every gate has no failed gate")
	assert_false(party._o33d7385a("carol"), "a member missing a gate is not eligible")
	assert_eq(party.failed_gate("carol"), Modules.PartyFlag.LevelOk, "the first missing gate is the one reported")


func _obea645d1() -> void :
	var party: PartyState = PartyState.new()

	StateHub.skills.combat_level = 60

	assert_eq(party._o01934b97(), Vector2i(40, 90), "level 60 shares with 40 through 90")



func _o34dadf74() -> void :
	var party: PartyState = PartyState.new()

	StateHub.skills.combat_level = 200

	assert_eq(party._o01934b97(), Vector2i(134, PartyState._o3bd184b8), 
		"the band stops at the highest level anyone can reach")

	StateHub.skills.combat_level = 170

	assert_eq(party._o01934b97(), Vector2i(114, 255), "a band inside the ceiling is untouched")






func _o38185b4f() -> void :
	var party: PartyState = PartyState.new()

	var member: Dictionary = {
		"location": "REGION_MUDWICH", 
		"flags": Modules.PartyFlag.SameInstance | Modules.PartyFlag.InRealm
	}

	assert_eq(party._o27576706(member), tr("REGION_MUDWICH"), "sharing an instance names the region")


func _o3adb7a3c() -> void :
	var party: PartyState = PartyState.new()

	var member: Dictionary = {"location": "REGION_MUDWICH", "flags": Modules.PartyFlag.InRealm}

	assert_eq(party._o27576706(member), tr("P_STATUS_REALM"), "a realm you are out of is named as one")


func _o60c36372() -> void :
	var party: PartyState = PartyState.new()

	var member: Dictionary = {"location": "REGION_MUDWICH", "flags": Modules.PartyFlag.Alive}

	assert_eq(party._o27576706(member), tr("P_TRACKER_ELSEWHERE"), "no instance flag reads as elsewhere")



func _oaa9f1870() -> void :
	var party: PartyState = PartyState.new()

	assert_eq(party._o27576706({"location": "REGION_MUDWICH"}), tr("REGION_MUDWICH"), 
		"a member with no snapshot yet is not put elsewhere")




func _o649830af() -> void :
	var party: PartyState = PartyState.new()

	party.apply(_o4f32fea0())

	for index in 25:
		party.apply({
			"opcode": Opcodes.Party.Loot, 
			"recipient_id": "bob", 
			"mob_key": "skeleton" + str(index), 
			"mode": Modules.PartyLootMode.RandomShare, 
			"items": [{"key": "dragonbones", "count": 1}]
		})

	assert_eq(party.loot_log.size(), PartyState._offb235ea, "the log stops growing at its cap")
	assert_eq(party.loot_log[0].mob_key, "skeleton5", "the oldest awards fell off the front")
	assert_eq(party.loot_log[-1].mob_key, "skeleton24", "the newest award is last")
	assert_eq(party.loot_log[-1].recipient_name, "Bob", "the recipient is named from the roster")




func _oe968abca() -> void :
	var party: PartyState = PartyState.new()

	party.apply(_o4f32fea0())

	party.apply({
		"opcode": Opcodes.Party.Ready, 
		"state": Modules.PartyReadyState.Start, 
		"member_id": "alice", 
		"expires_in_ms": 30000
	})

	assert_eq(party.ready_check.get("leader_id", ""), "alice", "the check remembers who started it")
	assert_eq(party._o52722c65("alice").ready, PartyState._o0deb74d9, "the leader is taken as ready")
	assert_eq(party._o52722c65("bob").ready, PartyState.READY_UNANSWERED, "everybody else starts unanswered")

	party.apply({
		"opcode": Opcodes.Party.Ready, 
		"state": Modules.PartyReadyState.NotReady, 
		"member_id": "bob", 
		"expires_in_ms": 0
	})

	assert_eq(party._o52722c65("bob").ready, PartyState._o439d4cbd, "the answer marked the member who sent it")
	assert_eq(party._o52722c65("carol").ready, PartyState.READY_UNANSWERED, "one answer never speaks for another")




func _o81870ed2() -> void :
	var party: PartyState = PartyState.new()

	party.apply(_o4f32fea0())

	party.apply({
		"opcode": Opcodes.Party.Ready, 
		"state": Modules.PartyReadyState.Start, 
		"member_id": "alice", 
		"expires_in_ms": 30000
	})

	assert_true(party._oc3b0dcdd(), "a check with time left on it is running")



	party.ready_check.expires_at_ms = Time.get_ticks_msec() - 1

	assert_false(party._oc3b0dcdd(), "a check past its expiry is not")

	watch_signals(party)

	party._o9d4df972()

	assert_true(party.ready_check.is_empty(), "expiring drops the check")
	assert_eq(party._o52722c65("alice").ready, PartyState.READY_UNANSWERED, "the leader mark goes with it")
	assert_eq(party._o52722c65("bob").ready, PartyState.READY_UNANSWERED, "and so does every other answer")
	assert_signal_emit_count(party, "changed", 1, "the expiry reaches binders exactly once")





func _o093a2079() -> void :
	var party: PartyState = PartyState.new()

	party.apply(_o4f32fea0())

	party.apply({
		"opcode": Opcodes.Party.Loot, 
		"recipient_id": "bob", 
		"mob_key": "skeleton", 
		"mode": Modules.PartyLootMode.RandomShare, 
		"items": [{"key": "dragonbones", "count": 1}]
	})

	party.apply({
		"opcode": Opcodes.Party.Ready, 
		"state": Modules.PartyReadyState.Start, 
		"member_id": "alice", 
		"expires_in_ms": 30000
	})

	watch_signals(party)

	party.clear()

	assert_false(party.in_party, "the party is gone")
	assert_eq(party.id, "", "and its id with it")
	assert_eq(party.leader_id, "", "and its leader")
	assert_eq(party.members.size(), 0, "the membership is empty")
	assert_eq(party.order.size(), 0, "the render order is empty")
	assert_eq(party.loot_log.size(), 0, "the loot log is empty")
	assert_true(party.ready_check.is_empty(), "the ready check is dropped")
	assert_false(party.experience_share, "the share is back off")
	assert_eq(party.loot_mode, Modules.PartyLootMode.Personal, "and the loot mode back to its default")
	assert_signal_emit_count(party, "changed", 1, "the reset reaches binders exactly once")




func _o8669fbdf() -> void :
	var party: PartyState = PartyState.new()

	party.apply({
		"opcode": Opcodes.Party.Create, 
		"owner": "Alice", 
		"loot_share": true, 
		"experience_share": false, 
		"members": ["Alice", "Bob"]
	})

	assert_true(party.in_party, "a legacy create puts us in a party")
	assert_eq(",".join(party.order), "Alice,Bob", "legacy members are keyed by display name")
	assert_eq(party._o09ac4ba7(), "Alice", "the owner reads as the leader")
	assert_eq(party.loot_mode, Modules.PartyLootMode.FreeForAll, "the old loot toggle reads as free for all")

	party.apply({"opcode": Opcodes.Party.Add, "display_name": "Carol"})

	assert_eq(party.order.size(), 3, "a legacy add appends")

	party.apply({"opcode": Opcodes.Party.Remove, "display_name": "Bob"})

	assert_false(party._o4513696d("Bob"), "a legacy remove drops the named member")
	assert_eq(party.order.size(), 2, "and takes them out of the render order")


func _oe84ee591() -> void :
	var party: PartyState = PartyState.new()

	party.apply({
		"opcode": Opcodes.Party.Create, 
		"owner": "Alice", 
		"loot_share": false, 
		"experience_share": false, 
		"members": ["Alice", "Bob"]
	})

	party.apply(_o4f32fea0())

	assert_eq(",".join(party.order), "alice,bob,carol", "the roster is the whole membership")
	assert_false(party._o4513696d("Alice"), "the name-keyed record is gone")
