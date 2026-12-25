class_name GuildWarHud

extends DraggableTracker



















































@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"


@onready var _odc328afd: Label = $"Frame/Container/Header/Elements/Clock"



@onready var _o2f73af5f: PanelContainer = $"Frame/Container/Content"


@onready var result_label: Label = $"Frame/Container/Content/Sections/Result"


@onready var mode_label: Label = $"Frame/Container/Content/Sections/Mode"


@onready var _o1228df10: Label = $"Frame/Container/Content/Sections/Scores/Ours/Name"
@onready var _o21997e25: Label = $"Frame/Container/Content/Sections/Scores/Ours/Score"


@onready var _oeb9d1006: Label = $"Frame/Container/Content/Sections/Scores/Theirs/Name"
@onready var _o62332ff3: Label = $"Frame/Container/Content/Sections/Scores/Theirs/Score"


@onready var state_label: Label = $"Frame/Container/Content/Sections/State"


@onready var separator: ColorRect = $"Frame/Container/Content/Sections/Separator"


@onready var _o0f356506: VBoxContainer = $"Frame/Container/Content/Sections/Feed"






var feed: Array = []





var showing_match: bool = false


var result_remaining: float = 0.0


var _od810a77d: float = 0.0







const _o81ff40de: int = 4



const _o771af967: float = 8.0


const _o7672d690: float = 6.0



const _o401fcfa6: float = 0.5


const _o33f13dbe: Color = Color(0.458824, 0.960784, 0.258824, 1)



const _o883ae9b0: Color = Color(1, 0.35, 0.35, 1)


const _o5bd36dfe: Color = Color(0.8, 0.8, 0.8, 1)







func _ready() -> void :
	StateHub.guild.changed.connect(handle_guild_state_changed)
	NetEvents.guild_war_updated.connect(_o1eb59209)


	enabled = true

	super ()



	handle_guild_state_changed()



func handle_guild_state_changed() -> void :
	var _0: GuildState = StateHub.guild

	if not _0.war_active.is_empty():


		if not showing_match:
			clear_match_view()

		showing_match = true
		result_remaining = 0.0

		_o28405038(_0, _0.war_active)
		refresh_visibility()

		return



	if showing_match:
		showing_match = false

		if not _0.war_result.is_empty():
			enter_result_state()

			return

	refresh_visibility()





func _o1eb59209(_1: Dictionary) -> void :
	match _1.opcode:
		Opcodes.GuildWar.Start:



			clear_match_view()
		Opcodes.GuildWar.Kill:
			handle_kill(_1)
		Opcodes.GuildWar.End:


			enter_result_state()








func handle_kill(_2: Dictionary) -> void :
	if StateHub.guild.war_active.is_empty():
		return

	_od5806ccf(tr("GUILD_WAR_HUD_KILL") % [
		Utils._o8a5fe642(_2.get("killer", "")), 
		Utils._o8a5fe642(_2.get("victim", ""))
	])




func enter_result_state() -> void :
	var _3: GuildState = StateHub.guild

	if _3.war_result.is_empty():
		return

	showing_match = false
	result_remaining = _o7672d690

	_o0cb53ff6(_3, _3.war_result)
	refresh_visibility()





func _o28405038(_4: GuildState, _5: Dictionary) -> void :
	result_label.visible = false

	mode_label.text = _4._ob0c6a710(_5.get("mode", -1))

	_o1228df10.text = Utils._o8a5fe642(_4._oacc30952(_5))
	_oeb9d1006.text = Utils._o8a5fe642(_4._o837bee28(_5))

	_o21997e25.text = str(_4._oef8985a1(_5))
	_o62332ff3.text = str(_4._o9e268505(_5))

	render_clock(_5)

	state_label.text = _ob5fc577e(_4, _5)
	state_label.visible = state_label.text != ""

	_o1252009b()








func render_clock(_6: Dictionary) -> void :
	var _7: int = int(_6.get("time_remaining", 0))

	_odc328afd.visible = _7 > 0

	if not _odc328afd.visible:
		return

	_odc328afd.text = Utils._of3bb28bf(_7)









func _ob5fc577e(_8: GuildState, _9: Dictionary) -> String:
	match int(_9.get("mode", -1)):
		Modules.GuildWarMode.LastManStanding:
			return tr("GUILD_WAR_HUD_STANDING") % [_8._o68b6f82a(_9), _8._of785fd56(_9)]

		Modules.GuildWarMode.MostKills:
			return tr("GUILD_WAR_HUD_KILLS") % [_8._oef8985a1(_9), _8._o9e268505(_9)]

	return ""





func _o0cb53ff6(_10: GuildState, _11: Dictionary) -> void :
	var _12: String = _11.get("winner", "")

	if _12 == "":
		result_label.text = tr("GUILD_WAR_HUD_RESULT_DRAW")
		result_label.modulate = _o5bd36dfe
	elif _12 == _10.name:
		result_label.text = tr("GUILD_WAR_HUD_RESULT_WIN")
		result_label.modulate = _o33f13dbe
	else:
		result_label.text = tr("GUILD_WAR_HUD_RESULT_LOSS")
		result_label.modulate = _o883ae9b0

	result_label.visible = true

	mode_label.text = _10._ob0c6a710(_11.get("mode", -1))

	_o1228df10.text = Utils._o8a5fe642(_10._oacc30952(_11))
	_oeb9d1006.text = Utils._o8a5fe642(_10._o837bee28(_11))

	_o21997e25.text = str(_10._oef8985a1(_11))
	_o62332ff3.text = str(_10._o9e268505(_11))


	_odc328afd.visible = false
	state_label.visible = false
	separator.visible = false
	_o0f356506.visible = false




func _od5806ccf(_13: String) -> void :
	feed.push_front({"text": _13, "expires_at": Time.get_ticks_msec() + int(_o771af967 * 1000.0)})

	feed.resize(mini(feed.size(), _o81ff40de))

	_o1252009b()


func _o1252009b() -> void :
	var _14: Array = _o0f356506.get_children()

	for _15 in _14.size():
		var _16: Label = _14[_15] as Label

		_16.visible = _15 < feed.size()

		if _16.visible:
			_16.text = feed[_15].text

	_o0f356506.visible = not feed.is_empty()
	separator.visible = _o0f356506.visible


func _o2a4e2823() -> void :
	var _17: int = Time.get_ticks_msec()
	var _18: Array = []

	for _19 in feed:
		if _19.expires_at > _17:
			_18.append(_19)

	if _18.size() == feed.size():
		return

	feed = _18

	_o1252009b()



func clear_match_view() -> void :
	feed.clear()

	_o1252009b()


func refresh_visibility() -> void :
	var _20: bool = enabled and ( not StateHub.guild.war_active.is_empty() or result_remaining > 0.0)

	if not _20:
		if visible:
			close()

		set_process(false)

		return

	_o2f73af5f.visible = not collapsed


	set_process(true)



	if not visible or fading_out:
		open()


func _exit_tree() -> void :
	if StateHub.guild.changed.is_connected(handle_guild_state_changed):
		StateHub.guild.changed.disconnect(handle_guild_state_changed)

	if NetEvents.guild_war_updated.is_connected(_o1eb59209):
		NetEvents.guild_war_updated.disconnect(_o1eb59209)





func _notification(_21: int) -> void :


	if _21 == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		handle_guild_state_changed()




func _process(_22: float) -> void :
	if result_remaining > 0.0:
		result_remaining -= _22

		if result_remaining <= 0.0:
			result_remaining = 0.0

			refresh_visibility()

		return

	_od810a77d += _22

	if _od810a77d < _o401fcfa6:
		return

	_od810a77d = 0.0

	_o2a4e2823()
