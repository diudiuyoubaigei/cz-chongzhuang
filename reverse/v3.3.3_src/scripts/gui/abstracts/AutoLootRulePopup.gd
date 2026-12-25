class_name AutoLootRulePopup

extends MenuPopup














@onready var action_dropdown: OptionButton = $"Frame/Container/Content/Body/Action Row/Row/Dropdown"


@onready var _oe00adcdb: PanelContainer = $"Frame/Container/Content/Body/Conditions"
@onready var _oe49c4d19: VBoxContainer = $"Frame/Container/Content/Body/Conditions/Scroll/List"
@onready var _o355ccbb6: PanelContainer = $"Frame/Container/Content/Body/Empty"


@onready var add_dropdown: OptionButton = $"Frame/Container/Content/Body/Add Row/Row/Dropdown"


@onready var preview_plate: PanelContainer = $"Frame/Container/Content/Body/Preview"
@onready var _o5e86cf87: Label = $"Frame/Container/Content/Body/Preview/Row/Label"
@onready var _o4df9a887: HBoxContainer = $"Frame/Container/Content/Body/Preview/Row/Icons"


@onready var preview_timer: Timer = $"Preview Timer"


@onready var buttons: PopupButtons = $"Frame/Container/Content/Body/Buttons"






var _o30d06d5c: PackedScene = preload("res://resources/auto_loot/auto_loot_condition_element.tscn")


var state: AutoLootState = null


var rule_index: int = _o09fa4b1b



var rule: Dictionary = {}




var previews_sent: int = 0
var previews_answered: int = 0


var preview_retried: bool = false






const _o09fa4b1b: int = -1


const _of3d64695: int = -1


const _o8158cd77: String = "AUTO_LOOT_ADD_CONDITION_PICK"







signal condition_requested(condition: Dictionary)






func _ready() -> void :
	super._ready()

	action_dropdown.item_selected.connect(_od4ba46b1)
	add_dropdown.item_selected.connect(_o8fe909c5)
	preview_timer.timeout.connect(_o33d58313)





func _o4ce43ec5(auto_loot: AutoLootState, index: int) -> void :
	bind_state(auto_loot)

	rule_index = index
	rule = _o049334d8(auto_loot, index)

	set_title(AutoLootText._ofe270b14(index))

	refresh()
	_o4ddfa9ea()

	open()




func bind_state(auto_loot: AutoLootState) -> void :

	if state == auto_loot and state.preview_changed.is_connected(_o73f4e2f4):
		return

	unbind_state()

	state = auto_loot

	state.preview_changed.connect(_o73f4e2f4)


func unbind_state() -> void :

	if state == null or not state.preview_changed.is_connected(_o73f4e2f4):
		return

	state.preview_changed.disconnect(_o73f4e2f4)



func refresh() -> void :
	action_dropdown.select(action_dropdown.get_item_index(rule.action))

	_o25cb9361()

	_o355ccbb6.visible = rule.conditions.is_empty()
	_oe00adcdb.visible = not _o355ccbb6.visible

	_o514fb96f()

	buttons._o0df99a29(_of7e590cc(rule))


func _o25cb9361() -> void :
	var count: int = rule.conditions.size()
	var rebuilt: bool = _oe49c4d19.get_child_count() != count


	while _oe49c4d19.get_child_count() > count:
		var surplus: Node = _oe49c4d19.get_child(-1)

		_oe49c4d19.remove_child(surplus)
		surplus.queue_free()


	while _oe49c4d19.get_child_count() < count:
		add_condition_row()

	for condition_index in count:
		var row: AutoLootConditionElement = _oe49c4d19.get_child(condition_index) as AutoLootConditionElement

		row.update(rule.conditions[condition_index], condition_index)


	if rebuilt:
		UIManager._ocede837d(self)


func add_condition_row() -> AutoLootConditionElement:
	var row: AutoLootConditionElement = _o30d06d5c.instantiate() as AutoLootConditionElement

	_oe49c4d19.add_child(row)

	row.edit_requested.connect(_o266c8ac0)
	row.remove_requested.connect(_o29160700)

	return row


func _o514fb96f() -> void :
	var free_kinds: Array[int] = _o7106fb29(rule.conditions)

	add_dropdown.clear()
	add_dropdown.add_item(_o8158cd77, _of3d64695)
	add_dropdown.set_item_disabled(0, true)

	for kind in free_kinds:
		add_dropdown.add_item(AutoLootText._o83faf40d(kind), kind)

	add_dropdown.select(0)


	add_dropdown.disabled = free_kinds.is_empty()





func _o71ceaa54(condition: Dictionary) -> void :
	var condition_index: int = _o483a52af(rule.conditions, condition.kind)


	if condition_index == -1:
		rule.conditions.append(condition.duplicate(true))
	else:
		rule.conditions[condition_index] = condition.duplicate(true)

	refresh()
	_o4ddfa9ea()



func _o2b81956a() -> void :

	if not _of7e590cc(rule):
		return

	var rules: Array = state.rules.duplicate()


	if rule_index < 0 or rule_index >= rules.size():
		rules.append(rule)
	else:
		rules[rule_index] = rule

	state.edit(AutoLootSection._oc86e16ac(state, rules))

	close()



func _o4ddfa9ea() -> void :
	preview_retried = false

	_o639aed78()



func _o639aed78() -> void :

	if not _of7e590cc(rule):
		preview_timer.stop()
		preview_plate.hide()

		return

	_o5e86cf87.text = AutoLootText._o988b3fa5("AUTO_LOOT_PREVIEW_CHECKING")
	preview_plate.show()

	_of1893179([])


	if not state._oeee25c41.has(Opcodes.Settings.AutoLootPreview):
		previews_sent += 1

	state._o6f24ea93(rule)

	preview_timer.start()


func _o73f4e2f4() -> void :
	previews_answered += 1


	if previews_answered < previews_sent:
		return

	preview_timer.stop()


	if not _of7e590cc(rule):
		return

	_o5e86cf87.text = AutoLootText._o8f45e801(state.preview_total, state.droppable_total)

	_of1893179(state._o575cc30f)




func _of1893179(keys: Array) -> void :
	for icon_index in _o4df9a887.get_child_count():
		var icon: TextureRect = _o4df9a887.get_child(icon_index) as TextureRect

		icon.visible = icon_index < keys.size()


		if icon.visible:
			icon.texture = Resources.get_item_icon(keys[icon_index])



func _o33d58313() -> void :
	previews_answered = previews_sent


	if preview_retried:
		preview_plate.hide()

		return

	preview_retried = true

	_o639aed78()





func _od4ba46b1(index: int) -> void :
	rule.action = action_dropdown.get_item_id(index)




func _o8fe909c5(index: int) -> void :
	var kind: int = add_dropdown.get_item_id(index)

	add_dropdown.select(0)


	if kind == _of3d64695:
		return

	condition_requested.emit({"kind": kind})




func _o266c8ac0(condition_index: int) -> void :
	condition_requested.emit(rule.conditions[condition_index].duplicate(true))




func _o29160700(condition_index: int) -> void :
	rule.conditions.remove_at(condition_index)

	refresh()
	_o4ddfa9ea()






static func _o049334d8(auto_loot: AutoLootState, index: int) -> Dictionary:

	if index >= 0 and index < auto_loot.rules.size():
		return auto_loot.rules[index].duplicate(true)

	return {
		"action": Enums.AutoLootAction.Loot, 
		"status": Enums.AutoLootRuleStatus.Active, 
		"conditions": []
	}





static func _of7e590cc(candidate: Dictionary) -> bool:

	if candidate.conditions.is_empty():
		return false

	return not candidate.conditions.any(AutoLootText._o1033dbae)





static func _o7106fb29(conditions: Array) -> Array[int]:
	var free_kinds: Array[int] = []

	for kind in Enums.AutoLootConditionKind.values():

		if _o483a52af(conditions, kind) == -1:
			free_kinds.append(kind)

	return free_kinds






static func _o483a52af(conditions: Array, kind: int) -> int:
	for condition_index in conditions.size():

		if conditions[condition_index].kind == kind:
			return condition_index

	return -1


func _exit_tree() -> void :
	unbind_state()
