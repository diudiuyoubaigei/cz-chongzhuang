class_name HotbarElement

extends SlotElement









@onready var container: Control = $"Container"
@onready var spell_texture: TextureRect = $"Container/Spell Icon"



@onready var number_label: Label = $"Container/Number"


@onready var cooldown: TextureProgressBar = $"Container/Cooldown"
@onready var _oc7d96f8e: Label = $"Container/Cooldown Label"


@onready var timer: Timer = $"Timer"






var _oeb4be0b0: int = -1
var cooldown_tween: Tween


var _od5a24eea: int = 0


var active_tween: Tween


var type: Modules.HotbarSlotType = Modules.HotbarSlotType.Item


var _oeb42f717: bool = false


var _obfad5dd7: Vector2 = Vector2.ZERO






const _o7ce92b15: float = 100.0










func _ready() -> void :
	super ()

	_obfad5dd7 = container.position

	mouse_entered.connect(handle_mouse_entered)
	mouse_exited.connect(handle_mouse_exited)





func _o0907f51e(duration: int, total: int = 0) -> void :

	timer.stop()

	if cooldown_tween != null:
		cooldown_tween.kill()

	_oeb4be0b0 = duration
	_od5a24eea = maxi(maxi(total, duration), 1)



	disabled = true



	container.position.y = _obfad5dd7.y




	slot_container.dismiss()


	cooldown.show()
	_oc7d96f8e.show()


	cooldown.value = _o7ce92b15 * duration / _od5a24eea
	_oc7d96f8e.text = str(duration)

	cooldown_tween = create_tween()
	cooldown_tween.tween_property(cooldown, "value", 0, duration)
	cooldown_tween.tween_callback(cooldown_tween.kill)


	timer.start(1)





func _o665f4f5b(remaining: int) -> void :

	if remaining <= 0:
		if _oeb4be0b0 != -1:
			clear_cooldown()

		return

	_o0907f51e(remaining, _od5a24eea)


func _o4de93ab5(duration_ms: int) -> void :
	if active_tween != null:
		active_tween.kill()


	container.modulate = Color(1.4, 1.25, 0.6)

	active_tween = create_tween()
	active_tween.tween_interval(duration_ms / 1000.0)
	active_tween.tween_property(container, "modulate", Color.WHITE, 0.25)


func handle_timer_tick() -> void :

	if _oeb4be0b0 < 2:
		return clear_cooldown()


	_oeb4be0b0 -= 1
	_oc7d96f8e.text = str(_oeb4be0b0)




func clear_cooldown() -> void :
	timer.stop()

	if cooldown_tween != null:
		cooldown_tween.kill()

	_oeb4be0b0 = -1
	cooldown.hide()
	_oc7d96f8e.hide()
	disabled = false



func update() -> void :
	update_note_and_icon()
	_o1f151afe()

	update_visibility()
	_o62d2c125()

	_o6327f10b()


func _o62d2c125() -> void :

	icon_texture.show()
	spell_texture.hide()

	if key == "":
		icon_texture.texture = null
	else:

		if type == Modules.HotbarSlotType.Item:
			icon_texture.texture = Resources.get_item_icon(key)
		elif type == Modules.HotbarSlotType.Ability:



			var ability_icon: Texture = Resources._o4dc705bd(key)

			if ability_icon == null:
				ability_icon = Resources._ofda864d3(key)

			icon_texture.texture = ability_icon
		elif type == Modules.HotbarSlotType.Spell:
			spell_texture.texture = Resources._o51070885(key)
			spell_texture.show()
			icon_texture.hide()
		elif type == Modules.HotbarSlotType.Divinity:
			icon_texture.texture = Resources._o59395aa5(key, "disabled")







	icon_texture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon_texture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED





func _o6327f10b() -> void :
	slot_container.centre_text = true
	slot_container.set_text(_o745ce672())


func _o745ce672() -> String:
	if key == "":
		return ""

	match type:
		Modules.HotbarSlotType.Ability:
			return tr("description:ability." + key + ".name")
		Modules.HotbarSlotType.Spell:
			return Utils._o44931f8d(key).get("name", key.capitalize())
		Modules.HotbarSlotType.Divinity:
			return Utils._oac986dad(key).get("name", key.capitalize())


	return Utils._o18db31c8(key).get("name", key.capitalize())






func _o403c02b2(slot_index: int) -> void :
	if Modules._o8fc0f70e:
		number_label.text = ""
		return


	if _oeb42f717 and InputDeviceManager._ode4fd6e0():
		number_label.text = HotbarChords._o4b357b85(slot_index)
		return

	number_label.text = str(slot_index + 1)




func _od28b7196(active: bool) -> void :
	if _oeb42f717 == active:
		return

	_oeb42f717 = active

	_o403c02b2(index)



func is_empty() -> bool:
	return icon_texture.texture == null and spell_texture.texture == null


func _o97031f06(status: bool) -> void :
	icon_texture.material = _o0201fd37 if status else null
	spell_texture.material = _o0201fd37 if status else null


func _o90a0098f(state: String) -> void :
	icon_texture.texture = Resources._o59395aa5(key, state)



func handle_mouse_entered() -> void :
	pass


func handle_mouse_exited() -> void :
	pass
