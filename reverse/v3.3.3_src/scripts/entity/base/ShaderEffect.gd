class_name ShaderEffect

extends Node2D


























@export var rect: ColorRect


var tween: Tween







func _ready() -> void :
	if rect == null:
		rect = _o8bb7cdfd()

	if rect and rect.material:
		rect.material = Utils._o53d41bf3(rect.material as ShaderMaterial)



func _o8bb7cdfd() -> ColorRect:
	return rect


func set_uniform(_0: String, _1) -> void :
	(rect.material as ShaderMaterial).set_shader_parameter(_0, _1)




func animate_uniform(_2: String, _3: float, _4: float, _5: float) -> Tween:
	if tween and tween.is_valid():
		tween.kill()

	var _6: ShaderMaterial = rect.material

	_6.set_shader_parameter(_2, _3)

	tween = create_tween()
	tween.tween_method(
		func(_9: float): _6.set_shader_parameter(_2, _9), 
		_3, _4, _5
	)

	return tween




func play(_10: float, _11: String = "progress") -> void :
	animate_uniform(_11, 0.0, 1.0, _10)
	tween.tween_callback(queue_free)


func cancel() -> void :
	if tween and tween.is_valid():
		tween.kill()

	queue_free()
