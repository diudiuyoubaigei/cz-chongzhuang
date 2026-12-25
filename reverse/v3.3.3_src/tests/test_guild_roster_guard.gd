extends GutTest























var gui: GUI


var guilds: Guilds


var saved_fade_duration: float = 0.0


var members: Array = []





func before_all() -> void :

	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

	for index in range(8):
		members.append({"username": "member%d" % index, "server_id": -1, "rank": 0})

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration

func _o7594f807() -> void :
	var scene: PackedScene = load("res://scenes/gui/gui.tscn") as PackedScene
	gui = scene.instantiate() as GUI


	_o57cdab87(gui)

	guilds = gui.interfaces["guilds"] as Guilds

	guilds.visible = true
	guilds.fading_out = false


	guilds._o505c149d("members")
	guilds.render_members([])

	await wait_process_frames(1)

	guilds.pending_refresh = false



func _ob1953a68() -> void :
	guilds._o505c149d("members")

	guilds.render_members(members)

	assert_eq(guilds.guild_info_member_list.get_child_count(), members.size(), 
		"the roster should build one row per member while its own view is up")
	assert_false(guilds.pending_refresh, "nothing was deferred, so nothing should be pending")


	await wait_process_frames(1)


func _o760b02db() -> void :
	guilds._o505c149d("chat")

	guilds.render_members(members)

	assert_eq(guilds.guild_info_member_list.get_child_count(), 0, 
		"no row should be built while the view carrying the roster is hidden")
	assert_true(guilds.pending_refresh, "the skipped rebuild should be remembered")



func _o4f0985b1() -> void :
	guilds._o505c149d("chat")

	guilds.render_members(members)

	assert_eq(guilds.guild_info_member_count.text, "%d/%d" % [members.size(), guilds._od17511e2()], 
		"the header count should track the roster even while the roster is hidden")



func _o77f329c4() -> void :
	guilds._o505c149d("members")
	guilds.render_members(members)

	guilds._o505c149d("chat")
	guilds.render_members([])

	assert_eq(guilds.guild_info_member_list.get_child_count(), members.size(), 
		"a hidden rebuild should leave the rows that were already there")

	await wait_process_frames(1)



func _oa455fe26() -> void :
	guilds._o505c149d("chat")
	guilds.render_members(members)

	assert_true(guilds.pending_refresh, "the hidden rebuild should have been deferred")

	guilds._o505c149d("members")

	assert_false(guilds.pending_refresh, "arriving on the roster view should pay the deferred rebuild")




func _o503490ee() -> void :
	assert_true(guilds.guild_info_roster.is_ancestor_of(guilds.guild_info_member_list), 
		"the roster list should sit inside the view its guard checks")
