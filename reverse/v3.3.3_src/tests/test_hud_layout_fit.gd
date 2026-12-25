extends GutTest















var saved_layout: Dictionary = {}
var _odb933d0a: bool = false
var saved_touch: bool = false


var storage_script: Script = null
var settings_bytes: PackedByteArray = PackedByteArray()






const _o3c3c67d9: Script = preload("res://tests/fixtures/no_save_storage.gd")
const _o6b7a8288: Script = preload("res://tests/hooks/pre_run_no_saves.gd")


const _o2f298c29: float = 0.5



const _o6788c9e0: Dictionary = {"hotbar": {"x": 0.5, "y": 1.0}}


const LONG_NAMES: Array[String] = ["Kingdom of Kaetram", "Dimensional Rift Outpost", "Underwater Basin", 
	"Stonewatchpeakcitadel", "Crullfield"]







func before_all() -> void :
	settings_bytes = _o6b7a8288._o730b1b9e(Storage)
	storage_script = Storage.get_script()

	Storage.set_script(_o3c3c67d9)


func after_all() -> void :
	Storage.set_script(storage_script)


func _o7594f807() -> void :
	saved_layout = Modules.GameSettings.hud_layout.duplicate(true)
	_odb933d0a = Modules.GameSettings.hud_retracted
	saved_touch = Platform._o8fc0f70e

	Modules.GameSettings.hud_retracted = false


func _o8d502f94() -> void :
	Modules.GameSettings.hud_layout = saved_layout
	Modules.GameSettings.hud_retracted = _odb933d0a
	Platform._o8fc0f70e = saved_touch

	StateHub.vehicle.boarded = ""
	StateHub.lessons.clear()

	await wait_process_frames(2)

	assert_eq(_o6b7a8288._o730b1b9e(Storage), settings_bytes, "the settings file is byte for byte as it was found")


func make_gui() -> GUI:
	var gui: GUI = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	await wait_process_frames(6)

	gui.hud.show()

	await wait_process_frames(2)

	return gui




func _o2ef2b180(label: Label) -> float:
	var transform: Transform2D = label.get_global_transform_with_canvas()
	var outline: float = label.get_theme_constant("outline_size") * 0.5

	return (transform * Vector2(0.0, label.size.y + outline)).y




func _o94f85b8e(gui: GUI) -> void :
	gui.hud.is_retracted = true
	gui.hud.apply_retraction(false)

	await wait_process_frames(3)


func _ob41550d0() -> void :
	Modules.GameSettings.hud_layout = _o6788c9e0.duplicate(true)

	var gui: GUI = await make_gui()

	gui.hud.add_effect_element(Modules.Effects.Terror, 30000, 60000)

	await wait_process_frames(3)
	await _o94f85b8e(gui)

	var label: Label = gui.hud._oa7f973a9(Modules.Effects.Terror).get_node("Duration") as Label
	var screen: float = gui.control.get_viewport_rect().size.y

	assert_false(label.text.is_empty(), "the timer has text")
	assert_lte(_o2ef2b180(label), screen + _o2f298c29, "the timer is drawn above the bottom edge")


func _o666a5026() -> void :
	Modules.GameSettings.hud_layout = _o6788c9e0.duplicate(true)

	var gui: GUI = await make_gui()

	await _o94f85b8e(gui)

	gui.hud.add_effect_element(Modules.Effects.Terror, 30000, 60000)

	await wait_process_frames(4)

	var label: Label = gui.hud._oa7f973a9(Modules.Effects.Terror).get_node("Duration") as Label
	var screen: float = gui.control.get_viewport_rect().size.y

	assert_lte(_o2ef2b180(label), screen + _o2f298c29, "the late timer is drawn above the bottom edge")


func _oc27055d8() -> void :
	Modules.GameSettings.hud_layout = {"hotbar": {"x": 4.0, "y": -3.0}}

	var gui: GUI = await make_gui()
	var screen: Rect2 = gui.control.get_viewport_rect()
	var transform: Transform2D = gui.hud.panel.get_global_transform_with_canvas()
	var drawn: Rect2 = Rect2(transform.origin, gui.hud.panel.size * transform.get_scale())

	assert_true(screen.grow(_o2f298c29).encloses(drawn), "the hotbar %s loads inside the screen %s" % [drawn, screen])

	Modules.GameSettings.hud_layout = {"hotbar": {"x": -5.0, "y": 9.0}}
	gui.hud_customizer._oa59e7bc6()

	await wait_process_frames(2)

	transform = gui.hud.panel.get_global_transform_with_canvas()
	drawn = Rect2(transform.origin, gui.hud.panel.size * transform.get_scale())

	assert_true(screen.grow(_o2f298c29).encloses(drawn), "and is placed back inside it again %s" % [drawn])




func _obf4fa14f() -> void :
	Platform._o8fc0f70e = true
	Modules.GameSettings.hud_layout = {
		"chatbox": {"x": 0.0, "y": 0.0}, "joystick": {"x": 0.0, "y": 1.0}, "sidebar": {"x": 1.0, "y": 0.3}
	}

	var gui: GUI = await make_gui()
	var screen: Rect2 = gui.control.get_viewport_rect()

	for slot in gui.hud_customizer.slots:
		if not slot.id in ["chatbox", "joystick", "sidebar"]:
			continue

		var drawn: Rect2 = slot.node.get_parent().get_global_transform_with_canvas() * slot.rect()
		var gap: float = screen.end.x - drawn.end.x if slot.id == "sidebar" else drawn.position.x - screen.position.x

		assert_almost_eq(gap, 0.0, _o2f298c29, "%s sits flush with its edge" % slot.id)
		assert_eq(slot._o2daa6189(), HudSlot._o45577af3(slot.node.get_parent() as CanvasItem), "%s is kept in the shared box" % slot.id)

	assert_eq(gui.skill_tracker._od25041f5(), HudSlot._o45577af3(gui.skill_tracker.frame.get_parent() as CanvasItem).size, 
		"the tracker is kept in that box as well")



func _o290f1f62() -> void :
	Platform._o8fc0f70e = true

	var gui: GUI = await make_gui()

	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": []})
	StateHub.vehicle.boarded = "hull"
	StateHub.vehicle.emit_changed()

	await wait_process_frames(2)

	var screen: Rect2 = gui.control.get_viewport_rect()

	assert_true(gui._o24d08144.visible, "aboard and untaught, the Guide shows")
	assert_true(screen.grow(_o2f298c29).encloses(gui._o24d08144.get_global_rect()), "inside the screen")


	StateHub.lessons.apply({"opcode": Opcodes.Lesson.List, "ids": [LessonTriggers._o95dc7101]})

	await wait_process_frames(1)

	assert_false(gui._o24d08144.visible, "taught, it goes")

	StateHub.vehicle.boarded = ""
	StateHub.vehicle.emit_changed()

	assert_false(gui._o24d08144.visible, "ashore, it is hidden")


func _o5a7a7eee() -> void :
	var entry: Dictionary = {"satiety": 4301, "satiety_max": 10000}

	assert_eq(ProfilePets._o3c9abba9(entry), tr("PETS_SATIETY_AMOUNT") % [44, 100])


func _o9bb4435c() -> void :
	var popup: PetFeedPopup = (load("res://scenes/gui/popups/profile/pet_feed_popup.tscn") as PackedScene).instantiate()
	var foods: Array[Dictionary] = []

	_o57cdab87(popup)

	await wait_process_frames(2)

	popup.display({"id": 1, "key": "cat", "satiety": 4300, "satiety_max": 10000}, foods)

	assert_true(popup.amount_label.visible, "the numbers are shown")
	assert_string_contains(popup.amount_label.text, "43 / 100")


func _odcf36de6() -> void :
	var stage: Control = Control.new()

	stage.size = Vector2(800.0, 450.0)

	_o57cdab87(stage)

	var map: WorldMap = (load("res://scenes/gui/elements/world_map.tscn") as PackedScene).instantiate() as WorldMap

	stage.add_child(map)
	map.show()

	await wait_process_frames(4)

	var definitions: Dictionary = {}

	for index in LONG_NAMES.size():
		definitions["tablet_long_%d" % index] = {"teleport": {"name": LONG_NAMES[index], "x": 10, "y": 10, "index": index}}

	var tablets: TabletState = TabletState.new()

	tablets._o5d755dbc(definitions)

	map.rail.bind(tablets, InventoryState.new())

	await wait_process_frames(6)

	var scroll: ScrollContainer = map.rail.list_scroll
	var list: Control = map.rail.list

	assert_eq(scroll.horizontal_scroll_mode, ScrollContainer.SCROLL_MODE_DISABLED, "no sideways scrolling")
	assert_lte(list.size.x, scroll.size.x + _o2f298c29, "the rows fit the list's width")
	assert_lte(scroll.size.x, map.rail.size.x + _o2f298c29, "and the list fits its frame")
