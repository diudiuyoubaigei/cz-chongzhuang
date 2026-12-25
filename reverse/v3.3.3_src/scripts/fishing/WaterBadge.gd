class_name WaterBadge

extends Control


















@onready var _oeb4c6140: Label = $"Container/Water"


@onready var hotspot_label: Label = $"Container/Hotspot"






var elapsed: float = 0.0


var _ob9527f9e: String = ""
var last_hotspot: String = ""
var _o28af3c69: int = -1






const _o5e467dc7: Dictionary = {
	"fresh": Color(0.55, 0.85, 0.62), 
	"ocean": Color(0.45, 0.74, 0.95), 
	"octopussy": Color(0.72, 0.53, 0.94)
}


const _oebba47b4: Color = Color(0.78, 0.84, 0.88)



const _o3eebc556: Color = Color(0.353, 0.784, 0.91)



const _o4ce7feb7: float = 0.55


const _o91c9e489: float = 1.2
const _oc98d8307: float = 0.6












func step(_0: float, _1: Vector2, _2: String, _3: Dictionary, _4: bool) -> void :

	visible = not _2.is_empty()

	if not visible:
		return

	position = _1
	elapsed += _0

	_o7bf9ec58(_2)
	_o69355554(_3, _4)




func _o7bf9ec58(_5: String) -> void :
	if _5 == _ob9527f9e:
		return

	_ob9527f9e = _5

	_oeb4c6140.text = _odbf7b06f("misc:WATER_", _5)
	_oeb4c6140.add_theme_color_override("font_color", _o5e467dc7.get(_5, _oebba47b4))





func _o69355554(_6: Dictionary, _7: bool) -> void :
	hotspot_label.visible = not _6.is_empty()


	if not hotspot_label.visible:
		last_hotspot = ""
		_o28af3c69 = -1

		return

	var _8: int = StateHub.fishing._o93669945(_6)


	if _6.archetype != last_hotspot or _8 != _o28af3c69:
		last_hotspot = _6.archetype
		_o28af3c69 = _8

		hotspot_label.text = "%s  %d:%02d" % [_odbf7b06f("misc:HOTSPOT_", _6.archetype), _8 / 60, _8 % 60]
		hotspot_label.add_theme_color_override("font_color", _o3eebc556)

	hotspot_label.modulate.a = _o63e9e610() if _7 else _o4ce7feb7








func _odbf7b06f(_9: String, _10: String) -> String:
	var _11: String = _9 + _10.to_upper()
	var _12: String = tr(_11)

	return _10.capitalize() if _12 == _11 else _12


func _o63e9e610() -> float:
	return lerpf(_oc98d8307, 1.0, 0.5 + 0.5 * sin(elapsed * TAU / _o91c9e489))


func clear() -> void :
	visible = false
	elapsed = 0.0
	_ob9527f9e = ""
	last_hotspot = ""
	_o28af3c69 = -1
