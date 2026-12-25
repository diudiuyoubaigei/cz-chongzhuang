class_name PetFoodRow

extends PanelContainer









@onready var icon: TextureRect = $"Container/Slot/Icon"
@onready var count_label: Label = $"Container/Slot/Count"


@onready var name_label: Label = $"Container/Lines/Name"
@onready var _ocd95bb9a: Label = $"Container/Lines/Effect"


@onready var _oc889667b: Button = $"Container/Feed"






var key: String = ""


var feed_tooltip: Tooltip






func _ready() -> void :
	feed_tooltip = Tooltip.attach(_oc889667b, "Tooltip")









func display(_0: String, _1: int, _2: String, _3: bool, _4: String) -> void :
	key = _0

	icon.texture = Resources.get_item_icon(_0)
	count_label.text = str(_1)
	name_label.text = str(Utils._o18db31c8(_0).get("name", _0))
	_ocd95bb9a.text = _2

	_oc889667b.disabled = not _3

	feed_tooltip.set_text(_4)
