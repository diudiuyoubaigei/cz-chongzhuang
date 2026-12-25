class_name TargetingIndicator

extends Node2D












@export var ring_texture: Texture2D = null



@export var arrow_texture: Texture2D = null


@export var ring_radius: float = _oc7735969



var aim_direction: Vector2 = Vector2.RIGHT:
	set(_0):
		if _0.length() > 0.01:
			aim_direction = _0.normalized()
			queue_redraw()






const _oc7735969: float = 22.0


const _oa78a9472: float = 10.0



const _od66f06c3: float = -4.0


const _o3ac79432: Color = Color(1.0, 0.85, 0.3, 0.75)


const _o93561643: Color = Color(1.0, 0.9, 0.4, 0.9)


const _o3499cfc0: Color = Color(0.8, 0.5, 0.1, 0.9)






func _ready() -> void :
	z_index = 8
	position = Vector2(0, _od66f06c3)


func draw_ring_element() -> void :
	if ring_texture:
		draw_texture(ring_texture, - ring_texture.get_size() * 0.5)
		return

	draw_arc(Vector2.ZERO, ring_radius, 0.0, TAU, 36, _o3ac79432, 1.5, true)



func _o451ffa65() -> void :

	var _1: Vector2 = aim_direction * ring_radius
	var _2: Vector2 = aim_direction * (ring_radius - _oa78a9472)

	if arrow_texture:

		var _3: Vector2 = (_1 + _2) * 0.5
		draw_set_transform(_3, aim_direction.angle(), Vector2.ONE)
		draw_texture(arrow_texture, - arrow_texture.get_size() * 0.5)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		return


	var _4: Vector2 = Vector2( - aim_direction.y, aim_direction.x) * 3.5
	var _5: Vector2 = _2 - _4
	var _6: Vector2 = _2 + _4

	draw_colored_polygon([_1, _5, _6], _o93561643)
	draw_line(_5, _1, _o3499cfc0, 1.0, true)
	draw_line(_6, _1, _o3499cfc0, 1.0, true)



func set_textures(_7: Texture2D, _8: Texture2D) -> void :
	ring_texture = _7
	arrow_texture = _8

	queue_redraw()



func _draw() -> void :
	draw_ring_element()
	_o451ffa65()
