class_name ClickMarker

extends ShaderEffect











@onready var marker: ColorRect = $Marker






var path_color: Color = _o27c82e3b



var follow_target: Node2D = null








const _o27c82e3b: Color = Color(0.35, 0.92, 0.45, 1.0)
const _o4a613463: Color = Color(1.0, 0.35, 0.35, 1.0)
const _ofb4053cd: Color = Color(1.0, 0.85, 0.35, 1.0)



const _oe6293f4e: Color = Color(1.0, 0.5, 0.2, 1.0)


const _o1aaef136: float = 0.28



const _occaf4295: float = 0.12
const _o16e1b44e: float = 0.22



enum Intent{WALK, TARGET, NPC, ATTACK}







func _ready() -> void :
	super ()
	visible = false


func _o8bb7cdfd() -> ColorRect:
	return marker


func _ofa254454(_0: Color) -> void :
	path_color = _0




func _obd28a209(_1: Vector2, _2: Intent = Intent.WALK, _3: Node2D = null) -> void :
	follow_target = _3
	global_position = _1
	visible = true

	set_uniform("marker_color", _oda888f90(_2))
	set_uniform("fade", 1.0)

	animate_uniform("pop", 0.0, 1.0, _o1aaef136).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)




func _o331d5f5c(_4: Vector2, _5: Intent = Intent.ATTACK) -> void :
	follow_target = null
	global_position = _4
	visible = true

	set_uniform("marker_color", _oda888f90(_5))
	set_uniform("fade", 1.0)

	var _6: ShaderMaterial = marker.material



	var _7: Tween = animate_uniform("pop", 0.0, 1.0, _o1aaef136)
	_7.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_7.tween_interval(_occaf4295)
	_7.tween_method( func(_9: float): _6.set_shader_parameter("fade", _9), 1.0, 0.0, _o16e1b44e).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	_7.tween_callback( func(): visible = false)



func _oda888f90(_10: Intent) -> Color:
	match _10:
		Intent.TARGET:
			return _o4a613463
		Intent.NPC:
			return _ofb4053cd
		Intent.ATTACK:
			return _oe6293f4e
		_:
			return path_color


func dismiss() -> void :
	if not visible:
		return


	follow_target = null

	animate_uniform("fade", 1.0, 0.0, 0.18).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	tween.tween_callback( func(): visible = false)


func _process(_11: float) -> void :
	if follow_target == null:
		return


	if not is_instance_valid(follow_target):
		follow_target = null
		dismiss()
		return

	if visible:
		global_position = follow_target.global_position
