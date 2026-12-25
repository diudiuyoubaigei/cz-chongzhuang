class_name BoatWake

extends MultiMeshInstance2D
































@onready var boat: Node2D = get_parent().get_parent() as Node2D






static var shared_material: ShaderMaterial = null


static var _ob7a5e4a6: int = -1




@export var wake_offset: Vector2 = Vector2.ZERO



@export var bow_reach: float = 12.0


@export var half_beam: float = 6.0



@export var wake_scale: float = 1.0



var game: GameBase = null


var _o641ef413: int = 0


var arm_head: int = _o9c982099


var travelled: float = 0.0


var _o4a6aa476: Vector2 = Vector2.ZERO




var _o5f3ec7e1: float = 0.0


var course: Vector2 = Vector2.RIGHT




var _oc62c2d3b: float = 0.0


var _o7aeb7c13: float = 0.0






const _o9c982099: int = 32


const _oe97ff219: int = 48


const _ob94c9aea: int = _o9c982099 + _oe97ff219



const _o3b348333: float = 7.0



const _o84e3c6a5: float = 1.7


const _o1470e0c4: float = 12.0


const _o2faa23db: float = 22.0
const _oc2d4c933: float = 12.0


const _o1d5d35f4: float = 10.0
const _o27d1743a: float = 14.0



const _o35cf6338: float = 0.35



const _ob8de656d: float = 0.3


const _o22a91f08: float = 0.35


const _o27d72b86: float = 0.12


const _o2b187696: float = 48.0


const _o634620ba: float = 0.05


const _oe87c8e6c: float = 2.5


const _o6ff464e3: float = 1.0



const _o65da6649: float = 16.0


const _o9a8da0b9: float = 10.0


const _oea3133e6: Shader = preload("res://shaders/boat_wake.gdshader")






func _ready() -> void :
	build_pool()


	if shared_material == null:
		shared_material = ShaderMaterial.new()
		shared_material.shader = _oea3133e6
		shared_material.set_shader_parameter("lifetime", _o84e3c6a5)
		shared_material.set_shader_parameter("churn_across", _o2faa23db)
		shared_material.set_shader_parameter("arm_across", _o1d5d35f4)

	material = shared_material
	visible = false

	set_process(false)


func _oe9576700() -> void :
	if is_processing() or boat == null:
		return


	_o4a6aa476 = boat.global_position
	_o5f3ec7e1 = 0.0
	travelled = 0.0
	_oc62c2d3b = 0.0
	_o7aeb7c13 = Time.get_ticks_msec() / 1000.0 + _o84e3c6a5
	visible = true


	_o1a2f9eb1(_o4a6aa476)
	set_process(true)







func _o1921d1dd(_0: Vector2, _1: float, _2: float, _3: bool) -> void :
	var _4: Vector2 = course.orthogonal()



	var _5: Vector2 = _0 + _4 * wake_offset.x + course * wake_offset.y

	_oe2029e60(_5 - course * _o1470e0c4, _4, _1, _2)


	if _3 or _2 < _ob8de656d:
		return

	_o98fef990(_5 + course * bow_reach, _4, _1, _2)
	_o98fef990(_5 + course * bow_reach, - _4, _1, _2)







func _oe2029e60(_6: Vector2, _7: Vector2, _8: float, _9: float) -> void :
	var _10: Vector2 = _6 + _7 * randf_range( - _oe87c8e6c, _oe87c8e6c) * wake_scale


	if not _o30dda026(_10):
		return

	var _11: float = _o2faa23db * wake_scale
	var _12: float = 1.0


	if not _o30dda026(_10 + _7 * _11 * 0.5) or not _o30dda026(_10 - _7 * _11 * 0.5):
		_12 = _o22a91f08


	multimesh.set_instance_transform_2d(
		_o641ef413, 
		Transform2D(_7 * _11, course * _oc2d4c933 * wake_scale, _10)
	)
	multimesh.set_instance_custom_data(_o641ef413, Color(_8, _9, _12, randf()))

	_o641ef413 = (_o641ef413 + 1) % _o9c982099







func _o98fef990(_13: Vector2, _14: Vector2, _15: float, _16: float) -> void :
	var _17: Vector2 = _13 + _14 * (half_beam + randf_range( - _o6ff464e3, _o6ff464e3) * wake_scale)


	if not _o30dda026(_17):
		return



	var _18: float = signf(_14.dot(course.orthogonal()))
	var _19: bool = _18 * _oc62c2d3b < 0.0
	var _20: float = absf(_oc62c2d3b) if _19 else 0.0
	var _21: float = 0.0 if _19 else absf(_oc62c2d3b)
	var _22: float = minf(_16 * (1.0 + 0.3 * _20 - 0.45 * _21), 1.0)



	var _23: Vector2 = (_14 * _o35cf6338 - course).normalized()

	multimesh.set_instance_transform_2d(
		arm_head, 
		Transform2D(_14 * _o1d5d35f4 * wake_scale, _23 * _o27d1743a * wake_scale, _17)
	)


	multimesh.set_instance_custom_data(arm_head, Color(_15, _22, 2.0 + _20, randf()))

	arm_head += 1

	if arm_head >= _ob94c9aea:
		arm_head = _o9c982099


func _o30dda026(_24: Vector2) -> bool:
	if game == null:
		game = get_tree().current_scene as GameBase

	if game == null:
		return false

	return game.map.is_water(MapParser._o459270e2(Vector2i(_24.round())))


func _ob1c638dd(_25: float) -> void :
	var _26: int = Engine.get_process_frames()

	if _26 == _ob7a5e4a6:
		return

	_ob7a5e4a6 = _26

	shared_material.set_shader_parameter("now", _25)



func build_pool() -> void :
	var _27: MultiMesh = MultiMesh.new()
	var _28: QuadMesh = QuadMesh.new()

	_28.size = Vector2.ONE

	_27.transform_format = MultiMesh.TRANSFORM_2D
	_27.use_custom_data = true
	_27.mesh = _28
	_27.instance_count = _ob94c9aea

	multimesh = _27


func _o1a2f9eb1(_29: Vector2) -> void :
	for _30 in range(_ob94c9aea):
		multimesh.set_instance_transform_2d(_30, Transform2D(Vector2.ZERO, Vector2.ZERO, _29))
		multimesh.set_instance_custom_data(_30, Color(0.0, 0.0, 0.0, 0.0))



func _process(_31: float) -> void :
	if boat == null or _31 <= 0.0:
		return


	global_position = Vector2.ZERO

	var _32: float = Time.get_ticks_msec() / 1000.0
	var _33: Vector2 = boat.global_position
	var _34: Vector2 = _33 - _o4a6aa476

	_o4a6aa476 = _33
	_o5f3ec7e1 += _31

	_ob1c638dd(_32)


	if _34.length() > _o2b187696:
		travelled = 0.0
		_o5f3ec7e1 = 0.0
	elif _34 != Vector2.ZERO:


		var _35: float = minf(_o5f3ec7e1, maxf(_31, _o634620ba))
		var _36: float = float(boat._o394f0f6f()) * MapParser.tile_size
		var _37: float = clampf(_34.length() / maxf(_35 * _36, 0.001), 0.0, 1.0)

		_o5f3ec7e1 = 0.0

		if _37 >= _o27d72b86:
			var _38: Vector2 = _34.normalized()



			var _39: float = course.orthogonal().dot(_38) / maxf(_34.length(), 0.001)

			_oc62c2d3b = lerpf(
				_oc62c2d3b, 
				clampf(_39 * _o65da6649, -1.0, 1.0), 
				1.0 - exp( - _o9a8da0b9 * _35)
			)

			course = _38
			travelled += _34.length()
			_o7aeb7c13 = _32 + _o84e3c6a5


			var _40: bool = Modules.GameSettings.reduced_effects



			var _41: float = _o3b348333 * wake_scale

			while travelled >= _41:
				travelled -= _41

				_o1921d1dd(_33 - course * travelled, _32, _37, _40)

	if _32 > _o7aeb7c13:
		visible = false

		set_process(false)
