class_name PointLight

extends PointLight2D










@export var noise: NoiseTexture2D



@export var flicker_speed: float = 8.0


@export var flicker_depth: float = 0.25


@export var distance: int = 96



@export var cone: bool = false


var time_passed: float = 0.0


var default_energy: float = 0.0






func _ready() -> void :
	default_energy = energy


	time_passed = float(get_instance_id() % 997)

	set_process(is_visible_in_tree())


func _oeeda4fc7(_0: Color) -> void :
	color = _0







func _notification(_1: int) -> void :
	if _1 != NOTIFICATION_VISIBILITY_CHANGED:
		return

	set_process(is_visible_in_tree())


func _process(_2: float) -> void :
	time_passed += _2 * flicker_speed



	var _3: float = noise.noise.get_noise_1d(time_passed)
	var _4: float = noise.noise.get_noise_1d(time_passed * 2.7 + 320.0)
	var _5: float = clampf(_3 * 0.7 + _4 * 0.3, -1.0, 1.0)

	energy = default_energy * (1.0 + _5 * flicker_depth)
