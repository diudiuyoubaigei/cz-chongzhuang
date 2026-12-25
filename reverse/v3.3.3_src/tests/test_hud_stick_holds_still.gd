extends GutTest


















var saved_layout: Dictionary = {}
var _odb933d0a: bool = false
var _o337265fe: bool = false
var _oa1c11de7: bool = false
var saved_touch: bool = false


var storage_script: Script = null
var settings_bytes: PackedByteArray = PackedByteArray()






const _o3c3c67d9: Script = preload("res://tests/fixtures/no_save_storage.gd")
const _o6b7a8288: Script = preload("res://tests/hooks/pre_run_no_saves.gd")


const _o2f298c29: float = 0.5



const _o106d2dc0: Dictionary = {
	"hotbar": {"x": 0.0, "y": 1.0, "scale": 200}, 
	"joystick": {"x": 0.0, "y": 1.0, "scale": 130}
}


const _oefb1b840: Vector2 = Vector2(0.0, 20.0)


const _oc7d2174e: int = 600







func before_all() -> void :
	settings_bytes = _o6b7a8288._o730b1b9e(Storage)
	storage_script = Storage.get_script()

	Storage.set_script(_o3c3c67d9)


func after_all() -> void :
	Storage.set_script(storage_script)


func _o7594f807() -> void :
	saved_layout = Modules.GameSettings.hud_layout.duplicate(true)
	_odb933d0a = Modules.GameSettings.hud_retracted
	_o337265fe = Modules.GameSettings.chatbox_retracted
	_oa1c11de7 = Modules.GameSettings.sidebar_hidden
	saved_touch = Platform._o8fc0f70e

	Modules.GameSettings.hud_retracted = false
	Modules.GameSettings.chatbox_retracted = false
	Modules.GameSettings.sidebar_hidden = false
	Platform._o8fc0f70e = true


func _o8d502f94() -> void :
	Modules.GameSettings.hud_layout = saved_layout
	Modules.GameSettings.hud_retracted = _odb933d0a
	Modules.GameSettings.chatbox_retracted = _o337265fe
	Modules.GameSettings.sidebar_hidden = _oa1c11de7
	Platform._o8fc0f70e = saved_touch

	await wait_process_frames(2)

	assert_eq(_o6b7a8288._o730b1b9e(Storage), settings_bytes, "the settings file is byte for byte as it was found")




func make_gui(layout: Dictionary) -> GUI:
	Modules.GameSettings.hud_layout = layout.duplicate(true)

	var gui: GUI = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	await wait_process_frames(6)

	gui.hud.show()
	gui._o26f48c57.visible = true

	await wait_process_frames(4)

	return gui





func _ob90648da(gui: GUI, id: String) -> HudSlot:
	for slot in gui.hud_customizer.slots:
		if slot.id == id:
			return slot

	return null




func _oe6535b05(gui: GUI) -> Rect2:
	return gui._o26f48c57.get_global_rect()




func _o0d437369(gui: GUI) -> void :
	var stick: HudSlot = _ob90648da(gui, "joystick")
	var space: Transform2D = stick.node.get_parent().get_global_transform_with_canvas().affine_inverse()
	var orb: Rect2 = space * gui.hud.divinity_orb.get_global_rect()

	stick.node.position = orb.position + _oefb1b840 - stick._ob112cad6() - stick._o97b45244()

	gui.hud_customizer.dragging = stick
	gui.hud_customizer.armed = false
	gui.hud_customizer._o98e8afe2()

	await wait_process_frames(3)






func _ob9d31af3(gui: GUI, tween: Callable, from: Rect2) -> float:
	var furthest: float = 0.0

	for frame in _oc7d2174e:
		await wait_process_frames(1)

		furthest = maxf(furthest, _oe6535b05(gui).position.distance_to(from.position))

		var running: Tween = tween.call()

		if running == null or not running.is_running():
			break


	await wait_process_frames(2)

	return maxf(furthest, _oe6535b05(gui).position.distance_to(from.position))


func _oe5e21de7() -> void :
	var gui: GUI = await make_gui(_o106d2dc0)

	await _o0d437369(gui)

	var placed: Rect2 = _oe6535b05(gui)
	var bar: Rect2 = gui.hud.panel.get_global_rect()

	assert_true(placed.intersects(bar), "the stick %s sits over the hotbar %s, as in the report" % [placed, bar])

	gui.hud.set_retracted(true)

	var going: float = await _ob9d31af3(gui, func() -> Tween: return gui.hud.retract_tween, placed)

	assert_true(gui.hud.is_retracted, "the hotbar retracted")
	assert_almost_eq(going, 0.0, _o2f298c29, "the stick held still while the hotbar went down")

	gui.hud.set_retracted(false)

	var coming: float = await _ob9d31af3(gui, func() -> Tween: return gui.hud.retract_tween, placed)

	assert_almost_eq(coming, 0.0, _o2f298c29, "and while it came back up")


func _o7089c1ce() -> void :
	var gui: GUI = await make_gui(_o106d2dc0)

	await _o0d437369(gui)

	var placed: Rect2 = _oe6535b05(gui)

	gui.chatbox.set_retracted(true)

	assert_almost_eq( await _ob9d31af3(gui, func() -> Tween: return gui.chatbox.retract_tween, placed), 0.0, 
		_o2f298c29, "the stick held still while the chatbox retracted")

	gui.sidebar.set_hidden(true)

	assert_almost_eq( await _ob9d31af3(gui, func() -> Tween: return gui.sidebar.hide_tween, placed), 0.0, 
		_o2f298c29, "and while the column hid")


	gui.hud.set_retracted(true)

	assert_almost_eq( await _ob9d31af3(gui, func() -> Tween: return gui.hud.retract_tween, placed), 0.0, 
		_o2f298c29, "and while the hotbar retracted with both parked")

	gui.chatbox.set_retracted(false)
	gui.sidebar.set_hidden(false)
	gui.hud.set_retracted(false)

	assert_almost_eq( await _ob9d31af3(gui, func() -> Tween: return gui.hud.retract_tween, placed), 0.0, 
		_o2f298c29, "and while all three came back")


func _ob49887a5() -> void :
	var gui: GUI = await make_gui({"hotbar": {"x": 0.5, "y": 1.0, "scale": 100}, 
		"joystick": {"x": 0.0, "y": 1.0, "scale": 130}})

	var hotbar: HudSlot = _ob90648da(gui, "hotbar")
	var placed: Rect2 = _oe6535b05(gui)

	gui.hud_customizer.select(hotbar)
	gui.hud_customizer._ob03f84e5(100)

	await wait_process_frames(3)

	var grown: Rect2 = _oe6535b05(gui)

	assert_false(grown.intersects(gui.hud.panel.get_global_rect().grow( - _o2f298c29)), "the grown hotbar pushed the stick off it")

	gui.hud_customizer._ob03f84e5(-100)

	await wait_process_frames(3)

	assert_almost_eq(_oe6535b05(gui).position.distance_to(placed.position), 0.0, _o2f298c29, 
		"the stick is back where it was put, %s, not %s" % [placed.position, _oe6535b05(gui).position])


func _ob3c509dd() -> void :
	var gui: GUI = await make_gui({})
	var resting: Rect2 = _oe6535b05(gui)

	gui.hud.set_retracted(true)

	assert_almost_eq( await _ob9d31af3(gui, func() -> Tween: return gui.hud.retract_tween, resting), 0.0, 
		_o2f298c29, "the stick held still while the hotbar went down")

	gui.hud.set_retracted(false)

	assert_almost_eq( await _ob9d31af3(gui, func() -> Tween: return gui.hud.retract_tween, resting), 0.0, 
		_o2f298c29, "and while it came back up")
