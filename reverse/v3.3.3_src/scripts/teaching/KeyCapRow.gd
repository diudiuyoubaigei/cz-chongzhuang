class_name KeyCapRow

extends HBoxContainer









var key: String = ""


var _o4774d111: PackedScene = preload("res://resources/teaching/key_cap.tscn")








func set_key(new_key: String) -> void :
	key = new_key

	for child in get_children():
		remove_child(child)
		child.queue_free()

	for cap in InputGlyphs._o58c5f2e2(key):
		var key_cap: KeyCap = _o4774d111.instantiate() as KeyCap

		add_child(key_cap)
		key_cap._o58b00429(cap)

	size = get_combined_minimum_size()




func _o92f3aa4a(point: Vector2) -> void :
	size = get_combined_minimum_size()
	position = point - Vector2(size.x * 0.5, size.y)
