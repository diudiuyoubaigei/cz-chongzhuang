class_name EmissionLayer

extends TileMapLayer



















var glow: GlowController = null














func _of70d760a(_0: Vector2i, _1: int, _2: int, _3: Vector2i) -> void :
	if glow == null:
		return

	var _4: Dictionary = MapParser._ob7c7680c(_1)

	if _4.is_empty():
		return






	glow._of70d760a(_0, _2, _3, _4.get("cone", false))



func clear_tile(_5: Vector2i) -> void :
	if glow != null:
		glow.clear_tile(_5)
