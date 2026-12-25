class_name GuildTaskElement

extends PanelContainer










@onready var name_label: Label = $"Container/Info/Name"


@onready var detail_label: Label = $"Container/Info/Detail"


@onready var progress_bar: TextureProgressBar = $"Container/Info/Progress/Fill"


@onready var action_button: Button = $"Container/Action"


@onready var tooltip: Tooltip = $"Container"






var task_key: String = ""


var slot: int = -1






const _oe10404b1: String = "any"


const _o48802845: String = "GUILD_TASK_TARGET_"






signal accept_pressed(task_key: String)


signal cancel_pressed(slot: int)






func _ready() -> void :
	action_button.pressed.connect(_o6cfc36be)






func update(_0: Dictionary, _1: int, _2: bool) -> void :
	task_key = _0.get("task_key", "")
	slot = _1

	var _3: int = _0.get("category", -1)
	var _4: Array = _0.get("target_keys", [])
	var _5: String = _4[0] if _4.size() > 0 else task_key
	var _6: int = _0.get("target", _0.get("required_count", 0))
	var _7: int = _0.get("level_requirement", 0)
	var _8: int = _0.get("guild_experience", 0)

	var _9: String = _o6f0413fe(_3, _5) + _o560caa4a(_4, _3)

	name_label.text = tr("GUILD_TASK_NAME") % [_o754d44a8(_4, _3), _6]

	progress_bar.visible = _1 >= 0

	if _1 < 0:
		detail_label.text = tr("GUILD_TASK_DETAIL") % [category_name(_3), _7, _8]

		tooltip.set_text(tr("GUILD_TASK_OFFER_TOOLTIP") % [_9, _8, _7])
	else:
		var _10: int = _0.get("progress", 0)
		var _11: int = _0.get("contributions", []).size()

		progress_bar.value = 0.0 if _6 <= 0 else float(_10) / float(_6) * 100.0

		detail_label.text = tr("GUILD_TASK_PROGRESS") % [_10, _6, _11]

		tooltip.set_text(tr("GUILD_TASK_SLOT_TOOLTIP") % [_9, _8]
			+ _ocf42f225(int(_0.get("expires_at", 0))))

	action_button.visible = _2
	action_button.text = tr("GUILD_TASK_CANCEL") if _1 >= 0 else tr("GUILD_TASK_ACCEPT")






func _o4682e421(_12: int, _13: bool, _14: int = 0) -> void :
	task_key = ""
	slot = _12

	name_label.text = tr("GUILD_TASK_SLOT_COOLDOWN") if _13 else tr("GUILD_TASK_SLOT_FREE")
	detail_label.text = ""


	if _13:
		tooltip.set_text(tr("GUILD_TASK_SLOT_COOLDOWN_TOOLTIP") % Utils._of3bb28bf(remaining_ms(_14)))
	else:
		tooltip.set_text(tr("GUILD_TASK_SLOT_FREE_TOOLTIP"))

	progress_bar.visible = false
	action_button.visible = false


func _o6cfc36be() -> void :
	if slot >= 0:
		cancel_pressed.emit(slot)
		return

	accept_pressed.emit(task_key)




func _ocf42f225(_15: int) -> String:

	if _15 <= 0:
		return ""

	return " " + tr("GUILD_TASK_SLOT_EXPIRES_TOOLTIP") % Utils._of3bb28bf(remaining_ms(_15))




func remaining_ms(_16: int) -> int:
	return maxi(0, _16 - int(Time.get_unix_time_from_system() * 1000.0))





func _o754d44a8(_17: Array, _18: int) -> String:
	var _19: String = _17[0] if _17.size() > 0 else task_key


	if _17.size() < 2:
		return _odd1b320c(_19, _18)

	var _20: String = _o48802845 + task_key.to_upper()
	var _21: String = tr(_20)


	return _odd1b320c(_19, _18) if _21 == _20 else _21





func _o560caa4a(_22: Array, _23: int) -> String:

	if _22.size() < 2:
		return ""

	var _24: PackedStringArray = []

	for _25 in _22:
		_24.append(_odd1b320c(_25, _23))

	return " " + tr("GUILD_TASK_TARGETS_TOOLTIP") % ", ".join(_24)






func _odd1b320c(_26: String, _27: int) -> String:

	if _27 == Modules.GuildTaskCategory.GuildWar:
		return tr("GUILD_TASK_WAR_ANY") if _26 == _oe10404b1 else _ob0c6a710(_26)

	if _26 in Utils.mob_definitions and "name" in Utils.mob_definitions[_26]:
		return Utils.mob_definitions[_26].name

	if _26 in Utils.item_definitions and "name" in Utils.item_definitions[_26]:
		return Utils.item_definitions[_26].name

	if _26 in Utils.resource_definitions and "name" in Utils.resource_definitions[_26]:
		return Utils.resource_definitions[_26].name

	return _26.capitalize().replace("_", " ")





func _o6f0413fe(_28: int, _29: String) -> String:
	var _30: String = _odde053c6(_28)


	if _30.is_empty():
		return ""


	if _28 == Modules.GuildTaskCategory.GuildWar and _29 != _oe10404b1:
		return tr("GUILD_TASK_HOW_GUILD_WAR_MODE") % _ob0c6a710(_29)

	return tr("GUILD_TASK_HOW_" + _30)




func _ob0c6a710(_31: String) -> String:
	return tr("GUILD_WAR_MODE_" + _31.to_upper())




func category_name(_32: int) -> String:
	var _33: String = _odde053c6(_32)


	if _33.is_empty():
		return ""

	return tr("GUILD_TASK_CATEGORY_" + _33)





func _odde053c6(_34: int) -> String:
	var _35: Array = Modules.GuildTaskCategory.keys()


	if _34 < 0 or _34 >= _35.size():
		return ""

	return String(_35[_34]).to_snake_case().to_upper()
