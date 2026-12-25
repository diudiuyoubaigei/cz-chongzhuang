class_name AbilityVfx

extends ShaderEffect











const _o84e3c6a5: float = 0.4


const _o868dbad8: float = 24.0








const _obe17e7bb: Vector2 = Vector2(0.0, -4.0)









const _o1967796a: Dictionary = {
	"earth_cracks": preload("res://shaders/ability_vfx_earth_cracks.gdshader"), 
	"fire_embers": preload("res://shaders/ability_vfx_fire_embers.gdshader"), 
	"frost_shards": preload("res://shaders/ability_vfx_frost_shards.gdshader"), 
	"wind_gust": preload("res://shaders/ability_vfx_wind_gust.gdshader"), 
	"restore": preload("res://shaders/ability_vfx_restore.gdshader"), 
	"ward": preload("res://shaders/ability_vfx_ward.gdshader"), 
	"strike": preload("res://shaders/ability_vfx_strike.gdshader"), 
	"wave": preload("res://shaders/ability_vfx_wave.gdshader"), 
}




const _od48e317d: Array[String] = ["wave"]



const _o18a09ce1: Array[String] = ["strike"]


const _o7aefc94c: float = 0.26





const _o813e5538: float = 0.55






const _o3688f008: int = 1






func _ready() -> void :


	z_index = _o3688f008
	z_as_relative = false

	super ()


func _o8bb7cdfd() -> ColorRect:
	return $Vfx










func trigger(_0: float, _1: Color, _2: String = "default", _3: float = 0.0) -> void :
	var _4: float = max(_o868dbad8, _0)
	var _5: ShaderMaterial = rect.material



	if _o1967796a.has(_2):
		_5.shader = _o1967796a[_2]



	rect.size = Vector2(_4, _4)
	rect.position = Vector2( - _4 * 0.5, - _4 * 0.5) + _obe17e7bb



	if is_equal_approx(_1.a, 1.0):
		_1.a = _o813e5538

	set_uniform("vfx_color", _1)

	if _2 in _od48e317d:
		set_uniform("rotation", _3)


	super.play(_o7aefc94c if _2 in _o18a09ce1 else _o84e3c6a5, "progress")
	tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
