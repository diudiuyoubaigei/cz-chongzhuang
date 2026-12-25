class_name Pointer

extends Node2D




























@onready var sprite: Sprite2D = $"Sprite"


@onready var animation: AnimationPlayer = $"AnimationPlayer"






var instance: String = ""


var entity: Entity


var _odfa22676: bool = false


var followed: Node2D


var stale: bool = false


var original_position: Vector2 = position



var clipped: bool = false


var ring: Sprite2D
var ringed: bool = true








const _oe46a8c7c: Texture = preload("res://images/interface/misc/arrow_yellow_32.png")
const _obd0f817b: Texture = preload("res://images/interface/misc/arrow_red_32.png")
const _o2186d1d0: Texture = preload("res://images/interface/misc/arrow_yellow_16.png")
const _of648f933: Texture = preload("res://images/interface/misc/arrow_red_16.png")


const _of32b90b1: StringName = &"loop"
const _o7c6dd2ae: StringName = &"edge"


const _oe2e4b8c5: Texture = preload("res://images/interface/misc/pointer_ring_yellow.png")
const _o33019228: Texture = preload("res://images/interface/misc/pointer_ring_red.png")
const _o181b84db: int = 8


const _o26e8801a: float = 9.0


const _o365df7bf: float = 1.0


enum Edge{RIGHT, LEFT, BOTTOM, TOP}

const _o69559274: Dictionary = {Edge.RIGHT: -90.0, Edge.LEFT: 90.0, Edge.BOTTOM: 0.0, Edge.TOP: 180.0}



const _oe42dac3a: float = 13.0
const _oa14ccc90: float = 16.0
const _o6a2a845d: float = 5.0



const _o6e345734: float = 2.0
const _o7bc3e9f8: float = 2.0


const _o78deb6e4: float = 8.0


const _oed477476: float = 2.0


const _of125f599: float = 7.0




const _o55bd58b9: int = 2






func _ready() -> void :
	original_position = position

	_o4cd22f54()



func _o4cd22f54() -> void :
	ring = Sprite2D.new()
	ring.name = "Pointer Ring %s" % instance
	ring.texture = _oe2e4b8c5
	ring.hframes = _o181b84db
	ring.offset = Vector2(0, _o365df7bf)
	ring.z_index = _o55bd58b9
	ring.z_as_relative = false
	ring.visible = false
	OmniaCompat.set_override_snap_2d_transforms(ring)
	var _0: GameBase = get_tree().current_scene as GameBase
	var _1: Node = _0.get("entities") as Node if _0 != null else null


	if _1 != null and _1 != get_parent():
		_1.add_child.call_deferred(ring)
	else:
		add_child(ring)




func _o79a27698(_2: bool) -> void :

	if not is_instance_valid(ring):
		return

	ring.visible = _2 and ringed


	if not ring.visible:
		return


	var _3: float = _o26e8801a if _odfa22676 else 0.0

	ring.global_position = original_position + Vector2(0, _3 - _o365df7bf)
	ring.frame = sprite.frame % _o181b84db


func set_entity(_4: Entity) -> void :
	entity = _4
	_odfa22676 = true





func follow(_5: Node2D) -> void :
	followed = _5
	ringed = false









func _o4daa5d97(_6: bool, _7: bool = false) -> void :
	ringed = not _7

	if _7:
		sprite.texture = _of648f933 if _6 else _o2186d1d0

		return

	sprite.texture = _obd0f817b if _6 else _oe46a8c7c


	if is_instance_valid(ring):
		ring.texture = _o33019228 if _6 else _oe2e4b8c5





func _o781cf218() -> Vector2:
	return sprite.texture.get_size() / Vector2(maxi(sprite.hframes, 1), maxi(sprite.vframes, 1))








func update(_8: Vector2, _9: Vector2, _10: Array[Rect2] = [], _11: bool = true) -> void :
	var _12: Rect2 = Rect2(_8 - _9 / 2, _9)

	_o6f72f947()


	var _13: bool = _o1dd63be5(_12 if clipped else _12.grow(_o78deb6e4))

	_o323ea61e( not _13)

	visible = _13 or _11

	if _13:
		position = original_position
		position.y -= MapParser.tile_size

		rotation_degrees = 0

		position = _od8235525(position, _12)


		_o79a27698(true)

		return

	_o79a27698(false)


	if _11:
		transform = _o8269b6c9(_12, original_position, _10)






func _od8235525(_14: Vector2, _15: Rect2) -> Vector2:
	var _16: Vector2 = _o781cf218() / 2.0
	var _17: float = - sprite.offset.y
	var _18: Vector2 = _15.position + Vector2(_16.x, _16.y + _17 + _of125f599) + Vector2.ONE * _oed477476
	var _19: Vector2 = _15.end - Vector2(_16.x, _16.y - _17) - Vector2.ONE * _oed477476


	return Vector2(clampf(_14.x, _18.x, maxf(_18.x, _19.x)), clampf(_14.y, _18.y, maxf(_18.y, _19.y)))



func _o6981c49b() -> void :
	visible = false

	_o79a27698(false)


func _o6f72f947() -> void :
	if _odfa22676:
		if entity and not entity.is_queued_for_deletion():
			original_position = entity._oa3c5df1c()
		else:
			stale = true
	elif followed != null:
		if is_instance_valid(followed):
			original_position = _oc3032ce2()
		else:
			stale = true



func _oc3032ce2() -> Vector2:

	if not followed.has_method("get_world_rect"):
		return followed.global_position

	var _20: Rect2 = followed.call("get_world_rect")

	return Vector2(_20.get_center().x, _20.position.y + MapParser.tile_size)





func _o1dd63be5(_21: Rect2) -> bool:
	var _22: Vector2 = _o781cf218()
	var _23: float = original_position.y - MapParser.tile_size - _22.y

	return original_position.x >= _21.position.x + _22.x / 2 and original_position.x <= _21.end.x - _22.x / 2\
	and _23 >= _21.position.y and original_position.y <= _21.end.y








static func _o8269b6c9(_24: Rect2, _25: Vector2, _26: Array[Rect2]) -> Transform2D:
	var _27: Array[Edge] = _o0d942e79(_24, _25)

	for _28 in _27:
		var _29: Variant = _o8ccb3fcc(_24, _25, _28, _26)

		if _29 != null:
			return Transform2D(deg_to_rad(_o69559274[_28]), _29)

	return Transform2D(deg_to_rad(_o69559274[_27[0]]), _o8ccb3fcc(_24, _25, _27[0], []))






static func _o0d942e79(_30: Rect2, _31: Vector2) -> Array[Edge]:
	var _32: Vector2 = _31 - _30.get_center()
	var _33: Edge = Edge.RIGHT if _32.x >= 0.0 else Edge.LEFT
	var _34: Edge = Edge.BOTTOM if _32.y >= 0.0 else Edge.TOP
	var _35: Edge = Edge.LEFT if _33 == Edge.RIGHT else Edge.RIGHT
	var _36: Edge = Edge.TOP if _34 == Edge.BOTTOM else Edge.BOTTOM


	if absf(_32.x) * _30.size.y >= absf(_32.y) * _30.size.x:
		return [_33, _34, _36]

	return [_34, _33, _35]








static func _o8ccb3fcc(_37: Rect2, _38: Vector2, _39: Edge, _40: Array[Rect2]) -> Variant:
	var _41: bool = _39 == Edge.RIGHT or _39 == Edge.LEFT
	var _42: int = Vector2.AXIS_Y if _41 else Vector2.AXIS_X
	var _43: int = Vector2.AXIS_X if _41 else Vector2.AXIS_Y
	var _44: bool = _39 == Edge.RIGHT or _39 == Edge.BOTTOM
	var _45: float = _o6e345734 + _o6a2a845d
	var _46: float = _37.position[_42] + _o6e345734 + _oe42dac3a
	var _47: float = _37.end[_42] - _o6e345734 - _oe42dac3a


	var _48: float = _37.end[_43] - _45 if _44 else _37.position[_43] + _45
	var _49: Vector2 = _37.get_center()
	var _50: Vector2 = _38 - _49
	var _51: float = _38[_42]

	if absf(_50[_43]) > 0.0 and signf(_50[_43]) == (1.0 if _44 else -1.0):
		_51 = _49[_42] + _50[_42] * (_48 - _49[_43]) / _50[_43]

	_51 = clampf(_51, _46, _47)


	var _52: float = _48 - _oa14ccc90 if _44 else _37.position[_43]
	var _53: float = _37.end[_43] if _44 else _48 + _oa14ccc90
	var _54: Array[Vector2] = []

	for _55 in _40:
		var _56: Rect2 = _55.grow(_o7bc3e9f8)


		if _56.end[_43] <= _52 or _56.position[_43] >= _53:
			continue

		_54.append(Vector2(_56.position[_42] - _oe42dac3a, _56.end[_42] + _oe42dac3a))

	var _57: Variant = null

	for _58 in [_51] + _54.map( func(_59: Vector2) -> float: return _59.x) + _54.map( func(_60: Vector2) -> float: return _60.y):
		var _61: float = _58

		if _61 < _46 or _61 > _47 or _oc80e9e40(_61, _54):
			continue

		if _57 == null or absf(_61 - _51) < absf(float(_57) - _51):
			_57 = _61

	if _57 == null:
		return null

	return Vector2(_48, _57) if _41 else Vector2(_57, _48)





static func _oc80e9e40(_62: float, _63: Array[Vector2]) -> bool:
	for _64 in _63:
		if _62 > _64.x and _62 < _64.y:
			return true

	return false





func _o323ea61e(_65: bool) -> void :
	if clipped == _65:
		return

	clipped = _65

	animation.play(_o7c6dd2ae if clipped else _of32b90b1)


func _exit_tree() -> void :

	if is_instance_valid(ring) and ring.get_parent() != self:
		ring.queue_free()
