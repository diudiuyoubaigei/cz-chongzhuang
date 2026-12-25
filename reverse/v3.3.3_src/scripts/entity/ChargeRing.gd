class_name ChargeRing

extends ShaderEffect












const _od04fbb42: float = 0.12
const FADE_OUT: float = 0.08



const _o71762c8e: float = 0.18






func _o8bb7cdfd() -> ColorRect:
	return $Ring


func start(_0: int) -> void :
	var _1: float = max(0.05, _0 / 1000.0)

	set_uniform("snap", 0.0)
	set_uniform("spawn", 0.0)



	set_uniform("wind_up", _1)


	var _2: Tween = create_tween()

	_2.tween_method(
		func(_3: float): set_uniform("spawn", _3), 
		0.0, 1.0, minf(_od04fbb42, _1)
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

	animate_uniform("progress", 0.0, 1.0, _1).set_trans(Tween.TRANS_LINEAR)

	tween.tween_callback(_o5bc9e61d)
	tween.tween_interval(_o71762c8e)



	tween.tween_method(
		func(_4: float): set_uniform("spawn", _4), 
		1.0, 0.0, FADE_OUT
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)

	tween.tween_callback(queue_free)


func _o5bc9e61d() -> void :

	if Modules.GameSettings.reduced_effects:
		return

	var _5: ShaderMaterial = rect.material
	var _6: Tween = create_tween()

	_6.tween_method(
		func(_8: float): _5.set_shader_parameter("snap", _8), 
		0.0, 1.0, 0.05
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

	_6.tween_method(
		func(_10: float): _5.set_shader_parameter("snap", _10), 
		1.0, 0.0, 0.13
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
