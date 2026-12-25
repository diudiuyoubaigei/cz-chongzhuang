extends GutTest















var saved_locale: String = ""


var saved_layout: Dictionary = {}
var _o9c197fe6: bool = false


var storage_script: Script = null
var settings_bytes: PackedByteArray = PackedByteArray()






const _o3c3c67d9: Script = preload("res://tests/fixtures/no_save_storage.gd")
const _o6b7a8288: Script = preload("res://tests/hooks/pre_run_no_saves.gd")


const _o2f298c29: float = 1.0


const _o7ff4a528: float = 24.0






func before_all() -> void :
	settings_bytes = _o6b7a8288._o730b1b9e(Storage)
	storage_script = Storage.get_script()

	Storage.set_script(_o3c3c67d9)


func after_all() -> void :
	Storage.set_script(storage_script)


func _o7594f807() -> void :
	saved_locale = TranslationServer.get_locale()
	saved_layout = Modules.GameSettings.hud_layout.duplicate(true)
	_o9c197fe6 = Modules.GameSettings.sidebar_hidden

	Modules.GameSettings.hud_layout = {}
	Modules.GameSettings.sidebar_hidden = false


func _o8d502f94() -> void :
	TranslationServer.set_locale(saved_locale)

	Modules.GameSettings.hud_layout = saved_layout
	Modules.GameSettings.sidebar_hidden = _o9c197fe6

	await wait_process_frames(2)

	assert_eq(_o6b7a8288._o730b1b9e(Storage), settings_bytes, "the settings file is byte for byte as it was found")


func make_gui() -> GUI:
	var gui: GUI = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	await wait_process_frames(6)

	gui.hud.show()

	await wait_process_frames(2)

	return gui




func _oc51d5035(locale: String) -> void :
	TranslationServer.set_locale(locale)

	await wait_process_frames(6)




func drawn(control: Control) -> Rect2:
	var transform: Transform2D = control.get_global_transform_with_canvas()

	return Rect2(transform.origin, control.size * transform.get_scale())





func _o300ad90e(gui: GUI, label: String) -> void :
	var screen: Rect2 = gui.control.get_viewport_rect().grow(_o2f298c29)
	var column: Rect2 = drawn(gui.sidebar.buttons)
	var chat: Rect2 = drawn(gui.chatbox.frame)
	var rtl: bool = gui.control.is_layout_rtl()

	assert_true(screen.encloses(column), "%s: the column %s is on the screen %s" % [label, column, screen])
	assert_true(screen.encloses(chat), "%s: the chat frame %s is on the screen %s" % [label, chat, screen])

	if rtl:
		assert_lte(column.position.x, _o7ff4a528, "%s: the column is against the left edge" % label)
		assert_gt(chat.get_center().x, screen.get_center().x, "%s: the chat is on the right" % label)
	else:
		assert_gte(column.end.x, gui.control.get_viewport_rect().end.x - _o7ff4a528, "%s: the column is against the right edge" % label)
		assert_lt(chat.get_center().x, screen.get_center().x, "%s: the chat is on the left" % label)






func _o17dfad0e(gui: GUI, label: String) -> void :
	var screen: Rect2 = gui.control.get_viewport_rect()
	var bag: Rect2 = drawn(gui._o134c327c)
	var column: Rect2 = drawn(gui.sidebar.buttons)

	assert_true(screen.grow(_o2f298c29).encloses(bag), "%s: the bag %s is on the screen %s" % [label, bag, screen])
	assert_gt(bag.get_center().x, screen.get_center().x, "%s: the bag is on the right" % label)
	assert_false(bag.grow( - _o2f298c29).intersects(column), "%s: the bag %s is clear of the column %s" % [label, bag, column])
	assert_eq(gui.inventory.grid.is_layout_rtl(), gui.control.is_layout_rtl(), "%s: its slots read the language's way" % label)





func _oc3459aec(gui: GUI, label: String) -> void :
	var column: Rect2 = drawn(gui.sidebar.buttons)
	var handle: Rect2 = drawn(gui.sidebar._o7573ca23)
	var drawn_left: bool = column.get_center().x < gui.control.get_viewport_rect().get_center().x
	var flipped: bool = gui.sidebar._o7573ca23.texture_normal == gui.sidebar._o73142c32

	assert_eq(flipped, drawn_left, "%s: the handle art matches the edge the column is drawn against" % label)
	assert_eq(handle.get_center().x > column.get_center().x, drawn_left, "%s: the handle is on the inner side" % label)


func _oc1d8e9c5() -> void :
	TranslationServer.set_locale("en")

	var gui: GUI = await make_gui()

	_o300ad90e(gui, "en")
	_oc3459aec(gui, "en")

	await _oc51d5035("ar")

	_o300ad90e(gui, "ar")
	_oc3459aec(gui, "ar")

	await _oc51d5035("en")

	_o300ad90e(gui, "en again")

	await _oc51d5035("ar")

	_o300ad90e(gui, "ar again")



func _of0ce40dc() -> void :
	TranslationServer.set_locale("ar")

	var gui: GUI = await make_gui()

	_o300ad90e(gui, "ar login")
	_oc3459aec(gui, "ar login")

	await _oc51d5035("en")

	_o300ad90e(gui, "en after ar login")
	_oc3459aec(gui, "en after ar login")


func _o39d60fe3() -> void :
	TranslationServer.set_locale("ar")

	var gui: GUI = await make_gui()

	_o17dfad0e(gui, "ar login")

	await _oc51d5035("en")

	_o17dfad0e(gui, "en")

	await _oc51d5035("ar")

	_o17dfad0e(gui, "ar again")


func _o53fa363d() -> void :
	TranslationServer.set_locale("ar")

	var gui: GUI = await make_gui()
	var screen: Rect2 = gui.control.get_viewport_rect()

	gui.sidebar.is_hidden = true
	gui.sidebar._oe96edf93(false)

	await wait_process_frames(2)

	assert_lte(drawn(gui.sidebar.buttons).end.x, screen.position.x + _o2f298c29, "the parked column is off the left edge")
	assert_true(screen.grow(_o2f298c29).encloses(drawn(gui.sidebar._o7573ca23)), "its handle stays on screen")

	gui.sidebar.is_hidden = false
	gui.sidebar._oe96edf93(false)

	await wait_process_frames(2)

	_o300ad90e(gui, "ar shown again")



func _o8295db9a() -> void :
	var room: Rect2 = Rect2(0.0, 0.0, 1000.0, 600.0)
	var home: Rect2 = Rect2(0.0, 40.0, 400.0, 0.0)
	var hud: Rect2 = Rect2(0.0, 0.0, 300.0, 120.0)
	var height: Callable = func(_width: float) -> float: return 30.0

	var spot: Rect2 = GUI._oac2ccd70(GUI._o3f245ab4(room, home, GUI._oac2ccd70(hud, 1000.0), Rect2(), Rect2(), height), 1000.0)

	assert_eq(GUI._oac2ccd70(hud, 1000.0), Rect2(700.0, 0.0, 300.0, 120.0), "a rect reflects across the width")
	assert_false(GUI._oac2ccd70(Rect2(), 1000.0).has_area(), "an empty rect stays empty")
	assert_almost_eq(spot.size.x, 400.0, _o2f298c29, "the banner keeps its width beside a HUD on the left")
	assert_gte(spot.position.x, hud.end.x, "and stands clear of it")



func _o9fb323a0() -> void :
	TranslationServer.set_locale("en")

	var gui: GUI = await make_gui()
	var tracker: DraggableTracker = gui.quest_tracker
	var width: float = gui.control.get_viewport_rect().size.x

	if tracker._o1becad28():
		pass_test("this machine has the quest tracker placed by hand")

		return

	var english: float = drawn(tracker.frame).get_center().x

	await _oc51d5035("ar")

	var arabic: float = drawn(tracker.frame).get_center().x

	assert_almost_eq(arabic, width - english, _o2f298c29, "in Arabic the tracker sits at the mirror of its English place")

	await _oc51d5035("en")

	assert_almost_eq(drawn(tracker.frame).get_center().x, english, _o2f298c29, "and back in English it is where it was")
