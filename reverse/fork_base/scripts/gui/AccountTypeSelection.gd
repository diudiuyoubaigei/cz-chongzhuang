class_name AccountTypeSelection

extends ListInterface














@onready var frame: NinePatchRect = $"Frame"


@onready var title_label: Label = $"Frame/Container/Content/Container/Info/Scroll/Margin/List/Title"


@onready var checkmarks: Control = $"Frame/Container/Content/Container/Info/Scroll/Margin/List/Checkmarks"


@onready var confirmation: MenuPopup = $"Confirmation Popup"


@onready var confirmation_info_label: Label = $"Confirmation Popup/Frame/Container/Content/Body/Info/Label"



@onready var confirmation_buttons: PopupButtons = $"Confirmation Popup/Frame/Container/Content/Body/Buttons"






var selected_account_type: Modules.AccountType = Modules.AccountType.Normal


var checkmark_yes: Texture2D = preload("res://images/interface/checkmarks/checkmark_yes.png")
var checkmark_no: Texture2D = preload("res://images/interface/checkmarks/checkmark_no.png")






const _o830c704d: Dictionary = {
	Modules.AccountType.Normal: "ACCOUNT_CONFIRM_NORMAL", 
	Modules.AccountType.Ironman: "ACCOUNT_CONFIRM_IRONMAN", 
	Modules.AccountType.HardcoreIronman: "ACCOUNT_CONFIRM_HARDCORE_IRONMAN", 
	Modules.AccountType.UltimateIronman: "ACCOUNT_CONFIRM_ULTIMATE_IRONMAN", 
	Modules.AccountType.PacifistIronman: "ACCOUNT_CONFIRM_PACIFIST_IRONMAN", 
	Modules.AccountType.UltimatePacifistIronman: "ACCOUNT_CONFIRM_ULTIMATE_PACIFIST_IRONMAN", 
	Modules.AccountType.HardcoreUltimateIronman: "ACCOUNT_CONFIRM_HARDCORE_ULTIMATE_IRONMAN", 
	Modules.AccountType.HardcorePacifistIronman: "ACCOUNT_CONFIRM_HARDCORE_PACIFIST_IRONMAN", 
	Modules.AccountType.HardcoreUltimatePacifistIronman: "ACCOUNT_CONFIRM_HARDCORE_ULTIMATE_PACIFIST_IRONMAN"
}







func _ready() -> void :
	list_container = $"Frame/Container/Content/Container/Selection/Frame/Scroll/List"
	row_scene = preload("res://resources/account_selection_element.tscn")

	super._ready()


	register_popups([confirmation])

	confirmation.set_title("ACCOUNT_TYPE")
	confirmation_buttons._o1c05e338("CONFIRM", "CANCEL")
	confirmation.accepted.connect(_o5d353e9a)

	var _0: Array = []

	for _1 in Modules.AccountType:
		var _2 = Modules.AccountType[_1]


		if _2 == Modules.AccountType.GroupIronman or _2 == Modules.AccountType.HardcoreGroupIronman:
			continue

		_0.append({"key": str(_2), "type": _2})

	set_items(_0)
	handle_selection(Modules.AccountType.Normal)



func populate_row(_3: Node, _4: Dictionary) -> void :
	(_3 as AccountSelectionElement).update(_4.type)


func _o4ad0108a(_5: String) -> void :
	handle_selection(int(_5) as Modules.AccountType)


func handle_selection(_6: Modules.AccountType) -> void :
	selected_account_type = _6

	_oa60c747b()
	_o390471c6()
	_of426bc4e()






func _oa60c747b() -> void :
	for _7 in rows_by_key:
		var _8: Button = rows_by_key[_7] as Button

		if _8 != null:
			_8.set_pressed_no_signal(int(_7) == selected_account_type)


func _o390471c6() -> void :
	match selected_account_type:
		Modules.AccountType.Normal:
			title_label.text = tr("ACCOUNT_NORMAL_TITLE")
		Modules.AccountType.Ironman:
			title_label.text = tr("ACCOUNT_IRONMAN_TITLE")
		Modules.AccountType.HardcoreIronman:
			title_label.text = tr("ACCOUNT_HARDCORE_IRONMAN_TITLE")
		Modules.AccountType.UltimateIronman:
			title_label.text = tr("ACCOUNT_ULTIMATE_IRONMAN_TITLE")
		Modules.AccountType.PacifistIronman:
			title_label.text = tr("ACCOUNT_PACIFIST_IRONMAN_TITLE")
		Modules.AccountType.UltimatePacifistIronman:
			title_label.text = tr("ACCOUNT_ULTIMATE_PACIFIST_IRONMAN_TITLE")
		Modules.AccountType.GroupIronman:
			title_label.text = tr("ACCOUNT_GROUP_IRONMAN_TITLE")
		Modules.AccountType.HardcoreUltimateIronman:
			title_label.text = tr("ACCOUNT_HARDCORE_ULTIMATE_IRONMAN_TITLE")
		Modules.AccountType.HardcorePacifistIronman:
			title_label.text = tr("ACCOUNT_HARDCORE_PACIFIST_IRONMAN_TITLE")
		Modules.AccountType.HardcoreUltimatePacifistIronman:
			title_label.text = tr("ACCOUNT_HARDCORE_ULTIMATE_PACIFIST_IRONMAN_TITLE")
		Modules.AccountType.HardcoreGroupIronman:
			title_label.text = tr("ACCOUNT_HARDCORE_GROUP_IRONMAN_TITLE")


func _of426bc4e() -> void :
	match selected_account_type:
		Modules.AccountType.Normal:
			update_checkmark(0, true)
			update_checkmark(1, true)
			update_checkmark(2, true)
			update_checkmark(3, true)
			update_checkmark(4, true)
		Modules.AccountType.Ironman:
			update_checkmark(0, false)
			update_checkmark(1, true)
			update_checkmark(2, true)
			update_checkmark(3, false)
			update_checkmark(4, true)
		Modules.AccountType.HardcoreIronman:
			update_checkmark(0, false)
			update_checkmark(1, false)
			update_checkmark(2, true)
			update_checkmark(3, false)
			update_checkmark(4, true)
		Modules.AccountType.UltimateIronman:
			update_checkmark(0, false)
			update_checkmark(1, true)
			update_checkmark(2, false)
			update_checkmark(3, false)
			update_checkmark(4, true)
		Modules.AccountType.PacifistIronman:
			update_checkmark(0, false)
			update_checkmark(1, true)
			update_checkmark(2, true)
			update_checkmark(3, false)
			update_checkmark(4, false)
		Modules.AccountType.UltimatePacifistIronman:
			update_checkmark(0, false)
			update_checkmark(1, true)
			update_checkmark(2, false)
			update_checkmark(3, false)
			update_checkmark(4, false)
		Modules.AccountType.HardcoreUltimateIronman:
			update_checkmark(0, false)
			update_checkmark(1, false)
			update_checkmark(2, false)
			update_checkmark(3, false)
			update_checkmark(4, true)
		Modules.AccountType.HardcorePacifistIronman:
			update_checkmark(0, false)
			update_checkmark(1, false)
			update_checkmark(2, true)
			update_checkmark(3, false)
			update_checkmark(4, false)
		Modules.AccountType.HardcoreUltimatePacifistIronman:
			update_checkmark(0, false)
			update_checkmark(1, false)
			update_checkmark(2, false)
			update_checkmark(3, false)
			update_checkmark(4, false)


func update_checkmark(_9: int, _10: bool) -> void :
	var _11: HBoxContainer = checkmarks.get_child(_9)

	if not _11:
		return

	var _12: TextureRect = _11.get_node("Checkmark")

	if not _12:
		return

	if _10:
		_12.texture = checkmark_yes
	else:
		_12.texture = checkmark_no


func handle_confirm() -> void :
	confirmation_info_label.text = tr(_o830c704d[selected_account_type])

	confirmation.open()


func _o5d353e9a() -> void :
	confirmation.close()
	hide()

	Network.send(Packets.AccountSelection, -1, {
		"type_byte": selected_account_type
	})


	Modules.ACCOUNT_TYPE = selected_account_type
