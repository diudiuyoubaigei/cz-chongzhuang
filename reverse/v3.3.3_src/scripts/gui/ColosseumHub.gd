class_name ColosseumHub

extends Menu





















@onready var rail: VBoxContainer = $"Frame/Container/Body/Panels/Sections/Scroll/Grid"


@onready var _o33333d05: Control = $"Frame/Container/Body/Panels/Pane/Boons Page"
@onready var _o717f0015: Control = $"Frame/Container/Body/Panels/Pane/Levels Page"
@onready var _o5b97b4b5: Control = $"Frame/Container/Body/Panels/Pane/Vendors Page"
@onready var _o784c8f3c: Control = $"Frame/Container/Body/Panels/Pane/Party Page"


@onready var offers: VBoxContainer = $"Frame/Container/Body/Panels/Pane/Boons Page/Scroll/Content/Offer Group/Body/List"
@onready var _o5608fda8: Label = $"Frame/Container/Body/Panels/Pane/Boons Page/Scroll/Content/Offer Group/Body/List/Taken"


@onready var _o12ef5649: Label = $"Frame/Container/Body/Panels/Pane/Boons Page/Scroll/Content/Reroll Row/Detail"
@onready var _o0a76edf5: Button = $"Frame/Container/Body/Panels/Pane/Boons Page/Scroll/Content/Reroll Row/Reroll"


@onready var _o02b6be64: Label = $"Frame/Container/Body/Panels/Pane/Boons Page/Scroll/Content/Held Group/Body/List/Boons"


@onready var _o21299ad0: Label = $"Frame/Container/Body/Panels/Pane/Levels Page/Scroll/Content/Points/Label"
@onready var _of1e857dd: VBoxContainer = $"Frame/Container/Body/Panels/Pane/Levels Page/Scroll/Content/Levels Group/Body/List"


@onready var _ofbf409dc: Label = $"Frame/Container/Body/Panels/Pane/Levels Page/Scroll/Content/Priest Row/Detail"
@onready var _o3e5f2816: Button = $"Frame/Container/Body/Panels/Pane/Levels Page/Scroll/Content/Priest Row/Buy"


@onready var _o64e5896b: VBoxContainer = $"Frame/Container/Body/Panels/Pane/Vendors Page/Scroll/Content/Alchemist Group/Body/List"
@onready var _oe198ee54: VBoxContainer = $"Frame/Container/Body/Panels/Pane/Vendors Page/Scroll/Content/General Group/Body/List"


@onready var status_label: Label = $"Frame/Container/Body/Footer/Elements/Status"


@onready var _o94eae22e: Button = $"Frame/Container/Body/Footer/Elements/Ready"


@onready var _o1bcd92a0: Button = $"Frame/Container/Body/Panels/Pane/Party Page/Scroll/Content/Actions/Revive"






var page: int = PAGE_BOONS


var opened_for_act: int = 0


var _o076e21ae: float = 0.0






const PAGE_BOONS: int = 0
const _o97657775: int = 1
const _oe6a8b575: int = 2
const _ofd34e222: int = 3


const _o7055bc54: Array[int] = [
	Modules.Skills.Health, Modules.Skills.Accuracy, Modules.Skills.Strength, Modules.Skills.Defense, 
	Modules.Skills.Divinity, Modules.Skills.Archery, Modules.Skills.Magic
]


const RARITY_COLOURS: Array[Color] = [
	Color(1, 1, 1, 1), Color(0.55, 0.75, 1, 1), Color(1, 0.65, 0.3, 1), Color(1, 0.85, 0.35, 1)
]


const _of5ae3763: String = "Hint"


const _o52441d6f: String = "+"


const _ocae58bab: float = 0.5






func _ready() -> void :
	set_process(false)

	for _0 in rail.get_child_count():
		(rail.get_child(_0) as Button).pressed.connect(select_page.bind(_0))

	for _1 in offers.get_child_count():
		var _2: Node = offers.get_child(_1)

		if _2.has_node("Content/Row/Take"):
			(_2.get_node("Content/Row/Take") as Button).pressed.connect(_of05e1c4e.bind(_1))

	for _3 in _o7055bc54.size():
		var _4: Node = _of1e857dd.get_child(_3)
		var _5: Button = _4.get_node("Raise") as Button
		var _6: String = StateHub.colosseum._obfdf3e85(_o7055bc54[_3])

		_5.pressed.connect(_o0e89558b.bind(_o7055bc54[_3]))



		Tooltip.attach(_4.get_node("Label") as Label, _of5ae3763).set_text(_6)
		Tooltip.attach(_5, _of5ae3763).set_text(_6)

	for _7 in _o64e5896b.get_child_count():
		(_o64e5896b.get_child(_7).get_node("Buy") as Button).pressed.connect(handle_buy.bind(Modules.ColosseumShop.Alchemist, _7))

	for _8 in _oe198ee54.get_child_count():
		(_oe198ee54.get_child(_8).get_node("Buy") as Button).pressed.connect(handle_buy.bind(Modules.ColosseumShop.General, _8))

	StateHub.colosseum.changed.connect(handle_state_changed)
	StateHub.colosseum.hub_requested.connect(_o30168507)

	visibility_changed.connect(handle_visibility_changed)



func handle_visibility_changed() -> void :
	StateHub.colosseum._o42500e34(visible)


func _o30168507() -> void :
	if StateHub.colosseum._o35459ac9() and ( not visible or fading_out):
		open()


func open() -> void :
	super.open()

	select_page(page)


func handle_close() -> void :
	close()




func select_page(_9: int) -> void :
	page = _9

	for _10 in rail.get_child_count():
		(rail.get_child(_10) as Button).set_pressed_no_signal(_10 == _9)

	_o33333d05.visible = _9 == PAGE_BOONS
	_o717f0015.visible = _9 == _o97657775
	_o5b97b4b5.visible = _9 == _oe6a8b575
	_o784c8f3c.visible = _9 == _ofd34e222

	render_page()



func handle_state_changed() -> void :
	var _11: ColosseumState = StateHub.colosseum

	if not _11._o35459ac9():
		opened_for_act = 0


		retract_confirmation()

		set_process(false)

		if visible:
			close()

		return



	if int(_11.run.act) != opened_for_act:
		opened_for_act = int(_11.run.act)
		page = PAGE_BOONS

	set_process(true)

	if visible:
		render_page()


func render_page() -> void :
	if not StateHub.colosseum._o35459ac9():
		return

	_o33665ccc()

	match page:
		PAGE_BOONS:
			render_boons()
		_o97657775:
			render_levels()
		_oe6a8b575:
			render_vendors()
		_ofd34e222:
			render_party()


func render_boons() -> void :
	var _12: ColosseumState = StateHub.colosseum
	var _13: Dictionary = _12.hub
	var _14: Array = _13.offer

	for _15 in offers.get_child_count():
		var _16: Node = offers.get_child(_15)

		if not _16.has_node("Content/Row/Take"):
			continue

		_16.visible = _15 < _14.size()

		if not _16.visible:
			continue

		var _17: Dictionary = _14[_15]
		var _18: Label = _16.get_node("Content/Name") as Label

		_18.text = tr(_12._o6a568388(int(_17.boon)))
		_18.modulate = RARITY_COLOURS[clampi(int(_17.rarity), 0, RARITY_COLOURS.size() - 1)]
		(_16.get_node("Content/Description") as Label).text = tr(_12._o6a568388(int(_17.boon)) + "_DESC")
		(_16.get_node("Content/Row/Detail") as Label).text = _oaf81cb9c(_12, _17)

	_o5608fda8.visible = _14.is_empty()

	_o12ef5649.text = tr("COLOSSEUM_HUB_REROLL_DETAIL") % [int(_13.reroll_price)]
	_o0a76edf5.disabled = _13.rerolled or _14.is_empty() or int(_13.tokens) < int(_13.reroll_price)

	var _19: Array[String] = []

	for _20 in _12.run.boons:
		_19.append(tr(_12._o6a568388(int(_20))))

	_o02b6be64.text = ", ".join(_19) if not _19.is_empty() else tr("COLOSSEUM_HUB_NO_BOONS")







func _oaf81cb9c(_21: ColosseumState, _22: Dictionary) -> String:
	var _23: String = tr(_21._obf72e9e1(int(_22.rarity)))

	if int(_22.tokens) > 0:
		return tr("COLOSSEUM_HUB_OFFER_BOUNTY") % [_23, int(_22.tokens)]

	if int(_22.peril) > 0:
		return tr("COLOSSEUM_HUB_OFFER_CURSED") % [_23, int(_22.peril), int(_22.laurels)]

	return tr("COLOSSEUM_HUB_OFFER_DETAIL") % [_23, int(_22.laurels)]


func render_levels() -> void :
	var _24: Dictionary = StateHub.colosseum.hub
	var _25: int = int(_24.points)

	_o21299ad0.text = tr("COLOSSEUM_HUB_POINTS") % [_25]

	var _26: int = int(_24.get("point_levels", 0))


	var _27: String = tr("COLOSSEUM_HUB_RAISE") % [_26] if _26 > 0 else _o52441d6f

	for _28 in _o7055bc54.size():
		var _29: int = _o7055bc54[_28]
		var _30: Node = _of1e857dd.get_child(_28)

		_30.visible = _24.levels.has(_29)

		if not _30.visible:
			continue

		(_30.get_node("Label") as Label).text = Utils._o830c29c2(_29)
		(_30.get_node("Value") as Label).text = str(int(_24.levels[_29]))

		var _31: Button = _30.get_node("Raise") as Button

		_31.visible = _29 in _24.axes
		_31.disabled = _25 <= 0
		_31.text = _27

	var _32: int = int(_24.point_price)

	_ofbf409dc.text = tr("COLOSSEUM_HUB_PRIEST_DETAIL") % [_32]
	_o3e5f2816.disabled = _32 <= 0 or int(_24.tokens) < _32


func render_vendors() -> void :
	var _33: ColosseumState = StateHub.colosseum
	var _34: Dictionary = _33.hub

	for _35 in _o64e5896b.get_child_count():
		var _36: Node = _o64e5896b.get_child(_35)

		_36.visible = _35 < _34.alchemist.size()

		if not _36.visible:
			continue

		var _37: Dictionary = _34.alchemist[_35]

		(_36.get_node("Text/Name") as Label).text = tr(_33._obd1c7996(str(_37.key)))
		(_36.get_node("Text/Detail") as Label).text = tr("COLOSSEUM_HUB_BREW_DETAIL") % [tr(_33._obd1c7996(str(_37.key)) + "_DESC"), int(_37.waves)]

		_odf0bf6c8(_36, int(_37.price), int(_34.tokens))

	for _38 in _oe198ee54.get_child_count():
		var _39: Node = _oe198ee54.get_child(_38)

		_39.visible = _38 < _34.general.size()

		if not _39.visible:
			continue

		var _40: Dictionary = _34.general[_38]

		(_39.get_node("Text/Name") as Label).text = tr(_33._obd1c7996(str(_40.key)))
		(_39.get_node("Text/Detail") as Label).text = tr("COLOSSEUM_HUB_WARE_DETAIL") % [tr(_33._obd1c7996(str(_40.key)) + "_DESC"), int(_40.count)]

		_odf0bf6c8(_39, int(_40.price), int(_34.tokens))






func _odf0bf6c8(_41: Node, _42: int, _43: int) -> void :
	(_41.get_node("Price") as Label).text = tr("COLOSSEUM_HUB_PRICE") % [_42]
	(_41.get_node("Buy") as Button).disabled = _43 < _42


func _o33665ccc() -> void :
	render_status()
	_od6dfb73e(_o94eae22e)





static func _od6dfb73e(_44: Button) -> void :
	var _45: bool = bool(StateHub.colosseum.hub.get("ready", false))

	_44.disabled = _45
	_44.text = "COLOSSEUM_HUB_READIED" if _45 else "COLOSSEUM_HUB_READY"


func render_party() -> void :
	var _46: Dictionary = StateHub.colosseum.hub

	_o1bcd92a0.visible = _46.fallen
	_o1bcd92a0.text = tr("COLOSSEUM_HUB_REVIVE") % [int(_46.revive_price)]
	_o1bcd92a0.disabled = int(_46.tokens) < int(_46.revive_price)


func render_status() -> void :
	var _47: Dictionary = StateHub.colosseum.hub
	var _48: int = int(ceil(StateHub.colosseum._o0572a043() / 1000.0))

	status_label.text = tr("COLOSSEUM_HUB_STATUS") % [
		Utils._of3bb28bf(_48 * 1000), int(_47.tokens), int(_47.ready_count), int(_47.alive_count)
	]




func _of05e1c4e(_49: int) -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.Boon, {
		"type_byte": Modules.Minigame.Colosseum, 
		"index_byte": _49
	})


func handle_reroll() -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.Reroll, {
		"type_byte": Modules.Minigame.Colosseum, 
		"peril_boolean": false
	})




func _o0e89558b(_50: int) -> void :
	send_level_up(_50)




static func send_level_up(_51: int) -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.LevelUp, {
		"type_byte": Modules.Minigame.Colosseum, 
		"skill_byte": _51
	})


func handle_priest() -> void :
	handle_buy(Modules.ColosseumShop.Priest, 0)





func handle_buy(_52: int, _53: int) -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.Shop, {
		"type_byte": Modules.Minigame.Colosseum, 
		"shop_byte": _52, 
		"index_byte": _53
	})


func handle_ready() -> void :
	ready_up(self)






static func ready_up(_54: Menu) -> void :
	var _55: String = _o236eed8f(StateHub.colosseum)


	if _55.is_empty():
		send_ready()

		return

	_54.ask_confirmation(_54.tr(_55), ColosseumHub.send_ready, "COLOSSEUM_HUB_READY", "CANCEL")




static func _o236eed8f(_56: ColosseumState) -> String:
	var _57: bool = not _56.hub.get("offer", []).is_empty()
	var _58: bool = _56._o01b4038a()


	if _57 and _58:
		return "COLOSSEUM_READY_CONFIRM_BOTH"


	if _58:
		return "COLOSSEUM_READY_CONFIRM_MODIFIER"


	if _57:
		return "COLOSSEUM_READY_CONFIRM"

	return ""


static func send_ready() -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.Ready, {
		"type_byte": Modules.Minigame.Colosseum
	})


func handle_revive() -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.Revive, {
		"type_byte": Modules.Minigame.Colosseum
	})


func handle_cash_out() -> void :
	ask_confirmation(tr("COLOSSEUM_CASH_OUT_CONFIRM"), _o1dbbc48d, "COLOSSEUM_CASH_OUT", "CANCEL")


func _o1dbbc48d() -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.Leave, {
		"type_byte": Modules.Minigame.Colosseum
	})


func _exit_tree() -> void :
	if StateHub.colosseum.changed.is_connected(handle_state_changed):
		StateHub.colosseum.changed.disconnect(handle_state_changed)

	if StateHub.colosseum.hub_requested.is_connected(_o30168507):
		StateHub.colosseum.hub_requested.disconnect(_o30168507)


	StateHub.colosseum._o42500e34(false)





func _notification(_59: int) -> void :


	if _59 == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready() and visible:
		render_page()




func _process(_60: float) -> void :
	if not visible:
		return

	_o076e21ae += _60

	if _o076e21ae < _ocae58bab:
		return

	_o076e21ae = 0.0

	render_status()
