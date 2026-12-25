class_name AutoLootState

extends GameState










var enabled: bool = false


var default_action: int = Enums.AutoLootAction.Loot


var quest_protection: bool = true


var cap: int = 0


var limit: int = 0


var carried_over: bool = false



var rules: Array[Dictionary] = []




var catalogue: Array[Dictionary] = []


var droppable_total: int = 0


var max_values: int = 0


var min_odds: int = 0


var max_odds: int = 0


var history: Array[Dictionary] = []


var preview_total: int = 0


var _o575cc30f: Array[String] = []


var _oeee25c41: Dictionary = {}


var _of80ff9fa: Dictionary = {}






const _oabd5979e: int = 32


const _o49ca8405: int = 200


const _o4e01cb61: int = -1


const _o2792ef48: int = -1







signal rules_changed


signal history_changed


signal catalogue_changed


signal preview_changed









func apply(_0: Dictionary) -> void :
	match _0.opcode:

		Opcodes.Settings.Batch:
			enabled = _0.auto_loot
			apply_rules(_0.auto_loot_rules)


		Opcodes.Settings.AutoLoot:
			set_enabled(_0.state)


		Opcodes.Settings.AutoLootRules:
			apply_rules(_0.auto_loot_rules)


		Opcodes.Settings.AutoLootResult:
			apply_result(_0)


		Opcodes.Settings.AutoLootPreview:
			apply_preview(_0)


		Opcodes.Settings.AutoLootCatalogue:
			apply_catalogue(_0)





func apply_rules(_1: Dictionary) -> void :
	default_action = _1.default_action
	quest_protection = _1.quest_protection
	cap = _1.cap
	limit = _1.limit
	carried_over = _1.carried_over

	rules.assign(_1.rules)

	rules_changed.emit()
	emit_changed()




func apply_result(_2: Dictionary) -> void :
	for _3 in _2.drops:
		add_history_row(_3, _2.mob)


	if history.size() > _oabd5979e:
		history.resize(_oabd5979e)

	history_changed.emit()
	emit_changed()







func add_history_row(_4: Dictionary, _5: String) -> void :
	var _6: Dictionary = {} if history.is_empty() else history[0]


	if _6.get("key") == _4.key and _6.get("outcome") == _4.outcome:
		_6.count += _4.count
		_6.rule_index = _4.rule_index
		_6.mob = _5

		return

	history.push_front({
		"key": _4.key, 
		"count": _4.count, 
		"outcome": _4.outcome, 
		"rule_index": _4.rule_index, 
		"mob": _5
	})





func apply_catalogue(_7: Dictionary) -> void :
	catalogue.assign(_7.tags)

	droppable_total = _7.droppable_total
	max_values = _7.max_values
	min_odds = _7.min_odds
	max_odds = _7.max_odds

	catalogue_changed.emit()
	emit_changed()




func apply_preview(_8: Dictionary) -> void :
	preview_total = _8.total

	_o575cc30f.assign(_8.item_keys)

	preview_changed.emit()
	emit_changed()




func set_enabled(_9: bool) -> void :
	enabled = _9

	emit_changed()




static func _o968f7d76(_10: int) -> bool:
	return _10 == Enums.AutoLootOutcome.Looted or _10 == Enums.AutoLootOutcome.QuestProtected






func edit(_11: Dictionary) -> void :
	default_action = _11.default_action
	quest_protection = _11.quest_protection


	carried_over = false


	rules.assign(_11.rules.map( func(_12: Dictionary) -> Dictionary: return _12.duplicate(true)))

	rules_changed.emit()
	emit_changed()

	_o4cddbce4(_11)






func _o4cddbce4(_13: Dictionary) -> void :
	queue_send(Opcodes.Settings.AutoLootRules, _o5883bccf(_13))




func _o6f24ea93(_14: Dictionary) -> void :
	queue_send(Opcodes.Settings.AutoLootPreview, _o690b7f0c(_14))







static func _o5883bccf(_15: Dictionary) -> Dictionary:
	var _16: Dictionary = {
		"default_action_byte": _15.default_action, 
		"quest_protection_boolean": _15.quest_protection, 
		"cap_byte": 0, 
		"limit_byte": 0, 
		"carried_over_boolean": false, 
		"count_byte": _15.rules.size()
	}

	for _17 in _15.rules.size():
		append_rule(_16, "r%d_" % _17, _15.rules[_17])

	return _16





static func _o690b7f0c(_18: Dictionary) -> Dictionary:
	var _19: Dictionary = {}

	append_rule(_19, "", _18)

	return _19







static func append_rule(_20: Dictionary, _21: String, _22: Dictionary) -> void :
	var _23: Array = _22.conditions

	_20[_21 + "action_byte"] = _22.action
	_20[_21 + "status_byte"] = Enums.AutoLootRuleStatus.Active
	_20[_21 + "count_byte"] = _23.size()

	for _24 in _23.size():
		append_condition(_20, _21 + "c%d_" % _24, _23[_24])






static func append_condition(_25: Dictionary, _26: String, _27: Dictionary) -> void :
	_25[_26 + "kind_byte"] = _27.kind

	match _27.kind:

		Enums.AutoLootConditionKind.Item, Enums.AutoLootConditionKind.Tag, Enums.AutoLootConditionKind.Mob:
			append_values(_25, _26, _27.choices, "string")


		Enums.AutoLootConditionKind.Value:
			_25[_26 + "min_long"] = _27.get("min", _o4e01cb61)
			_25[_26 + "max_long"] = _27.get("max", _o4e01cb61)


		Enums.AutoLootConditionKind.Odds:
			_25[_26 + "one_in_int"] = _27.one_in


		_:
			append_values(_25, _26, _27.choices, "byte")







static func append_values(_28: Dictionary, _29: String, _30: Array, _31: String) -> void :
	_28[_29 + "count_byte"] = _30.size()

	for _32 in _30.size():
		_28[_29 + "v%d_%s" % [_32, _31]] = _30[_32]






func queue_send(_33: int, _34: Dictionary) -> void :
	var _35: bool = _oeee25c41.has(_33)

	_oeee25c41[_33] = _34


	if _35:
		return

	flush(_33)





func flush(_36: int) -> void :

	if not _oeee25c41.has(_36):
		return

	var _37: int = Time.get_ticks_msec()
	var _38: int = _o47c7ba4f(_36, _37)


	if _38 > 0:
		var _39: SceneTree = Engine.get_main_loop() as SceneTree

		_39.create_timer(_38 / 1000.0).timeout.connect(flush.bind(_36))

		return

	var _40: Dictionary = _oeee25c41[_36]

	_oeee25c41.erase(_36)
	_of80ff9fa[_36] = _37

	_oac6d5992(_36, _40)






func _o47c7ba4f(_41: int, _42: int) -> int:

	if not _of80ff9fa.has(_41):
		return 0

	return maxi(_o49ca8405 - (_42 - _of80ff9fa[_41]), 0)





func _oac6d5992(_43: int, _44: Dictionary) -> void :
	Network.send(Packets.Settings, _43, _44)


func clear() -> void :
	enabled = false
	default_action = Enums.AutoLootAction.Loot
	quest_protection = true
	cap = 0
	limit = 0
	carried_over = false

	rules.clear()
	catalogue.clear()
	history.clear()

	droppable_total = 0
	max_values = 0
	min_odds = 0
	max_odds = 0

	preview_total = 0
	_o575cc30f.clear()

	_oeee25c41.clear()
	_of80ff9fa.clear()

	rules_changed.emit()
	history_changed.emit()
	catalogue_changed.emit()
	preview_changed.emit()
	emit_changed()
