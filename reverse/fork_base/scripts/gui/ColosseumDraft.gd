class_name ColosseumDraft

extends Menu






























@onready var frame: NinePatchRect = $"Frame"


@onready var container: VBoxContainer = $"Frame/Container"


@onready var title_label: Label = $"Frame/Container/Title"


@onready var details_label: Label = $"Frame/Container/Details"


@onready var offers: VBoxContainer = $"Frame/Container/Offers"


@onready var _o12ef5649: Label = $"Frame/Container/Offers/Reroll Detail"



@onready var _o0a76edf5: Button = $"Frame/Container/Offers/Reroll"


@onready var countdown: ProgressBar = $"Frame/Container/Countdown"


@onready var _o94eae22e: Button = $"Frame/Container/Ready"






var duration_ms: int = 1



var countdown_act: int = 0






func _ready() -> void :


	set_process(false)

	container.minimum_size_changed.connect(_o4533428a)

	_o4533428a()


	_o94eae22e.pressed.connect(ColosseumHub.ready_up.bind(self))

	for index in offers.get_child_count():
		if offers.get_child(index).name.begins_with("Offer"):
			(offers.get_child(index) as Button).pressed.connect(_o782244ce.bind(index))

	StateHub.colosseum.changed.connect(handle_state_changed)
	StateHub.colosseum.hub_shown_changed.connect(_o15d8e445)



func handle_state_changed() -> void :
	var state: ColosseumState = StateHub.colosseum



	if not state._o35459ac9():
		countdown_act = 0

		dismiss()

		return


	if int(state.run.act) != countdown_act:
		countdown_act = int(state.run.act)
		duration_ms = maxi(state._o0572a043(), 1)

	_o8d50969e(state)


func _o15d8e445() -> void :
	var state: ColosseumState = StateHub.colosseum


	if not state._o35459ac9():
		return

	_o8d50969e(state)





func _o8d50969e(state: ColosseumState) -> void :

	if state._oe74a7bdf:
		dismiss()

		return

	render(state)
	render_countdown()

	set_process(true)

	if not visible or fading_out:
		open()




func render(state: ColosseumState) -> void :
	var draft: Dictionary = state.draft

	title_label.text = tr("COLOSSEUM_DRAFT_TITLE") % [int(state.run.act) - 1]

	if draft.is_empty():
		details_label.text = tr("COLOSSEUM_DRAFT_NONE")
	elif state._o18f7ba0d():
		details_label.text = tr("COLOSSEUM_DRAFT_PICK")
	else:
		details_label.text = tr("COLOSSEUM_DRAFT_WAITING") % [str(draft.drafter_name)]

	var offered: Array = draft.get("offers", []) if state._o18f7ba0d() else []

	for index in offers.get_child_count():
		if not offers.get_child(index).name.begins_with("Offer"):
			continue

		var button: Button = offers.get_child(index) as Button

		button.visible = index < offered.size()

		if not button.visible:
			continue

		var offer: Dictionary = offered[index]

		button.text = tr("COLOSSEUM_OFFER") % [
			state._o5f4a4a0a(int(offer.modifier), int(offer.rank)), int(offer.peril), int(offer.laurels)
		]

	var reroll_price: int = int(state.hub.get("reroll_price", 0))


	_o12ef5649.visible = not offered.is_empty()
	_o12ef5649.text = tr("COLOSSEUM_HUB_REROLL_DETAIL") % [reroll_price]
	_o0a76edf5.visible = not offered.is_empty()
	_o0a76edf5.disabled = bool(state.hub.get("rerolled", false)) or int(state.hub.get("tokens", 0)) < reroll_price
	offers.visible = not offered.is_empty()

	ColosseumHub._od6dfb73e(_o94eae22e)



func _o4533428a() -> void :


	var padding: float = container.offset_top - container.offset_bottom

	frame.offset_bottom = frame.offset_top + container.get_combined_minimum_size().y + padding


func render_countdown() -> void :
	countdown.value = clampf(float(StateHub.colosseum._o0572a043()) / float(duration_ms), 0.0, 1.0)





func _o782244ce(index: int) -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.Draft, {
		"type_byte": Modules.Minigame.Colosseum, 
		"index_byte": index
	})


func handle_reroll_button() -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.Reroll, {
		"type_byte": Modules.Minigame.Colosseum, 
		"peril_boolean": true
	})


func handle_hub_button() -> void :
	StateHub.colosseum._o805e272b()





func _o18ba81da() -> bool:
	return true


func handle_cash_out_button() -> void :
	ask_confirmation(tr("COLOSSEUM_CASH_OUT_CONFIRM"), _o1dbbc48d, "COLOSSEUM_CASH_OUT", "CANCEL")


func _o1dbbc48d() -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.Leave, {
		"type_byte": Modules.Minigame.Colosseum
	})


func dismiss() -> void :
	retract_confirmation()

	set_process(false)

	if visible:
		close()


func _exit_tree() -> void :
	if StateHub.colosseum.changed.is_connected(handle_state_changed):
		StateHub.colosseum.changed.disconnect(handle_state_changed)

	if StateHub.colosseum.hub_shown_changed.is_connected(_o15d8e445):
		StateHub.colosseum.hub_shown_changed.disconnect(_o15d8e445)




func _notification(what: int) -> void :


	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready() and visible:
		render(StateHub.colosseum)





func _process(_delta: float) -> void :
	render_countdown()
