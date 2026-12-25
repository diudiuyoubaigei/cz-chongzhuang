class_name RequestPrompt

extends Menu



















@onready var frame: NinePatchRect = $"Frame"


@onready var container: VBoxContainer = $"Frame/Container"


@onready var title_label: Label = $"Frame/Container/Row/Plate/Text/Title"


@onready var _obf4ed143: Label = $"Frame/Container/Row/Plate/Text/House"


@onready var details_label: Label = $"Frame/Container/Row/Plate/Text/Details"


@onready var avatar: PlayerPreview = $"Frame/Container/Row/Avatar"



@onready var countdown: ProgressBar = $"Frame/Container/Countdown"



@onready var accept_button: Button = $"Frame/Container/Buttons/Accept"
@onready var decline_button: Button = $"Frame/Container/Buttons/Decline"



@onready var _od700a7b8: Button = $"Frame/Container/Buttons/Profile"






var current: Dictionary = {}


var queue: Array = []


var expires_at_ms: int = 0


var duration_ms: int = 1






const _o6c7e3cc5: Dictionary = {
	Enums.RequestType.Trade: "REQUEST_TRADE_TITLE", 
	Enums.RequestType.Duel: "REQUEST_DUEL_TITLE"
}


const _o57dce88c: Dictionary = {
	Enums.RequestType.Trade: "REQUEST_TRADE_DETAILS", 
	Enums.RequestType.Duel: "REQUEST_DUEL_DETAILS"
}



const _ob126c0f2: Dictionary = {
	Enums.RequestType.Trade: "REQUEST_TRADE_SENT_TITLE", 
	Enums.RequestType.Duel: "REQUEST_DUEL_SENT_TITLE"
}


const _od86b24c1: String = "REQUEST_SENT_DETAILS"



const _o3c4285cb: int = -1



const _oaa8cb9a8: int = -2


const _o133e92dd: int = -3


const _o5ddca2e1: int = 300000






signal profile_requested(target: String)








func _ready() -> void :


	set_process(false)

	container.minimum_size_changed.connect(_o4533428a)

	_o4533428a()







func show_request(_0: Dictionary) -> void :



	_0.expires_at_ms = Time.get_ticks_msec() + maxi(int(_0.get("expires_in_ms", 0)), 1)


	if not current.is_empty():

		if _oa06da9f1(current) and not _oa06da9f1(_0):
			queue.push_front(current)

			_oa48d0130(_0)

			return

		queue.append(_0)

		return

	_oa48d0130(_0)




func show_ready_check(_1: Dictionary) -> void :
	var _2: Dictionary = _1.duplicate()

	_2.type = _o3c4285cb

	show_request(_2)





func show_group_task_invite(_3: Dictionary) -> void :
	var _4: Dictionary = _3.duplicate()

	_4.type = _oaa8cb9a8

	show_request(_4)





func show_roommate_invite(_5: Dictionary) -> void :
	var _6: Dictionary = _5.duplicate()

	_6.type = _o133e92dd
	_6.expires_in_ms = _o5ddca2e1

	show_request(_6)


func _ocdfb1bde() -> void :
	queue = queue.filter( func(_7: Dictionary) -> bool: return not _o212572d5(_7))


	if _o212572d5(current):
		advance()




func _o212572d5(_8: Dictionary) -> bool:
	return not _8.is_empty() and int(_8.get("type", 0)) == _o3c4285cb




func _o1d405c3a(_9: Dictionary) -> bool:
	return not _9.is_empty() and int(_9.get("type", 0)) == _oaa8cb9a8




func _o68e60377(_10: Dictionary) -> bool:
	return not _10.is_empty() and int(_10.get("type", 0)) == _o133e92dd




func _o6dd25483(_11: Dictionary) -> void :
	queue = queue.filter( func(_13: Dictionary) -> bool: return not matches(_13, _11))


	if matches(current, _11):
		advance()






func matches(_14: Dictionary, _15: Dictionary) -> bool:
	if _14.is_empty():
		return false

	return int(_14.get("type", -1)) == int(_15.get("type", -1))\
	and str(_14.get("instance", "")) == str(_15.get("instance", ""))




func _oa48d0130(_16: Dictionary) -> void :
	current = _16

	render_text(_16)
	_obd196d24(_oa06da9f1(_16), _o212572d5(_16), _o1d405c3a(_16))
	_o28f395b6(_16)


	duration_ms = maxi(int(_16.get("expires_in_ms", 0)), 1)
	expires_at_ms = int(_16.get("expires_at_ms", 0))

	render_countdown()

	set_process(true)


	if not visible or fading_out:
		open()







func render_text(_17: Dictionary) -> void :
	var _18: int = int(_17.get("type", Enums.RequestType.Trade))

	_obf4ed143.visible = _o68e60377(_17)


	if _o68e60377(_17):
		title_label.text = tr("HOUSING_INVITE_TITLE") % str(_17.get("name", ""))
		_obf4ed143.text = tr("HOUSING_OWNER_HOUSE") % str(_17.get("name", ""))
		details_label.text = tr("HOUSING_ROOMMATE_CAN")

		return


	if _o212572d5(_17):
		title_label.text = tr("P_READY_CHECK")
		details_label.text = str(_17.get("name", ""))

		return


	if _o1d405c3a(_17):
		title_label.text = tr("ADVENTURING_GROUP_INVITE_TITLE") % str(_17.get("name", ""))
		details_label.text = str(_17.get("details", ""))

		return


	if _oa06da9f1(_17):
		title_label.text = tr(str(_ob126c0f2.get(_18, _ob126c0f2[Enums.RequestType.Trade]))) % str(_17.get("name", ""))
		details_label.text = tr(_od86b24c1)

		return

	title_label.text = tr(str(_o6c7e3cc5.get(_18, _o6c7e3cc5[Enums.RequestType.Trade]))) % str(_17.get("name", ""))
	details_label.text = tr(str(_o57dce88c.get(_18, _o57dce88c[Enums.RequestType.Trade])))






func _obd196d24(_19: bool, _20: bool = false, _21: bool = false) -> void :
	accept_button.visible = not _19
	accept_button.text = "P_READY" if _20 else "ACCEPT"


	_od700a7b8.visible = not _20 and not _21


	if _19:
		decline_button.text = "CANCEL"
	elif _20:
		decline_button.text = "P_NOT_READY"
	else:
		decline_button.text = "DECLINE"


	focus_entry = decline_button if _19 else accept_button





func _o28f395b6(_22: Dictionary) -> void :
	var _23: Dictionary = _22.get("appearance", {})

	avatar.visible = _o68e60377(_22) and not _23.is_empty()

	if not avatar.visible:
		return

	var _24: Array[Dictionary] = []

	_24.assign(_22.get("equipment", []))

	avatar._o5bc477ad(_23, _24)





func _oa06da9f1(_25: Dictionary) -> bool:
	return _25.get("outgoing", false) == true






func _o4533428a() -> void :


	var _26: float = container.offset_top - container.offset_bottom

	frame.offset_bottom = frame.offset_top + container.get_combined_minimum_size().y + _26




func render_countdown() -> int:
	var _27: int = expires_at_ms - Time.get_ticks_msec()

	countdown.value = clampf(float(_27) / float(duration_ms), 0.0, 1.0)

	return _27


func handle_accept_button() -> void :
	send_response(Enums.RequestAction.Accept)

	advance()


func handle_decline_button() -> void :
	send_response(Enums.RequestAction.Cancel if _oa06da9f1(current) else Enums.RequestAction.Decline)

	advance()



func handle_profile_button() -> void :

	if current.is_empty():
		return

	profile_requested.emit(str(current.get("name", "")))




func send_response(_28: int) -> void :

	if _o212572d5(current):
		Network.send(Packets.Party, Opcodes.Party.Ready, {
			"state_byte": Modules.PartyReadyState.Ready if _28 == Enums.RequestAction.Accept else Modules.PartyReadyState.NotReady
		})

		return


	if _o68e60377(current):
		Network.send(Packets.Prompt, Opcodes.Prompt.Accept if _28 == Enums.RequestAction.Accept else Opcodes.Prompt.Decline, {
			"type_byte": Modules.PromptType.Housing, 
			"key_string": str(current.get("instance", ""))
		})

		return


	if _o1d405c3a(current):
		Network.send(Packets.Adventuring, Opcodes.Adventuring.GroupRespond, {
			"inviter_string": str(current.get("instance", "")), 
			"accept_boolean": _28 == Enums.RequestAction.Accept
		})

		return

	Network.send(Packets.Request, Opcodes.Request.Respond, {
		"type_byte": int(current.get("type", Enums.RequestType.Trade)), 
		"instance_string": str(current.get("instance", "")), 
		"action_byte": _28
	})




func advance() -> void :
	current = {}



	while not queue.is_empty():
		var _29: Dictionary = queue.pop_front()


		if int(_29.get("expires_at_ms", 0)) - Time.get_ticks_msec() <= 0:
			continue

		_oa48d0130(_29)

		return

	set_process(false)

	close()








func close(_30 = null) -> void :

	if not current.is_empty():
		send_response(Enums.RequestAction.Cancel if _oa06da9f1(current) else Enums.RequestAction.Decline)

	current = {}
	queue.clear()

	set_process(false)

	super.close()





func _notification(_31: int) -> void :


	if _31 == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready() and not current.is_empty():
		render_text(current)





func _process(_32: float) -> void :

	if current.is_empty():
		return


	if render_countdown() > 0:
		return



	advance()
