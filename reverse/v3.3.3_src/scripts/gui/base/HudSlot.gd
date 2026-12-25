class_name HudSlot

extends RefCounted



































var id: String = ""


var node: Control = null



var _o3ff1f1aa: bool = true


var _o0cce3fa2: bool = false




var _o1debbd3b: bool = false


var _o8124619a: Vector2 = Vector2.ZERO


var _o38a76854: Vector2 = Vector2.ZERO


var adopted: bool = false




var measure: Control


var _o21651ffa: Vector2 = Vector2.ZERO





var _o8cab9f43: Vector2 = Vector2.ZERO
var _o0c57ecd2: Vector2 = Vector2(-1.0, -1.0)



var _o36697b55: Vector4 = Vector4.ZERO
var _o76e6836b: Vector4 = Vector4.ZERO




var _o10bf43ca: Vector2i = Vector2i.ZERO













func _init(_0: String, _1: Control, _2: bool = true, _3: Control = null, 
		_4: bool = false, _5: bool = false) -> void :
	id = _0
	node = _1
	_o3ff1f1aa = _2 and not _5
	measure = _3 if _3 != null else _1
	_o0cce3fa2 = _4
	_o1debbd3b = _5









func available() -> bool:
	if not is_instance_valid(node) or not node.is_inside_tree():
		return false



	if not _o3ff1f1aa and not node.visible:
		return false

	var _6: Node = node.get_parent()

	return _6 is CanvasItem and (_6 as CanvasItem).is_visible_in_tree()





func _o907f72c8() -> void :
	if adopted or not is_instance_valid(node):
		return





	var _7: Vector2 = _oc2a93761()

	if _7.x <= 0.0 and _7.y <= 0.0:
		Log.error("Slot \"%s\" fills its parent; register the frame, not the root." % id, "HudSlot")

		return

	adopted = true
	_o8124619a = node.position
	_o36697b55 = Vector4(node.anchor_left, node.anchor_top, node.anchor_right, node.anchor_bottom)
	_o76e6836b = Vector4(node.offset_left, node.offset_top, node.offset_right, node.offset_bottom)
	_o10bf43ca = Vector2i(node.grow_horizontal, node.grow_vertical)





	node.set_anchors_preset(Control.PRESET_TOP_LEFT, false)


	node.grow_horizontal = Control.GROW_DIRECTION_END
	node.grow_vertical = Control.GROW_DIRECTION_END


	node.position = _o8124619a

	var _8: Vector2 = _o2daa6189().position
	var _9: Vector2 = _o8124619a + _o97b45244()

	_o38a76854 = Vector2(
		(_9.x - _8.x) / _7.x if _7.x > 0.0 else 0.0, 
		(_9.y - _8.y) / _7.y if _7.y > 0.0 else 0.0
	)





func _ob81f3e7c() -> bool:
	return id in Modules.GameSettings.hud_layout


func get_layout() -> Dictionary:
	return Modules.GameSettings.hud_layout.get(id, {})




func _o8bf9d499(_10: Dictionary) -> void :
	Modules.GameSettings.hud_layout[id] = _10

	Storage.save(Modules.GameSettings, true)


func reset() -> void :
	Modules.GameSettings.hud_layout.erase(id)

	Storage.save(Modules.GameSettings, true)

	if not is_instance_valid(node):
		return


	if _o3ff1f1aa:
		node.visible = true

	node.modulate.a = 1.0


	if _o1debbd3b:
		return _o6542a6e3()

	if not adopted:
		return





	node.pivot_offset = Vector2.ZERO
	_o21651ffa = Vector2.ZERO
	_o8cab9f43 = Vector2.ZERO
	_o0c57ecd2 = Vector2(-1.0, -1.0)




	_of99d9295(true)

	node.anchor_left = _o36697b55.x
	node.anchor_top = _o36697b55.y
	node.anchor_right = _o36697b55.z
	node.anchor_bottom = _o36697b55.w

	node.offset_left = _o76e6836b.x
	node.offset_top = _o76e6836b.y
	node.offset_right = _o76e6836b.z
	node.offset_bottom = _o76e6836b.w

	node.grow_horizontal = _o10bf43ca.x as Control.GrowDirection
	node.grow_vertical = _o10bf43ca.y as Control.GrowDirection

	_of99d9295(false)

	adopted = false




	_o6542a6e3()

	_of0856481(false)


func _o6542a6e3() -> void :
	var _11: Node = node.get_parent()

	if _11 != null and _11.has_method("handle_hud_reset"):
		_11.handle_hud_reset()
	else:
		node.scale = Vector2.ONE





func apply() -> void :
	if not _ob81f3e7c() or not is_instance_valid(node):
		return


	if _o1debbd3b:
		if get_layout().has("scale"):
			apply_scale(int(get_layout().scale))

		return

	_o907f72c8()

	var _12: Dictionary = get_layout()




	_of27d0873()



	if _12.has("scale"):
		apply_scale(int(_12.scale))



	node.position = settle(_od84f1723() - _o97b45244())
	node.modulate.a = clampf(float(_12.get("alpha", 100)) / 100.0, 0.1, 1.0)


	if _o3ff1f1aa:
		node.visible = not _12.get("hidden", false)

	_o84702890()
	_of0856481(false)





func _od84f1723() -> Vector2:
	var _13: Dictionary = get_layout()
	var _14: Vector2 = Vector2(_13.get("x", 0.0), _13.get("y", 0.0))

	return _o2daa6189().position + _14 * _oc2a93761()




func store_corner(_15: Vector2) -> void :
	var _16: Vector2 = _o2daa6189().position
	var _17: Vector2 = _oc2a93761()
	var _18: Dictionary = get_layout()
	var _19: Vector2 = _15 + _o97b45244()

	_18["x"] = (_19.x - _16.x) / _17.x if _17.x > 0.0 else 0.0
	_18["y"] = (_19.y - _16.y) / _17.y if _17.y > 0.0 else 0.0

	_o8bf9d499(_18)




func capture(_20: Vector2) -> void :
	store_corner(_20)

	_o84702890()
	_of0856481(true)




func set_hidden(_21: bool) -> void :
	if not _o3ff1f1aa or not is_instance_valid(node):
		return

	var _22: Dictionary = get_layout()

	_22["hidden"] = _21

	_o8bf9d499(_22)

	node.visible = not _21




func set_scale(_23: int) -> void :
	if not is_instance_valid(node):
		return

	var _24: Dictionary = get_layout()

	_24["scale"] = clampi(_23, 50, 200)

	_o8bf9d499(_24)

	apply_scale(_24["scale"])


	if _o1debbd3b:
		return




	store_corner(node.position)







func _ob7b347b9() -> int:
	if not is_instance_valid(node):
		return 100

	return int(round(node.scale.x * 100.0))







func apply_scale(_25: int) -> void :
	var _26: Node = node.get_parent()

	if _26 != null and _26.has_method("handle_hud_scaled"):
		_26.handle_hud_scaled(_25)

		return

	var _27: float = _25 / 100.0



	var _28: Vector2 = _o97b45244()
	var _29: Vector2 = _o0c57ecd2

	node.pivot_offset = _o21651ffa
	_o0c57ecd2 = _o8cab9f43



	if _29.x >= 0.0 and _29 != _o8cab9f43:
		node.position += _28 - _o97b45244()

	node.scale = Vector2(_27, _27)



	_of27d0873()







func _o51253455(_30: int) -> void :
	if not is_instance_valid(node):
		return

	var _31: Dictionary = get_layout()

	_31["alpha"] = clampi(_30, 10, 100)

	_o8bf9d499(_31)

	node.modulate.a = _31["alpha"] / 100.0





func _of27d0873() -> void :
	var _32: Node = node.get_parent()

	if _32 != null and _32.has_method("handle_hud_recached"):
		_32.handle_hud_recached()












func _of0856481(_33: bool) -> void :
	var _34: Node = node.get_parent()

	if _34 != null and _34.has_method("handle_hud_placed"):
		_34.handle_hud_placed(_33)








func _of99d9295(_35: bool) -> void :
	var _36: Node = node.get_parent()

	if _36 != null and _36.has_method("handle_hud_dragging"):
		_36.handle_hud_dragging(_35)






func _ob112cad6() -> Vector2:
	return measure.size * node.scale






func _o97b45244() -> Vector2:
	return node.pivot_offset * (Vector2.ONE - node.scale) + _oa325bb0c() * node.scale





func _oa325bb0c() -> Vector2:
	if measure == node or measure.get_parent() != node:
		return Vector2.ZERO

	return measure.position


func rect() -> Rect2:
	return Rect2(node.position + _o97b45244(), _ob112cad6())




func slide() -> Vector2:
	var _37: Node = node.get_parent()

	if _37 != null and _37.has_method("get_hud_slide"):
		return _37.get_hud_slide()

	return Vector2.ZERO





func _oec3a8033() -> Rect2:
	return Rect2(rect().position - slide(), _ob112cad6())










func _o84702890() -> void :
	if not adopted or not is_instance_valid(node):
		return

	var _38: Rect2 = _o2daa6189()
	var _39: Vector2 = rect().get_center()
	var _40: bool = _39.x > _38.position.x + _38.size.x * 0.5
	var _41: bool = _39.y > _38.position.y + _38.size.y * 0.5
	var _42: Vector2 = node.position


	var _43: int = int(_40) + int(_41) * 2

	node.set_anchors_preset(_43, false)

	node.grow_horizontal = Control.GROW_DIRECTION_BEGIN if _40 else Control.GROW_DIRECTION_END
	node.grow_vertical = Control.GROW_DIRECTION_BEGIN if _41 else Control.GROW_DIRECTION_END


	_o8cab9f43 = Vector2(float(_40), float(_41))
	_o21651ffa = node.size * _o8cab9f43

	node.position = _42





func _ob5a137dd(_44: Vector2) -> Vector2:
	return node.get_parent().get_global_transform_with_canvas().affine_inverse() * _44








func _o2daa6189() -> Rect2:
	return _o45577af3(node.get_parent() as CanvasItem)
















static func _o45577af3(_45: CanvasItem) -> Rect2:
	var _46: Transform2D = _45.get_global_transform_with_canvas().affine_inverse()
	var _47: Rect2 = _45.get_viewport_rect()

	return Rect2(_46 * _47.position, _46.basis_xform(_47.size))





func _oc2a93761() -> Vector2:
	var _48: Vector2 = _o2daa6189().size
	var _49: Vector2 = _ob112cad6()

	return Vector2(maxf(_48.x - _49.x, 0.0), maxf(_48.y - _49.y, 0.0))





func settle(_50: Vector2) -> Vector2:


	var _51: Vector2 = _o2daa6189().position - _o97b45244()
	var _52: Vector2 = _oc2a93761()

	return Vector2(
		clampf(_50.x, _51.x, _51.x + _52.x), 
		clampf(_50.y, _51.y, _51.y + _52.y)
	)
