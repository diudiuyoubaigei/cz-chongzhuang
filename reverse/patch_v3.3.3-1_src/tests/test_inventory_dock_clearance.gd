extends GutTest























var gui: GUI


var saved_fade_duration: float = 0.0
var saved_gui_scale: int = 0
var _o4f15db2a: Dictionary = {}
var _o78c7fac1: Vector2i = Vector2i.ZERO
var _o79da9840: Window.ContentScaleAspect = Window.CONTENT_SCALE_ASPECT_IGNORE
var saved_locale: String = ""






const _ob741d00a: int = 0
const _o1b4a26cc: int = 3



const _oc8e37bbb: Dictionary[String, Vector2i] = {
	"16:9": Vector2i(800, 450), 
	"16:10": Vector2i(800, 500), 
	"4:3": Vector2i(800, 600), 
	"iPhone": Vector2i(978, 450), 
	"Android": Vector2i(1000, 450), 
	"ultrawide": Vector2i(1075, 450)
}



const _o1437d748: Array[Array] = [
	["16:9", _o1b4a26cc], 
	["ultrawide", _o1b4a26cc], 
	["iPhone", _ob741d00a], 
	["4:3", _o1b4a26cc], 
	["Android", _o1b4a26cc], 
	["16:10", _ob741d00a]
]


const _o1f0fb467: Dictionary = {}
const _o10979194: Dictionary = {"sidebar": {"x": 0.0, "y": 0.75}}
const _o660dd3a1: Dictionary = {"sidebar": {"x": 1.0, "y": 0.75}}


const _o2f298c29: float = 0.75





func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration

func _o7594f807() -> void :
	var root: Window = get_tree().root

	saved_gui_scale = Modules.GameSettings.gui_scale
	_o4f15db2a = Modules.GameSettings.hud_layout.duplicate(true)
	_o78c7fac1 = root.content_scale_size
	_o79da9840 = root.content_scale_aspect
	saved_locale = TranslationServer.get_locale()

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

func _o8d502f94() -> void :
	var root: Window = get_tree().root

	root.content_scale_aspect = _o79da9840
	root.content_scale_size = _o78c7fac1

	Modules.GameSettings.gui_scale = saved_gui_scale
	Modules.GameSettings.hud_layout = _o4f15db2a

	TranslationServer.set_locale(saved_locale)






func _o7749144f(shape: String, scale: int, column: Dictionary) -> void :
	var root: Window = get_tree().root

	root.content_scale_aspect = Window.CONTENT_SCALE_ASPECT_IGNORE
	root.content_scale_size = _oc8e37bbb[shape]

	Modules.GameSettings.gui_scale = scale
	Modules.GameSettings.hud_layout = column.duplicate(true)

	await wait_process_frames(2)

	gui.handle_gui_scale(scale)


	await wait_process_frames(4)




func _oc51d5035(locale: String) -> void :
	TranslationServer.set_locale(locale)

	await wait_process_frames(6)


func _o75e8c496() -> void :
	gui.store.show()

	await wait_process_frames(2)

	gui.store.set_global_panel_visible(true)

	await wait_process_frames(3)




func _oaa0243ad(key: String) -> void :
	var menu: Menu = gui.interfaces[key] as Menu

	match key:
		"profile":
			(menu as Profile).select_page(Enums.ProfilePage.Equipment)
		"token_store":
			menu.set("buys_items", true)
		"gift_exchange":
			menu.set("state", {"stage": Enums.GiftExchangeStage.Letter})

	if key == "store":
		await _o75e8c496()

		return

	menu.show()

	await wait_process_frames(3)




func _oe1504c89(key: String) -> void :
	if key == "store":
		gui.store.set_global_panel_visible(false)

	(gui.interfaces[key] as Menu).hide()

	await wait_process_frames(2)




func _o7b2b1b9c(menu: Menu) -> Array[Rect2]:
	var rects: Array[Rect2] = [menu.get_frame().get_global_rect()]

	for panel in menu._oe37831ad:
		if panel.is_visible_in_tree():
			rects.append(panel.get_global_rect())

	return rects


func _o6ccbacf9() -> Array[Rect2]:
	var rects: Array[Rect2] = [gui._o134c327c.get_global_rect()]

	if gui.inventory.buttons_frame.is_visible_in_tree():
		rects.append(gui.inventory.buttons_frame.get_global_rect())

	return rects





func _o456e8582(first: Rect2, second: Rect2) -> float:
	var shared: Rect2 = first.intersection(second)

	return 0.0 if shared.size.x <= _o2f298c29 or shared.size.y <= _o2f298c29 else minf(shared.size.x, shared.size.y)




func is_on_screen(rect: Rect2) -> bool:
	return gui.control.get_viewport_rect().grow(_o2f298c29).encloses(rect)


func _o78206a4c() -> Rect2:
	return gui.sidebar.buttons.get_global_rect()


func _o2e668be8() -> bool:
	return gui._o134c327c.get_global_rect().get_center().x > gui.control.get_viewport_rect().get_center().x


func _o3c37ae32() -> float:
	return gui.control.get_viewport_rect().end.x - gui._o134c327c.get_global_rect().end.x


func _o8e871a2c() -> float:
	return - roundf(gui.sidebar._of8dc0781()) * gui.inventory._oba231ad7()


func _o112a26ee() -> bool:
	var grid: Control = gui.inventory.grid
	var count: int = grid.get_child_count()
	var columns: int = (grid as GridContainer).columns if grid is GridContainer else 6

	for index in [0, columns - 1, count - columns, count - 1]:
		var slot: Control = grid.get_child(index) as Control
		var under: Control = ControlPicker._ob780c487(gui, slot.get_global_transform_with_canvas() * (slot.size * 0.5))

		if under == null or not (under == slot or slot.is_ancestor_of(under)):
			return false

	return true


func _o08696445() -> void :
	await _o7749144f("16:9", _ob741d00a, _o1f0fb467)
	await _o81aea14c("the column where the scene puts it")


func _o3c52a948() -> void :
	await _o7749144f("16:9", _ob741d00a, _o10979194)
	await _o81aea14c("the column on the left")

	assert_lt(_o78206a4c().get_center().x, gui.control.get_viewport_rect().get_center().x, "the column is on the left")
	assert_almost_eq(_o3c37ae32(), _o8e871a2c(), 1.0, "the bag rests where the column rests by default")




func _o81aea14c(where: String) -> void :
	await _o75e8c496()

	var inventory: Rect2 = gui._o134c327c.get_global_rect()
	var frame: Rect2 = gui.store.get_frame().get_global_rect()
	var panel: Rect2 = gui.store.global_panel.get_global_rect()

	assert_true(gui.inventory.visible, "%s: the inventory docks beside the store" % where)
	assert_true(gui.store._o5ad8730a(), "%s: the store reads the bag beside it" % where)
	assert_true(_o2e668be8(), "%s: the bag is on the right" % where)
	assert_eq(_o456e8582(inventory, _o78206a4c()), 0.0, "%s: the bag is clear of the column" % where)

	for rect in _o7b2b1b9c(gui.store):
		for bag in _o6ccbacf9():
			assert_eq(_o456e8582(rect, bag), 0.0, "%s: nothing of the store lies over the bag (%s over %s)" % [where, rect, bag])

	assert_true(_o112a26ee(), "%s: every corner slot of the bag takes the pointer" % where)


	assert_lt(panel.position.x, frame.position.x, "%s: the community panel opens left of the frame" % where)
	assert_almost_eq(frame.end.x, inventory.position.x, 1.0, "%s: the frame meets the bag on its left" % where)

	await _oe1504c89("store")



func _o98085ef2() -> void :
	await _o7749144f("16:9", _ob741d00a, _o1f0fb467)

	var store: Store = gui.store
	var frame: Control = store.get_frame()
	var authored_centre: float = (store.frame_offsets.x + store.frame_offsets.y) * 0.5

	await _o75e8c496()

	var left: float = minf(frame.offset_left, store.global_panel.offset_left)
	var right: float = maxf(frame.offset_right, store.global_panel.offset_right)

	assert_almost_eq((left + right) * 0.5, authored_centre, 0.01, "the frame and the panel share the frame's centre")
	assert_almost_eq(right - left, frame.size.x + store.global_panel.size.x, 0.01, "and sit side by side")
	assert_almost_eq(store.get_footprint().size.x, right - left, 0.01, "the footprint spans both")

	store.set_global_panel_visible(false)

	await wait_process_frames(3)

	assert_almost_eq(frame.offset_left, store.frame_offsets.x, 0.01, "without its panel the frame is where the scene put it")
	assert_almost_eq(frame.offset_right, store.frame_offsets.y, 0.01, "on both edges")
	assert_almost_eq(store.get_footprint().size.x, frame.size.x, 0.01, "and the footprint is the frame alone")

	await _oe1504c89("store")


func _oc5ed489a() -> void :
	await _oc522a559(_o1f0fb467)


func _oc811e4cc() -> void :
	await _oc522a559(_o10979194)



func _odb05271e() -> void :

	for cluster in [gui.sidebar, gui.inventory]:
		(cluster as Control).position.x -= Modules._o9e538697.UI_TOUCH_OFFSET

	var shapes: Array[String] = ["4:3", "16:10", "16:9", "iPhone"]

	await _oc522a559(_o1f0fb467, shapes)
	await _oc522a559(_o10979194, shapes)



func _o526e33e0() -> void :
	await _oc51d5035("ar")
	await _o7749144f("16:9", _ob741d00a, _o1f0fb467)

	assert_true(gui.control.is_layout_rtl(), "the interface reads right to left")
	assert_lt(_o78206a4c().get_center().x, gui.control.get_viewport_rect().get_center().x, "the column is on the left")
	assert_true(gui.inventory.grid.is_layout_rtl(), "the slots still read right to left")

	await _o81aea14c("Arabic")

	assert_almost_eq(_o3c37ae32(), _o8e871a2c(), 1.0, "Arabic: the bag rests where the column rests by default")

	await _oaa0243ad("bank")

	assert_eq(_o2a664f8d("bank", "bank in Arabic"), 1, "the bank docks beside the bag")

	await _oe1504c89("bank")

	await _o7749144f("16:9", _ob741d00a, _o660dd3a1)

	var column: Rect2 = _o78206a4c()
	var bag: Rect2 = gui._o134c327c.get_global_rect()

	assert_gt(column.get_center().x, gui.control.get_viewport_rect().get_center().x, "a placed column is on the right")
	assert_true(_o2e668be8(), "and the bag with it")
	assert_lte(bag.end.x, column.position.x + _o2f298c29, "beside it, on its left")
	assert_lt(column.position.x - bag.end.x, 24.0, "and close to it")

	await _o81aea14c("Arabic, the column placed on the right")


func _o57ff01e3() -> void :
	await _oc51d5035("ar")
	await _oc522a559(_o1f0fb467, ["16:9", "4:3", "iPhone"])





func _oc522a559(column: Dictionary, shapes: Array[String] = []) -> void :
	var side: String = "left" if column == _o10979194 else "scene's"
	var visit: Array = _oc8e37bbb.keys() if shapes.is_empty() else Array(shapes)
	var checked: int = 0

	for shape in visit:
		for scale in [_ob741d00a, _o1b4a26cc]:
			await _o7749144f(shape, scale, column)

			for key in gui._o517d93ef:

				if key == "pet_pack":
					continue

				await _oaa0243ad(key)

				checked += _o2a664f8d(key, "%s on %s at scale %d, the column on the %s side" % [key, shape, scale, side])

				await _oe1504c89(key)

	assert_gt(checked, 15 * visit.size(), "the sweep reaches every docked panel on every screen")




func _o5d37df91() -> void :
	var checked: int = 0

	for column in [_o1f0fb467, _o10979194]:
		var side: String = "left" if column == _o10979194 else "scene's"


		if column == _o10979194:
			await _o7749144f("16:9", _ob741d00a, _o1f0fb467)
			await _oaa0243ad("store")
			await _o7749144f("16:9", _o1b4a26cc, _o10979194)

			checked += _o2a664f8d("store", "store as the column crossed to the left under it")

			await _oe1504c89("store")

		for key in gui._o517d93ef:
			if key == "pet_pack":
				continue

			await _o7749144f("16:9", _ob741d00a, column)
			await _oaa0243ad(key)

			for change in _o1437d748:
				await _o7749144f(change[0], change[1], column)

				checked += _o2a664f8d(key, "%s left open into %s at scale %d, the column on the %s side" % [key, change[0], change[1], side])

			await _oe1504c89(key)

	assert_gt(checked, 150, "every docked panel is taken through every change")







func _o2a664f8d(key: String, where: String) -> int:
	var menu: Menu = gui.interfaces[key] as Menu

	if not menu._o67871f8a() or not gui.inventory.visible:
		fail_test("%s: the inventory did not dock" % where)

		return 0

	assert_true(_o2e668be8(), "%s: the bag is on the right" % where)
	assert_eq(_o456e8582(gui._o134c327c.get_global_rect(), _o78206a4c()), 0.0, "%s: the bag is clear of the column" % where)

	for rect in _o7b2b1b9c(menu):
		for bag in _o6ccbacf9():
			assert_eq(_o456e8582(rect, bag), 0.0, "%s: nothing lies over the bag (%s over %s)" % [where, rect, bag])

		assert_true(is_on_screen(rect), "%s: the panel is on screen (%s)" % [where, rect])

	assert_true(is_on_screen(gui._o134c327c.get_global_rect()), "%s: the bag is on screen" % where)
	assert_true(_o112a26ee(), "%s: every corner slot of the bag takes the pointer" % where)

	return 1
