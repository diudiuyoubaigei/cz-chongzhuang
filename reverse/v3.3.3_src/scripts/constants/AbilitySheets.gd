class_name AbilitySheets

extends RefCounted
















const _oc93a437a: int = 32


const _o39e86bd1: int = 17


const _oc1e18f79: int = 0
const _o8b153267: int = 1
const _o97a4f33a: int = 2




const _o27800675: float = 8.0


const _o317b00e7: float = 20.0


const _of3fbaa4e: Shader = preload("res://shaders/sheet_split.gdshader")





























const _o32849a46: Dictionary = {

	"cryostasis_ice": {
		"columns": 10, "rows": 3, "phases": [[10, 100], [8, 150], [8, 100]], 
		"lifted": true, "back": true, "status": Enums.Effects.Immobilize, "impact": true
	}, 
	"cyclone_burst": {
		"columns": 10, "rows": 1, "frames": 10, "ms": 150, "lifted": true, "back": true, "impact": true
	}, 
	"conflagration_burst": {
		"columns": 10, "rows": 1, "frames": 10, "ms": 150, "lifted": true, "back": true, "impact": true, 
		"floor_mark": [53, 4]
	}, 
	"tectonic_rupture_land": {"columns": 6, "rows": 1, "frames": 6, "ms": 100, "under": true, "ground": true}, 
	"tectonic_rupture_launch": {"status": Enums.Effects.Knockup, "impact": true, "raises": 8}, 


	"cleaving_strike_arc": {"columns": 6, "rows": 17, "aimed": true, "frames": 6, "ms": 80}, 
	"cleaving_strike_hit": {"columns": 5, "rows": 1, "frames": 5, "ms": 80, "lifted": true, "impact": true}, 
	"execute_hit": {
		"columns": 8, "rows": 2, "frames": 6, "ms": 80, "lifted": true, "back": true, "impact": true
	}, 
	"execute_kill": {
		"sheet": "execute_hit", "columns": 8, "rows": 2, "row": 1, "frames": 8, "ms": 80, 
		"lifted": true, "back": true, "replaces_hit": Enums.Hits.Critical, "impact": true
	}, 
	"precise_strike_thrust": {"columns": 5, "rows": 17, "aimed": true, "frames": 5, "ms": 70}, 
	"precise_strike_hit": {"columns": 5, "rows": 1, "frames": 5, "ms": 80, "lifted": true, "impact": true}, 
	"sundering_slam": {"columns": 8, "rows": 1, "frames": 8, "ms": 80, "back": true}, 
	"sundering_slam_wide": {"columns": 8, "rows": 1, "frames": 8, "ms": 80, "back": true}, 
	"sundering_hit": {"columns": 7, "rows": 1, "frames": 7, "ms": 90, "lifted": true, "impact": true}, 
	"shield_bash_ram": {"columns": 6, "rows": 17, "aimed": true, "frames": 6, "ms": 70, "under_rows": 6}, 
	"shield_bash_hit": {"columns": 5, "rows": 1, "frames": 5, "ms": 80, "lifted": true, "impact": true}, 


	"dash_kick": {"columns": 6, "rows": 17, "aimed": true, "frames": 6, "ms": 70}, 
	"dash_streak": {
		"columns": 4, "rows": 17, "aimed": true, "frames": 4, "ms": 60, "loop": true, "under_from_row": 10
	}, 
	"dash_skid": {"columns": 6, "rows": 17, "aimed": true, "frames": 6, "ms": 80, "under": true}, 


	"aimed_shot_draw": {
		"columns": 8, "rows": 17, "aimed": true, "frames": 8, "ms": 100, "loop": true, "channel": true, 
		"under_rows": 6
	}, 
	"aimed_shot_loose": {
		"columns": 5, "rows": 17, "aimed": true, "frames": 5, "ms": 60, "under_rows": 6, "release": true
	}, 
	"aimed_shot_hit": {"columns": 6, "rows": 1, "frames": 6, "ms": 70, "lifted": true, "impact": true}, 
	"double_tap_loose": {"columns": 6, "rows": 17, "aimed": true, "frames": 6, "ms": 50, "under_rows": 6}, 
	"double_tap_hit": {"columns": 5, "rows": 1, "frames": 5, "ms": 60, "lifted": true, "impact": true}, 
	"pinning_shot_loose": {"columns": 5, "rows": 17, "aimed": true, "frames": 5, "ms": 70, "under_rows": 6}, 
	"pinning_shot_hit": {"columns": 6, "rows": 1, "frames": 6, "ms": 80, "lifted": true, "impact": true}, 
	"pinning_shot_pin": {
		"columns": 5, "rows": 3, "phases": [[5, 80], [4, 150], [5, 100]], 
		"lifted": true, "back": true, "status": Enums.Effects.Immobilize, "leans": true
	}, 
	"phantom_volley_fan": {
		"columns": 6, "rows": 17, "aimed": true, "frames": 6, "ms": 100, "loop": true, "channel": true, 
		"under_rows": 6
	}, 
	"phantom_volley_loose": {
		"columns": 5, "rows": 17, "aimed": true, "frames": 5, "ms": 60, "under_rows": 6, "release": true
	}, 
	"phantom_volley_hit": {"columns": 5, "rows": 1, "frames": 5, "ms": 80, "lifted": true, "impact": true}, 


	"inner_flame_heal": {"columns": 7, "rows": 1, "frames": 7, "ms": 80, "lifted": true, "back": true}, 
}




const _oca1cb63f: Dictionary = {
	"aimed_shot": {"sheet": "aimed_shot_wake", "frames": 8, "ms": 80}, 
	"double_tap": {"sheet": "double_tap_wake", "frames": 8, "ms": 60}, 
	"pinning_shot": {"sheet": "pinning_shot_wake", "frames": 8, "ms": 100}, 
	"phantom_volley": {"sheet": "phantom_volley_wake", "frames": 8, "ms": 100, "alpha": 0.75}, 
}








static func has(_0: String) -> bool:
	return _o32849a46.has(_0)




static func aim_direction(_1: float) -> int:
	return posmod(roundi((_1 + PI / 2.0) / (TAU / _oc93a437a)), _oc93a437a)




static func _o66c9f0d8(_2: float) -> int:
	var _3: int = aim_direction(_2)

	return _3 if _3 < _o39e86bd1 else _oc93a437a - _3




static func _o7631543e(_4: float) -> bool:
	return aim_direction(_4) >= _o39e86bd1
