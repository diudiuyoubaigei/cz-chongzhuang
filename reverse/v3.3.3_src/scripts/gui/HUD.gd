class_name HUD

extends Menu

















@onready var panel: VBoxContainer = $"Panel"


@onready var effects: HBoxContainer = $"Panel/Effects"



@onready var frame: NinePatchRect = $"Panel/Frame"



@onready var body: VBoxContainer = $"Panel/Frame/Body"


@onready var health_bar: StatBarElement = $"Panel/Frame/Body/Bars Row/Health"
@onready var mana_bar: StatBarElement = $"Panel/Frame/Body/Bars Row/Mana"


@onready var divinity_orb: OrbElement = $"Panel/Frame/Body/Slots Row/Divinity Orb"
@onready var run_orb: OrbElement = $"Panel/Frame/Body/Slots Row/Run Orb"


@onready var hotbar: Hotbar = $"Panel/Frame/Body/Slots Row/Hotbar"


@onready var retract_button: TextureButton = $"Panel/Frame/Retract"


@onready var timer: Timer = $"Timer"






var poisoned: bool = false


var _odd73d2c1: float = 1.0


var effect_bar_element: PackedScene = preload("res://resources/effect_bar_element.tscn")



var _od19ab412: bool = false


var health_current: int = 0
var health_max: int = 0
var mana_max: int = 0
var divinity_max: int = 0


var panel_default_offset_top: float = 0.0
var _o3f432636: float = 0.0
var _o82dc69b6: float = 0.0


var _oc649ca9b: float = 0.0


var _o25e37eb4: float = 0.0
var _o9d49f561: float = 0.0




var _o0c57ecd2: Vector2 = Vector2(-1.0, -1.0)


var _o95c77c5b: float = 0.0



var _o571338b8: Vector2 = Vector2.ZERO
var _o1c4db344: Vector2 = Vector2.ZERO



var _o7801f013: Vector2 = Vector2.ZERO


var is_retracted: bool = false


var retract_tween: Tween


var _of83030d5: int = 0










const _o42ab54ba: float = 2.0




const _o560b9056: int = 150








const _o67885855: Vector2 = Vector2(0, 1)







const _o9a086f13: float = 6.0


const _ob4933106: Color = Color(0.6, 1.0, 0.5)


const _o2e9f212a: String = "poison"


const _o25868620: Color = Color(2.0, 2.0, 2.0)


const _o137245dc: Color = Color(0.5, 2.0, 0.7)


const _obe3015d1: float = 0.1






signal health_updated()


signal quick_divinity_pressed()






func _ready() -> void :
	panel_default_offset_top = panel.offset_top
	_o3f432636 = panel.offset_bottom
	_o82dc69b6 = panel.offset_bottom - panel.offset_top
	_oc649ca9b = panel.offset_right - panel.offset_left
	_o25e37eb4 = panel.offset_left
	_o9d49f561 = panel.offset_right


	LessonTargets.register("run", run_orb)
	LessonTargets.register("stamina", run_orb)
	LessonTargets.register("health", health_bar)


	LessonTargets._o7ff80223(frame)

	_o571338b8 = Vector2(retract_button.offset_left, retract_button.offset_top)
	_o1c4db344 = Vector2(retract_button.offset_right - retract_button.offset_left, 
		retract_button.offset_bottom - retract_button.offset_top)


	StateHub.player.changed.connect(refresh_from_state)
	refresh_from_state()


	is_retracted = Modules.GameSettings.hud_retracted




	apply_hotbar_scale(_o560b9056)



	apply_retraction.bind(false).call_deferred()


	effects.sort_children.connect(_o922fc927)

	_o14f2d35f(Modules.GameSettings.hide_orb_text)



func refresh_from_state() -> void :
	var state: PlayerState = StateHub.player

	update_health(state.health, state.max_health)
	_o10906f2f(state.mana, state.max_mana)
	_od45bacd4(state.divinity, state.max_divinity)


func update_health(health: int, max_health: int = -1) -> void :
	var health_diff: int = health - health_current

	if max_health != -1:
		health_max = max_health

	health_current = health

	health_bar.update(health, health_max, _od19ab412)


	if _od19ab412:
		if health_diff < -1:
			flash_health()
		elif health_diff > 1:
			flash_health(true)




	_od19ab412 = health_max > 0

	_odd73d2c1 = float(health) / float(health_max) if health_max > 0 else 1.0

	health_updated.emit()


func _o10906f2f(mana: int, max_mana: int = -1) -> void :
	if max_mana != -1:
		mana_max = max_mana

	mana_bar.update(mana, mana_max)


func _od45bacd4(divinity: int, max_divinity: int = -1) -> void :
	if max_divinity != -1:
		divinity_max = max_divinity

	divinity_orb._o3b54b661(divinity, divinity_max)
	divinity_orb._ob3105207(divinity)


func _o7563d975(stamina: int, max_stamina: int) -> void :
	run_orb._o3b54b661(stamina, max_stamina)
	run_orb._ob3105207(stamina)




func flash_health(healing: bool = false) -> void :
	health_bar.set_tint(_o137245dc if healing else _o25868620)

	timer.start(_obe3015d1)


func handle_timeout() -> void :
	health_bar.set_tint(_ob4933106 if poisoned else Color.WHITE)


func _o2e7d955f(status: bool = false) -> void :
	poisoned = status

	health_bar.set_tint(_ob4933106 if status else Color.WHITE)


	if status:
		add_poison_effect()
	elif effects.has_node(_o2e9f212a):
		effects.get_node(_o2e9f212a).queue_free()


func reset() -> void :
	health_current = health_max

	health_bar.update(health_max, health_max, false)
	mana_bar.update(mana_max, mana_max, false)

	divinity_orb._o3b54b661(divinity_max, divinity_max)
	divinity_orb._ob3105207(divinity_max)

	health_bar.set_tint(Color.WHITE)

	_odd73d2c1 = 1.0

	health_updated.emit()




func _o73459fff(batch: Array) -> void :
	for info in batch:
		var effect_element: EffectBarElement = _oa7f973a9(info.type)

		if effect_element:
			effect_element.update(info.type, info.remaining_time, info.total_time)
		else:
			add_effect_element(info.type, info.remaining_time, info.total_time)


func add_effect_element(effect: Modules.Effects, remaining_time: int = -1, total_time: int = -1) -> void :
	if effect == Modules.Effects.None:
		return

	var effect_key: String = Modules.Effects.keys()[effect].to_lower()

	if effects.has_node(effect_key):
		return

	if Utils._oa1d66526(effect) == null:
		return

	var effect_bar: EffectBarElement = effect_bar_element.instantiate() as EffectBarElement

	effect_bar.name = effect_key
	effects.add_child(effect_bar)
	effect_bar.update(effect, remaining_time, total_time)


func _of61537f3(level: int) -> void :
	if level == 0:
		return _oc3ffd809(Modules.Effects.Wastes)

	var element: EffectBarElement = _oa7f973a9(Modules.Effects.Wastes)

	if element:
		element._o54b9c8e5(level)
	else:
		add_wastelands_effect(level)


func add_wastelands_effect(level: int) -> void :
	if level == 0:
		return _oc3ffd809(Modules.Effects.Wastes)

	var effect_key: String = Modules.Effects.keys()[Modules.Effects.Wastes].to_lower()

	if effects.has_node(effect_key):
		return

	var effect_bar: EffectBarElement = effect_bar_element.instantiate() as EffectBarElement

	effect_bar.name = effect_key
	effects.add_child(effect_bar)
	effect_bar._o54b9c8e5(level)
	effects.move_child(effect_bar, 0)


func add_poison_effect() -> void :
	if effects.has_node(_o2e9f212a):
		return

	var effect_bar: EffectBarElement = effect_bar_element.instantiate() as EffectBarElement

	effect_bar.name = _o2e9f212a
	effects.add_child(effect_bar)
	effect_bar.update_icon(_o2e9f212a)
	effects.move_child(effect_bar, 0)


func _oc3ffd809(effect: Modules.Effects) -> void :
	var effect_element: EffectBarElement = _oa7f973a9(effect)

	if effect_element:
		effect_element.queue_free()


func _of2ca9b23() -> void :
	for effect in effects.get_children():
		effect.queue_free()


func _oa7f973a9(effect: Modules.Effects) -> EffectBarElement:
	var effect_key: String = Modules.Effects.keys()[effect].to_lower()

	if effects.has_node(effect_key):
		return effects.get_node(effect_key)

	return null




func handle_divinity_orb_pressed() -> void :
	quick_divinity_pressed.emit()


func handle_divinity_orb_mouse_entered() -> void :
	if Modules.GameSettings.quick_divinity != "":
		divinity_orb._ocfe7289e()
		AudioController._o97386db8()


func handle_divinity_orb_mouse_exited() -> void :
	divinity_orb._ob1386bbd()


func _o9ce0968a(is_active: bool) -> void :
	if is_active:
		divinity_orb._ob796efce()
	else:
		divinity_orb._od8ad35f2()


func handle_bar_pressed() -> void :
	if Time.get_ticks_msec() - _of83030d5 < 450:
		return

	_of83030d5 = Time.get_ticks_msec()

	Network.send(Packets.Athletics, Opcodes.Athletics.Run)


func handle_run_orb_pressed() -> void :
	handle_bar_pressed()



func handle_run_orb_mouse_entered() -> void :
	run_orb._ocfe7289e()
	AudioController._o97386db8()


func handle_run_orb_mouse_exited() -> void :
	run_orb._ob1386bbd()










func update_scale_pivot() -> void :




	var horizontal: float = 0.5 if panel.grow_horizontal == Control.GROW_DIRECTION_BOTH else 0.0

	if panel.grow_horizontal == Control.GROW_DIRECTION_BEGIN:
		horizontal = 1.0

	var vertical: float = 0.0 if panel.grow_vertical == Control.GROW_DIRECTION_END else 1.0
	var corner: Vector2 = Vector2(horizontal, vertical)
	var wanted: Vector2 = panel.size * corner
	var shift: Vector2 = (panel.pivot_offset - wanted) * (Vector2.ONE - panel.scale)
	var previous: Vector2 = _o0c57ecd2

	panel.pivot_offset = wanted
	_o0c57ecd2 = corner





	if previous.x < 0.0 or previous == corner or shift.is_zero_approx():
		return

	panel.offset_left += shift.x
	panel.offset_right += shift.x
	panel.offset_top += shift.y
	panel.offset_bottom += shift.y

	_o25e37eb4 += shift.x
	_o9d49f561 += shift.x
	panel_default_offset_top += shift.y
	_o3f432636 += shift.y











func refresh_retraction_metrics() -> void :
	update_scale_pivot()




	_o82dc69b6 = maxf(panel.size.y, panel.get_combined_minimum_size().y)

	var factor: float = maxf(panel.scale.y, 0.01)





	var effects_bottom: float = effects.position.y + effects.size.y + _oa9369abe()
	var parked_height: float = panel.size.y - effects_bottom







	var parked_clearance: float = _o42ab54ba





	_o95c77c5b = panel_default_offset_top + parked_height * factor - parked_clearance



	var handle_depth: float = frame.position.y + _o571338b8.y + _o1c4db344.y
	var lift: float = handle_depth - effects_bottom - parked_clearance / factor

	_o7801f013 = _o571338b8 - Vector2(0.0, lift) + _o67885855


	_o7801f013.y -= _o40b3368f()





func _oa9369abe() -> float:
	var deepest: float = effects.size.y

	for element in effects.get_children():

		if not element is Control or not (element as Control).visible or element.is_queued_for_deletion():
			continue

		for child in element.get_children():
			var label: Label = child as Label


			if label == null or not label.visible or label.text.is_empty():
				continue


			var outline: float = label.get_theme_constant("outline_size") * 0.5
			var bottom: float = (element as Control).position.y + label.position.y + label.size.y + outline

			deepest = maxf(deepest, bottom)

	return deepest - effects.size.y






func _o40b3368f() -> float:

	if not Modules._o8fc0f70e or not is_inside_tree():
		return 0.0

	var handle_transform: Transform2D = retract_button.get_global_transform_with_canvas()
	var handle_scale: float = maxf(handle_transform.get_scale().y, 0.01)
	var parent_scale: float = maxf(get_global_transform_with_canvas().get_scale().y, 0.01)


	var bottom_now: float = (handle_transform * Vector2(0.0, retract_button.size.y)).y
	var bottom_parked: float = bottom_now + (_o95c77c5b - panel.offset_top) * parent_scale\
	+ (_o7801f013.y - retract_button.offset_top) * handle_scale

	var screen: Rect2 = get_viewport().get_visible_rect()
	var inset: float = _oc0731f79(DisplayServer.window_get_size().y, DisplayServer.get_display_safe_area().end.y, screen.size.y)

	return maxf(bottom_parked - (screen.end.y - inset - _o9a086f13), 0.0) / handle_scale








static func _oc0731f79(window_height: int, safe_bottom: int, canvas_height: float) -> float:


	if window_height <= 0 or safe_bottom <= 0:
		return 0.0

	return maxf(window_height - safe_bottom, 0.0) * canvas_height / window_height













func _oe813d402(factor: float) -> Vector2:
	return Vector2(_o3f432636 - panel.size.y * factor, _o3f432636)








func _o4266d4b2() -> float:
	return maxf(_oc649ca9b, maxf(panel.size.x, body.size.x))


func _o6215ef76() -> float:
	return _o4266d4b2() * panel.scale.x



func _oca6aab00() -> float:
	return panel.scale.y





func get_hud_slide() -> Vector2:
	if not is_retracted and (retract_tween == null or not retract_tween.is_running()):
		return Vector2.ZERO

	return Vector2(0.0, panel.offset_top - panel_default_offset_top)




func _of3be4088(pixels: float) -> void :
	panel.offset_left = _o25e37eb4 - pixels
	panel.offset_right = _o9d49f561 - pixels


func apply_hotbar_scale(percentage: int) -> void :
	var factor: float = percentage / 100.0



	panel.scale = Vector2(factor, factor)

	apply_retraction(false)




func _o14f2d35f(should_hide: bool) -> void :
	divinity_orb._ob4be4fdd( not should_hide)
	run_orb._ob4be4fdd( not should_hide)


func _o65889b77(state: bool) -> void :
	if state:
		run_orb._ob796efce()
	else:
		run_orb._od8ad35f2()





func _o922fc927() -> void :

	if not is_retracted:
		return


	if retract_tween != null and retract_tween.is_running():
		return

	apply_retraction(false)




func apply_retraction(animated: bool) -> void :



	refresh_retraction_metrics()

	var target: float = _o95c77c5b if is_retracted else panel_default_offset_top
	var handle: Vector2 = _o7801f013 if is_retracted else _o571338b8


	if retract_tween:
		retract_tween.kill()

	if not animated or fade_duration <= 0.0:
		panel.offset_top = target
		panel.offset_bottom = target + _o82dc69b6

		place_handle(handle)
		return



	var easing: Tween.EaseType = Tween.EASE_IN if is_retracted else Tween.EASE_OUT


	retract_tween = create_tween()
	retract_tween.set_trans(Tween.TRANS_QUAD).set_ease(easing)
	retract_tween.tween_method(_oc31bb9ea, panel.offset_top, target, fade_duration)







func _oc31bb9ea(top_edge: float) -> void :
	panel.offset_top = top_edge
	panel.offset_bottom = top_edge + _o82dc69b6


	var factor: float = maxf(panel.scale.y, 0.01)

	var travelled: float = (top_edge - panel_default_offset_top) / factor
	var park_travel: float = (_o95c77c5b - panel_default_offset_top) / factor
	var lift: float = _o571338b8.y - _o7801f013.y


	var spend: float = minf(lift, park_travel)


	if spend <= 0.0:
		place_handle(_o571338b8)
		return

	place_handle(_o571338b8.lerp(_o7801f013, 
		clampf((travelled - (park_travel - spend)) / spend, 0.0, 1.0)))




func place_handle(handle_position: Vector2) -> void :
	retract_button.offset_left = handle_position.x
	retract_button.offset_top = handle_position.y
	retract_button.offset_right = handle_position.x + _o1c4db344.x
	retract_button.offset_bottom = handle_position.y + _o1c4db344.y




func set_retracted(retracted: bool) -> void :
	if is_retracted == retracted:
		return

	is_retracted = retracted

	apply_retraction(true)

	_o3fd48550(retracted)


func _o3fd48550(retracted: bool) -> void :
	if Modules.GameSettings.hud_retracted == retracted:
		return

	Modules.GameSettings.hud_retracted = retracted

	Storage.save(Modules.GameSettings, true)


func handle_retract_pressed() -> void :
	set_retracted( not is_retracted)











func handle_hud_placed(moved: bool = true) -> void :
	handle_hud_recached()



	if moved:
		is_retracted = false

	apply_retraction(false)






func handle_hud_recached() -> void :
	panel_default_offset_top = panel.offset_top
	_o3f432636 = panel.offset_bottom
	_o25e37eb4 = panel.offset_left
	_o9d49f561 = panel.offset_right





func handle_hud_reset() -> void :


	handle_hud_recached()

	_o0c57ecd2 = Vector2(-1.0, -1.0)

	apply_hotbar_scale(_o560b9056)




func handle_hud_scaled(percent: int) -> void :
	apply_hotbar_scale(percent)
