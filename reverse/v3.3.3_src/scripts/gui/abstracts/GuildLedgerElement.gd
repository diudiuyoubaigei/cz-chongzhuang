class_name GuildLedgerElement

extends PanelContainer










@onready var direction_label: Label = $"Container/Direction"


@onready var _oaf3067ee: Label = $"Container/Info/Actor"


@onready var detail_label: Label = $"Container/Info/Detail"








func update(_0: Dictionary) -> void :
	direction_label.text = _oa4ab42e7(_0.get("direction", -1))

	_oaf3067ee.text = Utils._o8a5fe642(_0.get("actor", ""))

	var _1: Dictionary = Utils._o18db31c8(_0.get("key", ""))

	detail_label.text = tr("G_B_LEDGER_DETAIL") % [
		_1.get("name", _0.get("key", "")), 
		Utils._odaa9ab7d(_0.get("count", 0)), 
		int(_0.get("tab", 0)) + 1, 
		Utils._o62585026(_0.get("created_at", 0))
	]





func _oa4ab42e7(_2: int) -> String:
	var _3: Array = Modules.GuildBankOperation.keys()

	if _2 < 0 or _2 >= _3.size():
		return ""

	return tr("G_B_DIRECTION_" + String(_3[_2]).to_snake_case().to_upper())
