class_name Enchanter

extends Menu














@onready var frame: NinePatchRect = $"Frame"


@onready var _oa3d210dc: Button = $"Frame/Container/Tabs/Manual"
@onready var _o64c24af1: Button = $"Frame/Container/Tabs/Auto"


@onready var _occ292066: VBoxContainer = $"Frame/Container/Pane/Manual Page"
@onready var _ob7e95279: VBoxContainer = $"Frame/Container/Pane/Auto Page"


@onready var _odad94137: EnchanterSlot = $"Frame/Container/Pane/Manual Page/Top/Slots/Cells/Item/Slot"
@onready var _o64e1e760: EnchanterSlot = $"Frame/Container/Pane/Manual Page/Top/Slots/Cells/Shard/Slot"


@onready var _od56ad022: Label = $"Frame/Container/Pane/Manual Page/Top/Hint/Label"


@onready var _o479ceffc: Label = $"Frame/Container/Pane/Manual Page/Item Body/List/Name Row/Name"
@onready var item_holds_label: Label = $"Frame/Container/Pane/Manual Page/Item Body/List/Name Row/Holds"
@onready var _o1549ba8a: HBoxContainer = $"Frame/Container/Pane/Manual Page/Item Body/List/Name Row"
@onready var _o06e3ec01: Array[HBoxContainer] = [
	$"Frame/Container/Pane/Manual Page/Item Body/List/Enchantment 1", 
	$"Frame/Container/Pane/Manual Page/Item Body/List/Enchantment 2", 
	$"Frame/Container/Pane/Manual Page/Item Body/List/Enchantment 3"
]
@onready var _o4e97ca64: Label = $"Frame/Container/Pane/Manual Page/Item Body/List/Legacy"
@onready var _odaec4b52: Label = $"Frame/Container/Pane/Manual Page/Item Body/List/Empty"


@onready var odds_lines: Array[Label] = [
	$"Frame/Container/Pane/Manual Page/Odds Body/List/Line 1", 
	$"Frame/Container/Pane/Manual Page/Odds Body/List/Line 2", 
	$"Frame/Container/Pane/Manual Page/Odds Body/List/Line 3", 
	$"Frame/Container/Pane/Manual Page/Odds Body/List/Line 4"
]


@onready var go_button: Button = $"Frame/Container/Pane/Manual Page/Go"
@onready var result_label: Label = $"Frame/Container/Pane/Manual Page/Result/Label"


@onready var _of6f0f786: EnchanterSlot = $"Frame/Container/Pane/Auto Page/Slots/Cells/Item/Slot"
@onready var _od8ca1457: EnchanterSlot = $"Frame/Container/Pane/Auto Page/Slots/Cells/Shard/Slot"
@onready var _o9cca1735: EnchanterSlot = $"Frame/Container/Pane/Auto Page/Slots/Cells/Cleansing/Slot"


@onready var _o6204622f: Label = $"Frame/Container/Pane/Auto Page/Target Header/Line/Holds"


@onready var _o9bce67bd: Array[HBoxContainer] = [
	$"Frame/Container/Pane/Auto Page/Targets/List/Row 1", 
	$"Frame/Container/Pane/Auto Page/Targets/List/Row 2", 
	$"Frame/Container/Pane/Auto Page/Targets/List/Row 3"
]


@onready var _of0cf7b10: Array[Label] = [
	$"Frame/Container/Pane/Auto Page/Odds/List/Line 1", 
	$"Frame/Container/Pane/Auto Page/Odds/List/Line 2", 
	$"Frame/Container/Pane/Auto Page/Odds/List/Line 3"
]


@onready var _o216f4103: Button = $"Frame/Container/Pane/Auto Page/Buttons/Start"
@onready var stop_button: Button = $"Frame/Container/Pane/Auto Page/Buttons/Stop"
@onready var _o06bf0ddf: Button = $"Frame/Container/Pane/Auto Page/Buttons/Membership"


@onready var progress_lines: Array[Label] = [
	$"Frame/Container/Pane/Auto Page/Progress/List/Line 1", 
	$"Frame/Container/Pane/Auto Page/Progress/List/Line 2", 
	$"Frame/Container/Pane/Auto Page/Progress/List/Line 3"
]






var inventory: ContainerNode


var manual_item: int = -1
var manual_shard: int = -1
var auto_item: int = -1
var auto_shard: int = -1
var auto_cleansing: int = -1
var _od630b95c: Dictionary = {}


var odds: Dictionary = {}


var _o80cb8d43: Dictionary = {}



var targets: Array[Dictionary] = []


var preview: Dictionary = {}
var _o32bbc683: String = ""


var running: bool = false
var run: Dictionary = {}


var _o3f8abff2: Dictionary = {}



var pending_action: String = ""
var _o22fda26f: int = 0
var _oa838e5a9: String = ""


var result_generation: int = 0


var retry_generation: int = 0


var result_text: String = ""


var _o81e68513: String = ""



var practice: bool = false



var shown_rows: int = 1


var last_request: Dictionary = {}


var _o922595b7: Array[Dictionary] = []


var _of2f1dd07: int = - _o589a5fdf
var flush_pending: bool = false






const _oa4ac6dd3: String = "shardt"
const _oddc15acc: String = "shardtfailed"



const _o0f2dbc81: String = "enchant:PRACTICE_OPEN"


const _o83911b20: String = "enchant:PRACTICE_"


const PRACTICE_NO_AUTO: String = "enchant:PRACTICE_NO_AUTO"


const _o50512273: int = 5
const _of79b9277: Array[int] = [46, 47, 48]


const _oe5839001: float = 1000000.0


const _oa4e5e0ff: float = 0.25


const _oc5c10caf: float = 3.0


const _obb7e8619: Color = Color(1, 1, 1, 1)
const _o89038b08: Color = Color("#bdbdbd")
const _oa09f06ff: Color = Color("#8d8d8d")
const _o31cb174d: Color = Color("#ffd966")
const COLOUR_RED: Color = Color("#ff5a4a")


const _oc21bf6df: float = 0.35



const _o589a5fdf: int = 200


const _o424a4a07: StyleBox = preload("res://styles/simple_buttons/button_green.tres")
const _o056f67aa: StyleBox = preload("res://styles/simple_buttons/button_green_hover.tres")
const _oed74110e: StyleBox = preload("res://styles/simple_buttons/button_green_pressed.tres")
const _o46ccf488: StyleBox = preload("res://styles/simple_buttons/button.tres")
const _o3597969d: StyleBox = preload("res://styles/simple_buttons/button_hover.tres")
const _o6e561155: StyleBox = preload("res://styles/simple_buttons/button_pressed.tres")






func _ready() -> void :
	reset_targets()

	for row in range(_o9bce67bd.size()):
		get_choice(row).item_selected.connect(_obe4669ce.bind(row))
		_of3846c7d(row).pressed.connect(_o1021e017.bind(row, -1))
		_oca85b0db(row).pressed.connect(_o1021e017.bind(row, 1))

		var tick: Control = _od59ff176(row)


		if tick is BaseButton:
			tick.toggled.connect(_o63da814c.bind(row))

	StateHub.inventory.changed.connect(_o9e6beacc)
	StateHub.player.changed.connect(_of0d4bb4b)

	refresh()




func open() -> void :
	clear()

	show()



func close(_unused = null) -> void :
	clear()

	super.close()






func show_notification(message: String, colour: String = "") -> void :

	if message.begins_with(_o83911b20):
		practice = true


	if message == PRACTICE_NO_AUTO:
		set_tab(false)

	if not message.begins_with(_o0f2dbc81):
		return super.show_notification(message, colour)

	_o81e68513 = Utils._o21becd7d(message)

	refresh()


func clear() -> void :
	manual_item = -1
	manual_shard = -1
	auto_item = -1
	auto_shard = -1
	auto_cleansing = -1
	_od630b95c.clear()
	odds.clear()
	_o80cb8d43.clear()
	preview = {}
	_o32bbc683 = ""
	running = false
	run = {}
	_o3f8abff2 = {}
	pending_action = ""
	result_text = ""
	_o81e68513 = ""
	practice = false
	shown_rows = 1

	reset_targets()
	set_tab(false)


func reset_targets() -> void :
	targets.clear()

	for row in range(3):
		targets.append({"id": EnchantHandler._o8f387368, "min": 1, "on": row == 0})


func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory




func show_manual() -> void :
	set_tab(false)


func show_auto() -> void :
	if practice:
		return show_notification(PRACTICE_NO_AUTO)

	set_tab(true)




func set_tab(automatic: bool) -> void :

	if running and not automatic:
		automatic = true

	_oa3d210dc.set_pressed_no_signal( not automatic)
	_o64c24af1.set_pressed_no_signal(automatic)
	_occ292066.visible = not automatic
	_ob7e95279.visible = automatic

	refresh()


func _o1874ef5c() -> bool:
	return _ob7e95279.visible









func _ob80d8660(index: int, _count: int = 1) -> void :
	var slot: Dictionary = _o43968dbb(index)


	if str(slot.get("key", "")).is_empty() or slot.get("locked", false):
		return


	if _o1874ef5c():
		return _oc11ec78d(index)


	if index == manual_item:
		return take_manual_item()


	if index == manual_shard:
		return take_manual_shard()

	send(Opcodes.Enchant.Select, {"index_short": index})






func handle_select(index: int, is_shard: bool = false, _is_cleansing: bool = false) -> void :

	if is_shard:
		manual_shard = index
	else:
		manual_item = index

	result_text = ""
	_od630b95c[index] = _o85a26e9e(index)

	refresh()




func _oc11ec78d(index: int) -> void :

	if running:
		return show_notification(tr("ENCHANTER_AUTO_LOCKED"))


	if index in [auto_item, auto_shard, auto_cleansing]:
		return take_auto_index(index)

	var key: String = _o85a26e9e(index)


	if key == _oddc15acc:
		auto_cleansing = index
	elif key.begins_with(_oa4ac6dd3):
		auto_shard = index
	elif EnchantData._o9b6165be(key) and int(_o43968dbb(index).get("count", 1)) == 1:
		auto_item = index
	else:
		return show_notification(tr("ENCHANTER_CANNOT_PLACE"))

	_od630b95c[index] = key

	refresh()


func take_manual_item() -> void :
	manual_item = -1

	refresh()


func take_manual_shard() -> void :
	manual_shard = -1

	refresh()


func take_auto_item() -> void :
	take_auto_index(auto_item)


func take_auto_shard() -> void :
	take_auto_index(auto_shard)


func take_auto_cleansing() -> void :
	take_auto_index(auto_cleansing)




func take_auto_index(index: int) -> void :

	if running or index < 0:
		return


	if index == auto_item:
		auto_item = -1
	elif index == auto_shard:
		auto_shard = -1
	elif index == auto_cleansing:
		auto_cleansing = -1

	refresh()






func _o43968dbb(index: int) -> Dictionary:
	var slots: Array[Dictionary] = StateHub.inventory.slots

	return slots[index] if index >= 0 and index < slots.size() else {}




func _o85a26e9e(index: int) -> String:
	return str(_o43968dbb(index).get("key", ""))




func get_count(index: int) -> int:
	return int(_o43968dbb(index).get("count", 0)) if not _o85a26e9e(index).is_empty() else 0




func _of0a00cb9(index: int) -> Dictionary:
	return _o43968dbb(index).get("enchantments", {})




func _od6a47037(index: int) -> int:
	var key: String = _o85a26e9e(index)


	if key == _oddc15acc or not key.begins_with(_oa4ac6dd3):
		return 0

	return key.trim_prefix(_oa4ac6dd3).to_int()



func _o9e6beacc() -> void :

	if not visible:
		return


	if not pending_action.is_empty():
		result_generation += 1

		get_tree().create_timer(_oa4e5e0ff).timeout.connect(_oae61ac17.bind(result_generation))

		return

	_of3e82d09()
	refresh()


func _of3e82d09() -> void :

	if running:
		return

	if not _o1f703b2e(manual_item):
		manual_item = -1

	if not _o1f703b2e(manual_shard):
		manual_shard = -1

	if not _o1f703b2e(auto_item):
		auto_item = -1

	if not _o1f703b2e(auto_shard):
		auto_shard = -1

	if not _o1f703b2e(auto_cleansing):
		auto_cleansing = -1




func _o1f703b2e(index: int) -> bool:
	return index >= 0 and not _o85a26e9e(index).is_empty() and _o85a26e9e(index) == _od630b95c.get(index, "")


func _of0d4bb4b() -> void :

	if visible:
		refresh()


func _oe7c58fdf() -> void :

	if not is_instance_valid(inventory):
		return

	inventory._oecb4c6db()

	var indices: Array[int] = [manual_item, manual_shard]


	if _o1874ef5c():
		indices = [auto_item, auto_shard, auto_cleansing]

	for index in indices:
		var child: SlotElement = inventory.grid.get_child(index) as SlotElement if index >= 0 and \
		index < inventory.grid.get_child_count() else null


		if child:
			child._ofa41f7ba()







func _od598419b(item: int, shard: int) -> String:
	return "%d:%d:%s:%s:%s" % [item, shard, _o85a26e9e(item), _o85a26e9e(shard), str(_of0a00cb9(item))]





func _o0b132279(item: int, shard: int) -> Dictionary:
	return odds.get(_od598419b(item, shard), {})





func _o7bfe122e(item: int, shard: int) -> void :

	if item < 0 or shard < 0 or _od6a47037(shard) == 0:
		return

	var signature: String = _od598419b(item, shard)


	if odds.has(signature) or _o80cb8d43.has(signature):
		return

	_o80cb8d43[signature] = true

	send(Opcodes.Enchant.Odds, EnchantHandler.build_odds(item, shard))




func _o0d457cef(info: Dictionary) -> void :
	var signature: String = _od598419b(int(info.item), int(info.shard))

	odds[signature] = info
	_o80cb8d43.erase(signature)

	refresh()




func refresh() -> void :

	if not is_node_ready():
		return

	_oa3d210dc.disabled = running

	_o7bfe122e(manual_item, manual_shard)
	_o7bfe122e(auto_item, auto_shard)

	_o27c860f8()
	_oc33d4f69()
	_oe7c58fdf()


	_o6f24ea93()


func _o27c860f8() -> void :
	display_slot(_odad94137, manual_item)
	display_slot(_o64e1e760, manual_shard)

	var info: Dictionary = _o0b132279(manual_item, manual_shard)

	_o672542d5(info)

	_oda4d5e1e(odds_lines, [])
	set_go("ENCHANT", true, false)
	_od56ad022.text = tr("ENCHANTER_HINT_START")

	var lines: Array = []
	var shard_key: String = _o85a26e9e(manual_shard)
	var held: int = _of0a00cb9(manual_item).size() if manual_item >= 0 else 0


	if manual_shard < 0:
		lines.append([tr("ENCHANTER_NO_SHARD"), _oa09f06ff])

	elif shard_key == _oddc15acc:
		if manual_item < 0:
			lines.append([tr("ENCHANTER_CLEANSE_NO_ITEM"), _oa09f06ff])
		elif held > 0:
			lines.append([tr("ENCHANTER_CLEANSE_WIPES"), _obb7e8619])
			lines.append([tr("ENCHANTER_CLEANSE_COST"), _o89038b08])
			set_go("ENCHANTER_BUTTON_CLEANSE", false, true)
		else:
			lines.append([tr("ENCHANTER_CLEANSE_PLAIN"), _o31cb174d])


			if _o8d45e707(manual_item):
				lines.append([tr("ENCHANTER_DISMANTLE_WARNING"), COLOUR_RED])
				set_go("ENCHANTER_BUTTON_DISMANTLE", false, true)
			else:
				lines.append([tr("ENCHANTER_CANNOT_DISMANTLE"), COLOUR_RED])
				set_go("ENCHANTER_BUTTON_DISMANTLE", false, false)

	elif manual_item < 0:
		lines.append([tr("ENCHANTER_ODDS_NEED_ITEM"), _oa09f06ff])

	elif info.is_empty() and not EnchantData._o9b6165be(_o85a26e9e(manual_item)):
		lines.append([tr("ENCHANTER_NOTHING_FITS"), COLOUR_RED])

	elif info.is_empty():
		lines.append([tr("ENCHANTER_ODDS_WAITING"), _oa09f06ff])
	else:
		lines.append_array(_o6275dcc9(info))


		if int(info.held) > 0:
			lines.append([tr("ENCHANTER_ALREADY"), _o31cb174d])
		elif not (info.pool as Array).is_empty():
			set_go("ENCHANT", true, true)
			_od56ad022.text = tr("ENCHANTER_HINT_READY")

	_oda4d5e1e(odds_lines, lines)

	if not result_text.is_empty():
		result_label.text = result_text
	elif not _o81e68513.is_empty():
		result_label.text = _o81e68513
	else:
		result_label.text = tr("ENCHANTER_RESULT_NONE")





func _o8d45e707(index: int) -> bool:
	return bool(Utils._o18db31c8(_o85a26e9e(index)).get("disenchantable", true))




func _o6275dcc9(info: Dictionary) -> Array:
	var lines: Array = []
	var tier: int = _od6a47037(int(info.shard))
	var slots: int = int(info.slots)
	var pool: Array = info.pool


	var shard_line: String = "ENCHANTER_ODDS_SHARD" if tier > 1 else "ENCHANTER_ODDS_SHARD_ONE"

	lines.append([fill(shard_line, {"chance": format_ppm(int(info.success_ppm)), "tier": tier}), _obb7e8619])


	if slots > 1:
		lines.append([fill("ENCHANTER_ODDS_EXTRA", {"chance": format_ppm(int(info.extra_ppm)), "count": slots - 1}), 
			_o89038b08])
	elif slots == 1:
		lines.append([tr("ENCHANTER_ODDS_NO_EXTRA"), _o89038b08])


	if pool.is_empty() or slots == 0:
		lines.append([tr("ENCHANTER_NOTHING_FITS"), COLOUR_RED])
	elif pool.has(_of79b9277[0]):
		lines.append([fill("ENCHANTER_ODDS_POOL_PRISMATIC", {"count": pool.size()}), _o89038b08])
	elif pool.size() == 1:
		lines.append([tr("ENCHANTER_ODDS_POOL_ONE"), _o89038b08])
	else:
		lines.append([fill("ENCHANTER_ODDS_POOL", {"count": pool.size()}), _o89038b08])

	return lines




func _o672542d5(info: Dictionary) -> void :
	var empty: bool = manual_item < 0

	_odaec4b52.visible = empty
	_o1549ba8a.visible = not empty
	_o4e97ca64.visible = false

	for row in _o06e3ec01:
		row.visible = false


	if empty:
		return

	var key: String = _o85a26e9e(manual_item)
	var definition: Dictionary = Utils._o18db31c8(key)
	var rarity: int = int(definition.get("rarity", Modules.ItemRarity.Common))
	var enchantments: Dictionary = _of0a00cb9(manual_item)
	var ids: Array[int] = EnchantData._o93a5fe67(enchantments)
	var category: String = EnchantData.get_category(key)
	var slots: int = int(info.get("slots", 0))

	_o479ceffc.text = str(definition.get("name", key))
	_o479ceffc.add_theme_color_override("font_color", Color(Modules._oe81e8a0e.get(rarity, "#ffffff")))


	if slots > 0:
		item_holds_label.text = fill("ENCHANTER_HOLDS", {"rarity": tr(Modules._o37a56d1b.get(rarity, "")), 
			"slots": slots})
	else:
		item_holds_label.text = tr(Modules._o37a56d1b.get(rarity, ""))

	for index in range(_o06e3ec01.size()):
		var row: HBoxContainer = _o06e3ec01[index]
		var badge: TextureRect = row.get_node("Badge")
		var line: Label = row.get_node("Label")
		var note: Label = row.get_node("Note")

		row.visible = index < maxi(maxi(slots, ids.size()), 1)
		note.text = ""


		if index >= ids.size():
			badge.texture = null
			line.text = tr("ENCHANTER_EMPTY_SLOT")
			line.add_theme_color_override("font_color", _oa09f06ff)
			continue

		var id: int = ids[index]
		var level: int = EnchantData._ocb2bb598(EnchantData.get_entry(enchantments, id))
		var works: bool = EnchantData._oc27fca16(id, category) and not EnchantData.is_retired(id)

		badge.texture = EnchantData._o06142e06(id, level)
		line.text = EnchantData.get_label(id, level)
		line.add_theme_color_override("font_color", Color(EnchantData._o57111ce7(id)) if works else _oa09f06ff)


		if slots > 0 and index >= slots:
			note.text = tr("ENCHANTER_OVER_LIMIT")
			note.add_theme_color_override("font_color", _oa09f06ff)

		elif EnchantData._oe9cc67e8(id, category):
			note.text = tr("ENCHANTER_LEGACY")
			note.add_theme_color_override("font_color", _o31cb174d)
			_o4e97ca64.visible = true






func set_go(text_key: String, green: bool, enabled: bool) -> void :
	go_button.text = tr(text_key)
	go_button.disabled = not enabled

	go_button.add_theme_stylebox_override("normal", _o424a4a07 if green else _o46ccf488)
	go_button.add_theme_stylebox_override("hover", _o056f67aa if green else _o3597969d)
	go_button.add_theme_stylebox_override("pressed", _oed74110e if green else _o6e561155)
	go_button.add_theme_stylebox_override("focus", _oed74110e if green else _o6e561155)


func _oc33d4f69() -> void :
	display_slot(_of6f0f786, auto_item)
	display_slot(_od8ca1457, auto_shard)
	display_slot(_o9cca1735, auto_cleansing)

	var member: bool = _o4513696d()
	var info: Dictionary = _o0b132279(auto_item, auto_shard)
	var slots: int = _oa833d897()

	_o6204622f.text = "" if auto_item < 0 else fill("ENCHANTER_TARGET_HOLDS", 
		{"item": str(Utils._o18db31c8(_o85a26e9e(auto_item)).get("name", "")), "slots": slots})

	for row in range(_o9bce67bd.size()):
		refresh_row(row, slots, info, member)

	_o6c44656c(member)
	_o3169cbd9()

	_o216f4103.disabled = not member or running or not _o66b7f35b()
	stop_button.disabled = not running
	stop_button.visible = member
	_o06bf0ddf.visible = not member







func refresh_row(row: int, slots: int, info: Dictionary, member: bool) -> void :
	var target: Dictionary = targets[row]
	var tier: int = _od6a47037(auto_shard)
	var choice: OptionButton = get_choice(row)
	var tick: Control = _od59ff176(row)
	var used: bool = row < slots
	var editable: bool = member and not running and not info.is_empty() and used


	if tick is BaseButton:
		(tick as BaseButton).set_pressed_no_signal(target.on and used)
		(tick as BaseButton).disabled = not editable
		tick.modulate.a = 1.0 if used else _oc21bf6df

	var ids: Array[int] = [EnchantHandler._o8f387368]


	if not info.is_empty():
		ids = _o3336e1f3(row, info, slots)



	var waiting: bool = running or (info.is_empty() and auto_item >= 0 and auto_shard >= 0)

	if waiting and not ids.has(int(target.id)):
		ids.append(int(target.id))


	if not ids.has(int(target.id)):
		target.id = EnchantHandler._o8f387368

	_o4b79bf17(choice, ids)
	choice.select(choice.get_item_index(int(target.id)))
	choice.disabled = not editable or not target.on

	var prismatic: bool = EnchantData._od7313965(int(target.id))
	var level_label: Label = _o9bce67bd[row].get_node("Level/Label")
	var minus: Button = _of3846c7d(row)
	var plus: Button = _oca85b0db(row)


	if tier > 0:
		target.min = clampi(int(target.min), 1, tier)

	_o9bce67bd[row].get_node("Min").text = tr("ENCHANTER_NO_LEVEL") if prismatic else tr("ENCHANTER_MIN")
	level_label.text = "" if prismatic else str(target.min)

	minus.disabled = not editable or not target.on or prismatic or tier == 0 or int(target.min) <= 1
	plus.disabled = not editable or not target.on or prismatic or tier == 0 or int(target.min) >= tier

	var alpha: float = 1.0 if target.on and used else _oc21bf6df


	choice.modulate.a = alpha
	_o9bce67bd[row].get_node("Min").modulate.a = alpha


	for part in [minus, _o9bce67bd[row].get_node("Level"), plus]:
		part.modulate.a = 0.0 if prismatic else alpha

	minus.focus_mode = Control.FOCUS_NONE if prismatic else Control.FOCUS_ALL
	plus.focus_mode = Control.FOCUS_NONE if prismatic else Control.FOCUS_ALL







func _o3336e1f3(row: int, info: Dictionary, slots: int) -> Array[int]:
	var taken: Array[int] = []
	var ids: Array[int] = [EnchantHandler._o8f387368]
	var pool: Array = info.get("pool", [])

	for other in range(targets.size()):

		if other != row and targets[other].on and other < slots:
			taken.append(int(targets[other].id))

	for id in pool:

		if int(id) != _of79b9277[0] and not taken.has(int(id)):
			ids.append(int(id))

	var prismatic_taken: bool = false

	for id in taken:
		prismatic_taken = prismatic_taken or _of79b9277.has(id)


	if pool.has(_of79b9277[0]) and _od6a47037(auto_shard) >= _o50512273 and not prismatic_taken:
		ids.append_array(_of79b9277)

	return ids





func _o4b79bf17(choice: OptionButton, ids: Array[int]) -> void :

	if str(choice.get_meta("ids", "")) == str(ids):
		return

	choice.clear()

	for id in ids:

		if id == EnchantHandler._o8f387368:
			choice.add_item(tr("ENCHANTER_ANY"), id)
		else:
			choice.add_icon_item(EnchantData._o06142e06(id, 0), EnchantData.get_display_name(id), id)

	choice.set_meta("ids", str(ids))




func _o6c44656c(member: bool) -> void :
	var lines: Array = []


	if not member:
		lines.append([tr("ENCHANTER_MEMBERS_ONLY"), COLOUR_RED])
		lines.append([tr("ENCHANTER_MEMBERS_NOTE"), _o89038b08])

	elif running:
		lines.append_array(_o296c0261())
	elif auto_item < 0 or auto_shard < 0 or auto_cleansing < 0:
		lines.append([tr("ENCHANTER_AUTO_INPUTS"), _oa09f06ff])
	elif preview.is_empty():
		lines.append([tr("ENCHANTER_AUTO_WAITING"), _oa09f06ff])
	else:
		lines.append_array(_o296c0261())

	_oda4d5e1e(_of0cf7b10, lines)


func _o296c0261() -> Array:
	var status: int = int(preview.get("status", -1))

	match status:
		Modules.AutoEnchantStatus.Ready, Modules.AutoEnchantStatus.NeedsConfirm:
			var shard_odds: Dictionary = _o0b132279(auto_item, auto_shard)
			var enough: int = int(preview.enough_percent)
			var chance: String = fill("ENCHANTER_AUTO_CHANCE", {"one_in": format_one_in(int(preview.match_ppm)), 
				"chance": format_ppm(int(shard_odds.get("success_ppm", 0)))})

			return [
				[chance, _obb7e8619], 
				[fill("ENCHANTER_AUTO_EXPECTED", {
					"shards": get_count_text("ENCHANTER_COUNT_SHARDS", int(preview.expected_shards)), 
					"cleansing": get_count_text("ENCHANTER_COUNT_CLEANSING", int(preview.expected_cleansing))
				}), _o89038b08], 
				[fill("ENCHANTER_AUTO_ENOUGH", {"percent": enough}), _o31cb174d if enough < 50 else _o89038b08]
			]

		Modules.AutoEnchantStatus.NotMember:
			return [[tr("ENCHANTER_MEMBERS_ONLY"), COLOUR_RED]]

		Modules.AutoEnchantStatus.MissingInput:
			return [[tr("ENCHANTER_AUTO_INPUTS"), _oa09f06ff]]

		Modules.AutoEnchantStatus.WrongShard:
			return [[tr("ENCHANTER_STATUS_WRONG_SHARD"), COLOUR_RED]]

		Modules.AutoEnchantStatus.CannotRoll:
			return [[tr("ENCHANTER_STATUS_CANNOT_ROLL"), COLOUR_RED]]

		Modules.AutoEnchantStatus.AlreadyMatches:
			return [[tr("ENCHANTER_STATUS_ALREADY_MATCHES"), _o31cb174d]]

		Modules.AutoEnchantStatus.BadTarget:
			return [[tr("ENCHANTER_STATUS_BAD_TARGET"), COLOUR_RED]]

		Modules.AutoEnchantStatus.Busy:
			return [[tr("ENCHANTER_STATUS_BUSY"), _o31cb174d]]

		Modules.AutoEnchantStatus.Unavailable:
			return [[tr("ENCHANTER_STATUS_UNAVAILABLE"), _o31cb174d]]

	return []


func _o3169cbd9() -> void :
	var lines: Array = []


	if run.is_empty() and not running:
		lines.append([tr("ENCHANTER_PROGRESS_IDLE"), _oa09f06ff])
	else:

		if running:
			lines.append([tr("ENCHANTER_PROGRESS_RUNNING"), _obb7e8619])
		else:
			lines.append([_o8cb56742(int(run.get("reason", Modules.AutoEnchantStop.Stopped))), _o89038b08])

		lines.append([_o3d99ce74(run), _o89038b08])


		var summary: String = EnchantData.get_summary(_o3f8abff2)

		lines.append([fill("ENCHANTER_PROGRESS_LAST", {"enchantments": summary if not summary.is_empty() else
			tr("ENCHANTER_NOTHING")}), _o89038b08])

	_oda4d5e1e(progress_lines, lines)




func _o3d99ce74(info: Dictionary) -> String:
	return fill("ENCHANTER_PROGRESS_USED", {
		"shards": get_count_text("ENCHANTER_COUNT_SHARDS", int(info.get("shards_used", 0))), 
		"cleansing": get_count_text("ENCHANTER_COUNT_CLEANSING", int(info.get("cleansing_used", 0))), 
		"successes": get_count_text("ENCHANTER_COUNT_SUCCESSES", int(info.get("successes", 0)))
	})





func get_count_text(key: String, count: int) -> String:
	return fill(key + "_ONE" if count == 1 else key, {"count": Utils._obad342f3(count)})





func _o8cb56742(reason: int) -> String:

	if reason == Modules.AutoEnchantStop.Moved:
		return tr("ENCHANTER_END_ITEM_CHANGED")

	var names: Array = Modules.AutoEnchantStop.keys()
	var member: String = names[reason] if reason >= 0 and reason < names.size() else "Stopped"

	return tr("ENCHANTER_END_" + _o70bb756d(member))




static func _o70bb756d(member: String) -> String:
	var snake: String = ""

	for index in range(member.length()):
		var character: String = member[index]


		if index > 0 and character == character.to_upper() and character != character.to_lower():
			snake += "_"

		snake += character.to_upper()

	return snake





func display_slot(slot: EnchanterSlot, index: int) -> void :

	if index < 0:
		slot.clear()
	else:
		slot.display(_o43968dbb(index))





static func _oda4d5e1e(labels: Array[Label], lines: Array) -> void :
	for index in range(labels.size()):
		var used: bool = index < lines.size()

		labels[index].visible = used
		labels[index].text = lines[index][0] if used else ""


		if used:
			labels[index].add_theme_color_override("font_color", lines[index][1])




func get_row_count() -> int:
	return clampi(int(_o0b132279(auto_item, auto_shard).get("slots", 1)), 1, _o9bce67bd.size())



func _oa833d897() -> int:
	if auto_item < 0 or auto_shard < 0:
		shown_rows = 1
	elif not _o0b132279(auto_item, auto_shard).is_empty():
		shown_rows = get_row_count()

	return shown_rows


func get_choice(row: int) -> OptionButton:
	return _o9bce67bd[row].get_node("Choice")


func _od59ff176(row: int) -> Control:
	return _o9bce67bd[row].get_node("Tick")


func _of3846c7d(row: int) -> Button:
	return _o9bce67bd[row].get_node("Minus")


func _oca85b0db(row: int) -> Button:
	return _o9bce67bd[row].get_node("Plus")





func _obe4669ce(index: int, row: int) -> void :
	targets[row].id = get_choice(row).get_item_id(index)

	refresh()





func _o63da814c(pressed: bool, row: int) -> void :
	targets[row].on = pressed

	refresh()





func _o1021e017(row: int, step: int) -> void :
	targets[row].min = clampi(int(targets[row].min) + step, 1, maxi(_od6a47037(auto_shard), 1))

	refresh()


func _o0573bd53() -> Array:
	var wire: Array = []

	for row in range(get_row_count()):
		var target: Dictionary = targets[row]


		if row > 0 and not target.on:
			wire.append({"id": EnchantHandler._o4195d86f, "min": 0})
		else:
			wire.append({"id": int(target.id), "min": 1 if EnchantData._od7313965(int(target.id)) else int(target.min)})

	return wire




func _o4513696d() -> bool:
	return StateHub.player._oac782ffe()


func _o6f24ea93() -> void :

	if not _o4513696d() or running or auto_item < 0 or auto_shard < 0 or auto_cleansing < 0:
		return


	if _o0b132279(auto_item, auto_shard).is_empty():
		return

	var payload: Dictionary = EnchantHandler._o93181848(auto_item, auto_shard, auto_cleansing, _o0573bd53())
	var signature: String = str(payload) + _od598419b(auto_item, auto_shard) + ":%d:%d" % [get_count(auto_shard), 
		get_count(auto_cleansing)]


	if signature == _o32bbc683:
		return

	_o32bbc683 = signature
	preview = {}

	send(Opcodes.Enchant.AutoPreview, payload)




func _obe3c0b9f(info: Dictionary) -> void :
	preview = info


	if running and int(info.get("status", -1)) != Modules.AutoEnchantStatus.Ready:
		running = false


	if _odd03c425(info):
		retry_preview()

	refresh()





static func _odd03c425(info: Dictionary) -> bool:
	var status: int = int(info.get("status", -1))

	return status == Modules.AutoEnchantStatus.Busy or status == Modules.AutoEnchantStatus.Unavailable


func retry_preview() -> void :
	retry_generation += 1

	get_tree().create_timer(_oc5c10caf).timeout.connect(_od07109da.bind(retry_generation))




func _od07109da(generation: int) -> void :

	if generation != retry_generation or not visible or not _o1874ef5c() or running or not _odd03c425(preview):
		return

	_o32bbc683 = ""

	refresh()


func _o66b7f35b() -> bool:
	var status: int = int(preview.get("status", -1))

	return status == Modules.AutoEnchantStatus.Ready or status == Modules.AutoEnchantStatus.NeedsConfirm


func handle_start() -> void :

	if _o216f4103.disabled:
		return

	var enchantments: Dictionary = _of0a00cb9(auto_item)
	var needs_confirm: bool = int(preview.get("status", -1)) == Modules.AutoEnchantStatus.NeedsConfirm


	if preview.is_empty():
		needs_confirm = not EnchantData._o93a5fe67(enchantments).is_empty()


	if not needs_confirm:
		return start_run(false)

	var template: String = "ENCHANTER_CONFIRM_WIPE_ONE" if enchantments.size() == 1 else "ENCHANTER_CONFIRM_WIPE"
	var message: String = fill(template, {"item": str(Utils._o18db31c8(_o85a26e9e(auto_item)).get("name", "")), 
		"enchantments": EnchantData.get_summary(enchantments)})

	ask_confirmation(message, start_run.bind(true), "CONTINUE", "CANCEL")




func start_run(confirm_wipe: bool) -> void :
	send(Opcodes.Enchant.AutoStart, EnchantHandler._o93181848(auto_item, auto_shard, auto_cleansing, 
		_o0573bd53(), confirm_wipe, true))

	running = true
	run = {}
	_o3f8abff2 = {}

	refresh()


func handle_stop() -> void :

	if not running:
		return

	send(Opcodes.Enchant.AutoStop, {})




func _oecc1abbe(info: Dictionary) -> void :
	remember_success(info)

	running = true
	run = info

	refresh()




func _oa8f0c1f2(info: Dictionary) -> void :
	remember_success(info)

	running = false
	run = info
	_o32bbc683 = ""

	_of3e82d09()
	refresh()


	if not visible:
		return

	var summary: String = _o8cb56742(int(info.reason)) + "\n" + _o3d99ce74(info)
	var enchantments: String = EnchantData.get_summary(info.get("enchantments", {}))


	if not enchantments.is_empty():
		summary += "\n" + fill("ENCHANTER_PROGRESS_LAST", {"enchantments": enchantments})

	show_notification(summary)




func remember_success(info: Dictionary) -> void :

	if int(info.get("successes", 0)) <= int(run.get("successes", 0)):
		return

	_o3f8abff2 = info.get("enchantments", {})


func handle_membership() -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game:
		game.interface.toggle("in_app_store")




func handle_go() -> void :

	if go_button.disabled or manual_item < 0 or manual_shard < 0:
		return

	var item_name: String = str(Utils._o18db31c8(_o85a26e9e(manual_item)).get("name", ""))


	if _o85a26e9e(manual_shard) != _oddc15acc:
		return _o3145e7f9("enchant")


	if _of0a00cb9(manual_item).is_empty():
		ask_confirmation(fill("ENCHANTER_CONFIRM_DISMANTLE", {"item": item_name}), _o3145e7f9.bind("dismantle"), 
			"ENCHANTER_BUTTON_DISMANTLE", "CANCEL")
	else:
		ask_confirmation(fill("ENCHANTER_CONFIRM_CLEANSE", {"item": item_name}), _o3145e7f9.bind("cleanse"), 
			"ENCHANTER_BUTTON_CLEANSE", "CANCEL")




func _o3145e7f9(action: String) -> void :
	pending_action = action
	_o22fda26f = get_count(manual_shard)
	_oa838e5a9 = _o85a26e9e(manual_item)

	send(Opcodes.Enchant.Confirm, {"index_short": manual_item, "shardIndex_short": manual_shard})




func _oae61ac17(generation: int = -1) -> void :

	if (generation >= 0 and generation != result_generation) or pending_action.is_empty():
		return

	var shard_left: int = get_count(manual_shard) if _o1f703b2e(manual_shard) else 0
	var used: int = maxi(_o22fda26f - shard_left, 0)
	var enchantments: Dictionary = _of0a00cb9(manual_item) if _o85a26e9e(manual_item) == _oa838e5a9 else {}

	match pending_action:
		"enchant":

			if not EnchantData._o93a5fe67(enchantments).is_empty():
				var template: String = "ENCHANTER_RESULT_ENCHANTED_ONE" if used == 1 else "ENCHANTER_RESULT_ENCHANTED"

				result_text = fill(template, {"count": used, "enchantments": EnchantData.get_summary(enchantments)})
			else:
				result_text = fill("ENCHANTER_RESULT_FAILED_ONE" if used == 1 else "ENCHANTER_RESULT_FAILED", {"count": used})

		"cleanse":
			result_text = tr("ENCHANTER_RESULT_CLEANSED")

		"dismantle":
			result_text = tr("ENCHANTER_RESULT_DISMANTLED")

	pending_action = ""


	_o81e68513 = ""

	_of3e82d09()
	refresh()








func send(opcode: int, payload: Dictionary) -> void :
	last_request = {"opcode": opcode, "payload": payload}

	_o922595b7.append(last_request)


	if not flush_pending:
		flush_outbox()


func flush_outbox() -> void :
	flush_pending = false

	while not _o922595b7.is_empty():
		var wait: int = _of2f1dd07 + _o589a5fdf - Time.get_ticks_msec()


		if wait > 0 and is_inside_tree():
			flush_pending = true
			get_tree().create_timer(wait / 1000.0).timeout.connect(flush_outbox)

			return

		var next: Dictionary = _o922595b7.pop_front()

		Network.send(Packets.Enchant, int(next.opcode), next.payload)

		_of2f1dd07 = Time.get_ticks_msec()





func fill(key: String, values: Dictionary) -> String:
	return tr(key).format(values, EnchantData._o628068d3)




static func format_ppm(ppm: int) -> String:
	return EnchantData.format_number(ppm / 10000.0) + "%"




static func format_one_in(ppm: int) -> String:

	if ppm >= int(_oe5839001) or ppm <= 0:
		return EnchantData.translate("ENCHANTER_EVERY_TIME") if ppm > 0 else "-"

	var value: float = _oe5839001 / ppm


	if value >= 100.0:
		return EnchantData.translate("ENCHANTER_ONE_IN").format({"count": Utils._obad342f3(roundi(value))}, 
			EnchantData._o628068d3)

	return EnchantData.translate("ENCHANTER_ONE_IN").format({"count": EnchantData.format_number(snappedf(value, 0.1))}, 
		EnchantData._o628068d3)
