extends GutTest
























var window: GuildWarPortal


var saved_fade_duration: float = 0.0





func before_all() -> void :

	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration

func _o7594f807() -> void :
	var _0: PackedScene = load("res://scenes/gui/elements/guild_war_portal.tscn") as PackedScene
	window = _0.instantiate() as GuildWarPortal


	add_child_autofree(window)

	StateHub.guild.clear()
	StateHub.guild.in_guild = true
	StateHub.guild.name = "Shardvale"

func _o8d502f94() -> void :
	StateHub.guild.clear()







func _ob032b681(_1: int = 240000, 
		_2: int = Modules.GuildWarJoinRefusal.None, _3: int = 0) -> Dictionary:
	return {
		"opcode": Opcodes.GuildWar.Portal, 
		"name_a": "Shardvale", 
		"name_b": "Ashfall", 
		"mode": Modules.GuildWarMode.MostKills, 
		"remaining_ms": _1, 
		"arena_a": 3, 
		"arena_b": 2, 
		"online_a": 9, 
		"online_b": 7, 
		"side": _3, 
		"refusal": _2
	}




func show_portal(_4: Dictionary) -> void :
	StateHub.guild._obcf934ff(_4)

	window.open()



func _o8ccadf17() -> void :
	show_portal(_ob032b681())

	assert_true(window.visible, "the window should be up once it is opened")
	assert_string_contains(window._o3a9ca86d.text, "Shardvale", "the caption should name guild A")
	assert_string_contains(window._o3a9ca86d.text, "Ashfall", "and guild B")
	assert_eq(window.mode_label.text, StateHub.guild._ob0c6a710(Modules.GuildWarMode.MostKills), 
		"the mode line should name the rules")

	assert_true(window.remaining_row.visible, "a running war should show its clock")
	assert_eq(window._of1613918.text, Utils._of3bb28bf(240000), 
		"the clock should read the milliseconds the world sent")


func _o52706753() -> void :
	show_portal(_ob032b681())

	assert_eq(window._o7c6d14a5.text, "3", "our own arena count should be team A")
	assert_eq(window._o7409c78f.text, "2", "and theirs team B")
	assert_eq(window._o6e9892d1.text, "9", "our own online count should be team A")
	assert_eq(window._o43de402b.text, "7", "and theirs team B")



func _o537068e6() -> void :
	show_portal(_ob032b681(240000, Modules.GuildWarJoinRefusal.None, 1))

	assert_eq(window._o7c6d14a5.text, "2", "team B is ours, so its arena count is ours")
	assert_eq(window._o7409c78f.text, "3", "and team A holds theirs")
	assert_eq(window._o6e9892d1.text, "7", "team B holds our online count")
	assert_eq(window._o43de402b.text, "9", "and team A theirs")


func _o37318258() -> void :
	show_portal(_ob032b681())

	assert_false(window.join_button.disabled, "a portal that would take us should leave Join live")
	assert_false(window.reason_label.visible, "and should say nothing about a refusal")



func _ofd3b437c() -> void :
	for _5 in Enums.GuildWarJoinRefusal.values():
		if _5 == Enums.GuildWarJoinRefusal.None:
			continue



		show_portal(_ob032b681(240000, _5))

		var _6: String = "guildwar:JOIN_" + window._oa0e1ef5e(_5)

		assert_true(window.join_button.disabled, "refusal %d should grey Join" % _5)
		assert_true(window.reason_label.visible, "refusal %d should show a reason" % _5)
		assert_eq(window.reason_label.text, tr(_6), "refusal %d should read its own key" % _5)



func _o8da44b14() -> void :
	show_portal(_ob032b681(30000, Modules.GuildWarJoinRefusal.LastMinute))

	assert_eq(window.reason_label.text, tr("guildwar:JOIN_LAST_MINUTE"), 
		"the last minute refusal should read the server key for it")




func _oa19f426a() -> void :
	var _7: Dictionary = _ob032b681(0, Modules.GuildWarJoinRefusal.NotStarted)

	_7["arena_a"] = 0
	_7["arena_b"] = 0

	show_portal(_7)

	assert_false(window.remaining_row.visible, "a war with no clock should not show a frozen zero")
	assert_true(window.reason_label.visible, "and should say what is being waited on")
	assert_eq(window.reason_label.text, tr("GUILD_WAR_PORTAL_PENDING"), 
		"a pending war should read as waiting for the other guild")
	assert_true(window.join_button.disabled, "and should not offer a way in")



func _o025d89e8() -> void :
	show_portal(_ob032b681(600000, Modules.GuildWarJoinRefusal.NotStarted))

	assert_true(window.remaining_row.visible, "a gated war still has a clock to show")
	assert_eq(window.reason_label.text, tr("guildwar:JOIN_NOT_STARTED"), 
		"and reads as the portal not taking fighters yet")



func _of4e2779a() -> void :
	show_portal(_ob032b681(240000))

	window._process(1.5)

	assert_eq(window.remaining_ms, 238500, "the window should spend its own clock between pushes")


	StateHub.guild._obcf934ff(_ob032b681(200000))

	assert_eq(window.remaining_ms, 200000, "a refresh should reset the countdown to the world clock")


func _o8607da8b() -> void :
	show_portal(_ob032b681())

	StateHub.guild._obcf934ff({"opcode": Opcodes.GuildWar.Leave})

	assert_false(window.visible, "a walk out should take the window down with it")



func _o56359c4e() -> void :
	show_portal(_ob032b681())

	StateHub.guild._obcf934ff({
		"opcode": Opcodes.GuildWar.End, "winner": "Shardvale", "score_a": 9, "score_b": 3
	})

	assert_true(StateHub.guild.war_portal.is_empty(), "the end should empty the readout")
	assert_false(window.visible, "and the window should close on the same change")






func _o0cdda7e1() -> Dictionary:
	return {
		"opcode": Opcodes.GuildWar.Start, 
		"name_a": "Shardvale", 
		"name_b": "Ashfall", 
		"mode": Modules.GuildWarMode.MostKills, 
		"count_a": 5, 
		"count_b": 6, 
		"side": 0
	}









func _o1556d42d() -> GuildWarHud:
	var _8: PackedScene = load("res://scenes/gui/elements/guild_war_hud.tscn") as PackedScene

	if _8 == null:


		for _9 in get_errors():
			_9._o99cff3ec = true

		pending("guild_war_hud.tscn does not load in this environment, so the scoreboard cannot be driven")

		return null

	var _10: GuildWarHud = _8.instantiate() as GuildWarHud

	add_child_autofree(_10)

	return _10




func _oaddbee48() -> void :
	var _11: GuildWarHud = _o1556d42d()

	if _11 == null:
		return


	await get_tree().process_frame
	await get_tree().process_frame

	StateHub.guild._obcf934ff(_o0cdda7e1())

	assert_true(_11.visible, "a match should raise the scoreboard")

	StateHub.guild._obcf934ff({"opcode": Opcodes.GuildWar.Leave})

	assert_false(_11.visible, "walking out should retire it")
	assert_false(_11.showing_match, "and should leave nothing on screen to update")

	StateHub.guild._obcf934ff(_o0cdda7e1())

	assert_true(_11.visible, "walking back in should raise it again")

	StateHub.guild.clear()



func _oc018a097() -> void :
	var _12: GuildWarHud = _o1556d42d()

	if _12 == null:
		return

	await get_tree().process_frame
	await get_tree().process_frame

	StateHub.guild._obcf934ff(_o0cdda7e1())
	StateHub.guild._obcf934ff({
		"opcode": Opcodes.GuildWar.End, "winner": "Shardvale", "score_a": 9, "score_b": 3
	})

	assert_true(_12.result_label.visible, "the end should raise the verdict")

	StateHub.guild._obcf934ff({"opcode": Opcodes.GuildWar.Leave})

	assert_true(_12.visible, "the walk out that follows should leave the verdict up")
	assert_true(_12.result_label.visible, "and should not clear what it says")
	assert_gt(_12.result_remaining, 0.0, "the hold should still be running")

	_12.result_remaining = 0.0
	_12.refresh_visibility()

	assert_false(_12.visible, "draining the hold is what dismisses it")

	StateHub.guild.clear()
