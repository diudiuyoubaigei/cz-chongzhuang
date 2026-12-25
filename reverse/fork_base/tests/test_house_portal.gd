extends GutTest


















var panel: HousePortal


var saved_fade_duration: float = 0.0
var saved_packer: RefCounted
var _o9fad003a: String = ""






const PORTAL_KEY: String = "miscellaneous_portal_blue"


const PORTAL_INSTANCE: String = "decoration-17"





func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0

func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration

func _o7594f807() -> void :
	saved_packer = Network.packer
	_o9fad003a = Modules.USERNAME

	Network.packer = EchoPacker.new()
	Network.send_queue.clear()

	panel = (load("res://scenes/gui/elements/house_portal.tscn") as PackedScene).instantiate() as HousePortal

	add_child_autofree(panel)

func _o8d502f94() -> void :
	Network.send_queue.clear()
	Network.packer = saved_packer
	Modules.USERNAME = _o9fad003a






func _o41ea2b91(_0: String, _1: String = "", _2: Array = []) -> Dictionary:
	var _3: Array = []

	for _4 in _2:
		_3.append({"warp": _4[0], "name": _4[1]})

	return {
		"opcode": Opcodes.Housing.Portal, 
		"instance": PORTAL_INSTANCE, 
		"key": PORTAL_KEY, 
		"name": _1, 
		"destination": _0, 
		"destinations": _3
	}


func _o59ccacbc(_5: int) -> PackedByteArray:
	return PackedByteArray([(_5 >> 8) & 255, _5 & 255])


func _od530ce23(_6: String) -> PackedByteArray:
	var _7: PackedByteArray = _o59ccacbc(_6.to_utf8_buffer().size())

	_7.append_array(_6.to_utf8_buffer())

	return _7





func _o86d4d357(_8: String = "", _9: String = "") -> Decoration:
	var _10: Decoration = (load("res://scenes/entities/decoration.tscn") as PackedScene).instantiate() as Decoration

	add_child_autofree(_10)

	_10.key = PORTAL_KEY
	_10.type = Modules.EntityType.Decoration
	_10.instance = PORTAL_INSTANCE
	_10.display_name = Utils._o2d088361(PORTAL_KEY)
	_10._o73b7a1c1(_8, _9)

	return _10




func _odbd43e78() -> void :
	var _11: PackedByteArray = PackedByteArray([Packets.Housing, Opcodes.Housing.Portal])

	_11.append_array(_od530ce23(PORTAL_INSTANCE))
	_11.append_array(_od530ce23(PORTAL_KEY))
	_11.append_array(_od530ce23("Moon Gate"))
	_11.append_array(_od530ce23("Mudwich"))
	_11.append_array(PackedByteArray([2, 3]))
	_11.append_array(_od530ce23("Undersea"))
	_11.append_array(PackedByteArray([5]))
	_11.append_array(_od530ce23("Lakesworld"))

	var _12: Dictionary = HousingHandler.read(IncomingPacket.new(_11))

	assert_eq(_12.instance, PORTAL_INSTANCE)
	assert_eq(_12.key, PORTAL_KEY)
	assert_eq(_12.name, "Moon Gate")
	assert_eq(_12.destination, "Mudwich")
	assert_eq(_12.destinations, [{"warp": 3, "name": "Undersea"}, {"warp": 5, "name": "Lakesworld"}])


func _ob448fff6() -> void :
	var _13: PackedByteArray = PackedByteArray([Packets.Housing, Opcodes.Housing.PortalRename])

	_13.append_array(_od530ce23("warps:PORTAL_NAME_REFUSED"))

	assert_eq(HousingHandler.read(IncomingPacket.new(_13)).refusal, "warps:PORTAL_NAME_REFUSED")




func _o514ef171() -> void :
	panel.display(_o41ea2b91("Mudwich", "", [[3, "Undersea"], [5, "Lakesworld"], [6, "Patsow"]]))

	assert_true(panel.visible, "the panel opens on the packet")
	assert_eq(panel._oe9a5c057.text, "Mudwich")
	assert_false(panel._o3be4157f.disabled, "a portal that leads somewhere can be travelled")
	assert_eq(panel.choices_grid.columns, 2, "two warps to a row")

	var _14: Array = panel.choices_grid.get_children().map( func(_15: Button) -> String: return _15.text)

	assert_eq(_14, ["Undersea", "Lakesworld", "Patsow"], "every other warp, once each")
	assert_false(_14.has("Mudwich"), "and never the one it already leads to")
	assert_false(panel._of8b6c0a4.visible)


func _o47e243c0() -> void :
	panel.display(_o41ea2b91("", "", [[1, "Mudwich"]]))

	assert_eq(panel._oe9a5c057.text, tr("PORTAL_NOWHERE"))
	assert_true(panel._o3be4157f.disabled)
	assert_eq(panel._o9d13b887.text, tr("PORTAL_CHOOSE_DESTINATION"))


func _ob116370d() -> void :
	panel.display(_o41ea2b91("Mudwich"))

	assert_eq(panel.choices_grid.get_child_count(), 0)
	assert_true(panel._of8b6c0a4.visible)


func _o371dde8b() -> void :
	panel.display(_o41ea2b91("Mudwich", "", [[3, "Undersea"], [5, "Lakesworld"]]))
	panel.display(_o41ea2b91("Undersea", "", [[1, "Mudwich"], [5, "Lakesworld"]]))

	assert_eq(panel.choices_grid.get_child_count(), 2)
	assert_eq((panel.choices_grid.get_child(0) as Button).text, "Mudwich")


func _o26fb6633() -> void :
	panel.display(_o41ea2b91("Mudwich"))

	assert_eq(panel.title_label.text, Utils._o2d088361(PORTAL_KEY))

	panel.display(_o41ea2b91("Mudwich", "Moon Gate"))

	assert_eq(panel.title_label.text, "Moon Gate")


func _ob4ba22c7() -> void :
	panel.display(_o41ea2b91("Mudwich", "", [[3, "Undersea"]]))

	(panel.choices_grid.get_child(0) as Button).pressed.emit()

	var _16: PackedByteArray = Network.send_queue[0]

	assert_eq(_16[0], Packets.Housing)
	assert_eq(_16[1], Opcodes.Housing.PortalAttune)
	assert_eq(_16[_16.size() - 1], 3, "the warp goes by its ordinal")


func _oe599ea7d() -> void :
	panel.display(_o41ea2b91("Mudwich"))

	panel._o3be4157f.pressed.emit()

	assert_eq(Network.send_queue[0][1], Opcodes.Housing.PortalTravel)
	assert_false(panel.visible)



func _o3ba212a6() -> void :
	panel.display(_o41ea2b91("Mudwich", "Moon Gate", [[3, "Undersea"]]))

	for _17 in panel.find_children("*", "Control", true, false):
		if not (_17 is Label or _17 is Button) or (_17 is Button and (_17 as Button).text.is_empty()):
			continue

		var _18: Control = _17 as Control

		assert_gte(_18.get_theme_font_size("font_size"), 16, str(panel.get_path_to(_18)))





func _od8481624() -> void :
	panel.display(_o41ea2b91("Mudwich", "Moon Gate"))

	panel.rename_button.pressed.emit()

	assert_true(panel.rename_popup.visible)
	assert_eq(panel.rename_field.text, "Moon Gate", "the field opens on the current name")
	assert_false(panel.rename_error.visible)
	assert_eq(panel.rename_field.max_length, 16, "no longer than the server takes")

	var _19: float = panel.rename_popup.frame_size.y

	panel.rename_field.text = "  Star Gate "
	panel.rename_popup.accepted.emit()

	var _20: PackedByteArray = Network.send_queue[0]

	assert_eq(_20[1], Opcodes.Housing.PortalRename)
	assert_true(_20.slice(_20.size() - 9).get_string_from_utf8() == "Star Gate", "the name goes trimmed")

	panel._o7eb75bae("warps:PORTAL_NAME_LENGTH;min=2;max=16")

	assert_true(panel.rename_popup.visible, "a refused name leaves the popup up")
	assert_true(panel.rename_error.visible)
	assert_string_contains(panel.rename_error.label.text, "16", "the refusal names the bounds")
	assert_gt(panel.rename_popup.frame_size.y, _19, "and the popup grows to hold it")

	panel._o7eb75bae("")

	assert_false(panel.rename_popup.visible, "a name that took closes the popup")


func _o17f9bcda() -> void :
	panel.display(_o41ea2b91("Mudwich"))
	panel.rename_button.pressed.emit()

	panel._o9596cabb("A very long refusal that wraps. ".repeat(6))

	await wait_process_frames(3)

	var _21: Rect2 = (panel.rename_popup.get_node("Frame") as Control).get_global_rect().grow(1.0)
	var _22: Rect2 = (panel.rename_popup._oca25c803() as Control).get_global_rect()

	assert_true(_21.encloses(_22), "the buttons stay inside the frame: %s in %s" % [_22, _21])


func _o54ecb5cb() -> void :
	panel.display(_o41ea2b91("Mudwich"))
	panel.rename_button.pressed.emit()

	panel.close()

	assert_false(panel.rename_popup.visible)
	assert_false(panel.visible)




func _o03350953() -> void :
	var _23: Decoration = _o86d4d357("Mudwich")
	var _24: EntityInfo = _23._o70ed819d()

	assert_false(_24.visible, "an unnamed portal wears nothing")

	_23._o73b7a1c1("Mudwich", "Moon Gate")

	assert_true(_24.visible, "a named one wears its name")
	assert_string_contains(_24.name_label.text, "Moon Gate")
	assert_lt(_24.position.y, _24._o23468efb, "over the art, clear of its top")

	_23._o73b7a1c1("Mudwich", "")

	assert_false(_24.visible, "and clearing the name takes it away")


func _o413972db() -> void :
	var _25: Decoration = _o86d4d357("Mudwich")

	assert_eq(_25._oc3b0d926(Modules._oa5ebe96e.Travel), "Mudwich")
	assert_eq(_25._oc3b0d926(Modules._oa5ebe96e.Examine), Utils._o2d088361(PORTAL_KEY))

	_25._o73b7a1c1("Mudwich", "Moon Gate")

	assert_eq(_25._oc3b0d926(Modules._oa5ebe96e.Travel), "Moon Gate")
	assert_eq(_25._oc3b0d926(Modules._oa5ebe96e.Examine), "Moon Gate")



func _o42981974() -> void :
	var _26: OptionMenu = autofree(OptionMenu.new()) as OptionMenu
	var _27: Housing = autofree(Housing.new()) as Housing

	_27.is_inside_house = true
	_26._o761915c6(_27)

	Modules.USERNAME = "passerby"

	var _28: Array[String] = _26._o4addb0ac(_o86d4d357("Mudwich"))

	assert_true(_28.has(Modules._oa5ebe96e.Travel))
	assert_false(_28.has(Modules._oa5ebe96e.Interact), "the trip is listed once")

	_27.is_owner = true

	var _29: Array[String] = _26._o4addb0ac(_o86d4d357("Mudwich"))

	assert_true(_29.has(Modules._oa5ebe96e.Travel))
	assert_true(_29.has(Modules._oa5ebe96e.Interact), "the owner still opens the panel")

	assert_false(_26._o4addb0ac(_o86d4d357()).has(Modules._oa5ebe96e.Travel), "nowhere to travel")


func _o06ebc82e() -> void :
	var _30: EntityListElement = (load("res://resources/entity_list_element.tscn") as PackedScene).instantiate() as EntityListElement

	add_child_autofree(_30)

	_30.update(_o86d4d357("Mudwich", "[b]Gate"), Modules._oa5ebe96e.Travel, 1)

	assert_string_contains(_30.entity_name.text, Utils._o17a407cb("[b]Gate"))
	assert_eq(_30.option_label.text, tr("OPTION_TRAVEL"))






class EchoPacker extends RefCounted:



	func pack(_31: PackedByteArray) -> PackedByteArray:
		return _31
