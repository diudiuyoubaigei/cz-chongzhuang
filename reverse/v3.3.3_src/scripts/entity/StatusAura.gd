class_name StatusAura

extends ShaderEffect



















const _occ2bb4b2: Dictionary = {
	Modules.Effects.Immobilize: {"color": "#5ad8ff", "pulse": 2.0, "priority": 100}, 
	Modules.Effects.Knockup: {"color": "#7ec8ff", "pulse": 2.0, "priority": 95}, 
	Modules.Effects.Rooted: {"color": "#7ad0ff", "pulse": 2.0, "priority": 92}, 
	Modules.Effects.Freezing: {"color": "#7ad0ff", "pulse": 2.0, "priority": 90}, 
	Modules.Effects.Stun: {"color": "#ffd24a", "pulse": 5.0, "priority": 90}, 
	Modules.Effects.Bleed: {"color": "#c1121f", "pulse": 3.5, "priority": 85}, 
	Modules.Effects.ArmourFrost: {"color": "#5ab8ff", "pulse": 3.0, "priority": 60}, 
	Modules.Effects.ArmourStone: {"color": "#c9a44a", "pulse": 3.0, "priority": 60}, 
	Modules.Effects.ArmourWind: {"color": "#e8f0ff", "pulse": 3.0, "priority": 60}, 
	Modules.Effects.ArmourFlame: {"color": "#ff8a2a", "pulse": 4.0, "priority": 60}, 
	Modules.Effects.Rally: {"color": "#ffcf4a", "pulse": 3.0, "priority": 50}, 
	Modules.Effects.CrippleSlow: {"color": "#7aa84a", "pulse": 2.5, "priority": 35}, 
	Modules.Effects.Mired: {"color": "#c9a06a", "pulse": 2.0, "priority": 35}, 
	Modules.Effects.HuntersMark: {"color": "#ff5ad0", "pulse": 4.0, "priority": 30}, 
	Modules.Effects.PredatorsMark: {"color": "#b05ad5", "pulse": 4.0, "priority": 30}, 
	Modules.Effects.Hex: {"color": "#6a3a8a", "pulse": 3.0, "priority": 28}, 
	Modules.Effects.ArmourShred: {"color": "#8a5a9a", "pulse": 3.0, "priority": 25}, 
	Modules.Effects.Crush: {"color": "#8a5a9a", "pulse": 3.0, "priority": 24}, 
}







func _ready() -> void :
	super ()
	visible = false


func _o8bb7cdfd() -> ColorRect:
	return $Aura


func apply(_0: Color, _1: float) -> void :
	set_uniform("aura_color", _0)
	set_uniform("pulse_speed", _1)
	visible = true


func clear() -> void :
	visible = false


static func _o6974fb35(_2: int) -> Dictionary:
	return _occ2bb4b2.get(_2, {})




static func _o8a282a0e(_3: Array) -> Dictionary:
	var _4: Dictionary = {}

	for _5 in _3:
		var _6: Dictionary = _occ2bb4b2.get(_5, {})

		if _6.is_empty():
			continue

		if _4.is_empty() or _6.priority > _4.priority:
			_4 = _6

	return _4
