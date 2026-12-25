class_name BadgePickerPopup

extends MenuPopup















@onready var readout_title: Label = $"Frame/Container/Content/Body/Readout/Row/Lines/Title"
@onready var _o64db50d4: Label = $"Frame/Container/Content/Body/Readout/Row/Lines/Help"


@onready var _o06bf0ddf: Button = $"Frame/Container/Content/Body/Readout/Row/Membership"




@onready var _o5858e937: ScrollContainer = $"Frame/Container/Content/Body/Badges/Scroll"
@onready var grid: GridContainer = $"Frame/Container/Content/Body/Badges/Scroll/Content/Grid"
@onready var notes_label: Label = $"Frame/Container/Content/Body/Badges/Scroll/Content/Notes"


@onready var empty_label: Label = $"Frame/Container/Content/Body/Badges/Empty"





@onready var order_caption: Label = $"Frame/Container/Content/Body/Order/Row/Caption"
@onready var _o44aa75a4: HBoxContainer = $"Frame/Container/Content/Body/Order/Row/Slots"
@onready var _o0453a402: Label = $"Frame/Container/Content/Body/Order/Row/Hint"




@onready var preview: PanelContainer = $"Frame/Container/Content/Body/Preview"
@onready var _o580bb0af: Label = $"Frame/Container/Content/Body/Preview/Row/Caption"
@onready var _o4df9a887: NameIconRow = $"Frame/Container/Content/Body/Preview/Row/Icons"
@onready var _o455fb4dc: Label = $"Frame/Container/Content/Body/Preview/Row/Name"


@onready var buttons: PopupButtons = $"Frame/Container/Content/Body/Buttons"






var for_icons: bool = true


var badges: Array = []


var picks: Array[String] = []



var limit: int = 0
var shown: int = 0


var tier: int = 0


var _oaf6ae7ff: bool = false


var display_name: String = ""


var carried_slot: BadgeSlotElement = null


var _o01d600c5: PackedScene = preload("res://resources/badge_slot_element.tscn")






const _od9817c5c: int = 8






signal membership_requested






func _ready() -> void :
	super._ready()

	_o06bf0ddf.pressed.connect(_oc1b00fa0)








func _o4f77221b(held: Array, loadout: Dictionary, caps: Dictionary, member_tier: int, card_name: String) -> void :
	for_icons = true
	tier = member_tier
	limit = int(caps.get("storedIcons", 0))
	shown = int(caps.get("icons", 0))
	_oaf6ae7ff = bool(loadout.get("accountIcon", false))

	start(held, loadout.get("icons", []), card_name, "PROFILE_GROUP_NAME_ICONS")







func _o936868f1(held: Array, loadout: Dictionary, caps: Dictionary, card_name: String) -> void :
	for_icons = false
	limit = int(caps.get("featured", 0))
	shown = limit

	start(held, loadout.get("featured", []), card_name, "PROFILE_FEATURED")







func start(held: Array, current: Array, card_name: String, title: String) -> void :
	badges = held
	display_name = card_name
	picks = []
	carried_slot = null

	for key in current:

		if not str(key) in picks:
			picks.append(str(key))

	set_title(title)
	build_grid()
	_ob6d21bab()
	refresh()
	open()



func is_locked() -> bool:
	return for_icons and tier <= 0



func _o826d9d22() -> Array[String]:
	var offered: Array = []

	for entry in badges:
		var key: String = str(entry.get("family", "")) if entry is Dictionary else ""
		var family: Dictionary = BadgeText._o64a901df(key)


		if family.is_empty() or (for_icons and not BadgeText._oc98e1f64(family)):
			continue

		offered.append(key)

	return BadgeText._occ6c17f7(offered)



func _oe94f384b() -> Array[String]:
	var kept: Array[String] = []
	var offered: Array[String] = _o826d9d22()

	for key in picks:

		if key in offered:
			kept.append(key)

	return kept


func _o2616622a() -> Control:

	if is_locked():
		return _o06bf0ddf


	if grid.get_child_count() == 0:
		return buttons.decline_button

	return grid.get_child(0) as Control




func build_grid() -> void :
	var offered: Array[String] = _o826d9d22()
	var slots: Dictionary = {}

	for child in grid.get_children():
		var slot: BadgeSlotElement = child as BadgeSlotElement


		if slot.family in offered:
			slots[slot.family] = slot
		else:
			grid.remove_child(slot)
			slot.queue_free()

	grid.columns = clampi(offered.size(), 1, _od9817c5c)

	for index in offered.size():
		var key: String = offered[index]
		var slot: BadgeSlotElement = slots.get(key)


		if slot == null:
			slot = _o01d600c5.instantiate() as BadgeSlotElement

			grid.add_child(slot)
			slot.pressed.connect(handle_slot_pressed.bind(key))
			slot.gui_input.connect(_o3c9c1445.bind(slot))

		grid.move_child(slot, index)
		show_badge(slot, key)


		slot.disabled = is_locked()
		slot.set_draggable( not is_locked())


	_o5858e937.visible = not offered.is_empty()
	empty_label.visible = offered.is_empty()
	empty_label.text = tr("PROFILE_PICKER_EMPTY")

	UIManager._ocede837d(self)



func _ob6d21bab() -> void :

	while _o44aa75a4.get_child_count() > limit:
		var extra: Node = _o44aa75a4.get_child(_o44aa75a4.get_child_count() - 1)

		_o44aa75a4.remove_child(extra)
		extra.queue_free()

	while _o44aa75a4.get_child_count() < limit:
		var slot: BadgeSlotElement = _o01d600c5.instantiate() as BadgeSlotElement

		_o44aa75a4.add_child(slot)
		slot.badge_dropped.connect(_od2a54b3d.bind(slot))
		slot.drag_released.connect(_o05046598.bind(slot))
		slot.gui_input.connect(_o3c9c1445.bind(slot))

	UIManager._ocede837d(self)






func show_badge(slot: BadgeSlotElement, key: String, waiting: bool = false) -> void :
	var family: Dictionary = BadgeText._o64a901df(key)
	var tier_held: int = BadgeText._o5e1bed2e(family, int(BadgeText._o3968c4c1(badges, key).get("tier", 0)))
	var tooltip: String = BadgeText._o0b1c691b(family, tier_held) + "\n" + BadgeText.get_description(family, tier_held)


	if waiting:
		tooltip += "\n" + tr("PROFILE_ICON_WAITING") % BadgeText._o15703203(family)

	slot.display(key, BadgeText._o5cdbf949(family, tier_held), BadgeText._o8927ffcb(family, tier_held), waiting, 
		tooltip.strip_edges())



func refresh() -> void :
	var kept: Array[String] = _oe94f384b()

	for child in grid.get_children():
		var slot: BadgeSlotElement = child as BadgeSlotElement

		slot._o2f184447(slot.family in kept)
		slot._o85f865df(slot == carried_slot)

	_o04dece2e(kept)
	_o95665092(kept)
	_oce7e5c13(kept)
	_o4ddfa9ea(kept)

	_o06bf0ddf.visible = is_locked()
	buttons._o0df99a29( not is_locked())





func _o04dece2e(kept: Array[String]) -> void :
	order_caption.text = tr("PROFILE_ICONS_ORDER" if for_icons else "PROFILE_FEATURED_PREVIEW")
	_o0453a402.text = _ob63268cc()
	_o0453a402.visible = not is_locked()

	for index in _o44aa75a4.get_child_count():
		var slot: BadgeSlotElement = _o44aa75a4.get_child(index) as BadgeSlotElement


		if index >= kept.size():
			slot.clear()
		else:
			show_badge(slot, kept[index], index >= shown)

		slot.set_draggable( not is_locked())
		slot._oc854ee9a = not is_locked()
		slot._o85f865df(slot == carried_slot)


func _ob63268cc() -> String:

	if InputDeviceManager._ode4fd6e0():
		return tr("PROFILE_SLOTS_PAD_HELP") % InputDeviceManager._oc11e5cab("ui_pick_up")

	return tr("PROFILE_SLOTS_DRAG_HELP")





func _o95665092(kept: Array[String]) -> void :

	if is_locked():
		readout_title.text = tr("PROFILE_ICONS_MEMBERS")
		_o64db50d4.text = tr("PROFILE_ICONS_MEMBERS_HELP")

		return


	if not for_icons:
		readout_title.text = tr("PROFILE_PICKED") % [kept.size(), limit]
		_o64db50d4.text = tr("PROFILE_FEATURED_HELP")

		return

	_o64db50d4.text = tr("PROFILE_ICONS_PICK_HELP")


	if kept.is_empty():
		readout_title.text = tr("PROFILE_ICONS_READOUT_NONE") % [tier, shown]

		return

	readout_title.text = tr("PROFILE_ICONS_READOUT") % [mini(kept.size(), shown), kept.size(), tier]





func _oce7e5c13(kept: Array[String]) -> void :
	var lines: Array[String] = []


	if not for_icons:
		notes_label.hide()

		return

	for key in picks:
		var family: Dictionary = BadgeText._o64a901df(key)
		var place: int = kept.find(key) + 1


		if place > shown:
			lines.append(tr("PROFILE_ICON_WAITING") % BadgeText._o15703203(family))

		elif place == 0 and not family.is_empty() and BadgeText._o3968c4c1(badges, key).is_empty():
			lines.append(tr("PROFILE_ICON_NOT_HELD") % BadgeText._o15703203(family))

	notes_label.text = "\n".join(lines)
	notes_label.visible = not lines.is_empty()





func _o4ddfa9ea(kept: Array[String]) -> void :
	preview.visible = for_icons


	if not for_icons:
		return

	_o580bb0af.text = tr("PROFILE_ICONS_PREVIEW")
	_o4df9a887.set_textures(BadgeText._o6ff4d53b(BadgeText._oad1647cd(badges, kept, _oaf6ae7ff, shown), badges))
	_o455fb4dc.text = display_name




func handle_slot_pressed(key: String) -> void :

	if key in picks:
		picks.erase(key)

	elif _oe94f384b().size() < limit:
		picks.append(key)

	refresh()





func _od2a54b3d(source: BadgeSlotElement, target: BadgeSlotElement) -> void :
	place_badge(source.family, target.get_index())

	refresh()





func _o05046598(taken: bool, slot: BadgeSlotElement) -> void :

	if taken or slot.family.is_empty():
		return

	picks.erase(slot.family)

	refresh()






func _o3c9c1445(event: InputEvent, slot: BadgeSlotElement) -> void :

	if not event.is_action_pressed("ui_pick_up") and not (carried_slot != null and event.is_action_pressed("ui_accept")):
		return

	slot.accept_event()

	_o12dd4e58(slot)





func _o12dd4e58(target: BadgeSlotElement) -> void :
	var source: BadgeSlotElement = carried_slot

	carried_slot = null


	if source == null:
		carried_slot = target if not target.family.is_empty() and not is_locked() else null

	elif target.get_parent() == _o44aa75a4 and target != source:
		place_badge(source.family, target.get_index())

	elif target.get_parent() == grid and source.get_parent() == _o44aa75a4:
		picks.erase(source.family)

	refresh()




func _odf257bec() -> bool:

	if carried_slot == null:
		return false

	carried_slot = null

	refresh()

	return true







func place_badge(key: String, place: int) -> void :
	var kept: Array[String] = _oe94f384b()
	var from: int = kept.find(key)


	if key.is_empty():
		return


	if from >= 0 and place < kept.size():
		kept[from] = kept[place]
		kept[place] = key

	elif from >= 0:
		kept.remove_at(from)
		kept.append(key)

	elif kept.size() < limit:
		kept.insert(mini(place, kept.size()), key)

	else:
		kept[mini(place, kept.size() - 1)] = key

	set_order(kept)





func set_order(kept: Array[String]) -> void :
	var offered: Array[String] = _o826d9d22()
	var gone: Array[String] = []

	for key in picks:

		if not key in offered:
			gone.append(key)

	picks = kept.duplicate()
	picks.append_array(gone)


func _oc1b00fa0() -> void :
	handle_declined()

	membership_requested.emit()
