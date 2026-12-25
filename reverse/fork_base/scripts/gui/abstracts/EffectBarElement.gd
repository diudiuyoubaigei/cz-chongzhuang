class_name EffectBarElement

extends Control









@onready var icon: TextureRect = $"Icon"


@onready var _o7700d057: Label = $"Duration"


@onready var _oc3a8ef4e: Label = $"Strength"


@onready var tooltip: Tooltip = $"Tooltip"






const _odac82f62: String = "EFFECT_NAME_"
const _ofdc8b2c9: String = "EFFECT_DESC_"


const _oe4bfece4: String = "#b3b3b3"












func update(_0: Modules.Effects, _1: int = -1, _2: int = -1) -> void :
	icon.texture = Utils._oa1d66526(_0)

	_o7700d057.text = "" if _1 == -1 else str(_1) + "s"
	_oc3a8ef4e.hide()

	tooltip.set_text(describe(String(Modules.Effects.keys()[_0]), _1))






func describe(_3: String, _4: int) -> String:
	var _5: String = _3.to_upper()
	var _6: String = tr(_odac82f62 + _5)

	if _6 == _odac82f62 + _5:
		return ""

	var _7: PackedStringArray = ["[b]%s[/b]" % _6]
	var _8: String = tr(_ofdc8b2c9 + _5)

	if _8 != _ofdc8b2c9 + _5:
		_7.append(_8)

	if _4 >= 0:
		_7.append("[color=%s]%s[/color]" % [_oe4bfece4, tr("EFFECT_TIME_LEFT") % _o3bc78d09(_4)])

	return "\n".join(_7)




static func _o3bc78d09(_9: int) -> String:
	return "%d:%02d" % [_9 / 60, _9 % 60]



func update_icon(_10: String) -> void :
	icon.texture = Resources._oa1d66526(_10)

	_o7700d057.text = ""
	_oc3a8ef4e.hide()

	tooltip.set_text(describe(_10, -1))


func _o54b9c8e5(_11: int = 1) -> void :
	if _11 < 10:
		icon.texture = Resources._oa1d66526("wildgreen")
	elif _11 < 30:
		icon.texture = Resources._oa1d66526("wildyellow")
	else:
		icon.texture = Resources._oa1d66526("wildred")

	_o7700d057.hide()

	_oc3a8ef4e.text = tr("LEVEL_SHORT") + " " + str(_11)
	_oc3a8ef4e.show()
