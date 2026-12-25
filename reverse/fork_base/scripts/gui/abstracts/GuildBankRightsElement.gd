class_name GuildBankRightsElement

extends HBoxContainer














@onready var label: Label = $"Label"


@onready var deposit_checkmark: Checkmark = $"Deposit"


@onready var _o79abd6ae: Checkmark = $"Withdraw"


@onready var _o37a9dae2: Checkmark = $"Uncapped"


@onready var _o739b6515: Button = $"Allowance"






var rank: int = 0



var allowance: int = 0






signal rights_changed(rank: int, deposit: bool, withdraw: bool, allowance: int)


signal allowance_pressed(rank: int)







func _ready() -> void :
	deposit_checkmark.toggled.connect(handle_toggled)
	_o79abd6ae.toggled.connect(handle_toggled)
	_o37a9dae2.toggled.connect(_ocac05440)

	_o739b6515.pressed.connect(_o632ac8dc)







func update(_0: int, _1: Dictionary, _2: String, _3: bool) -> void :
	rank = _0

	var _4: int = int(_1.get("allowance", 0))
	var _5: bool = _4 < 0

	allowance = 0 if _5 else _4

	label.text = _2

	_o58423030(deposit_checkmark, _1.get("deposit", false), _3)
	_o58423030(_o79abd6ae, _1.get("withdraw", false), _3)
	_o58423030(_o37a9dae2, _5, _3)

	refresh_allowance_button(_3)






func _o58423030(_6: Checkmark, _7: bool, _8: bool) -> void :
	_6.set_pressed_no_signal(_7)
	_6.refresh_texture()
	_6.disabled = not _8




func _oa4f5ee2f(_9: int) -> void :
	allowance = max(0, _9)

	refresh_allowance_button( not _o739b6515.disabled or not _o37a9dae2.button_pressed)

	emit_rights()




func refresh_allowance_button(_10: bool) -> void :
	var _11: bool = _o37a9dae2.button_pressed

	_o739b6515.text = tr("G_B_ALLOWANCE_UNCAPPED") if _11 else str(allowance)
	_o739b6515.disabled = _11 or not _10


func _o13bcdd32() -> int:
	return -1 if _o37a9dae2.button_pressed else allowance


func handle_toggled(_12: bool) -> void :
	emit_rights()


func _ocac05440(_13: bool) -> void :
	refresh_allowance_button( not _o79abd6ae.disabled)

	emit_rights()


func _o632ac8dc() -> void :
	allowance_pressed.emit(rank)


func emit_rights() -> void :
	rights_changed.emit(rank, deposit_checkmark.button_pressed, _o79abd6ae.button_pressed, _o13bcdd32())
