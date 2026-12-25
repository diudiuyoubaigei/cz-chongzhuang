class_name GuildWar

extends Menu










@onready var frame: NinePatchRect = $"Frame"





@onready var _oe3ff051e: VBoxContainer = $"Frame/Container/Content/Match"
@onready var match_score: Label = $"Frame/Container/Content/Match/Body/List/Score"
@onready var _o3dc94a51: Label = $"Frame/Container/Content/Match/Body/List/Detail"




@onready var _o5160ad04: Control = $"Frame/Container/Content/Panes/Setup/Body/Form/Nearby"
@onready var nearby_list: VBoxContainer = $"Frame/Container/Content/Panes/Setup/Body/Form/Nearby/Scroll/List"
@onready var _oc03399db: Label = $"Frame/Container/Content/Panes/Setup/Body/Form/Nearby/Empty"


@onready var _oa01d4547: OptionButton = $"Frame/Container/Content/Panes/Setup/Body/Form/Mode"
@onready var duration_dropdown: OptionButton = $"Frame/Container/Content/Panes/Setup/Body/Form/Duration"
@onready var _o289074e9: Button = $"Frame/Container/Content/Panes/Setup/Body/Form/Declare"
@onready var _o301e810b: Label = $"Frame/Container/Content/Panes/Setup/Body/Form/Blocked"




@onready var history_list: VBoxContainer = $"Frame/Container/Content/Panes/Standings/Body/Scroll/List"
@onready var _ob1d77bb0: Label = $"Frame/Container/Content/Panes/Standings/Body/Empty"




@onready var _o321d1de8: Label = $"Frame/Container/Content/Rivals/Body/List/Summary"
@onready var rivals_list: VBoxContainer = $"Frame/Container/Content/Rivals/Body/List/Scroll/Opponents"
@onready var _o9f697ce1: Label = $"Frame/Container/Content/Rivals/Body/List/Empty"




@onready var declare_confirm: MenuPopup = $"War Declare Confirm"
@onready var _ob13e6604: Label = $"War Declare Confirm/Frame/Container/Content/Body/Info/Label"


@onready var challenge_prompt: MenuPopup = $"War Challenge Prompt"
@onready var _o7e7dbb1f: Label = $"War Challenge Prompt/Frame/Container/Content/Body/Info/Label"



@onready var _o1d4e3430: PopupButtons = $"War Challenge Prompt/Frame/Container/Content/Body/Buttons"






var _o2b853e5b: PackedScene = preload("res://resources/guilds/guild_war_element.tscn")


var _oc999388c: PackedScene = preload("res://resources/guilds/guild_war_setup_element.tscn")


var _o1e466a4d: PackedScene = preload("res://resources/guilds/guild_rival_element.tscn")



var selected_target: String = ""






func _ready() -> void :


	focus_entry = _o289074e9



	register_popups([declare_confirm, challenge_prompt])

	declare_confirm.set_title("GUILD_WAR_DECLARE")
	declare_confirm.accepted.connect(_ocb6ff646)



	challenge_prompt.set_title("GUILD_WAR")
	_o1d4e3430._o1c05e338("ACCEPT", "DECLINE")
	challenge_prompt.accepted.connect(_o5808de4f)
	challenge_prompt.declined.connect(_ob3ee1c4b)

	StateHub.guild.changed.connect(render)



func open() -> void :
	super.open()

	_oe4165f2c()
	_oba34e37e()

	render()


func _oe4165f2c() -> void :
	if not StateHub.guild.in_guild:
		return

	Network.send(Packets.GuildWar, Opcodes.GuildWar.History)


func _oba34e37e() -> void :
	if not StateHub.guild.in_guild:
		return

	Network.send(Packets.Guild, Opcodes.Guild.Scoreboard)




func render() -> void :
	if not visible:
		return

	var _0: GuildState = StateHub.guild

	_o28405038(_0)



	var _1: bool = _0._oddb622ac(Modules.GuildPermission.DeclareWar) and _0.war_active.is_empty()

	_o5160ad04.visible = _1
	_oa01d4547.visible = _1
	duration_dropdown.visible = _1
	_o289074e9.visible = _1
	_o301e810b.visible = not _1 and _0.war_active.is_empty()

	if _1:
		render_setup(_0)

	for _2 in history_list.get_children():
		history_list.remove_child(_2)
		_2.queue_free()


	var _3: String = _0.name.to_lower()

	for _4 in _0.war_history:
		var _5: GuildWarElement = _o2b853e5b.instantiate() as GuildWarElement

		history_list.add_child(_5)

		_5.update(_4, _3)

	_ob1d77bb0.visible = _0.war_history.is_empty()

	_o81cac5de(_0)


	UIManager._ocede837d(self)










func render_setup(_6: GuildState) -> void :
	var _7: Array = _6.war_setup.get("guilds", [])

	for _8 in nearby_list.get_children():
		nearby_list.remove_child(_8)
		_8.queue_free()

	var _9: bool = false

	for _10 in _7:
		var _11: GuildWarSetupElement = _oc999388c.instantiate() as GuildWarSetupElement

		nearby_list.add_child(_11)

		_11.update(_10)
		_11.pressed.connect(_o5666ae9c.bind(_11))



		if _11.identifier == selected_target:
			_11.set_pressed_no_signal(true)

			_9 = true


	if not _9:
		selected_target = ""

	_oc03399db.visible = _7.is_empty()

	_oe9fc2c48(_6)

	_o289074e9.disabled = selected_target == ""





func _oe9fc2c48(_12: GuildState) -> void :
	var _13: Array = _12.war_setup.get("durations", [])
	var _14: int = duration_dropdown.get_selected_id() if duration_dropdown.item_count > 0 else -1

	duration_dropdown.clear()

	for _15 in _13:
		duration_dropdown.add_item(tr("GUILD_WAR_MINUTES") % _15, int(_15))

	if duration_dropdown.item_count == 0:
		return

	var _16: int = duration_dropdown.get_item_index(_14)


	duration_dropdown.select(_16 if _16 >= 0 else 0)





func _o5666ae9c(_17: GuildWarSetupElement) -> void :
	selected_target = _17.identifier

	for _18 in nearby_list.get_children():
		var _19: GuildWarSetupElement = _18 as GuildWarSetupElement

		_19.set_pressed_no_signal(_19 == _17)

	_o289074e9.disabled = false















func _o28405038(_20: GuildState) -> void :
	var _21: bool = not _20.war_active.is_empty()
	var _22: Dictionary = _20.war_active if _21 else _20.war_result

	_oe3ff051e.visible = not _22.is_empty()

	if _22.is_empty():
		return

	if _21:
		match_score.text = tr("GUILD_WAR_ACTIVE_LIVE") % [
			_20._o837bee28(_22), _20._ob0c6a710(_22.get("mode", -1))
		]

		_o3dc94a51.text = tr("GUILD_WAR_ACTIVE_TRACKER")
		_o3dc94a51.visible = true

		return

	match_score.text = tr("GUILD_WAR_ACTIVE_DETAIL") % [
		_20._o837bee28(_22), _20._oef8985a1(_22), _20._o9e268505(_22)
	]

	_o3dc94a51.visible = false





func _o81cac5de(_23: GuildState) -> void :
	var _24: Dictionary = _23.scoreboard

	_o321d1de8.text = tr("GUILD_RIVALS_SUMMARY") % [
		Utils._odaa9ab7d(_24.get("kills", 0)), 
		Utils._odaa9ab7d(_24.get("deaths", 0))
	]

	for _25 in rivals_list.get_children():
		rivals_list.remove_child(_25)
		_25.queue_free()

	var _26: Array = _24.get("opponents", [])

	for _27 in _26:
		var _28: GuildRivalElement = _o1e466a4d.instantiate() as GuildRivalElement

		rivals_list.add_child(_28)

		_28.update(_27)

	_o9f697ce1.visible = _26.is_empty()



func handle_declare_pressed() -> void :
	if selected_target == "" or duration_dropdown.item_count == 0:
		return

	_ob13e6604.text = tr("GUILD_WAR_DECLARE_CONFIRM") % [
		_o67037a63(), 
		StateHub.guild._ob0c6a710(_oa01d4547.get_selected_id()), 
		duration_dropdown.get_selected_id()
	]

	declare_confirm.open()




func _o67037a63() -> String:
	for _29 in nearby_list.get_children():
		var _30: GuildWarSetupElement = _29 as GuildWarSetupElement

		if _30.identifier == selected_target:
			return _30.name_label.text

	return Utils._o8a5fe642(selected_target)



func _ocb6ff646() -> void :
	declare_confirm.close()

	if selected_target == "" or duration_dropdown.item_count == 0:
		return

	Network.send(Packets.GuildWar, Opcodes.GuildWar.Setup, {
		"identifier_string" = selected_target, 
		"mode_byte" = _oa01d4547.get_selected_id(), 
		"minutes_byte" = duration_dropdown.get_selected_id()
	})






func _oe034e242() -> void :
	var _31: Dictionary = StateHub.guild.war_challenge

	if _31.is_empty():
		return

	_o7e7dbb1f.text = tr("GUILD_WAR_CHALLENGE_PROMPT") % [
		Utils._o8a5fe642(_31.get("name", "")), 
		StateHub.guild._ob0c6a710(_31.get("mode", -1)), 
		_31.get("minutes", 0)
	]

	if not visible:
		open()

	challenge_prompt.open()

	focus_overlay(challenge_prompt)


func _o5808de4f() -> void :
	send_challenge_answer(Opcodes.GuildWar.Accept)


func _ob3ee1c4b() -> void :
	send_challenge_answer(Opcodes.GuildWar.Decline)





func send_challenge_answer(_32: int) -> void :
	challenge_prompt.close()

	var _33: Dictionary = StateHub.guild.war_challenge

	if _33.is_empty():
		return

	Network.send(Packets.GuildWar, _32, {
		"identifier_string" = _33.get("identifier", "")
	})

	StateHub.guild.war_challenge = {}



func _o1493f442() -> void :
	var _34: GuildState = StateHub.guild
	var _35: Dictionary = _34.war_result

	if _35.is_empty():
		return

	var _36: int = _34._oef8985a1(_35)
	var _37: int = _34._o9e268505(_35)

	var _38: String = _35.get("winner", "")

	if _38 == "":
		show_notification(tr("GUILD_WAR_ENDED_DRAW") % [_36, _37])
		return

	show_notification(tr("GUILD_WAR_ENDED_WIN" if _38 == _34.name else "GUILD_WAR_ENDED_LOSS") % [_36, _37])
