class_name GuildBank

extends Menu

















@onready var frame: NinePatchRect = $"Frame"


@onready var _oa5a0cce9: Label = $"Frame/Container/Header/Elements/Allowance"




@onready var tabs: HBoxContainer = $"Frame/Container/Content/Panes/Vault/Tabs"
@onready var grid: GridContainer = $"Frame/Container/Content/Panes/Vault/Body/Scroll/Content/Grid"
@onready var _ob1623c1c: Label = $"Frame/Container/Content/Panes/Vault/Body/Empty"




@onready var ledger_list: VBoxContainer = $"Frame/Container/Content/Panes/Ledger/Body/Scroll/List"
@onready var _o247f98d1: Label = $"Frame/Container/Content/Panes/Ledger/Body/Empty"
@onready var _o546de3ea: Label = $"Frame/Container/Content/Panes/Ledger/Navigation/Page"
@onready var _o938c4e01: TextureButton = $"Frame/Container/Content/Panes/Ledger/Navigation/Left"
@onready var _o84ca0ca2: TextureButton = $"Frame/Container/Content/Panes/Ledger/Navigation/Right"





@onready var _od373b6e1: Button = $"Frame/Container/Content/Actions/Deposit"
@onready var _o425cdf5d: Button = $"Frame/Container/Content/Actions/Withdraw"
@onready var _oe97cc920: Button = $"Frame/Container/Content/Actions/Move"
@onready var _ob54caa03: Button = $"Frame/Container/Content/Actions/Configure"




@onready var _ofde96ca5: MenuPopup = $"Bank Config Popup"
@onready var config_list: VBoxContainer = $"Bank Config Popup/Frame/Container/Content/Body/Ranks/Scroll/List"



@onready var _o2ae1b94d: MenuPopup = $"Deposit Popup"
@onready var _o56081efc: ScrollContainer = $"Deposit Popup/Frame/Container/Content/Body/Scroll"
@onready var _o19d2b0c1: GridContainer = $"Deposit Popup/Frame/Container/Content/Body/Scroll/List/Grid"
@onready var _o6b15f2be: PanelContainer = $"Deposit Popup/Frame/Container/Content/Body/Empty"



@onready var input_menu: AmountPopup = $"Input Menu"






var slot_element: PackedScene = preload("res://resources/slot_element.tscn")


var _oa0d3d0a8: PackedScene = preload("res://resources/guilds/guild_ledger_element.tscn")


var _o9fd7e8ee: PackedScene = preload("res://resources/guilds/guild_bank_rights_element.tscn")


var bank_tab: int = 0
var _o2ebe8c43: int = -1



var move_index: int = -1
var move_tab: int = 0



var ledger_page: int = 0
var _ob7534325: bool = false



var pending_operation: int = -1
var _od3ed8cd6: int = -1


var pending_allowance_rank: int = -1



var _of4232014: bool = false








const _o957cc89f: int = 42



const _o4f78826b: int = 20



const _o70b56275: int = 999






func _ready() -> void :

	focus_entry = tabs.get_child(0) as Control


	for _0 in range(tabs.get_child_count()):
		(tabs.get_child(_0) as Button).pressed.connect(_o43b62261.bind(_0))


	register_popups([_ofde96ca5, _o2ae1b94d, input_menu])



	input_menu.accepted.connect(_ob21387f7)
	input_menu.declined.connect(_o7d399904)

	_ofde96ca5.declined.connect(_o3ea39f00)

	StateHub.guild.changed.connect(render)





func close(_1 = null) -> void :
	if not visible:
		return

	for _2 in popups:
		_2.hide()

	super.close()



func open() -> void :
	super.open()

	_od2a21862()

	render()



func _od2a21862() -> void :
	if not StateHub.guild.in_guild:
		return

	Network.send(Packets.Guild, Opcodes.Guild.BankState)
	Network.send(Packets.Guild, Opcodes.Guild.BankConfig)

	_ofb7e3195()


func _ofb7e3195() -> void :
	Network.send(Packets.Guild, Opcodes.Guild.BankLedger, {
		"page_short" = ledger_page
	})



func build_slots() -> void :
	if _of4232014:
		return

	_of4232014 = true

	for _3 in range(_o957cc89f):
		var _4: SlotElement = slot_element.instantiate() as SlotElement

		_4.keep_name = true
		_4.index = _3

		grid.add_child(_4)

		_4.pressed.connect(handle_slot_pressed.bind(_3))

	for _5 in range(Modules._o9e538697.INVENTORY_SIZE):
		var _6: SlotElement = slot_element.instantiate() as SlotElement

		_6.keep_name = true
		_6.index = _5

		_o19d2b0c1.add_child(_6)

		_6.pressed.connect(_o577ca43f.bind(_5))




func render() -> void :
	if not visible:
		return

	build_slots()

	var _7: GuildState = StateHub.guild

	for _8 in range(tabs.get_child_count()):
		(tabs.get_child(_8) as Button).set_pressed_no_signal(_8 == bank_tab)

	var _9: Dictionary = _7.bank_tabs[bank_tab] if bank_tab < _7.bank_tabs.size() else {}
	var _10: Dictionary = _9.get("items", {})



	var _11: int = min(int(_9.get("slots", _o957cc89f)), grid.get_child_count())

	for _12 in range(grid.get_child_count()):
		var _13: SlotElement = grid.get_child(_12) as SlotElement

		_13.visible = _12 < _11

		if _10.has(_12):
			_13._o68835b94(_10[_12].key, _10[_12].count)
		else:
			_13._o68835b94()


		if _12 == _o2ebe8c43 or (_12 == move_index and bank_tab == move_tab):
			_13._ofa41f7ba()
		else:
			_13.unreserve()

	_ob1623c1c.visible = _10.is_empty()

	_of1508d18(_7)
	_o2eae3286(_7)


	UIManager._ocede837d(self)





func _of1508d18(_14: GuildState) -> void :
	var _15: Dictionary = _14.bank_rights(bank_tab)
	var _16: int = _14.bank_remaining(bank_tab)

	_od373b6e1.visible = _15.get("deposit", false)


	_o425cdf5d.visible = _15.get("withdraw", false) and _16 != 0


	_oe97cc920.visible = _15.get("deposit", false) and _15.get("withdraw", false)

	_ob54caa03.visible = _14._oddb622ac(Modules.GuildPermission.BankConfigure)\
	or _14.owner == Modules.USERNAME

	_oe97cc920.text = "G_B_MOVE_CANCEL" if move_index >= 0 else "MOVE"

	_oa5a0cce9.text = tr("G_B_ALLOWANCE_UNCAPPED") if _16 < 0\
	else tr("G_B_ALLOWANCE_REMAINING") % _16





func _o2eae3286(_17: GuildState) -> void :
	var _18: Array = _17.bank_ledger.get("rows", [])

	ledger_page = int(_17.bank_ledger.get("page", ledger_page))
	_ob7534325 = _18.size() >= _o4f78826b

	for _19 in ledger_list.get_children():
		ledger_list.remove_child(_19)
		_19.queue_free()

	for _20 in _18:
		var _21: GuildLedgerElement = _oa0d3d0a8.instantiate() as GuildLedgerElement

		ledger_list.add_child(_21)

		_21.update(_20)

	_o247f98d1.visible = _18.is_empty()

	_o546de3ea.text = str(ledger_page + 1)
	_o938c4e01.disabled = ledger_page == 0


	_o84ca0ca2.disabled = not _ob7534325





func _o43b62261(_22: int) -> void :
	bank_tab = _22
	_o2ebe8c43 = -1

	render()




func handle_slot_pressed(_23: int) -> void :
	if move_index >= 0:
		send_move(_23)
		return

	_o2ebe8c43 = -1 if _23 == _o2ebe8c43 else _23

	render()



func handle_deposit_pressed() -> void :
	render_deposit_picker()

	_o2ae1b94d.open()

	focus_overlay(_o2ae1b94d)



func render_deposit_picker() -> void :
	build_slots()

	var _24: Array[Dictionary] = StateHub.inventory.slots
	var _25: int = 0

	for _26 in range(_o19d2b0c1.get_child_count()):
		var _27: SlotElement = _o19d2b0c1.get_child(_26) as SlotElement

		var _28: String = _24[_26].get("key", "") if _26 < _24.size() else ""

		if _28 == "":
			_27._o68835b94()
			continue

		_25 += 1

		_27._o68835b94(_28, _24[_26].get("count", 1))


	_o6b15f2be.visible = _25 == 0
	_o56081efc.visible = _25 > 0

	UIManager._ocede837d(self)




func _o577ca43f(_29: int) -> void :
	var _30: Array[Dictionary] = StateHub.inventory.slots

	if _29 >= _30.size() or _30[_29].get("key", "") == "":
		return

	_o2ae1b94d.close()

	_oab443d6f(Modules.GuildBankOperation.Deposit, _29, int(_30[_29].get("count", 1)))


func handle_withdraw_pressed() -> void :
	var _31: Dictionary = selected_item()

	if _31.is_empty():
		return show_notification(tr("G_B_SELECT_FIRST"))

	_oab443d6f(Modules.GuildBankOperation.Withdraw, _o2ebe8c43, int(_31.count))



func handle_move_pressed() -> void :
	if move_index >= 0:
		move_index = -1

		return render()

	if selected_item().is_empty():
		return show_notification(tr("G_B_SELECT_FIRST"))

	move_index = _o2ebe8c43
	move_tab = bank_tab

	render()





func send_move(_32: int) -> void :
	var _33: Dictionary = _o0f91093d(move_tab, move_index)

	var _34: int = move_index

	move_index = -1
	_o2ebe8c43 = -1

	if _33.is_empty():
		return render()

	_o8c6d776a(Modules.GuildBankOperation.Move, move_tab, _34, bank_tab, _32, int(_33.count))

	render()







func _oab443d6f(_35: int, _36: int, _37: int) -> void :
	pending_operation = _35
	_od3ed8cd6 = _36
	pending_allowance_rank = -1

	input_menu.set_title("G_B_AMOUNT")
	input_menu.open()
	input_menu._of684e766(_37, 1)

	focus_overlay(input_menu)


	if Modules._o8fc0f70e or InputDeviceManager._ode4fd6e0():
		input_menu._ob3ba77c6()
	else:
		TextEntry.request(input_menu.input_field, "G_B_AMOUNT")


func _o7d399904() -> void :
	pending_operation = -1
	pending_allowance_rank = -1



func _ob21387f7() -> void :
	input_menu.close()

	var _38: String = Utils._ob31cb750(input_menu.input_field.text)

	if not _38.is_valid_int():
		return

	var _39: int = int(_38)

	if pending_allowance_rank >= 0:
		apply_allowance_amount(_39)
		return

	if _39 < 1 or pending_operation < 0:
		return



	_o8c6d776a(pending_operation, bank_tab, _od3ed8cd6, bank_tab, -1, _39)

	pending_operation = -1












func _o8c6d776a(_40: int, _41: int, _42: int, _43: int, _44: int, _45: int) -> void :
	Network.send(Packets.Guild, Opcodes.Guild.BankOp, {
		"operation_byte" = _40, 
		"tab_byte" = _41, 
		"index_short" = _42, 
		"toTab_byte" = _43, 
		"toIndex_short" = _44, 
		"count_int" = _45
	})





func _o0f91093d(_46: int, _47: int) -> Dictionary:
	var _48: Array = StateHub.guild.bank_tabs

	if _47 < 0 or _46 < 0 or _46 >= _48.size():
		return {}

	return _48[_46].get("items", {}).get(_47, {})


func selected_item() -> Dictionary:
	return _o0f91093d(bank_tab, _o2ebe8c43)


func handle_ledger_page_left() -> void :
	if ledger_page == 0:
		return

	ledger_page -= 1

	_ofb7e3195()



func handle_ledger_page_right() -> void :
	if not _ob7534325:
		return

	ledger_page += 1

	_ofb7e3195()



func handle_configure_pressed() -> void :
	render_config()

	_ofde96ca5.open()

	focus_overlay(_ofde96ca5)



func _o3ea39f00() -> void :
	pending_allowance_rank = -1


func render_config() -> void :
	var _49: GuildState = StateHub.guild
	var _50: Array = _49.bank_config.get("rights", [])

	var _51: bool = _49._oddb622ac(Modules.GuildPermission.BankConfigure)\
	or _49.owner == Modules.USERNAME

	_ofde96ca5.set_title(tr("G_B_CONFIGURE_TAB") % (bank_tab + 1))

	for _52 in config_list.get_children():
		config_list.remove_child(_52)
		_52.queue_free()

	for _53 in range(Modules.GuildRank.size()):
		var _54: GuildBankRightsElement = _o9fd7e8ee.instantiate() as GuildBankRightsElement

		config_list.add_child(_54)

		var _55: Dictionary = {}

		if _53 < _50.size() and bank_tab < _50[_53].size():
			_55 = _50[_53][bank_tab]

		_54.update(_53, _55, _49._o4a230be5(_53), _51)

		_54.rights_changed.connect(_o8f25699d)
		_54.allowance_pressed.connect(_o632ac8dc)

	UIManager._ocede837d(self)








func _o8f25699d(_56: int, _57: bool, _58: bool, _59: int) -> void :
	Network.send(Packets.Guild, Opcodes.Guild.BankConfig, {
		"rank_byte" = _56, 
		"tab_byte" = bank_tab, 
		"deposit_boolean" = _57, 
		"withdraw_boolean" = _58, 
		"allowance_int" = _59
	})




func _o632ac8dc(_60: int) -> void :
	pending_operation = -1
	pending_allowance_rank = _60

	input_menu.set_title("G_B_ALLOWANCE")
	input_menu.open()
	input_menu._of684e766(_o70b56275, 1)

	focus_overlay(input_menu)

	if Modules._o8fc0f70e or InputDeviceManager._ode4fd6e0():
		input_menu._ob3ba77c6()
	else:
		TextEntry.request(input_menu.input_field, "G_B_ALLOWANCE")




func apply_allowance_amount(_61: int) -> void :
	for _62 in config_list.get_children():
		var _63: GuildBankRightsElement = _62 as GuildBankRightsElement

		if _63.rank == pending_allowance_rank:
			_63._oa4f5ee2f(_61)
			break

	pending_allowance_rank = -1
