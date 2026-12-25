class_name Duel

extends Menu










@onready var stakes: ContainerNode = $"Frame/Container/Content/Stakes Pane/Container/Stakes Group/Stakes"
@onready var _o258281f7: ScrollContainer = $"Frame/Container/Content/Stakes Pane/Container/Stakes Group/Stakes/Scroll"
@onready var _o907d51fe: GridContainer = $"Frame/Container/Content/Stakes Pane/Container/Stakes Group/Stakes/Scroll/Grid"


@onready var other_stakes: ContainerNode = $"Frame/Container/Content/Stakes Pane/Container/Other Stakes Group/Other Stakes"
@onready var _o65637ffe: ScrollContainer = $"Frame/Container/Content/Stakes Pane/Container/Other Stakes Group/Other Stakes/Scroll"
@onready var _o4a5f6433: GridContainer = $"Frame/Container/Content/Stakes Pane/Container/Other Stakes Group/Other Stakes/Scroll/Grid"


@onready var _o0ca42f6f: Label = $"Frame/Container/Content/Stakes Pane/Container/Stakes Group/Username"
@onready var _o55cd88f6: Label = $"Frame/Container/Content/Stakes Pane/Container/Other Stakes Group/Username"


@onready var _o2b755fbe: VBoxContainer = $"Frame/Container/Content/Restrictions/Scroll/List/Rules Group/Body/List"
@onready var _ob944195b: VBoxContainer = $"Frame/Container/Content/Restrictions/Scroll/List/Equipment Group/Body/List"


@onready var status_message: Label = $"Frame/Container/Content/Stakes Pane/Status Message"


@onready var accept_button: Button = $"Frame/Container/Content/Stakes Pane/Accept"




@onready var frame: NinePatchRect = $"Frame"


@onready var confirmation: MenuPopup = $"Confirmation"


@onready var confirmation_stakes: ContainerNode = $"Confirmation/Frame/Container/Content/Columns/Stakes Pane/Container/Your Stake/Pane"
@onready var _o9220a8ed: ScrollContainer = $"Confirmation/Frame/Container/Content/Columns/Stakes Pane/Container/Your Stake/Pane/Scroll"
@onready var _obc099444: GridContainer = $"Confirmation/Frame/Container/Content/Columns/Stakes Pane/Container/Your Stake/Pane/Scroll/Grid"
@onready var confirmation_stakes_caption: Label = $"Confirmation/Frame/Container/Content/Columns/Stakes Pane/Container/Your Stake/Caption"


@onready var _o6add109c: ContainerNode = $"Confirmation/Frame/Container/Content/Columns/Stakes Pane/Container/Their Stake/Pane"
@onready var _o6fbf78d8: ScrollContainer = $"Confirmation/Frame/Container/Content/Columns/Stakes Pane/Container/Their Stake/Pane/Scroll"
@onready var _o41c1cf45: GridContainer = $"Confirmation/Frame/Container/Content/Columns/Stakes Pane/Container/Their Stake/Pane/Scroll/Grid"
@onready var _od08edb39: Label = $"Confirmation/Frame/Container/Content/Columns/Stakes Pane/Container/Their Stake/Caption"


@onready var _of08d99d8: VBoxContainer = $"Confirmation/Frame/Container/Content/Columns/Rules/Scroll/List/Rules Group/Body/List"
@onready var _o6e3f11f9: VBoxContainer = $"Confirmation/Frame/Container/Content/Columns/Rules/Scroll/List/Equipment Group/Body/List"



@onready var confirmation_status_message: Label = $"Confirmation/Frame/Container/Content/Columns/Stakes Pane/Status Message"



@onready var confirmation_buttons: PopupButtons = $"Confirmation/Frame/Container/Content/Buttons"


@onready var _o443824b1: Button = $"Confirmation/Frame/Container/Content/Buttons/Accept"


@onready var adrift_confirm: AdriftConfirm = $"Adrift Confirm"






var selected_index: int = -1



var built: bool = false


var inventory: ContainerNode



var rules: int = 0


var stage: int = Modules.DuelStage.None


var _o09ce09c7: String = ""



var opponent_name: String = ""




var fight_opponent_instance: String = ""


var checkmarks: Dictionary = {}



var _ob1d810d6: Dictionary = {}
var _oec4de120: Dictionary = {}






var stake_infos: Dictionary = {}



var accepted_once: bool = false


var changed_rules: Dictionary = {}


var own_stakes_changed: bool = false
var other_stakes_changed: bool = false


var _oef8ca60f: int = 0






const _oe0d098ca: float = 3.0


const _o5d9ebc70: Array[int] = [
	Modules.DuelRestriction.NoFood, Modules.DuelRestriction.NoPotions, Modules.DuelRestriction.NoDivinity, 
	Modules.DuelRestriction.NoMovement, Modules.DuelRestriction.NoAbilities
]


const _o47bf9e3e: Array[int] = [
	Modules.DuelRestriction.NoWeapon, Modules.DuelRestriction.NoShield, Modules.DuelRestriction.NoHelmet, 
	Modules.DuelRestriction.NoChestplate, Modules.DuelRestriction.NoLegplates, Modules.DuelRestriction.NoBoots, 
	Modules.DuelRestriction.NoCape, Modules.DuelRestriction.NoRing, Modules.DuelRestriction.NoPendant, 
	Modules.DuelRestriction.NoArrows
]


const _o56bd22f3: String = "#00ff00"
const _o758bd206: String = "#ff0000"
const _oab9e89f7: String = "#ffff00"


const _o1cd51f87: Color = Color(1, 1, 0, 1)



const _of22667a0: Color = Color(1, 1, 1, 1)






signal chatbox_request



signal profile_requested(target: String)


signal result_announced(message: String, colour: String)






func _ready() -> void :
	supports_amount_buttons = true


	stakes._o70458e84 = false
	other_stakes._o70458e84 = false


	stakes._o16feef2a = true
	other_stakes._o16feef2a = true

	stakes.grid = _o907d51fe
	stakes.scroll = _o258281f7

	other_stakes.grid = _o4a5f6433
	other_stakes.scroll = _o65637ffe


	stakes.pressed.connect(_o037702b2)


	confirmation_stakes._o70458e84 = false
	_o6add109c._o70458e84 = false

	confirmation_stakes._o16feef2a = true
	_o6add109c._o16feef2a = true

	confirmation_stakes.grid = _obc099444
	confirmation_stakes.scroll = _o9220a8ed

	_o6add109c.grid = _o41c1cf45
	_o6add109c.scroll = _o6fbf78d8

	_o05094cf1(_o2b755fbe, _o5d9ebc70)
	_o05094cf1(_ob944195b, _o47bf9e3e)

	_oa86c3be7(_of08d99d8, _o5d9ebc70)
	_oa86c3be7(_o6e3f11f9, _o47bf9e3e)

	_o10176549()


	register_popups([confirmation, adrift_confirm])


	_o068b0d11[adrift_confirm] = adrift_confirm.buttons.decline_button





func _o10176549() -> void :
	confirmation_buttons._o1c05e338("misc:DUEL_CONFIRM", "CANCEL")

	confirmation.accepted.connect(handle_accept)
	confirmation.declined.connect(_obedb136b)


	_o068b0d11[confirmation] = _o443824b1





func _o05094cf1(list: VBoxContainer, row_rules: Array[int]) -> void :
	for index in row_rules.size():
		var checkmark: Checkmark = list.get_child(index).get_node("Checkmark") as Checkmark

		checkmarks[row_rules[index]] = checkmark
		checkmark.toggled.connect(_oe5250864.bind(row_rules[index]))









func _oa86c3be7(list: VBoxContainer, row_rules: Array[int]) -> void :
	for index in row_rules.size():
		var row: HBoxContainer = list.get_child(index) as HBoxContainer
		var checkmark: Checkmark = row.get_node("Checkmark") as Checkmark
		var label: Label = row.get_node("Label") as Label


		checkmark.disabled = true

		_ob1d810d6[row_rules[index]] = checkmark
		_oec4de120[row_rules[index]] = label



func build_slots() -> void :
	if built:
		return

	built = true


	for i in range(Modules._o9e538697.INVENTORY_SIZE):
		stakes._o74ba09fb()
		other_stakes._o74ba09fb(true, false, 1, true)


		confirmation_stakes._o74ba09fb(true, false, 1, true)
		_o6add109c._o74ba09fb(true, false, 1, true)


func display(other_player_instance: String, other_player_username: String) -> void :

	build_slots()


	_o97192fdc()

	_o09ce09c7 = other_player_instance
	opponent_name = other_player_username


	_o0ca42f6f.text = Utils._o0ebc417a(Modules.DISPLAY_NAME)

	_o55cd88f6.text = Utils._o0ebc417a(other_player_username)


	set_status_message()


	_o6c9db874()

	_o5ee0127f(Modules.DuelStage.FirstScreen)

	_o4380c9f5()


	_o6858a14f()


	super.open()



func close(with_packet: Variant = true) -> void :
	super.close()


	if with_packet:
		Network.send(Packets.Duel, Opcodes.Duel.Close)

	_o97192fdc()

	_oca8f597a()


	_o6c9db874()


	stage = Modules.DuelStage.None
	_o09ce09c7 = ""
	opponent_name = ""
	_oef8ca60f += 1



func _o97192fdc() -> void :
	if inventory:
		inventory._oecb4c6db()

	selected_index = -1

	stake_infos.clear()

	stakes.clear()
	other_stakes.clear()

	confirmation_stakes.clear()
	_o6add109c.clear()




func add_item(info: Dictionary) -> void :

	set_status_message()


	_o6858a14f()


	var container: ContainerNode = stakes if info.instance == Modules.INSTANCE else other_stakes


	info["inventory_index"] = selected_index


	_o580aadd6(info)


	_o4f0dd470(info.instance)


	container.set_slot(info)


	_o3338c41d(container, info)


	refresh_reservations()


	_oca8f597a()









func _o3338c41d(container: ContainerNode, info: Dictionary) -> void :
	var stamp: String = Utils._o57b55461(info.get("trophy", {}))

	if stamp.is_empty():
		return

	var slot: SlotElement = container._o7d86b3e3(container.container_type, int(info.index))

	if not slot:
		return


	var label: String = slot.text.strip_edges()

	if not label.is_empty():
		label += "\n\n"

	slot.slot_container.set_text(label + stamp)


func remove_item(instance: String, index: int) -> void :

	set_status_message()


	_o6858a14f()


	var container: ContainerNode = stakes if instance == Modules.INSTANCE else other_stakes


	_o8407737a(instance, index)


	_o4f0dd470(instance)


	container.set_slot({
		"index" = index
	})


	refresh_reservations()


	_oca8f597a()







@warning_ignore("unused_parameter")
func handle_select(index: int, count: int = 1) -> void :

	selected_index = index


func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory


func set_status_message(message: String = "") -> void :
	status_message.text = message




func _oaf85054d(message: String = "") -> void :
	confirmation_status_message.text = message






func _o580aadd6(info: Dictionary) -> void :

	if not info.instance in stake_infos:
		stake_infos[info.instance] = {}

	stake_infos[info.instance][int(info.index)] = info





func _o8407737a(instance: String, index: int) -> void :

	if instance in stake_infos:
		stake_infos[instance].erase(index)




func _o4f0dd470(instance: String) -> void :

	if not accepted_once:
		return


	if instance == Modules.INSTANCE:
		own_stakes_changed = true
	else:
		other_stakes_changed = true







func record_changed_rules(agreed: int) -> void :

	if not accepted_once:
		return

	for restriction in checkmarks:
		var bit: int = 1 << restriction


		if (agreed & bit) != (rules & bit):
			changed_rules[restriction] = true




func _o6c9db874() -> void :
	accepted_once = false
	own_stakes_changed = false
	other_stakes_changed = false

	changed_rules.clear()



func _oe059d3c0() -> void :

	for restriction in _oec4de120:
		var label: Label = _oec4de120[restriction]

		label.add_theme_color_override("font_color", _o1cd51f87 if restriction in changed_rules else _of22667a0)


	confirmation_stakes_caption.add_theme_color_override("font_color", _o1cd51f87 if own_stakes_changed else _of22667a0)
	_od08edb39.add_theme_color_override("font_color", _o1cd51f87 if other_stakes_changed else _of22667a0)


func _o5ee0127f(new_stage: int) -> void :
	stage = new_stage


	Modules._oa9bec664 = stage == Modules.DuelStage.InProgress

	_of2a23f1d()

	match stage:
		Modules.DuelStage.FirstScreen:
			set_rules_enabled(true)
			accept_button.text = tr("misc:DUEL_ACCEPT_RULES")


			_oca8f597a()

		Modules.DuelStage.SecondScreen:

			set_rules_enabled(false)
			accept_button.text = tr("misc:DUEL_CONFIRM")

			show_confirmation()

		Modules.DuelStage.InProgress:

			fight_opponent_instance = _o09ce09c7


			close(false)



func _o6feb1c42() -> void :
	fight_opponent_instance = ""








func _o5c8d8ee2(agreed: int) -> void :

	record_changed_rules(agreed)

	rules = agreed


	set_status_message()


	_o6858a14f()

	for restriction in checkmarks:
		var checkmark: Checkmark = checkmarks[restriction]

		checkmark.set_pressed_no_signal((rules & (1 << restriction)) != 0)


		checkmark.refresh_texture()


	_oca8f597a()

	_of2a23f1d()






func _of2a23f1d() -> void :
	Modules._o55012eb6 = Modules._oa9bec664 and (rules & (1 << Modules.DuelRestriction.NoMovement)) != 0


func _o4380c9f5() -> void :
	rules = 0

	_of2a23f1d()

	for checkmark in checkmarks.values():
		checkmark.set_pressed_no_signal(false)
		checkmark.refresh_texture()


func show_confirmation() -> void :

	confirmation_stakes_caption.text = Utils._o0ebc417a(Modules.DISPLAY_NAME)
	_od08edb39.text = Utils._o0ebc417a(opponent_name)

	_oc51232d1()
	_o3c4c8a7d()

	_oe059d3c0()


	_oaf85054d()

	confirmation.open()

	focus_overlay(confirmation)


func _oca8f597a() -> void :
	confirmation.close()


	adrift_confirm.close()




func _obedb136b() -> void :
	close()








func _o18ba81da() -> bool:

	if adrift_confirm.visible:
		adrift_confirm.close()

		return true


	if confirmation.visible:
		close()

		return true

	return super._o18ba81da()





func _oc51232d1() -> void :
	confirmation_stakes.clear()
	_o6add109c.clear()

	for instance in stake_infos:

		var container: ContainerNode = confirmation_stakes if instance == Modules.INSTANCE else _o6add109c

		for index in stake_infos[instance]:
			var info: Dictionary = stake_infos[instance][index]

			container.set_slot(info)


			_o3338c41d(container, info)


func _o3c4c8a7d() -> void :
	for restriction in _ob1d810d6:
		var checkmark: Checkmark = _ob1d810d6[restriction]

		checkmark.set_pressed_no_signal((rules & (1 << restriction)) != 0)


		checkmark.refresh_texture()


func set_rules_enabled(enabled: bool) -> void :
	for checkmark in checkmarks.values():
		checkmark.disabled = not enabled


func _ob80d8660(index: int, count: int = 1) -> void :

	if stage == Modules.DuelStage.SecondScreen:
		set_status_message(tr("misc:DUEL_LOCKED_CONFIRMATION"))
		return

	var slot: SlotElement = inventory.grid.get_child(index) as SlotElement


	if not slot or slot.is_empty() or slot.is_locked():
		return


	selected_index = index


	Network.send(Packets.Duel, Opcodes.Duel.Add, {
		"index_short" = index, 
		"count_int" = count
	})


@warning_ignore("unused_parameter")
func _o037702b2(container_type: Modules.ContainerType, index: int) -> void :

	if stage == Modules.DuelStage.SecondScreen:
		set_status_message(tr("misc:DUEL_LOCKED_CONFIRMATION"))
		return


	Network.send(Packets.Duel, Opcodes.Duel.Remove, {
		"index_short" = index
	})





func handle_accept() -> void :
	var accept: Callable = Network.send.bind(Packets.Duel, Opcodes.Duel.Accept)


	if stage != Modules.DuelStage.SecondScreen:
		accept.call()

		return

	adrift_confirm._o13be6234(accept)



func _oca2c9af9(instance: String) -> void :
	var is_self: bool = instance == Modules.INSTANCE
	var message: String = ""

	if stage == Modules.DuelStage.SecondScreen:
		message = tr("misc:CONFIRMED_DUEL") if is_self else tr("misc:CONFIRMED_DUEL_OTHER")
	else:
		message = tr("misc:ACCEPTED_DUEL") if is_self else tr("misc:ACCEPTED_DUEL_OTHER")

	set_status_message(message)


	_oaf85054d(message)


	if is_self:
		accepted_once = true


func _oe5250864(toggled_on: bool, restriction: int) -> void :
	Network.send(Packets.Duel, Opcodes.Duel.Restriction, {
		"type_byte" = restriction, 
		"enabled_byte" = 1 if toggled_on else 0
	})



func _o73b996e0(result_stage: int, versus_name: String) -> void :
	var outcome: String = tr("misc:DUEL_RESULT_DRAW")
	var colour: String = _oab9e89f7

	match result_stage:
		Modules.DuelStage.Win:
			outcome = tr("misc:DUEL_RESULT_WIN")
			colour = _o56bd22f3

		Modules.DuelStage.Lose:
			outcome = tr("misc:DUEL_RESULT_LOSE")
			colour = _o758bd206


	result_announced.emit(outcome % [versus_name], colour)




func refresh_reservations() -> void :
	if not inventory:
		return

	inventory._oecb4c6db()

	var staked: Dictionary = {}

	for child in stakes.grid.get_children():
		if child.is_empty() or child.inventory_index < 0:
			continue

		staked[child.inventory_index] = staked.get(child.inventory_index, 0) + child.count


	for index in staked:
		inventory._o8885adf3(index, staked[index])



func _o6858a14f() -> void :
	accept_button.disabled = true


	_oef8ca60f += 1


	get_tree().create_timer(_oe0d098ca).timeout.connect(
		_ofa1f55b8.bind(_oef8ca60f), CONNECT_ONE_SHOT)




func _ofa1f55b8(ticket: int) -> void :

	if ticket != _oef8ca60f or stage == Modules.DuelStage.None:
		return

	accept_button.disabled = false


func handle_chatbox_request_pressed() -> void :
	chatbox_request.emit()



func handle_profile_pressed() -> void :

	if opponent_name.is_empty():
		return

	profile_requested.emit(opponent_name)
