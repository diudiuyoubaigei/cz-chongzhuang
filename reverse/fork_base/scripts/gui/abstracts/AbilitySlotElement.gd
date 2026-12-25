class_name AbilitySlotElement

extends SlotElement








@onready var container: Control = $"Container"


@onready var icon: TextureRect = $"Container/Icon"





@onready var lock_overlay: TextureRect = get_node_or_null("Container/Lock Overlay")


@onready var cooldown: TextureProgressBar = $"Container/Cooldown"


@onready var _oc7d96f8e: Label = $"Container/Cooldown Label"


@onready var timer: Timer = $"Timer"







@export var spell_selection_slot: bool = false


var level: int = 1


var mana_cost: int = 1


var type: Modules.AbilityCategory = Modules.AbilityCategory.Ability


var ability_requirements: Array = []


var _oeb4be0b0: int = -1


var cooldown_tween: Tween



var _od91e78d6: int = 0
var _od5a24eea: int = 0





var _obf12245d: Texture2D
var _o8f2651e0: Texture2D
var _oe236e3c4: Texture2D




var is_selected: bool = false





var draggable: bool = true






const _o7d80a7ed: float = 1.0


const _o7ce92b15: float = 100.0


const _obd81e62f: float = 1000.0


const _o38106789: Color = Color(1, 1, 1, 1)
const _o6326423e: Color = Color(1, 1, 1, 0.7)


const _o818266d4: float = 0.75






signal spell_dropped(key: String)






func set_slot(new_type: Modules.AbilityCategory, info: Dictionary) -> void :
	type = new_type

	if "key" in info:
		key = info.key
		name = key

	if "name" in info:
		display_name = info.name

	if "level" in info:
		level = info.level

	if "manaCost" in info:
		mana_cost = info.manaCost

	if "requirements" in info:
		ability_requirements = info.requirements

	if type == Modules.AbilityCategory.Ability:
		icon.texture = Resources._o4dc705bd(key)






		var tier: int = AbilityCatalog.get_entry(key).get("tier", 1)

		_obf12245d = Resources._o3d2e505f(tier)
		_o8f2651e0 = Resources._o2c2736d2(tier)
		_oe236e3c4 = Resources._o6b4626d6(tier)

		refresh_tier_border()

	if type == Modules.AbilityCategory.Spell:
		icon.texture = Resources._o51070885(key)



	var tooltip: String = display_name

	if "level" in info:
		tooltip += "\n" + tr("abilities:TOOLTIP_LEVEL") % level

	if "manaCost" in info:
		tooltip += "\n" + tr("abilities:TOOLTIP_MANA_COST") % mana_cost + "\n"

	if ability_requirements.size() > 0:
		for requirement in ability_requirements:
			tooltip += "\n" + tr("abilities:TOOLTIP_REQUIREMENT") % [int(requirement.count), requirement.name]

	set_tooltip(tooltip)





func _o0907f51e(duration: int, total: int = 0) -> void :
	timer.stop()

	if cooldown_tween != null:
		cooldown_tween.kill()

	_oeb4be0b0 = duration
	_od5a24eea = maxi(maxi(total, duration), 1)
	_od91e78d6 = Time.get_ticks_msec() + int(duration * _obd81e62f)

	cooldown.show()
	_oc7d96f8e.show()


	cooldown.value = _o7ce92b15 * duration / _od5a24eea
	_oc7d96f8e.text = str(duration)

	cooldown_tween = create_tween()
	cooldown_tween.tween_property(cooldown, "value", 0, duration)
	cooldown_tween.tween_callback(cooldown_tween.kill)

	timer.start(_o7d80a7ed)



func clear_cooldown() -> void :
	timer.stop()

	if cooldown_tween != null:
		cooldown_tween.kill()

	_oeb4be0b0 = -1
	_od91e78d6 = 0
	cooldown.hide()
	_oc7d96f8e.hide()



func resync_cooldown() -> void :

	if _od91e78d6 == 0:
		return

	var remaining: int = ceili((_od91e78d6 - Time.get_ticks_msec()) / _obd81e62f)


	if remaining <= 0:
		return clear_cooldown()

	_o0907f51e(remaining, _od5a24eea)


func handle_timer_tick() -> void :
	if _oeb4be0b0 < 2:
		cooldown.hide()
		_oc7d96f8e.hide()

		if cooldown_tween != null:
			cooldown_tween.kill()

		return timer.stop()

	_oeb4be0b0 -= 1
	_oc7d96f8e.text = str(_oeb4be0b0)


func set_tooltip(new_text: String) -> void :
	container.set_text("[center]" + new_text + "[/center]")





func _o8b3f5bcd(state: bool) -> void :
	if lock_overlay:
		lock_overlay.visible = not state

	modulate = _o38106789 if state else _o6326423e


func is_empty() -> bool:
	return false



func set_selected(selected: bool) -> void :
	is_selected = selected

	refresh_tier_border()




func refresh_tier_border() -> void :
	if _obf12245d == null:
		return

	if is_selected:
		texture_normal = _oe236e3c4
	elif is_hovered():
		texture_normal = _o8f2651e0
	else:
		texture_normal = _obf12245d


func handle_hover_entered() -> void :
	refresh_tier_border()



func handle_hover_exited() -> void :
	refresh_tier_border()


func _get_drag_data(_at_position: Vector2) -> Variant:


	if not draggable:
		return null

	if Finger._o11ffa47b() and not hold_timer.is_stopped():
		return null

	var control: Control = Control.new()

	control.modulate.a = _o818266d4

	control.add_child(container.duplicate(0))
	set_drag_preview(control)

	container.close()

	return {
		from = key, 
		from_container = Modules.ContainerType.Spell if type == Modules.AbilityCategory.Spell else Modules.ContainerType.Ability
	}






func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	drag_position.emit(container_type)

	if not spell_selection_slot or not data is Dictionary:
		return false

	return data.get("from_container", -1) == Modules.ContainerType.Spell


func _drop_data(_at_position: Vector2, data: Variant) -> void :
	container.close()

	spell_dropped.emit(data.from)


func _notification(what: int) -> void :
	if is_node_ready() and (what == NOTIFICATION_APPLICATION_RESUMED or what == NOTIFICATION_APPLICATION_FOCUS_IN):
		resync_cooldown()
