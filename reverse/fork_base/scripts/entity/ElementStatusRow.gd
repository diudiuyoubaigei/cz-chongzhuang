class_name ElementStatusRow

extends HBoxContainer











var fades: Dictionary = {}






const _o84cbb8dc: int = 1500


const _o302f7933: float = 0.3









func _ob263a7c9(_0: Array) -> void :
	for _1 in get_children():
		stop_fade(_1)
		_1.hide()

	for _2 in _0:
		var _3: Control = get_entry(_2.element)


		if _3 == null or _2.stacks <= 0 or _2.remaining_time <= 0:
			continue

		(_3.get_node("Count") as Label).text = str(_2.stacks)
		_3.modulate.a = 1.0
		_3.show()

		_obc697d85(_3, _2.remaining_time)

	refresh_visibility()





func _obc697d85(_4: Control, _5: int) -> void :
	var _6: int = mini(_5, _o84cbb8dc)
	var _7: Tween = create_tween()


	if _5 > _6:
		_7.tween_interval((_5 - _6) / 1000.0)

	_7.tween_property(_4, "modulate:a", _o302f7933, _6 / 1000.0)
	_7.tween_callback(_o82f24f3c.bind(_4))

	fades[_4] = _7




func stop_fade(_8: Node) -> void :

	if not fades.has(_8):
		return

	(fades[_8] as Tween).kill()
	fades.erase(_8)




func _o82f24f3c(_9: Control) -> void :
	fades.erase(_9)
	_9.hide()

	refresh_visibility()


func refresh_visibility() -> void :
	visible = get_children().any( func(_10: Node) -> bool: return (_10 as Control).visible)





func get_entry(_11: int) -> Control:
	var _12: Variant = Enums.Element.find_key(_11)


	if _12 == null:
		return null

	return get_node_or_null(str(_12)) as Control
