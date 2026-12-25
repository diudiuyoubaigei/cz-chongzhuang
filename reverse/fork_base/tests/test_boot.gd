extends GutTest






























const _oa99dbb37: PackedScene = preload("res://scenes/game.tscn")








func _oc3d4bd23() -> void :
	assert_not_null(Modules, "Modules autoload should exist")
	assert_not_null(MapParser, "MapParser autoload should exist")
	assert_not_null(Network, "Network autoload should exist")
	assert_not_null(Utils, "Utils autoload should exist")
	assert_not_null(Resources, "Resources autoload should exist")
	assert_not_null(Cursor, "Cursor autoload should exist")
	assert_not_null(Storage, "Storage autoload should exist")




func _oc6d29b52() -> void :
	assert_not_null(World, "World autoload (world.tscn) should exist")




func _ob9cde70c() -> void :
	assert_not_null(_oa99dbb37, "game.tscn should preload as a PackedScene")





func _ob65b9807() -> void :
	assert_not_null(_oa99dbb37, "game.tscn should preload before inspecting its state")

	if _oa99dbb37 == null:
		return

	var _0: SceneState = _oa99dbb37.get_state()
	var _1: Dictionary = {}

	for _2 in _0.get_node_count():
		_1[str(_0.get_node_name(_2))] = true

	for _3 in ["Audio", "Map", "Entities", "GUI", "Shadows"]:
		assert_true(
			_1.has(_3), 
			"game.tscn should statically define a \"%s\" node" % _3
		)
