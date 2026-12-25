extends GutTest





















var panel: GuildWar


var saved_fade_duration: float = 0.0





func before_all() -> void :

	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration

func _o7594f807() -> void :
	var scene: PackedScene = load("res://scenes/gui/elements/guild_war.tscn") as PackedScene

	panel = scene.instantiate() as GuildWar


	_o57cdab87(panel)

	StateHub.guild.clear()
	StateHub.guild.in_guild = true
	StateHub.guild.name = "Shardvale"


	StateHub.guild.permissions = ~ 0

func _o8d502f94() -> void :
	StateHub.guild.clear()





func _o6cc3fa34(guilds: Array) -> Dictionary:
	return {
		"opcode": Opcodes.GuildWar.Setup, 
		"guilds": guilds, 
		"durations": [5, 10, 30]
	}



func _oc3bdbe32() -> void :
	panel.open()

	StateHub.guild._obcf934ff(_o6cc3fa34([
		{"identifier": "ashfall", "name": "Ashfall", "present": 4}, 
		{"identifier": "ironhold", "name": "Ironhold", "present": 1}
	]))

	assert_eq(panel.nearby_list.get_child_count(), 2, "both guilds should draw a row")
	assert_false(panel._oc03399db.visible, "the empty state should be down while the list has rows")
	assert_eq(panel.duration_dropdown.item_count, 3, "every duration the world offered should be listed")
	assert_eq(panel.duration_dropdown.get_selected_id(), 5, "the first duration is the world default")
	assert_true(panel._o289074e9.disabled, "nothing is selected, so nothing can be declared")


func _of9330e7d() -> void :
	panel.open()

	StateHub.guild._obcf934ff(_o6cc3fa34([]))

	assert_eq(panel.nearby_list.get_child_count(), 0, "no rows should be drawn")
	assert_true(panel._oc03399db.visible, "and the empty state should say so")



func _of7cf1236() -> void :
	panel.open()

	StateHub.guild._obcf934ff(_o6cc3fa34([
		{"identifier": "ashfall", "name": "Ashfall", "present": 4}, 
		{"identifier": "ironhold", "name": "Ironhold", "present": 1}
	]))

	(panel.nearby_list.get_child(1) as Button).pressed.emit()

	assert_eq(panel.selected_target, "ironhold", "the pressed row should own the selection")
	assert_false(panel._o289074e9.disabled, "and should arm the button")
	assert_false((panel.nearby_list.get_child(0) as Button).button_pressed, "the other row should let go")
	assert_true((panel.nearby_list.get_child(1) as Button).button_pressed, "and the pressed one should hold")



func _o9f55cb76() -> void :
	panel.open()

	StateHub.guild._obcf934ff(_o6cc3fa34([
		{"identifier": "ashfall", "name": "Ashfall", "present": 4}, 
		{"identifier": "ironhold", "name": "Ironhold", "present": 1}
	]))

	(panel.nearby_list.get_child(0) as Button).pressed.emit()

	StateHub.guild._obcf934ff(_o6cc3fa34([
		{"identifier": "ashfall", "name": "Ashfall", "present": 5}, 
		{"identifier": "ironhold", "name": "Ironhold", "present": 1}
	]))

	assert_eq(panel.selected_target, "ashfall", "the selection should survive the rebuild")
	assert_true((panel.nearby_list.get_child(0) as Button).button_pressed, "and the row should read pressed")
	assert_false(panel._o289074e9.disabled, "so the button should stay armed")



func _oc69f6ed2() -> void :
	panel.open()

	StateHub.guild._obcf934ff(_o6cc3fa34([
		{"identifier": "ashfall", "name": "Ashfall", "present": 4}, 
		{"identifier": "ironhold", "name": "Ironhold", "present": 1}
	]))

	(panel.nearby_list.get_child(0) as Button).pressed.emit()

	StateHub.guild._obcf934ff(_o6cc3fa34([{"identifier": "ironhold", "name": "Ironhold", "present": 1}]))

	assert_eq(panel.selected_target, "", "the selection should be dropped with the guild")
	assert_true(panel._o289074e9.disabled, "and the button should disarm")



func _o8a313a45() -> void :
	panel.open()

	StateHub.guild._obcf934ff(_o6cc3fa34([{"identifier": "ashfall", "name": "Ashfall", "present": 4}]))

	(panel.nearby_list.get_child(0) as Button).pressed.emit()

	panel.duration_dropdown.select(panel.duration_dropdown.get_item_index(10))
	panel._oa01d4547.select(Modules.GuildWarMode.MostKills)

	panel.handle_declare_pressed()

	assert_true(panel.declare_confirm.visible, "the confirmation should be up")
	assert_string_contains(panel._ob13e6604.text, "Ashfall", "it should name the guild")
	assert_string_contains(panel._ob13e6604.text, 
		StateHub.guild._ob0c6a710(Modules.GuildWarMode.MostKills), "and the rules")
	assert_string_contains(panel._ob13e6604.text, "10", "and the minutes")



func _o2f129f6a() -> void :
	StateHub.guild._obcf934ff({
		"opcode": Opcodes.GuildWar.Challenge, 
		"identifier": "ashfall", 
		"name": "Ashfall", 
		"mode": Modules.GuildWarMode.MostKills, 
		"minutes": 20
	})

	panel._oe034e242()

	assert_true(panel.challenge_prompt.visible, "the prompt should be up")
	assert_string_contains(panel._o7e7dbb1f.text, "Ashfall", "it should name the challenger")
	assert_string_contains(panel._o7e7dbb1f.text, "20", "and the minutes")



func _o815a178e() -> void :
	StateHub.guild.permissions = 0

	panel.open()

	StateHub.guild._obcf934ff(_o6cc3fa34([{"identifier": "ashfall", "name": "Ashfall", "present": 4}]))

	assert_true(panel._o301e810b.visible, "the refusal should be shown")
	assert_false(panel._o5160ad04.visible, "and the list taken down")
	assert_false(panel._o289074e9.visible, "along with the button that would start a war")
	assert_false(panel.duration_dropdown.visible, "and the duration it would run for")
