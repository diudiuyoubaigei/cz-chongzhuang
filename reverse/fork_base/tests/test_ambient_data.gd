extends GutTest









const Fakes = preload("res://tests/fixtures/ambient_fakes.gd")






func _o09ae12ca() -> void :
	var data: AmbientData = AmbientData.read(Fakes._o66e92733)

	assert_eq(data.creatures.size(), 13, "thirteen creature areas")
	assert_eq(data.perches.size(), 9, "nine perches")
	assert_eq(data.splash.size(), 3, "three splash areas")
	assert_eq(data.rustle.size(), 3, "three rustle areas")
	assert_eq(data.lights.size(), 7, "seven stage lights")
	assert_gt(data.emitters.size(), 6, "the six emitters and the strips")

	var gull: Dictionary = data.creatures[0]

	assert_eq(gull.kind, "gull")
	assert_eq(gull.rect, Rect2i(1550, 78, 85, 47), "the area in tiles, from width and height")
	assert_eq(gull.count, 4)
	assert_eq(gull.time, "day")

	var light: Dictionary = data.lights[0]

	assert_eq(light.quest, "tutorial")
	assert_eq(light.stage, "dash")
	assert_eq(light.time, "night")
	assert_eq(light.distance, 160)
	assert_eq(light.flicker_speed, 40, "flickerSpeed as the map spells it")
	assert_almost_eq(light.colour.r, 217.0 / 255.0, 0.01, "the rgba colour parsed")



func _o28ff6293() -> void :
	assert_eq(AmbientData.read("res://tests/fixtures/no_such_file.json").creatures.size(), 0, "no file, nothing")

	var data: AmbientData = AmbientData.from_dictionary({"creatures": "not a list", "splash": [5, "x", {"x": 1, "y": 2}]})

	assert_eq(data.creatures.size(), 0, "a section that is not a list is empty")
	assert_eq(data.splash.size(), 1, "only the object entry is read")
	assert_eq(data.splash[0], Rect2i(1, 2, 0, 0), "with no size")
	assert_eq(data.emitters.size(), 0, "an absent section is empty")


func _o2976cad6() -> void :
	var data: AmbientData = AmbientData.from_dictionary({
		"creatures": [{"kind": "gull", "x": 1, "y": 2}, {"kind": "dragon", "x": 0, "y": 0, "count": 9}], 
		"splash": [{"x": 0, "y": 0, "w": 3, "h": 2}, {"x": 4, "y": 4, "points": [[4, 4], [8, 6]]}], 
		"emitters": [{"kind": "smoke", "x": 3, "y": 4}, {"kind": "fountain", "x": 3, "y": 4}], 
		"lights": [{"x": 5, "y": 6}]
	})

	assert_eq(data.creatures.size(), 1, "the dragon is dropped")
	assert_eq(data.creatures[0].count, 1, "count defaults to one")
	assert_eq(data.creatures[0].time, "both", "time defaults to both")
	assert_eq(data.splash[0], Rect2i(0, 0, 3, 2), "w and h read as width and height")
	assert_eq(data.splash[1], Rect2i(4, 4, 5, 3), "a drawn line covers its points")
	assert_eq(data.emitters.size(), 1, "the unknown emitter kind is dropped")
	assert_eq(data.emitters[0].tile, Vector2i(3, 4))
	assert_eq(data.lights[0].distance, AmbientData._o54df7a8a, "distance defaults")
	assert_eq(data.lights[0].quest, "", "no quest is always lit")


func _o8e5195f4() -> void :
	var data: AmbientData = AmbientData.from_dictionary({"splash": [{"x": 10, "y": 10, "width": 2, "height": 2}], "rustle": [{"x": 0, "y": 0, "width": 1, "height": 1}]})

	assert_true(data._o9bcf9cf8(Vector2i(11, 11)), "inside the splash area")
	assert_false(data._o9bcf9cf8(Vector2i(12, 11)), "past its edge")
	assert_true(data._o29060746(Vector2i(0, 0)))
	assert_false(data._o29060746(Vector2i(10, 10)))
