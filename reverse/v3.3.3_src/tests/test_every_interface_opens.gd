extends GutTest

























var gui: GUI


var saved_fade_duration: float = 0.0









const _o71e83b73: Array[String] = ["chatbox"]





func before_all() -> void :

	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration

func _o7594f807() -> void :
	var scene: PackedScene = load("res://scenes/gui/gui.tscn") as PackedScene
	gui = scene.instantiate() as GUI


	_o57cdab87(gui)



func _oe46e7752() -> void :
	assert_not_null(gui, "gui.tscn should instance as a GUI")
	assert_gt(gui.interfaces.size(), 0, "interfaces registry should not be empty")

	for key in gui.interfaces:
		var interface: Variant = gui.interfaces[key]

		assert_not_null(interface, "interface \"%s\" should resolve to a node, not null" % key)

		if interface != null:
			assert_true(is_instance_valid(interface), "interface \"%s\" should be a valid instance" % key)
			assert_true(interface is Control, "interface \"%s\" should be a Control" % key)




func _o91ed69af() -> void :


	var saved_portal: Dictionary = StateHub.guild.war_portal

	StateHub.guild.war_portal = _o312ae9b6()

	for key in gui.interfaces:
		var interface: Variant = gui.interfaces[key]

		if not (interface is Menu) or key in _o71e83b73:
			continue

		var menu: Menu = interface as Menu



		menu.visible = false
		menu.fading_out = false

		menu.toggle()
		assert_true(menu.visible, "interface \"%s\" should become visible after toggle()" % key)

		menu.close()
		assert_false(menu.visible, "interface \"%s\" should hide after close() (fade_duration is 0)" % key)

	StateHub.guild.war_portal = saved_portal




func _o312ae9b6() -> Dictionary:
	return {
		"name_a": "Shardvale", 
		"name_b": "Ashfall", 
		"mode": Modules.GuildWarMode.MostKills, 
		"remaining_ms": 240000, 
		"arena_a": 3, 
		"arena_b": 2, 
		"online_a": 9, 
		"online_b": 7, 
		"side": 0, 
		"refusal": Modules.GuildWarJoinRefusal.None
	}



func _o62ee56b3() -> void :
	assert_true(gui._o1083f69a("inventory"), "inventory is a registered interface")
	assert_false(gui._o1083f69a("this_key_does_not_exist"), "unknown keys must not resolve")




func _o504dee26() -> void :
	assert_true(gui._o1083f69a("decoration"), "the decoration storage is registered under \"decoration\"")
	assert_eq(gui.interfaces.get("decoration"), gui.decoration_storage, "\"decoration\" must map to the decoration_storage node")







func _o2cb6dbaa() -> void :
	for key in GUI._o60d47807:
		assert_true(gui._o1083f69a(key), "HUD companion \"%s\" should be a registered interface" % key)

		var interface: Variant = gui.interfaces.get(key)

		if interface is Menu:
			assert_false(interface.focusable, "HUD companion \"%s\" must not be focusable" % key)




func _o85c24637() -> void :
	assert_true(gui.guild_war_hud is GuildWarHud, "the guild war scoreboard should resolve to its own class")
	assert_false(gui.guild_war_hud.visible, "it should stay down while no match is being fought")
	assert_false(gui.guild_war_hud.darken_background, "a HUD companion never requests the darken overlay")
	assert_true("guild_war_hud" in GUI._o8b9ca8e1, "and is listed as never triggering it")



	for suffix in ["position_x", "position_y", "collapsed"]:
		var full: String = "%s_%s" % [gui.guild_war_hud.settings_prefix, suffix]

		assert_true(full in Modules.GameSettings, "setting \"%s\" should exist for the tracker prefix" % full)







func _oa44760e9() -> void :
	var hud: GuildWarHud = gui.guild_war_hud


	await get_tree().process_frame
	await get_tree().process_frame

	var state: GuildState = StateHub.guild

	state.name = "Shardvale"
	state.war_active = {
		"name_a": "Shardvale", "name_b": "Ashfall", "mode": Modules.GuildWarMode.MostKills, 
		"count_a": 5, "count_b": 6, "side": 0, "team": "A", "score_a": 3, "score_b": 1, 
		"time_remaining": 90000, "alive_a": 4, "alive_b": 2
	}

	state.emit_changed()

	assert_true(hud.visible, "a live match should raise the scoreboard")
	assert_eq(hud._o1228df10.text, "Shardvale", "our own guild should hold the upper row")
	assert_eq(hud._o21997e25.text, "3", "our score should be team A")
	assert_eq(hud._o62332ff3.text, "1", "their score should be team B")
	assert_true(hud._odc328afd.visible, "a timed mode should show its countdown")



	state.war_active["time_remaining"] = 0
	state.emit_changed()

	assert_false(hud._odc328afd.visible, "a spent clock should hide the countdown entirely")

	state.war_active["time_remaining"] = 90000
	state.emit_changed()


	state.war_active["mode"] = Modules.GuildWarMode.LastManStanding
	state.emit_changed()

	assert_true(hud.state_label.visible, "the standing line should be shown for last man standing")
	assert_string_contains(hud.state_label.text, "4", "our alive count should be the server's")
	assert_string_contains(hud.state_label.text, "2", "and so should theirs")


	NetEvents.guild_war_updated.emit({
		"opcode": Opcodes.GuildWar.Kill, "killer": "ronan", "victim": "saffy"
	})

	assert_true(hud._o0f356506.visible, "a kill should open the feed")
	assert_eq(hud.feed.size(), 1, "and put one line in it")



	NetEvents.guild_war_updated.emit({"opcode": Opcodes.GuildWar.Start})

	assert_eq(hud.feed.size(), 0, "a repeated start should empty the feed")
	assert_false(hud._o0f356506.visible, "and close it")


	state.war_result = state.war_active.duplicate()
	state.war_result["winner"] = "Shardvale"
	state.war_active = {}

	state.emit_changed()

	assert_true(hud.visible, "the result should hold the panel open")
	assert_true(hud.result_label.visible, "and show a verdict")
	assert_false(hud.state_label.visible, "nothing that is still moving outlives the match")


	hud.result_remaining = 0.0
	hud.refresh_visibility()

	assert_false(hud.visible, "the scoreboard should dismiss itself once the result has been shown")




	assert_false(hud.showing_match, "the panel should not think a match is running")

	NetEvents.guild_war_updated.emit({"opcode": Opcodes.GuildWar.End})

	assert_true(hud.visible, "an End should raise the result even with no match on screen")
	assert_true(hud.result_label.visible, "and show the verdict for the fight they were pulled out of")

	hud.result_remaining = 0.0
	hud.refresh_visibility()

	state.clear()




func _o97c50b1f() -> void :
	assert_gt(gui._o75e4bf5f.size(), 0, "interface_buttons should not be empty")

	for key in gui._o75e4bf5f:
		assert_true(
			gui._o1083f69a(key), 
			"interface_buttons key \"%s\" must match a registered interface key" % key
		)
		assert_not_null(gui._o75e4bf5f[key], "interface_buttons[\"%s\"] should resolve to a button" % key)






func _oe05e3627() -> void :
	assert_gt(UIManager.screens.size(), 0, "the manager received a registry")

	for key in ["settings", "inventory", "quests", "skills", "bank"]:
		assert_true(UIManager._o79c4eac7(key), "interface \"%s\" is registered for focus" % key)

	assert_true(is_instance_valid(UIManager.gui_root), "the manager knows the GUI root to trap against")


func _o00a6927d() -> void :
	var previous: InputDeviceManager.Device = InputDeviceManager.device

	InputDeviceManager.device = InputDeviceManager.Device.PAD

	gui.settings.close()
	gui.settings.open()


	await get_tree().process_frame

	assert_true(UIManager._o7e35155a(), "opening settings opened a focus session")
	assert_eq(UIManager.focus_session_key, "settings", "the session is on settings")

	var owner_control: Control = gui.get_viewport().gui_get_focus_owner()

	assert_true(is_instance_valid(owner_control), "something inside settings actually holds focus")

	UIManager.end_focus_session()

	InputDeviceManager.device = previous



	await get_tree().process_frame
