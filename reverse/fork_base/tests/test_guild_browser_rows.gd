extends GutTest










var guilds: Guilds


var saved_fade_duration: float = 0.0






const MEMBERS: int = 12
const CAP: int = 37


const _o94b3e575: int = 3600000








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration



func _o7594f807() -> void :
	guilds = (load("res://scenes/gui/elements/guilds.tscn") as PackedScene).instantiate() as Guilds

	add_child_autofree(guilds)

	guilds.visible = true


func _o8d502f94() -> void :
	StateHub.guild.clear()

	await wait_process_frames(2)


func now() -> int:
	return int(Time.get_unix_time_from_system() * 1000.0)




func _o45a30a6f(_0: int = 0) -> Dictionary:
	var _1: Dictionary = {
		"identifier": "ravens", "name": "Ravens", "members": MEMBERS, "decoration": {}, 
		"policy": Modules.GuildJoinPolicy.Approval, "max_size": CAP
	}


	if _0 > 0:
		_1["promoted_until"] = _0

	return _1


func _o6e724d1c() -> GuildPromotedElement:
	var _2: GuildPromotedElement = (load("res://resources/guilds/guild_promoted_element.tscn") as PackedScene).instantiate() as GuildPromotedElement

	add_child_autofree(_2)

	return _2




func _o177135ff() -> void :
	var _3: GuildElement = (load("res://resources/guilds/guild_element.tscn") as PackedScene).instantiate() as GuildElement

	add_child_autofree(_3)

	_3.update("Ravens", MEMBERS, {}, Modules.GuildJoinPolicy.Approval, CAP)

	assert_eq(_3.count_label.text, "%d/%d" % [MEMBERS, CAP], "members over the cap the listing carried")


func _o98c2e754() -> void :
	var _4: GuildPromotedElement = _o6e724d1c()

	_4.populate(_o45a30a6f(now() + _o94b3e575))

	assert_eq(_4.members_label.text, "%d/%d" % [MEMBERS, CAP], "members over the cap the listing carried")
	assert_null(_4.get_node_or_null("Card/Container/Remaining"), "no time left is drawn on the card")


func _o781a2050() -> void :
	var _5: GuildPromotedElement = _o6e724d1c()

	watch_signals(_5)

	_5.populate(_o45a30a6f(now() + _o94b3e575))
	_5._o822e5df5()

	assert_signal_not_emitted(_5, "lapsed", "a slot with time left has not lapsed")

	_5.populate(_o45a30a6f(now() - 1000))
	_5._o822e5df5()
	_5._o822e5df5()

	assert_signal_emit_count(_5, "lapsed", 1, "a lapsed slot is reported once, however often the clock ticks")


func _obd190052() -> void :
	StateHub.guild.guild_list = [_o45a30a6f()]
	StateHub.guild._ofe7c2853 = [_o45a30a6f(now() + _o94b3e575)]

	guilds.refresh_from_state()

	var _6: GuildElement = guilds._o3af003d6.get_child(0) as GuildElement
	var _7: GuildPromotedElement = guilds._o75fc49d0.get_child(0) as GuildPromotedElement

	assert_eq(_6.count_label.text, "%d/%d" % [MEMBERS, CAP], "the row prints the cap it was listed with")
	assert_eq(_7.members_label.text, "%d/%d" % [MEMBERS, CAP], "and so does the paid slot")
