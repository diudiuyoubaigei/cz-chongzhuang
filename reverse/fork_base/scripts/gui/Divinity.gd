class_name Divinity

extends Menu









@onready var frame: NinePatchRect = $"Frame"


@onready var grid: GridContainer = $"Frame/Grid"


@onready var quick_divinity_popup: MenuPopup = $"Quick Divinity Popup"


@onready var _o5fca71eb: Label = $"Quick Divinity Popup/Frame/Container/Content/Body/Info/Label"






var divinity_level: int = 1


var divinity_element: PackedScene = preload("res://resources/divinity_element.tscn")


var _o04cfd8f8: PackedScene = preload("res://resources/quick_divinity_slot.tscn")


var quick_slot: TextureButton = null


var _ode936d55: int = 0



var built: bool = false


var active_divinities: Dictionary = {}






signal quick_divinity_changed(key: String)






func _ready() -> void :
	register_popups([quick_divinity_popup])

	quick_divinity_popup.set_title("QUICK_DIVINITY")
	_o5fca71eb.text = "QUICK_DIVINITY_DRAG_HINT"
	quick_divinity_popup.accepted.connect(_o8956568a)

	StateHub.colosseum.changed.connect(refresh_gating)



func _o546305d2() -> int:
	var _0: Dictionary = StateHub.colosseum._o73f50fb1


	if StateHub.colosseum._o2335fb9f() and _0.has(Modules.Skills.Divinity):
		return int(_0[Modules.Skills.Divinity])

	return divinity_level



func refresh_gating() -> void :
	var _1: int = _o546305d2()

	for _2 in grid.get_children():
		if _2 is DivinityElement:
			_2.disabled = _2.level > _1


func open() -> void :
	if not built:
		built = true

		if "divinities" in Utils.divinity_definitions:
			handle_list(Utils.divinity_definitions.divinities)

		_o6e2d6dae()

	super.open()


func _o6e2d6dae() -> void :
	refresh_gating()

	for _3 in grid.get_children():
		if not _3 is DivinityElement:
			continue

		if _3.key in active_divinities:
			_3.set_pressed_no_signal(active_divinities[_3.key])


func handle_list(_4: Array) -> void :

	if grid.get_child_count() > 0:
		return

	for _5 in _4:
		var _6: DivinityElement = divinity_element.instantiate() as DivinityElement


		grid.add_child(_6)

		_6.update(_5)


		_6.pressed.connect(_ocb515c39.bind(_6))


		_6.quick_divinity_requested.connect(_o89fc5196)


	_o6d35d3a7()

	_oa6cac7a7()


	UIManager._ocede837d(self)


func _o6d35d3a7() -> void :
	quick_slot = _o04cfd8f8.instantiate()

	grid.add_child(quick_slot)


	quick_slot.divinity_dropped.connect(_ob9eac1f3)


	quick_slot.pressed.connect(_o3fa282b4)

	quick_slot.tooltip.set_text("[center]" + tr("QUICK_DIVINITY") + "[/center]")


func _o582d7c4e(_7: Dictionary) -> void :

	if "level" in _7:
		divinity_level = _7.level

	refresh_gating()



func _ocb515c39(_8: DivinityElement) -> void :
	_8.set_pressed_no_signal(false)


	if _8._o258d2f20():
		return


	if _8.key == "":
		return


	if Time.get_ticks_msec() - _ode936d55 < 300:
		return

	_ode936d55 = Time.get_ticks_msec()

	Network.send(Packets.Divinity, Opcodes.Divinity.Toggle, {
		"key_string" = _8.key
	})



func _oec91322d(_9: Dictionary) -> void :

	if not "key" in _9 or not "status" in _9:
		return


	active_divinities[_9.key] = _9.status

	var _10: DivinityElement = _o77ef79a9(_9.key) as DivinityElement

	if _10:
		_10.set_pressed_no_signal(_9.status)


	if _9.key == Modules.GameSettings.quick_divinity:
		quick_divinity_changed.emit(_9.key if _9.status else "")


func _o89fc5196(_11: DivinityElement) -> void :

	if _11.key == Modules.GameSettings.quick_divinity:
		clear_quick_divinity()
		return

	clear_quick_divinity_indicator()

	Modules.GameSettings.quick_divinity = _11.key
	_11._o9f0e3d07(true)

	Storage.save(Modules.GameSettings, true)


	_oebbd92ac()

	_oe3345a50()




func _ob9eac1f3(_12: String) -> void :

	if _12 == Modules.GameSettings.quick_divinity:
		return

	var _13: DivinityElement = _o77ef79a9(_12)

	if not _13:
		return

	clear_quick_divinity_indicator()

	Modules.GameSettings.quick_divinity = _13.key
	_13._o9f0e3d07(true)

	Storage.save(Modules.GameSettings, true)


	_oebbd92ac()

	_oe3345a50()



func _oe3345a50() -> void :
	var _14: String = Modules.GameSettings.quick_divinity

	quick_divinity_changed.emit(_14 if active_divinities.get(_14, false) else "")


func _o3fa282b4() -> void :
	var _15: String = Modules.GameSettings.quick_divinity

	if _15 == "":

		show_quick_divinity_hint()
	else:

		clear_quick_divinity()


func show_quick_divinity_hint() -> void :
	quick_divinity_popup.open()



func _o8956568a() -> void :
	quick_divinity_popup.close()


func _of8d9f4a4() -> void :
	var _16: String = Modules.GameSettings.quick_divinity

	if _16 == "":
		return

	if Time.get_ticks_msec() - _ode936d55 < 300:
		return

	_ode936d55 = Time.get_ticks_msec()

	Network.send(Packets.Divinity, Opcodes.Divinity.Toggle, {
		"key_string" = _16
	})


func _o77ef79a9(_17: String) -> DivinityElement:
	for _18 in grid.get_children():
		if _18 is DivinityElement:
			if _18.key == _17:
				return _18

	return null


func clear_quick_divinity() -> void :
	clear_quick_divinity_indicator()

	Modules.GameSettings.quick_divinity = ""

	Storage.save(Modules.GameSettings, true)

	_oebbd92ac()

	quick_divinity_changed.emit("")


func clear_quick_divinity_indicator() -> void :
	for _19 in grid.get_children():
		if _19 is DivinityElement:
			_19._o9f0e3d07(false)


func _oa6cac7a7() -> void :
	var _20: String = Modules.GameSettings.quick_divinity

	if _20 == "":
		return

	var _21: DivinityElement = _o77ef79a9(_20)

	if _21:
		_21._o9f0e3d07(true)

	_oebbd92ac()


func _oebbd92ac() -> void :
	if not quick_slot:
		return

	var _22: String = Modules.GameSettings.quick_divinity

	if _22 == "":
		quick_slot.icon.texture = null
		return

	var _23: Modules.Effects = Utils._o71fb74ae(_22)

	if _23 in Resources._ocd899892:
		quick_slot.icon.texture = Resources._ocd899892[_23].normal
	else:
		quick_slot.icon.texture = null
