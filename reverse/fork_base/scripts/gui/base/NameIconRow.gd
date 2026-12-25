class_name NameIconRow

extends HBoxContainer








func set_textures(_0: Array[Texture2D]) -> int:
	var _1: Array[Node] = get_children()

	for _2 in _1.size():
		var _3: TextureRect = _1[_2] as TextureRect


		_3.texture = _0[_2] if _2 < _0.size() else null
		_3.visible = _2 < _0.size()

	return mini(_0.size(), _1.size())
