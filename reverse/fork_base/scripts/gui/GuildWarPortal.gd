class_name GuildWarPortal

extends Menu










@onready var _o3a9ca86d: Label = $"Frame/Container/Content/Versus/Label"


@onready var mode_label: Label = $"Frame/Container/Content/Mode"



@onready var remaining_row: HBoxContainer = $"Frame/Container/Content/Readout/List/Remaining"
@onready var _of1613918: Label = $"Frame/Container/Content/Readout/List/Remaining/Value"



@onready var _o7c6d14a5: Label = $"Frame/Container/Content/Readout/List/Arena/Ours"
@onready var _o7409c78f: Label = $"Frame/Container/Content/Readout/List/Arena/Theirs"



@onready var _o6e9892d1: Label = $"Frame/Container/Content/Readout/List/Online/Ours"
@onready var _o43de402b: Label = $"Frame/Container/Content/Readout/List/Online/Theirs"


@onready var join_button: Button = $"Frame/Container/Content/Join"


@onready var reason_label: Label = $"Frame/Container/Content/Reason"







var remaining_ms: int = 0







const _oed76ca64: int = 1






func _ready() -> void :
	StateHub.guild.changed.connect(render)




func open() -> void :
	super.open()

	_o6b0c7e2a()

	render()


func _o6b0c7e2a() -> void :
	if not StateHub.guild.in_guild:
		return

	Network.send(Packets.GuildWar, Opcodes.GuildWar.Portal)



func render() -> void :
	if not visible:
		return

	var _0: Dictionary = StateHub.guild.war_portal


	if _0.is_empty():
		close()

		return



	var _1: bool = int(_0.get("side", 0)) != _oed76ca64

	_o3a9ca86d.text = tr("GUILD_WAR_PORTAL_VERSUS") % [
		Utils._o8a5fe642(_0.get("name_a", "")), 
		Utils._o8a5fe642(_0.get("name_b", ""))
	]

	mode_label.text = StateHub.guild._ob0c6a710(_0.get("mode", -1))

	_of1954f7f(_o7c6d14a5, _o7409c78f, int(_0.get("arena_a", 0)), int(_0.get("arena_b", 0)), _1)
	_of1954f7f(_o6e9892d1, _o43de402b, int(_0.get("online_a", 0)), int(_0.get("online_b", 0)), _1)

	remaining_ms = maxi(int(_0.get("remaining_ms", 0)), 0)

	render_clock()
	_o2a14d079(int(_0.get("refusal", Modules.GuildWarJoinRefusal.None)))








func _of1954f7f(_2: Label, _3: Label, _4: int, _5: int, _6: bool) -> void :
	_2.text = str(_4 if _6 else _5)
	_3.text = str(_5 if _6 else _4)






func render_clock() -> void :
	remaining_row.visible = remaining_ms > 0

	if not remaining_row.visible:
		return

	_of1613918.text = Utils._of3bb28bf(remaining_ms)








func _o2a14d079(_7: int) -> void :
	join_button.disabled = _7 != Modules.GuildWarJoinRefusal.None

	reason_label.visible = join_button.disabled

	if not reason_label.visible:
		return



	if _7 == Modules.GuildWarJoinRefusal.NotStarted and remaining_ms <= 0:
		reason_label.text = tr("GUILD_WAR_PORTAL_PENDING")

		return

	reason_label.text = tr("guildwar:JOIN_" + _oa0e1ef5e(_7))





func _oa0e1ef5e(_8: int) -> String:
	var _9: Array = Enums.GuildWarJoinRefusal.keys()

	if _8 < 0 or _8 >= _9.size():
		return String(_9[Enums.GuildWarJoinRefusal.NotYourWar]).to_snake_case().to_upper()

	return String(_9[_8]).to_snake_case().to_upper()



func handle_join_pressed() -> void :
	Network.send(Packets.GuildWar, Opcodes.GuildWar.Join)





func _notification(_10: int) -> void :


	if _10 == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		render()





func _process(_11: float) -> void :
	if remaining_ms <= 0:
		return

	var _12: int = floori(remaining_ms / 1000.0)

	remaining_ms = maxi(remaining_ms - int(_11 * 1000.0), 0)


	if floori(remaining_ms / 1000.0) != _12:
		render_clock()
