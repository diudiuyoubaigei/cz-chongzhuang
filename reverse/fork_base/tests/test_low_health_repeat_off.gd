extends GutTest











var _o6e7624f9: Node
var gui: GUI


var saved_warning: bool = false
var _o41df1bf1: bool = false
var _oa709f819: int = 0






const _o983537b0: String = "extends Node\n\nvar looping: bool = false\nvar single_plays: int = 0\n\nfunc start_low_health_warning_loop() -> void:\n\tlooping = true\n\nfunc stop_low_health_warning_loop() -> void:\n\tlooping = false\n\nfunc play_low_health_warning() -> void:\n\tsingle_plays += 1\n"















const _o74cca034: String = "extends Node\n\nvar audio: Node\n"











func _o29d17b26(source: String) -> GDScript:
	var script: GDScript = GDScript.new()

	script.source_code = source
	script.reload()

	return script


func _o7594f807() -> void :
	saved_warning = Modules.GameSettings.low_health_warning
	_o41df1bf1 = Modules.GameSettings.low_health_warning_repeat
	_oa709f819 = Modules.GameSettings.low_health_threshold

	Modules.GameSettings.low_health_warning = true
	Modules.GameSettings.low_health_warning_repeat = true
	Modules.GameSettings.low_health_threshold = 50

	_o6e7624f9 = Node.new()
	_o6e7624f9.set_script(_o29d17b26(_o74cca034))
	_o6e7624f9.set("audio", Node.new())
	_o6e7624f9.get("audio").set_script(_o29d17b26(_o983537b0))
	_o6e7624f9.add_child(_o6e7624f9.get("audio"))

	_o57cdab87(_o6e7624f9)

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o6e7624f9.add_child(gui)

	await wait_process_frames(4)

	gui.bars._odd73d2c1 = 0.2


func _o8d502f94() -> void :
	Modules.GameSettings.low_health_warning = saved_warning
	Modules.GameSettings.low_health_warning_repeat = _o41df1bf1
	Modules.GameSettings.low_health_threshold = _oa709f819


func _ob9ae3ef1() -> void :
	var audio: Node = _o6e7624f9.get("audio")

	gui._o4c926ac9()

	assert_true(audio.get("looping"), "low health with repeat on loops the warning")

	gui.settings.handle_low_health_warning_repeat_toggled(false)

	assert_false(audio.get("looping"), "repeat off stops the loop straight away")


func _o9bcf8b91() -> void :
	var audio: Node = _o6e7624f9.get("audio")

	Modules.GameSettings.low_health_warning_repeat = false

	gui._o4c926ac9()

	assert_false(audio.get("looping"), "single mode does not loop")

	gui.settings.handle_low_health_warning_repeat_toggled(true)

	assert_true(audio.get("looping"), "repeat on while low loops")
