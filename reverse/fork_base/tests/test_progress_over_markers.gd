extends GutTest










var info: EntityInfo






func _o7594f807() -> void :
	info = (load("res://scenes/abstracts/entity_info.tscn") as PackedScene).instantiate() as EntityInfo

	add_child_autofree(info)


func _od96156e3() -> void :
	var pointer: Node2D = (load("res://scenes/game/pointer.tscn") as PackedScene).instantiate() as Node2D
	var arrow_z: int = StageGuide._o368ea86c + (pointer.get_node("Sprite") as Sprite2D).z_index

	pointer.free()

	for part in [info._o09fabfc1, info.progress_frame]:
		assert_false(part.z_as_relative, "%s is placed absolutely" % part.name)
		assert_gt(part.z_index, arrow_z, "%s is over the arrow" % part.name)


func _o18fbd2b0() -> void :
	assert_true(info.name_label.z_as_relative, "the name is relative")
	assert_eq(info.name_label.z_index, 0, "at the plate's level")



func _od532213f() -> void :
	var beside: EntityInfo = (load("res://scenes/abstracts/entity_info.tscn") as PackedScene).instantiate() as EntityInfo

	add_child_autofree(beside)


	beside.position.x = MapParser.tile_size


	for plate in [beside, info]:
		plate.set_display_name("Player")
		plate.name_label.show()

	info._oecc1abbe("cookedbeef", 3, 3, 1000, Modules.Skills.Cooking)

	await wait_process_frames(2)

	assert_true(info.progress_frame.get_global_rect().intersects(beside.name_label.get_global_rect()), "the bar at the foot covers the name")

	info._o993e02fb(true)

	await wait_process_frames(2)

	assert_false(info.progress_frame.get_global_rect().intersects(beside.name_label.get_global_rect()), "the lifted bar clears it")

	info._o993e02fb(false)

	assert_eq(info.container.offset_bottom, 0.0, "set back down")
