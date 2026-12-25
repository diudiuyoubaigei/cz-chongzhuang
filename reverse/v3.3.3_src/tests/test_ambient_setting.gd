extends GutTest









const _oa96aa19c: String = "res://scenes/gui/elements/settings.tscn"
const _o36701d4f: String = "Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/World Group/Body/List/Ambient Life/Dropdown"






func _ocecdcd58() -> void :
	var _0: Node = (load(_oa96aa19c) as PackedScene).instantiate()
	var _1: OptionButton = _0.get_node_or_null(_o36701d4f) as OptionButton

	assert_not_null(_1, "the row is there")

	if _1 != null:
		assert_eq(_1.item_count, 3, "three levels")
		assert_eq(_1.get_item_text(AmbientController.Level.FULL), "AMBIENT_LIFE_FULL")
		assert_eq(_1.get_item_text(AmbientController.Level.REDUCED), "AMBIENT_LIFE_REDUCED")
		assert_eq(_1.get_item_text(AmbientController.Level.OFF), "OFF")

		var _2: Node = _1.get_parent()

		assert_eq(_2.get_index(), _2.get_parent().get_node("Particles").get_index() + 1, "right after Particles")

	_0.free()


func _o2da0c805() -> void :
	for _3 in ["AMBIENT_LIFE", "AMBIENT_LIFE_TOOLTIP", "AMBIENT_LIFE_FULL", "AMBIENT_LIFE_REDUCED", "OFF"]:
		assert_ne(TranslationServer.translate(_3), StringName(_3), _3 + " is translated")


func _oa157f59d() -> void :
	assert_true("ambient_life" in Modules.GameSettings, "the setting exists")
	assert_between(int(Modules.GameSettings.ambient_life), AmbientController.Level.FULL, AmbientController.Level.OFF, "and holds a level")
