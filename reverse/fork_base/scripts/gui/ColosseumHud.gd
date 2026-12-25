class_name ColosseumHud

extends DraggableTracker


























@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"
@onready var _o50c6f56e: Label = $"Frame/Container/Header/Elements/Wave"



@onready var _o2f73af5f: PanelContainer = $"Frame/Container/Content"


@onready var result_label: Label = $"Frame/Container/Content/Sections/Result"


@onready var _o3e29cbcf: Label = $"Frame/Container/Content/Sections/Act"


@onready var _o9ac2e2da: Label = $"Frame/Container/Content/Sections/Stats/Peril/Value"
@onready var _oe92c59b2: Label = $"Frame/Container/Content/Sections/Stats/Tokens/Value"
@onready var _o64051246: Label = $"Frame/Container/Content/Sections/Stats/Laurels/Value"


@onready var _oa2968dad: Label = $"Frame/Container/Content/Sections/Modifiers"


@onready var _o2f41e838: Label = $"Frame/Container/Content/Sections/Twist"


@onready var separator: ColorRect = $"Frame/Container/Content/Sections/Separator"


@onready var _oda47f51a: VBoxContainer = $"Frame/Container/Content/Sections/Intermission"
@onready var _o43414784: Label = $"Frame/Container/Content/Sections/Intermission/Countdown"
@onready var drafter_label: Label = $"Frame/Container/Content/Sections/Intermission/Drafter"


@onready var _odc328afd: Label = $"Frame/Container/Content/Sections/Clock"


@onready var _o4125fce9: Label = $"Frame/Container/Content/Sections/Fallen"






var result_remaining: float = 0.0


var _o076e21ae: float = 0.0






const _o7672d690: float = 8.0


const _ocae58bab: float = 0.25


const _o132cd8e4: Color = Color(0.458824, 0.960784, 0.258824, 1)
const _o77126d46: Color = Color(1, 0.35, 0.35, 1)






func _ready() -> void :
	StateHub.colosseum.changed.connect(handle_state_changed)


	enabled = true

	super ()



	handle_state_changed()



func handle_state_changed() -> void :
	var _0: ColosseumState = StateHub.colosseum

	if _0._ocec188a3():
		result_remaining = 0.0

		_oec5c90a8(_0)
		refresh_visibility()

		return

	if not _0.result.is_empty():
		enter_result_state(_0)

		return

	refresh_visibility()




func _oec5c90a8(_1: ColosseumState) -> void :
	var _2: Dictionary = _1.run

	result_label.visible = false

	title_label.text = "COLOSSEUM_PRACTICE" if _2.practice else "COLOSSEUM"
	_o50c6f56e.text = "%d/%d" % [int(_2.wave), int(_2.max_waves)]
	_o3e29cbcf.text = tr("COLOSSEUM_HUD_ACT") % [int(_2.act), tr(_1._o3e63c3fb(int(_2.difficulty)))]

	_o9ac2e2da.text = "+%d%%" % int(_2.peril)
	_oe92c59b2.text = str(int(_2.tokens))
	_o64051246.text = str(int(_2.laurels))

	_o5608ab5f(_1)

	_o2f41e838.visible = int(_2.mutator) != Modules.ColosseumMutator.None
	_o2f41e838.text = tr(_1._o5c4e42f0(int(_2.mutator)))

	var _3: bool = _1._odfcd3ae6()

	_oda47f51a.visible = _3
	separator.visible = _3

	if _3:
		render_countdown()
		_o95781b4d(_1)

	_odc328afd.visible = _1._o26dbc54b()
	_o4125fce9.visible = _1._oa6d15260() and not _1._o86cb2269()

	if _odc328afd.visible:
		render_clock()




func _o5608ab5f(_4: ColosseumState) -> void :
	var _5: Array[String] = []

	for _6 in _4.run.modifiers:
		_5.append(_4._o5f4a4a0a(int(_6), int(_4.run.modifiers[_6])))

	_oa2968dad.visible = not _5.is_empty()
	_oa2968dad.text = ", ".join(_5)


func render_countdown() -> void :
	var _7: int = int(ceil(StateHub.colosseum._o0572a043() / 1000.0))

	_o43414784.text = tr("COLOSSEUM_HUD_NEXT_ACT") % [_7]


func render_clock() -> void :
	var _8: int = int(ceil(StateHub.colosseum._o0eb233cd() / 1000.0))

	_odc328afd.text = tr("COLOSSEUM_HUD_WAVE_CLOCK") % [Utils._of3bb28bf(_8 * 1000)]




func _o95781b4d(_9: ColosseumState) -> void :
	if _9.draft.is_empty():
		drafter_label.text = tr("COLOSSEUM_HUD_NO_DRAFT")
	elif _9._o18f7ba0d():
		drafter_label.text = tr("COLOSSEUM_HUD_YOUR_PICK")
	else:
		drafter_label.text = tr("COLOSSEUM_HUD_PICKING") % [str(_9.draft.drafter_name)]




func enter_result_state(_10: ColosseumState) -> void :
	result_remaining = _o7672d690

	_o0cb53ff6(_10)
	refresh_visibility()




func _o0cb53ff6(_11: ColosseumState) -> void :
	var _12: Dictionary = _11.result
	var _13: int = int(_12.outcome)
	var _14: bool = _13 == Modules.ColosseumOutcome.Completed or _13 == Modules.ColosseumOutcome.CashedOut

	result_label.text = tr(_11._oafdbfe9e(_13))
	result_label.modulate = _o132cd8e4 if _14 else _o77126d46
	result_label.visible = true

	_o50c6f56e.text = str(int(_12.waves))
	_o3e29cbcf.text = tr("COLOSSEUM_HUD_RESULT") % [int(_12.kills), Utils._of3bb28bf(int(_12.seconds) * 1000)]

	_o9ac2e2da.text = "+%d%%" % int(_12.peril)
	_oe92c59b2.text = str(int(_12.tokens))
	_o64051246.text = str(int(_12.laurels))

	_oa2968dad.visible = false
	_o2f41e838.visible = false
	separator.visible = false
	_oda47f51a.visible = false
	_odc328afd.visible = false
	_o4125fce9.visible = false


func refresh_visibility() -> void :
	var _15: bool = enabled and (StateHub.colosseum._ocec188a3() or result_remaining > 0.0)

	if not _15:
		if visible:
			close()

		set_process(false)

		return

	_o2f73af5f.visible = not collapsed


	set_process(true)



	if not visible or fading_out:
		open()


func _exit_tree() -> void :
	if StateHub.colosseum.changed.is_connected(handle_state_changed):
		StateHub.colosseum.changed.disconnect(handle_state_changed)





func _notification(_16: int) -> void :


	if _16 == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		handle_state_changed()





func _process(_17: float) -> void :
	if result_remaining > 0.0:
		result_remaining -= _17

		if result_remaining <= 0.0:
			result_remaining = 0.0


			StateHub.colosseum._oc9551021()

		return


	if not _oda47f51a.visible and not _odc328afd.visible:
		return

	_o076e21ae += _17

	if _o076e21ae < _ocae58bab:
		return

	_o076e21ae = 0.0


	if _oda47f51a.visible:
		render_countdown()
	else:
		render_clock()
