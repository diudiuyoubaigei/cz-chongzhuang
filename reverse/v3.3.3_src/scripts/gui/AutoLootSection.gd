class_name AutoLootSection

extends VBoxContainer












@onready var enabled_checkbox: Checkmark = $"Columns/Options/Toggle Group/Body/List/Enabled/CheckBox"
@onready var _o7113ed4e: Label = $"Columns/Options/Toggle Group/Body/List/Enabled/Status"


@onready var _o6eb596a9: OptionButton = $"Columns/Options/Toggle Group/Body/List/Default/Dropdown"


@onready var _o6183aa50: Checkmark = $"Columns/Options/Toggle Group/Body/List/Quest Protection/CheckBox"


@onready var _ofcfc93c3: Timer = $"Pending Timer"




@onready var _o694fccd3: Label = $"Columns/Options/Rules Group/Body/List/Toolbar/Counter"
@onready var _o1d440d21: Button = $"Columns/Options/Rules Group/Body/List/Toolbar/Add Rule"
@onready var _o4a84a0a7: Button = $"Columns/Options/Rules Group/Body/List/Toolbar/Presets"


@onready var _o37c6a3a5: PanelContainer = $"Columns/Options/Rules Group/Body/List/Notice"
@onready var _oa63aff03: Label = $"Columns/Options/Rules Group/Body/List/Notice/Label"


@onready var _o4004b967: PanelContainer = $"Columns/Options/Rules Group/Body/List/Empty"
@onready var _o3ced02d6: Label = $"Columns/Options/Rules Group/Body/List/Empty/Content/Label"


@onready var _o06bf0ddf: Button = $"Columns/Options/Rules Group/Body/List/Empty/Content/View Membership"


@onready var rules_scroll: ScrollContainer = $"Columns/Options/Rules Group/Body/List/Rules Scroll"
@onready var _o2b755fbe: VBoxContainer = $"Columns/Options/Rules Group/Body/List/Rules Scroll/List"




@onready var _ob1d77bb0: PanelContainer = $"Columns/History Group/Body/List/Empty"
@onready var _o22a69785: Label = $"Columns/History Group/Body/List/Empty/Label"


@onready var history_scroll: ScrollContainer = $"Columns/History Group/Body/List/History Scroll"
@onready var history_list: VBoxContainer = $"Columns/History Group/Body/List/History Scroll/List"






var _ob88db91f: PackedScene = preload("res://resources/auto_loot/auto_loot_rule_element.tscn")


var _od7d5bb95: PackedScene = preload("res://resources/auto_loot_history_element.tscn")


var state: AutoLootState





var pending: bool = false
var _obeb9e747: bool = false






const _o32583024: String = "%d/%d"


const _o80c5274d: String = "AUTO_LOOT_TURNING_ON"
const _o11496c89: String = "AUTO_LOOT_TURNING_OFF"






signal add_rule_requested


signal presets_requested


signal edit_rule_requested(index: int)


signal membership_requested






func _ready() -> void :
	enabled_checkbox.toggled.connect(_o5c2122f1)
	_o6eb596a9.item_selected.connect(_oab4da5fa)
	_o6183aa50.toggled.connect(_ofa142be6)
	_o1d440d21.pressed.connect(_o8f16bc06)
	_o4a84a0a7.pressed.connect(_oeda5fac6)
	_o06bf0ddf.pressed.connect(_oc1b00fa0)
	_ofcfc93c3.timeout.connect(_of5070e9c)

	bind_state(StateHub.auto_loot)





func bind_state(new_state: AutoLootState) -> void :
	unbind_state()

	state = new_state

	state.changed.connect(handle_state_changed)
	state.rules_changed.connect(_o528cc12b)
	state.history_changed.connect(_oddc602dc)

	_o528cc12b()
	_oddc602dc()
	handle_state_changed()


func unbind_state() -> void :

	if state == null or not state.changed.is_connected(handle_state_changed):
		return

	state.changed.disconnect(handle_state_changed)
	state.rules_changed.disconnect(_o528cc12b)
	state.history_changed.disconnect(_oddc602dc)


func handle_state_changed() -> void :
	enabled_checkbox.set_pressed_no_signal(state.enabled)
	enabled_checkbox.refresh_texture()

	_o0f8e8f0a()


	_of4bed9c0()



func _o528cc12b() -> void :
	var member: bool = _o4513696d(state)
	var notice: String = _oa2a93327(state)
	var empty_key: String = _obcd9a144(state)

	_o694fccd3.text = _o32583024 % [state.rules.size(), state.cap]

	_o1d440d21.disabled = not member or state.rules.size() >= state.limit
	_o4a84a0a7.disabled = not member
	_o6eb596a9.disabled = not member
	_o6183aa50.disabled = not member

	_o6eb596a9.select(_o6eb596a9.get_item_index(state.default_action))

	_o6183aa50.set_pressed_no_signal(state.quest_protection)
	_o6183aa50.refresh_texture()

	_oa63aff03.text = notice
	_o37c6a3a5.visible = notice != ""

	_o3ced02d6.text = empty_key
	_o4004b967.visible = empty_key != ""
	rules_scroll.visible = empty_key == ""

	_o06bf0ddf.visible = not member

	_o47f94958()



func _o47f94958() -> void :
	var count: int = state.rules.size()
	var rebuilt: bool = _o2b755fbe.get_child_count() != count


	while _o2b755fbe.get_child_count() > count:
		var surplus: Node = _o2b755fbe.get_child(-1)

		_o2b755fbe.remove_child(surplus)
		surplus.queue_free()


	while _o2b755fbe.get_child_count() < count:
		add_rule_row()

	for index in count:
		var row: AutoLootRuleElement = _o2b755fbe.get_child(index) as AutoLootRuleElement

		row.update(state.rules[index], index, count, state.cap)


	if rebuilt:
		UIManager._ocede837d(owner)



func add_rule_row() -> AutoLootRuleElement:
	var row: AutoLootRuleElement = _ob88db91f.instantiate() as AutoLootRuleElement

	_o2b755fbe.add_child(row)

	row.edit_requested.connect(_oe81e12f3)
	row.move_requested.connect(_oe2933e0e)
	row.remove_requested.connect(_ob7887daf)

	return row


func _oddc602dc() -> void :
	var rows: Array[Dictionary] = state.history


	while history_list.get_child_count() > rows.size():
		var surplus: Node = history_list.get_child(-1)

		history_list.remove_child(surplus)
		surplus.queue_free()


	while history_list.get_child_count() < rows.size():
		history_list.add_child(_od7d5bb95.instantiate())

	for index in rows.size():
		var element: AutoLootHistoryElement = history_list.get_child(index) as AutoLootHistoryElement

		element.update(rows[index])

	_of4bed9c0()


func _of4bed9c0() -> void :
	var empty_key: String = _o755d5f47(state)

	_o22a69785.text = empty_key
	_ob1d77bb0.visible = empty_key != ""
	history_scroll.visible = empty_key == ""





func _o5c2122f1(toggled_on: bool) -> void :
	enabled_checkbox.set_pressed_no_signal( not toggled_on)


	if pending:
		return

	_oc6e16837(toggled_on)

	Network.send(Packets.Settings, Opcodes.Settings.AutoLoot)




func _oc6e16837(target: bool) -> void :
	pending = true
	_obeb9e747 = target

	enabled_checkbox.disabled = true


	_o7113ed4e.text = _o80c5274d if target else _o11496c89
	_o7113ed4e.show()

	_ofcfc93c3.start()


func end_pending() -> void :
	pending = false

	_ofcfc93c3.stop()

	enabled_checkbox.disabled = false
	_o7113ed4e.hide()



func _o0f8e8f0a() -> void :

	if not pending or state.enabled != _obeb9e747:
		return

	end_pending()



func _of5070e9c() -> void :
	end_pending()




func _oab4da5fa(index: int) -> void :
	var action: int = _o6eb596a9.get_item_id(index)


	if action == state.default_action:
		return

	var block: Dictionary = _oc86e16ac(state, state.rules)

	block.default_action = action

	state.edit(block)




func _ofa142be6(toggled_on: bool) -> void :
	var block: Dictionary = _oc86e16ac(state, state.rules)

	block.quest_protection = toggled_on

	state.edit(block)


func _o8f16bc06() -> void :
	add_rule_requested.emit()


func _oeda5fac6() -> void :
	presets_requested.emit()


func _oc1b00fa0() -> void :
	membership_requested.emit()




func _oe81e12f3(index: int) -> void :
	edit_rule_requested.emit(index)






func _oe2933e0e(index: int, offset: int) -> void :
	var target: int = index + offset


	if target < 0 or target >= state.rules.size():
		return

	_o2b755fbe.move_child(_o2b755fbe.get_child(index), target)

	state.edit(_of1a10390(state, index, offset))

	UIManager._ocede837d(owner)




func _ob7887daf(index: int) -> void :
	var menu: Menu = owner as Menu

	menu.ask_confirmation(tr("AUTO_LOOT_REMOVE_CONFIRM") % (index + 1), _o2137c879.bind(index), "REMOVE")




func _o2137c879(index: int) -> void :

	if index >= state.rules.size():
		return

	state.edit(_o5e7e861f(state, index))





static func _o4513696d(auto_loot: AutoLootState) -> bool:
	return auto_loot.cap > 0






static func _oa2a93327(auto_loot: AutoLootState) -> String:

	if not _o4513696d(auto_loot):
		return ""


	if auto_loot.carried_over:
		return AutoLootText._o988b3fa5("AUTO_LOOT_CARRIED_OVER")


	if auto_loot.rules.size() > auto_loot.cap:
		return AutoLootText._o988b3fa5("AUTO_LOOT_OVER_CAP") % auto_loot.cap

	return ""






static func _obcd9a144(auto_loot: AutoLootState) -> String:

	if not _o4513696d(auto_loot):
		return "AUTO_LOOT_RULES_MEMBERS_ONLY"


	if not auto_loot.rules.is_empty():
		return ""


	if auto_loot.default_action == Enums.AutoLootAction.Loot:
		return "AUTO_LOOT_RULES_EMPTY_LOOT"

	return "AUTO_LOOT_RULES_EMPTY_SKIP"





static func _o755d5f47(auto_loot: AutoLootState) -> String:

	if not auto_loot.history.is_empty():
		return ""


	if not auto_loot.enabled:
		return "AUTO_LOOT_HISTORY_OFF"

	return "AUTO_LOOT_HISTORY_EMPTY"





static func _oc86e16ac(auto_loot: AutoLootState, rules: Array) -> Dictionary:
	return {
		"default_action": auto_loot.default_action, 
		"quest_protection": auto_loot.quest_protection, 
		"rules": rules
	}






static func _of1a10390(auto_loot: AutoLootState, index: int, offset: int) -> Dictionary:
	var rules: Array = auto_loot.rules.duplicate()
	var moved: Dictionary = rules[index]

	rules[index] = rules[index + offset]
	rules[index + offset] = moved

	return _oc86e16ac(auto_loot, rules)





static func _o5e7e861f(auto_loot: AutoLootState, index: int) -> Dictionary:
	var rules: Array = auto_loot.rules.duplicate()

	rules.remove_at(index)

	return _oc86e16ac(auto_loot, rules)


func _exit_tree() -> void :
	unbind_state()
