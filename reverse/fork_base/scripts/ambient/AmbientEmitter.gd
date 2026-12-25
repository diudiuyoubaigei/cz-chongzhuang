class_name AmbientEmitter

extends CPUParticles2D










var kind: String = ""


var _o69d6afd6: bool = false







const _oeab5d681: Dictionary = {
	"smoke": {
		"texture": "res://images/particles/particle_smoke.png", "amount": 6, "lifetime": 3.4, "direction": Vector2(0, -1), 
		"spread": 14.0, "gravity": Vector2(2, -3), "speed": Vector2(6, 10), "burst": 4, "z": 3
	}, 
	"embers": {
		"texture": "res://images/particles/particle_ember.png", "amount": 6, "lifetime": 1.5, "direction": Vector2(0, -1), 
		"spread": 28.0, "gravity": Vector2(0, -4), "speed": Vector2(10, 22), "burst": 6, "z": 3
	}, 
	"sparks": {
		"texture": "res://images/particles/particle_spark.png", "amount": 10, "lifetime": 0.5, "direction": Vector2(0, -1), 
		"spread": 70.0, "gravity": Vector2(0, 140), "speed": Vector2(30, 60), "burst": 10, "z": 2
	}, 
	"steam": {
		"texture": "res://images/particles/particle_steam.png", "amount": 5, "lifetime": 2.4, "direction": Vector2(0, -1), 
		"spread": 20.0, "gravity": Vector2(1, -2), "speed": Vector2(5, 9), "burst": 4, "z": 3
	}, 
	"leaves": {
		"texture": "res://images/particles/particle_leaf.png", "amount": 3, "lifetime": 3.6, "direction": Vector2(1, 0), 
		"spread": 180.0, "gravity": Vector2(3, 8), "speed": Vector2(4, 8), "burst": 3, "z": 3
	}, 
	"spray": {
		"texture": "res://images/particles/particle_drop.png", "amount": 12, "lifetime": 0.6, "direction": Vector2(0, -1), 
		"spread": 60.0, "gravity": Vector2(0, 90), "speed": Vector2(25, 45), "burst": 12, "z": 2
	}
}


const _o3abc1220: Array[float] = [1.0, 0.902, 0.745, 0.6, 0.302, 0.114]









static func create(_0: String, _1: bool) -> AmbientEmitter:
	var _2: AmbientEmitter = AmbientEmitter.new()
	var _3: Dictionary = _oeab5d681.get(_0, _oeab5d681.smoke)

	_2.kind = _0
	_2._o69d6afd6 = _1
	_2.texture = Resources._o0c3a47ce(_3.texture)
	_2.amount = _3.burst if _1 else _3.amount
	_2.lifetime = _3.lifetime
	_2.direction = _3.direction
	_2.spread = _3.spread
	_2.gravity = _3.gravity
	_2.initial_velocity_min = _3.speed.x
	_2.initial_velocity_max = _3.speed.y
	_2.z_index = _3.z
	_2.local_coords = false
	_2.color_ramp = _oe280105d()
	_2.one_shot = _1
	_2.explosiveness = 1.0 if _1 else 0.0
	_2.emitting = false


	_2.particle_flag_align_y = _0 == "sparks"

	return _2


static func _oe280105d() -> Gradient:
	var _4: Gradient = Gradient.new()
	var _5: PackedFloat32Array = PackedFloat32Array()
	var _6: PackedColorArray = PackedColorArray()

	for _7 in _o3abc1220.size():
		_5.append(float(_7) / _o3abc1220.size())
		_6.append(Color(1, 1, 1, _o3abc1220[_7]))

	_4.offsets = _5
	_4.colors = _6
	_4.interpolation_mode = Gradient.GRADIENT_INTERPOLATE_CONSTANT

	return _4




func set_shown(_8: bool) -> void :
	if _o69d6afd6:
		return

	if emitting != _8:
		emitting = _8


func fire() -> void :
	restart()

	emitting = true
