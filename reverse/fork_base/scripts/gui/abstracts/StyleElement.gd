class_name StyleElement

extends TextureButton




@onready var icon: TextureRect = $"Icon"


@onready var tooltip: Tooltip = $"Tooltip"


var style: Modules.AttackStyle = Modules.AttackStyle.None


func update(_0: Modules.AttackStyle = Modules.AttackStyle.None) -> void :
	style = _0
	icon.texture = Resources._of5e38aab[_0]
	tooltip.set_text(Utils.get_tooltip(_0))
