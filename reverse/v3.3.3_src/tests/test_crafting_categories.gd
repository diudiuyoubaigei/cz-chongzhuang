extends GutTest









var gui: GUI


var saved_fade_duration: float = 0.0






func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	await wait_process_frames(2)


func _o4d174cba() -> void :
	var crafting: Crafting = gui.crafting

	crafting.display(Modules.Skills.Smelting, [
		{"key": "claydry", "level": 1, "category": "misc"}, 
		{"key": "moltenglass", "level": 1, "category": ""}, 
		{"key": "copperbar", "level": 1, "category": "bars"}
	])

	await wait_until( func() -> bool: return crafting.has_key("moltenglass"), 5.0, "the rows are listed")

	assert_true(crafting.categories.has("Misc"), "a Misc filter")
	assert_false(crafting.categories.has("Other"), "and no Other beside it")
	assert_eq(crafting.categories.count("Misc"), 1, "once")
