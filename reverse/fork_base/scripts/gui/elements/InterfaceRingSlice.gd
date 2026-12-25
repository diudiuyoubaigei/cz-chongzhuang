class_name InterfaceRingSlice

extends Button










var interface_key: String = ""






const _o0d90fcbf: float = 1.16
const _o03008094: Color = Color(1.4, 1.35, 0.9, 1.0)


const _oe9e81257: float = 0.72









func bind(_0: String, _1: String) -> void :
	interface_key = _0
	text = _1

	if _0 != "":
		name = _0.capitalize()




func _ocf880670(_2: bool) -> void :
	pivot_offset = size * 0.5
	scale = Vector2.ONE * (_o0d90fcbf if _2 else 1.0)
	modulate = _o03008094 if _2 else Color(1.0, 1.0, 1.0, _oe9e81257)
