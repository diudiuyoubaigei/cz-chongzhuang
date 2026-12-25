extends GutTest














var playback: SheetPlayback






const _o12c3a243: String = "res://scenes/entities/status_effect.tscn"


const _o7da6c47a: Array = [[5, 70], [8, 140], [5, 90]]


const _o401f88d5: Array = [[4, 70], [6, 110]]


const COLUMNS: int = 8






func _o7594f807() -> void :
	playback = SheetPlayback.new(COLUMNS)




func _ofc324c15(phases: Array) -> StatusEffect:
	var status: StatusEffect = (load(_o12c3a243) as PackedScene).instantiate() as StatusEffect

	status.name = "turtlemode"
	status._o850310d7(COLUMNS, phases)

	add_child_autofree(status)

	return status


func _o1740a58c() -> void :
	playback._o931bb30c(3, 4, 0.1)

	assert_eq(playback.get_frame(), 3 * COLUMNS, "starts on the row's first frame")

	playback.advance(0.25)

	assert_eq(playback.column, 2, "two frames on after a quarter second")
	assert_false(playback.finished)

	playback.advance(0.2)

	assert_true(playback.finished, "four frames of a tenth each are done after 0.45 s")
	assert_eq(playback.get_frame(), 3 * COLUMNS + 3, "and it rests on the last one")


func _o75681dba() -> void :
	playback._o931bb30c(0, 3, 0.1, true)
	playback._o931bb30c(1, 2, 0.1)

	playback.advance(0.35)

	assert_eq(playback.step, 0, "still looping")
	assert_eq(playback.column, 0, "three frames on, it is back at the first")

	playback.advance(10.0)

	assert_false(playback.finished)
	assert_eq(playback.step, 0)


func _oa57be443() -> void :
	for phase in range(_o7da6c47a.size()):
		playback._o931bb30c(phase, _o7da6c47a[phase][0], _o7da6c47a[phase][1] / 1000.0, phase == AbilitySheets._o8b153267)

	playback.advance(0.4)

	assert_eq(playback.step, AbilitySheets._o8b153267, "the landing row ran into the loop")
	assert_false(playback._o7d2c6850(AbilitySheets._oc1e18f79), "a row already played is not gone back to")
	assert_true(playback._o7d2c6850(AbilitySheets._o97a4f33a))
	assert_eq(playback.get_frame(), AbilitySheets._o97a4f33a * COLUMNS, "the closing row from its start")

	playback.advance(0.09 * 4 + 0.01)

	assert_false(playback.finished, "four of its five frames shown")

	playback.advance(0.09)

	assert_true(playback.finished, "the closing row runs on its own frame time")


func _ofcf887a2() -> void :
	playback._o931bb30c(0, 2, 0.05)
	playback._o931bb30c(1, 2, 0.5)

	playback.advance(0.1)

	assert_eq(playback.step, 1, "the quick row is spent")
	assert_eq(playback.column, 0)

	playback.advance(0.4)

	assert_eq(playback.column, 0, "the slow row has not stepped yet")

	playback.advance(0.15)

	assert_eq(playback.column, 1)


func _o53d7e8d6() -> void :
	for effect in Modules._o23cccf32:
		var properties: Dictionary = Modules._o23cccf32[effect]

		if not "phases" in properties:
			continue

		var label: String = Modules.Effects.keys()[effect]
		var texture: Texture2D = Resources._o0ffa3c53(properties.strip)

		assert_not_null(texture, label + " has its strip")

		if texture == null:
			continue

		assert_eq(int(texture.get_size().x) % int(properties.columns), 0, label + " cuts into whole columns")
		assert_eq(int(texture.get_size().y) % properties.phases.size(), 0, label + " has a row per phase")

		for phase in properties.phases:
			assert_lte(int(phase[0]), int(properties.columns), label + " draws no frame past its columns")

		if properties.get("layered", false):
			assert_not_null(Resources._o0ffa3c53(properties.strip + StatusEffect._o4c9b0b5b), 
				label + " has its back strip")


func _o1ff21809() -> void :
	var status: StatusEffect = _ofc324c15(_o7da6c47a)

	assert_eq(status.vframes, _o7da6c47a.size(), "a row per phase")

	status._process(0.4)

	assert_eq(status.playback.step, AbilitySheets._o8b153267, "holding while the status lasts")

	status.finish()

	assert_eq(status.playback.step, AbilitySheets._o97a4f33a, "closing")
	assert_true(str(status.name).ends_with(StatusEffect._ob022c16b), "renamed, so a new one can land")
	assert_false(status.is_queued_for_deletion())

	for frame in range(_o7da6c47a[AbilitySheets._o97a4f33a][0]):
		status._process(_o7da6c47a[AbilitySheets._o97a4f33a][1] / 1000.0)

	assert_true(status.is_queued_for_deletion(), "gone once the closing row has played")


func _ob6448a90() -> void :
	var status: StatusEffect = _ofc324c15(_o401f88d5)

	status._process(0.5)
	status.finish()

	assert_true(status.is_queued_for_deletion())
