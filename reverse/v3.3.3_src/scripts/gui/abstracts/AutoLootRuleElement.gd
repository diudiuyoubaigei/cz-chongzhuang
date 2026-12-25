class_name AutoLootRuleElement

extends Button









@onready var container: Tooltip = $"Container"


@onready var _o95c25fec: AutoLootChip = $"Container/Action"


@onready var chips: HBoxContainer = $"Container/Chips"
@onready var more_chip: AutoLootChip = $"Container/Chips/More"


@onready var status_label: Label = $"Container/Status"


@onready var _o00de148a: TextureButton = $"Container/Move Up"
@onready var _o6fbece69: TextureButton = $"Container/Move Down"
@onready var remove_button: TextureButton = $"Container/Remove"






var _o147e6eb7: PackedScene = preload("res://resources/auto_loot/auto_loot_chip.tscn")


var index: int = 0


var _of6ed5bb1: Color = _o01b9a971






const _o9516296c: float = 8.0


const _o3f4c2905: Color = Color(0.3, 0.8, 0.3, 1)
const _oc44cbaca: Color = Color(1, 0.85, 0.4, 1)


const _o41bbfd01: Color = Color(0.8, 0.8, 0.8, 1)


const _o7d36b0e4: Color = Color(0.745, 0, 0, 1)


const _o01b9a971: Color = Color(1, 1, 1, 1)






signal edit_requested(index: int)


signal move_requested(index: int, offset: int)


signal remove_requested(index: int)






func _ready() -> void :
	pressed.connect(_o838523fd)
	_o00de148a.pressed.connect(handle_move_pressed.bind(-1))
	_o6fbece69.pressed.connect(handle_move_pressed.bind(1))
	remove_button.pressed.connect(handle_remove_pressed)


	resized.connect(_o6ef04fc5)







func update(rule: Dictionary, rule_index: int, count: int, cap: int) -> void :
	var running: bool = rule.status == Enums.AutoLootRuleStatus.Active
	var status_text: String = AutoLootText.get_status_text(rule.status)

	index = rule_index
	_of6ed5bb1 = _o9e16600a(running)

	_o95c25fec.update(AutoLootText._o02240cac(rule.action), _o4c6aa34b(rule.action, running))

	status_label.text = status_text
	status_label.visible = status_text != ""
	status_label.add_theme_color_override("font_color", _oe1be21de(rule.status))

	_o00de148a.disabled = rule_index == 0
	_o6fbece69.disabled = rule_index == count - 1

	container.set_text(AutoLootText._o262850c9(rule, cap))

	_oe9a1354b(rule.conditions)
	_o6ef04fc5()




func _oe9a1354b(conditions: Array) -> void :
	var built: Array[AutoLootChip] = _o0df8eeac()


	for surplus in range(conditions.size(), built.size()):
		chips.remove_child(built[surplus])
		built[surplus].queue_free()

	for condition_index in conditions.size():
		var condition: Dictionary = conditions[condition_index]


		var chip: AutoLootChip = built[condition_index] if condition_index < built.size() else _oa1b88ea4()

		chip.update(AutoLootText._ob9b08715(condition), _of3ef12b5(condition))


func _oa1b88ea4() -> AutoLootChip:
	var chip: AutoLootChip = _o147e6eb7.instantiate() as AutoLootChip

	chips.add_child(chip)
	chips.move_child(chip, more_chip.get_index())

	return chip


func _o0df8eeac() -> Array[AutoLootChip]:
	var found: Array[AutoLootChip] = []

	for child in chips.get_children():

		if child != more_chip:
			found.append(child as AutoLootChip)

	return found


func _o6ef04fc5() -> void :

	if size.x <= 0.0:
		return

	var condition_chips: Array[AutoLootChip] = _o0df8eeac()
	var widths: Array[float] = []

	for chip in condition_chips:
		widths.append(chip.get_combined_minimum_size().x)

	var separation: float = chips.get_theme_constant(&"separation")
	var shown: int = _o7ab0447c(widths, _ob7b3b4c1(), separation, measure_more_chip)

	for chip_index in condition_chips.size():
		condition_chips[chip_index].visible = chip_index < shown

	more_chip.visible = shown < condition_chips.size()


	if more_chip.visible:
		measure_more_chip(condition_chips.size() - shown)




func measure_more_chip(folded: int) -> float:
	more_chip.update(AutoLootText._o988b3fa5("AUTO_LOOT_CHIP_MORE") % folded, _of6ed5bb1)

	return more_chip.get_combined_minimum_size().x


func _ob7b3b4c1() -> float:
	var used: float = 0.0
	var gaps: int = 0

	for child in container.get_children():
		var control: Control = child as Control


		if control == null or control == chips or not control.visible or control.top_level:
			continue

		used += control.get_combined_minimum_size().x
		gaps += 1

	return size.x - _o9516296c - used - gaps * container.get_theme_constant(&"separation")









static func _o7ab0447c(widths: Array[float], available: float, separation: float, 
		more_width: Callable) -> int:
	var total: float = 0.0

	for width in widths:
		total += width


	if total + separation * maxi(widths.size() - 1, 0) <= available:
		return widths.size()

	var shown: int = widths.size() - 1

	while shown > 0:
		total -= widths[shown]


		if total + separation * shown + more_width.call(widths.size() - shown) <= available:
			return shown

		shown -= 1

	return 0





static func _o4c6aa34b(action: int, running: bool) -> Color:

	if not running:
		return _o41bbfd01


	if action == Enums.AutoLootAction.Loot:
		return _o3f4c2905

	return _oc44cbaca




static func _o9e16600a(running: bool) -> Color:

	if not running:
		return _o41bbfd01

	return _o01b9a971




static func _oe1be21de(status: int) -> Color:

	if status == Enums.AutoLootRuleStatus.Broken:
		return _o7d36b0e4

	return _o41bbfd01




func _of3ef12b5(condition: Dictionary) -> Color:

	if AutoLootText._o1033dbae(condition):
		return _o7d36b0e4

	return _of6ed5bb1


func _o838523fd() -> void :
	edit_requested.emit(index)




func handle_move_pressed(offset: int) -> void :
	move_requested.emit(index, offset)


func handle_remove_pressed() -> void :
	remove_requested.emit(index)
