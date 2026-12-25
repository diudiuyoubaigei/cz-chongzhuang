class_name Character

extends Entity









@onready var animation: CharacterAnimation = $"Animation"


@onready var status_effects: Node2D = $"Effects"


@onready var interaction_area: Area2D = $"Area2D"
@onready var interaction_shape: CollisionShape2D = $"Area2D/CollisionShape2D"








var _oc7953e38: Vector2 = Vector2.ZERO



var nameplate_offset: int = 0



var artwork_row: int = -1



var flying: bool = false


var movement_controller: MovementController


var movement_mode: Modules.MovementMode = Modules.MovementMode.Grid


var bubble: PackedScene = preload("res://scenes/game/bubble.tscn")


var outline: ShaderMaterial = preload("res://shaders/outline.tres")


var hit_flash: ShaderMaterial = preload("res://shaders/hit_flash.tres")


var status_effect: PackedScene = preload("res://scenes/entities/status_effect.tscn")


var _o455f8f41: PackedScene = preload("res://scenes/entities/status_aura.tscn")


var active_bubble: Bubble = null


var flash_tween: Tween = null


var reveal_tween: Tween = null



var reveal_material: ShaderMaterial = null


var _o1801ebb1: Array[CanvasItem] = []



var reveal_followers: Dictionary = {}


var _oe8c55234: bool = false


var _o89ef3944: float = 0.0


var teleport_departed: bool = false


var _o767e40df: Modules.Effects = Modules.Effects.None



var teleport_serial: int = 0


var bed: Decoration = null


var pillow: int = 0


var owner_instance: String


var _o0468ec10: int = 0



var _obbb36eea: int = 0


var raise_tween: Tween = null


var health: int = 0
var max_health: int = 0


var projectile_override: Dictionary = {}


var _offa15941: int = 0


var effects: Array[Modules.Effects] = []



var status_aura: StatusAura



var aura_covers: Dictionary = {}


var activated: bool = false
var interactable: bool = false


var _o81d16e28: bool = true


var _o8c57f2e8: String = ""


var _o89b31401: float = 1


var fishing: bool = false



var fishing_spot: String = ""


var direction: = Vector2.ZERO:
	set(value):
		value = value.normalized()

		if not direction.is_equal_approx(value):
			direction = value
			direction_changed.emit(direction)



var attack_speed: int = 1000


var attack_range: float = 1.0



var _o078f9cec: bool = false






const _o64efbc58: int = 14



const _o68a17509: float = 16.0



const _oc7cc7d6a: float = 20.0



const _o5c6316c6: float = 32.0





const _o12a3c39c: Vector2 = Vector2(48.0, 56.0)



const _o7bec9b07: float = 14.0
const _o05ba8ace: float = 28.0



const _oecf6ffad: float = 1.0



const _oa4b26072: float = 3.0


const _ocdc24627: Array[Enums.Effects] = [Enums.Effects.TeleportOut, Enums.Effects.EscapeOut]


const _o6a6d1ef2: Array[Enums.Effects] = [Enums.Effects.TeleportIn, Enums.Effects.EscapeIn]



const _o68901e41: Vector2i = Vector2i(1, 3)



const _o5abb55c8: Vector2i = Vector2i(3, 2)


const _od6a7ed0d: Shader = preload("res://shaders/teleport_reveal.gdshader")


const _oee316363: float = 4.0



const _o062848f7: Dictionary = {
	Enums.Effects.TeleportOut: Color("#e6b3ff"), 
	Enums.Effects.TeleportIn: Color("#e6b3ff"), 
	Enums.Effects.EscapeOut: Color("#ffb347"), 
	Enums.Effects.EscapeIn: Color("#ffb347")
}


const _o93a24352: String = "nightcap_lilac"






signal direction_changed(new_direction: Vector2)


signal region_changed(new_region: int)


signal has_died






func _ready() -> void :
	load_interaction_area()




	hit_flash = Utils._o53d41bf3(hit_flash)

	entity_info.set_display_name("")





func _o97410544(info: Dictionary, sync: bool = false) -> void :
	super._o97410544(info, sync)

	if "level" in info:
		level = info.level

	_o77d44b6a(info.movement_speed)

	if "orientation" in info:
		set_orientation(Orientation._o124704dc(info.orientation))

	if "health" in info and "max_health" in info:
		health = info.health
		max_health = info.max_health
		update_health(info.health, info.max_health)


	if "element_statuses" in info:
		entity_info._o3a058654(info.element_statuses)



func _ob465d7d0(info: Dictionary) -> void :
	if not "status_effects" in info:
		return

	for effect in info.status_effects:

		if effect.type in _o6a6d1ef2 and int(effect.total_time) > 0 and int(effect.remaining_time) < int(effect.total_time):
			continue

		_oe69c2c5c(effect.type)
		_oc5716182(effect.type, effect.remaining_time, effect.total_time)


func _o6271739c(mode: Modules.MovementMode, p_map: Node, p_main_player: bool = false) -> void :

	var previous_sequence_id: int = movement_controller.sequence_id if movement_controller else 0


	var previous_control_sequence: int = movement_controller.last_control_sequence if movement_controller else -1

	movement_mode = mode




	if p_main_player:
		if mode == Modules.MovementMode.Grid:
			movement_mode = Modules.MovementMode.Hybrid

		if movement_mode == Modules.MovementMode.Free:
			movement_controller = FreeMovementController.new()
		else:
			movement_controller = HybridMovementController.new()
	else:
		movement_controller = MovementController.new()

	movement_controller.initialize(self, p_map, p_main_player)

	movement_controller.sequence_id = previous_sequence_id
	movement_controller.last_control_sequence = previous_control_sequence
	movement_controller.movement_finished.connect(_off0efd6b)
	movement_controller.direction_changed.connect(_o88762925)



	_o77d44b6a(speed_per_tile)


func _o88762925(new_direction: Vector2) -> void :
	direction = new_direction

	if new_direction.is_zero_approx():
		if not dead and not _obfc5c6d1():
			animation.play("idle")
		return



	if not (movement_controller and movement_controller._o8efbbaba and not movement_controller.main_player):
		set_orientation(Utils._o67e1afee(
			new_direction, animation.orientation, animation._o9dc30467))




	if not dead and not _obfc5c6d1():
		animation.play("walk")



func load_interaction_area() -> void :
	interaction_shape.shape = CapsuleShape2D.new()
	interaction_shape.shape.radius = _o7bec9b07
	interaction_shape.shape.height = _o05ba8ace



	interaction_area.input_event.connect(handle_input_event)


func spawn() -> void :
	enable_interaction()

	entity_info.visible = true

	animation.set_process(true)
	animation.play("spawn" if animation.has_spawn_override else "idle")

	hide_health_bar()

	entity_info._o70de402a()

	super.spawn()


func destroy() -> void :
	combat_outlined = false
	hide_outline()
	disable_interaction()

	if movement_controller:
		movement_controller._o5325b021()
		movement_controller.stop(false)

	_of2ca9b23()


	for child in get_children():
		if child is AbilitySheet:
			child.queue_free()

	entity_info.set_tier()
	entity_info._o08683018()
	entity_info.hide_progress()
	entity_info._o3a058654([])

	entity_info.visible = false
	entity_info._oe61b0ca8 = false

	animation.set_process(false)
	animation._o7af33ce0()


	_oe8106177(0.0, 0.0)


	end_reveal()

	teleport_departed = false
	_o767e40df = Modules.Effects.None

	super.destroy()


func _oe69c2c5c(effect: Modules.Effects) -> void :
	if effect == Modules.Effects.None:
		return

	var effect_key: String = Modules.Effects.keys()[effect].to_lower()


	if status_effects.has_node(effect_key):
		return




	if effect in _ocdc24627:
		teleport_departed = true
		dissolve(effect, false)
		_o8d52613a(_oa4b26072)
	elif effect in _o6a6d1ef2 and teleport_departed:
		hold_arrival(effect)
		return
	elif effect in _o6a6d1ef2:
		dissolve(effect, true)
	elif effect == Modules.Effects.Resting:

		lie_down()

	var status: StatusEffect = status_effect.instantiate() as StatusEffect

	status.name = effect_key

	var strip: Dictionary = Modules._o23cccf32.get(effect, {})


	var strip_key: String = strip.get("strip", effect_key)


	status.frames = strip.get("frames", 0)


	if "phases" in strip:
		status._o850310d7(strip.columns, strip.phases)


	if strip.get("layered", false):
		status._o2be4f83d()


	if "phases" in strip:
		status.position.y = - AbilitySheets._o27800675


	if "mark" in strip:
		status._o156e571d = int(strip.mark)
		status.tree_exited.connect(arrange_status_marks)

	status_effects.add_child(status)

	if "mark" in strip:
		arrange_status_marks()

	if not effects.has(effect):
		effects.append(effect)
		_obd49febe()


	if effect == Modules.Effects.Sweethearts and is_instance_valid(bed):
		bed.refresh_sleepers()

	status.update(strip_key)

	if effect == Modules.Effects.Stun:
		animation.play("idle")


	if effect == Modules.Effects.SnowPotion or (effect == Modules.Effects.Freezing and _o5f48a1d7(Modules.Effects.SnowPotion)):
		hide_status_effect(Modules.Effects.Freezing)


	if effect == Modules.Effects.FirePotion or (effect == Modules.Effects.Burning and _o5f48a1d7(Modules.Effects.FirePotion)):
		hide_status_effect(Modules.Effects.Burning)


	if effect in Modules._o23cccf32:
		var properties: Dictionary = Modules._o23cccf32[effect]

		if "one_shot" in properties:
			status.one_shot = true
			status.update(strip_key)


		if "stages" in properties:
			var length: float = properties.stages.size() * float(properties.stage_seconds)

			status._o66bc68e4(properties.stages, length, length)

		if "secondary" in properties:
			var secondary: StatusEffect = status_effect.instantiate() as StatusEffect

			secondary.name = effect_key + "_secondary"
			secondary.one_shot = true

			status_effects.add_child(secondary)

			secondary.update(properties.secondary)








func _oc5716182(effect: Modules.Effects, remaining: int, total: int) -> void :
	var status: StatusEffect = _o5f48a1d7(effect)

	if status == null or status.stages.is_empty() or remaining < 0:
		return

	status._o66bc68e4(status.stages, total if total > 0 else status._of8572205, remaining)


func _o90cd75b7(effect: Modules.Effects) -> void :
	var status_object: StatusEffect = _o5f48a1d7(effect)


	if effect == Modules.Effects.Resting and effects.has(effect):
		get_up()

	if effects.has(effect):
		effects.erase(effect)
		_obd49febe()


	if effect == Modules.Effects.Sweethearts and is_instance_valid(bed):
		bed.refresh_sleepers()


	if effect == Modules.Effects.SnowPotion:
		show_status_effect(Modules.Effects.Freezing)

	if effect == Modules.Effects.FirePotion:
		show_status_effect(Modules.Effects.Burning)

	if effect == Modules.Effects.AntiPoisonPotion:
		show_status_effect(Modules.Effects.AntiPoisonPotion)


	if status_object:
		status_object.finish()






func _o0c486716(effect: Modules.Effects, covered: bool) -> void :
	var count: int = int(aura_covers.get(effect, 0)) + (1 if covered else -1)

	if count > 0:
		aura_covers[effect] = count
	else:
		aura_covers.erase(effect)

	_obd49febe()



func arrange_status_marks() -> void :

	if not is_inside_tree() or status_effects == null:
		return

	var marked: Array[StatusEffect] = []

	for child in status_effects.get_children():
		var status: StatusEffect = child as StatusEffect

		if status != null and status._o156e571d > 0 and status.is_inside_tree() and not status.is_queued_for_deletion():
			marked.append(status)

	for index in range(marked.size()):
		marked[index]._o72607969((index - (marked.size() - 1) / 2.0) * _o68a17509)






func _oe8106177(height: float, seconds: float) -> void :
	if raise_tween and raise_tween.is_valid():
		raise_tween.kill()


	if seconds <= 0.0 or not is_inside_tree():
		animation._oc54d68d1(height)
		return

	raise_tween = create_tween()
	raise_tween.tween_method(animation._oc54d68d1, animation._ob4b9fb6a, height, seconds)\
	.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)





func _obd49febe() -> void :
	var shown: Array = effects


	if not aura_covers.is_empty():
		shown = []

		for effect in effects:
			if not aura_covers.has(effect):
				shown.append(effect)

	var preset: Dictionary = StatusAura._o8a282a0e(shown)

	if preset.is_empty():
		if status_aura:
			status_aura.clear()

		return

	if not status_aura:
		status_aura = _o455f8f41.instantiate() as StatusAura
		add_child(status_aura)


		status_aura.visible = _o5f48a1d7(Modules.Effects.AdminInvisible) == null

	status_aura.apply(Color(preset.color), preset.pulse)


func _of2ca9b23() -> void :
	for effect in status_effects.get_children():
		effect.queue_free()


	effects.clear()
	aura_covers.clear()

	if status_aura:
		status_aura.clear()


	leave_bed()


func hide_status_effect(effect: Modules.Effects) -> void :
	var status_object: StatusEffect = _o5f48a1d7(effect)

	if status_object:
		status_object.hide()


func show_status_effect(effect: Modules.Effects) -> void :
	var status_object: StatusEffect = _o5f48a1d7(effect)

	if status_object:
		status_object.show()


func _o5f48a1d7(effect: Modules.Effects) -> StatusEffect:
	var effect_key: String = Modules.Effects.keys()[effect].to_lower()

	if status_effects.has_node(effect_key):
		return status_effects.get_node(effect_key)

	return null


func _o1c44fc26() -> Vector2:
	if projectile_override.size() == 0:
		return Vector2.ZERO

	var orientation: String = Orientation.get_suffix(animation.orientation, true)

	if orientation in projectile_override:
		var offset = projectile_override[orientation]

		return Vector2(offset.x, offset.y)

	return Vector2.ZERO


func _o4b3f3e42() -> void :
	if dead:
		return

	_o0468ec10 = Time.get_ticks_msec()
	_obbb36eea = _o0468ec10

	if not combat_outlined:
		show_combat_outline()
		combat_outlined = true


func has_been_in_combat() -> bool:
	return Time.get_ticks_msec() - _o0468ec10 < 7000


func _o094b5ca0(_offset: int = 0) -> void :
	if is_player():
		return super._o094b5ca0(20)

	var bounds: Rect2 = measure_artwork_bounds()


	if bounds.size == Vector2.ZERO:
		return



	super._o094b5ca0(int( - bounds.position.y) + _o64efbc58 + nameplate_offset)

	_ofc751613(bounds)




func measure_artwork_bounds() -> Rect2:
	var sprite: Sprite2D = animation.base_sprite
	var bounds: Rect2 = SpriteBounds.measure(sprite.texture, sprite.hframes, sprite.vframes, artwork_row)

	if bounds.size == Vector2.ZERO:
		return bounds

	return bounds.grow_individual(_oc7953e38.x, _oc7953e38.y, _oc7953e38.x, _oc7953e38.y)












func _ofc751613(bounds: Rect2) -> void :




	var origin: Vector2 = animation.base_sprite.get_relative_transform_to_parent(self).origin
	var art: Rect2 = Rect2(origin + animation.base_sprite.offset + bounds.position, bounds.size)

	if _o6deaed6e():
		cover_drawn_body(art)
		return

	if not interaction_shape.shape is CapsuleShape2D:
		return




	var extent: Vector2 = bounds.size.min(_o12a3c39c)

	var minimum: float = _o5c6316c6 if Modules._o8fc0f70e else _oc7cc7d6a
	var radius: float = maxf(extent.x * 0.5, minimum * 0.5)

	interaction_shape.shape.radius = radius
	interaction_shape.shape.height = maxf(extent.y, radius * 2.0)
	interaction_shape.position = art.get_center() - interaction_area.position



func _o6deaed6e() -> bool:
	return _off32b64d()








func cover_drawn_body(art: Rect2) -> void :
	var covered: Rect2 = art.merge(_of57b9172())
	var minimum: float = _o5c6316c6 if Modules._o8fc0f70e else _oc7cc7d6a
	var box: RectangleShape2D = interaction_shape.shape as RectangleShape2D


	if box == null:
		box = RectangleShape2D.new()
		interaction_shape.shape = box

	box.size = covered.size.max(Vector2(minimum, minimum))
	interaction_shape.position = covered.get_center() - interaction_area.position


func show_outline() -> void :

	if _oa12c8d2e():
		return

	animation.base_sprite.material = outline
	outline.set_shader_parameter("line_color", Color(1, 1, 0.227, 1))


func show_combat_outline() -> void :
	combat_outlined = true
	_o0468ec10 = Time.get_ticks_msec()


	if _oa12c8d2e():
		return

	animation.base_sprite.material = outline
	outline.set_shader_parameter("line_color", Color(1, 0.2, 0.15, 1))


func hide_outline() -> void :
	animation.base_sprite.material = null


func flash_hit() -> void :

	if _oa12c8d2e():
		return

	if flash_tween:
		flash_tween.kill()
		animation._of868ff44()

	animation._o6c0a056d(hit_flash)
	hit_flash.set_shader_parameter("flash_intensity", 0.75)

	flash_tween = create_tween()
	flash_tween.tween_property(hit_flash, "shader_parameter/flash_intensity", 0.0, 0.2)
	flash_tween.tween_callback(animation._of868ff44)









func dissolve(effect: Modules.Effects, arriving: bool) -> void :
	end_reveal()
	_o343e4f21(effect, arriving)

	var frames: Vector2i = _o5abb55c8 if arriving else _o68901e41

	reveal_tween = create_tween()
	reveal_tween.tween_interval(frames.x * StatusEffect._o78a64b03)
	reveal_tween.tween_method(set_reveal, 0.0, 1.0, frames.y * StatusEffect._o78a64b03)


	if arriving:
		reveal_tween.tween_callback(end_reveal)







func _o343e4f21(effect: Modules.Effects, arriving: bool) -> void :

	teleport_serial += 1


	if flash_tween:
		flash_tween.kill()
		flash_tween = null
		animation._of868ff44()

	if reveal_material == null:
		reveal_material = ShaderMaterial.new()
		reveal_material.shader = _od6a7ed0d
		reveal_material.set_shader_parameter("fringe", _oee316363)


	if animation.base_sprite.material == outline:
		animation.base_sprite.material = null

	_oe8c55234 = arriving

	reveal_material.set_shader_parameter("keep_above", not arriving)
	reveal_material.set_shader_parameter("edge_colour", _o062848f7.get(effect, Color.WHITE))

	animation.material = reveal_material

	for item in animation.find_children("*", "CanvasItem", true, false):
		if item.material == null and not item.use_parent_material:
			item.use_parent_material = true
			_o1801ebb1.append(item)
		elif item.material != null:
			reveal_followers[item] = item.modulate.a


	for layer in animation.shadow_caster.layers:
		reveal_followers[layer] = layer.modulate.a

	if entity_info:
		reveal_followers[entity_info] = entity_info.modulate.a

	set_reveal(0.0)






func set_reveal(cut: float) -> void :
	var sprite: Sprite2D = animation.base_sprite
	var bounds: Rect2 = sprite.get_global_transform() * sprite.get_rect()
	var shown: float = cut if _oe8c55234 else 1.0 - cut

	_o89ef3944 = cut

	reveal_material.set_shader_parameter("cut", cut)
	reveal_material.set_shader_parameter("foot_y", bounds.end.y)
	reveal_material.set_shader_parameter("height", bounds.size.y)

	for item in reveal_followers:
		if is_instance_valid(item):
			item.modulate.a = reveal_followers[item] * shown


func end_reveal() -> void :
	if reveal_tween:
		reveal_tween.kill()
		reveal_tween = null

	if _oa12c8d2e():
		animation.material = null

	for item in _o1801ebb1:
		if is_instance_valid(item):
			item.use_parent_material = false

	for item in reveal_followers:
		if is_instance_valid(item):
			item.modulate.a = reveal_followers[item]

	_o1801ebb1.clear()
	reveal_followers.clear()


	if combat_outlined and not dead:
		show_combat_outline()


func _oa12c8d2e() -> bool:
	return reveal_material != null and animation.material == reveal_material





func _o8d52613a(seconds: float) -> void :
	teleport_serial += 1

	get_tree().create_timer(seconds).timeout.connect(_o8d690bd5.bind(teleport_serial))





func _o8d690bd5(serial: int) -> void :

	if serial != teleport_serial:
		return


	if _o9c88b52d():
		return

	teleport_departed = false


	if _o767e40df != Modules.Effects.None:
		land_arrival()
		return

	end_reveal()



func _o9c88b52d() -> bool:
	return false





func hold_arrival(effect: Modules.Effects) -> void :
	if _o767e40df != Modules.Effects.None:
		return

	_o767e40df = effect

	_o8d52613a(_oecf6ffad)



func _odba6b1b3() -> void :

	if not teleport_departed and _o767e40df == Modules.Effects.None:
		return

	teleport_departed = false


	if _o767e40df != Modules.Effects.None:
		land_arrival()
		return


	_o8d52613a(_oecf6ffad)



func land_arrival() -> void :
	var arrival: Modules.Effects = _o767e40df

	_o767e40df = Modules.Effects.None

	_oe69c2c5c(arrival)



func lie_down() -> void :
	end_reveal()
	_o343e4f21(Modules.Effects.Resting, false)
	set_reveal(1.0)

	_ofcab656d()




func _ofcab656d() -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	for entity in game.entities._o49b4f72f(grid_position):

		if entity is Decoration and entity._o596eb7b6():
			lie_in(entity, grid_position.x - entity.grid_position.x)
			return





func lie_in(resting_bed: Decoration, resting_pillow: int) -> void :

	if is_instance_valid(bed):
		return

	bed = resting_bed
	pillow = resting_pillow
	bed._o172595da(self)



func get_up() -> void :
	leave_bed()


	if reveal_tween == null:
		end_reveal()


func leave_bed() -> void :

	if is_instance_valid(bed):
		bed._of6eebf5d(instance)

	bed = null



func _o41e73f77(hit_type: int = Modules.Hits.Normal, is_aoe: bool = false) -> void :
	if not _o81d16e28:
		return


	var color: Color = Color.html(_o8c57f2e8) if _o8c57f2e8 != "" else Color(0.9, 0.15, 0.1)
	var amount: int = 5
	var spread: float = 120.0
	var velocity_min: float = 15.0
	var velocity_max: float = 35.0
	var lifetime: float = 0.5


	match hit_type:
		Modules.Hits.Poison:
			color = Color(0.26, 0.72, 0.3)

		Modules.Hits.Terror:
			color = Color(0.35, 0.08, 0.49)

		Modules.Hits.Burning:
			color = Color(0.89, 0.67, 0.05)

		Modules.Hits.Freezing:
			color = Color(0.2, 0.76, 0.92)

		Modules.Hits.Splash:
			color = Color(Modules._oeec23d33[Modules.Element.Water])

		Modules.Hits.Drowning:
			color = Color(0.11, 0.57, 0.69)

		Modules.Hits.Critical:
			amount = 10

		Modules.Hits.Explosive:
			amount = 12
			spread = 180.0
			velocity_min = 25.0
			velocity_max = 50.0


	if is_aoe:
		spread = 180.0
		velocity_min = 25.0
		velocity_max = 55.0
		lifetime = 0.65

	Utils._oba56cef8(self, {
		"amount": amount, "lifetime": lifetime, "spread": spread, "gravity": Vector2(0, 120), 
		"velocity_min": velocity_min, "velocity_max": velocity_max, "scale_min": 1.5, "scale_max": 2.5, 
		"color": color, "z_index": 10
	})


func death(skip_animation: bool = false) -> void :
	if dead:
		return

	combat_outlined = false
	hide_outline()
	disable_interaction()
	_of2ca9b23()


	end_reveal()

	teleport_departed = false
	_o767e40df = Modules.Effects.None


	if flash_tween:
		flash_tween.kill()
		flash_tween = null

	animation._oed607056 = null

	dead = true








	if animation != null:
		animation.disable_dynamic_shadow()

	if movement_controller:
		movement_controller._o5325b021()
		movement_controller.stop(false)

	if not skip_animation:
		animation._o494a2d21()

	handle_hover_exited()

	has_died.emit()


func attack() -> void :
	if dead:
		return

	animation.play("attack")


func attack_bow() -> void :
	attack()


func summon() -> void :
	if dead:
		return

	animation.play("summon")


func _o07268b42(text: String) -> void :
	if active_bubble != null and not active_bubble.is_queued_for_deletion():
		active_bubble.queue_free()

	await get_tree().process_frame

	active_bubble = bubble.instantiate() as Bubble
	active_bubble.instant = true
	active_bubble.text = text

	var scaling_offset: int = entity_info._o7dd17552()
	var bubble_y_offset: int = -16 - scaling_offset

	if entity_info._obba0c7b5():
		bubble_y_offset -= 10 + scaling_offset

	if entity_info._o9a435cac() or entity_info._o9d74d819():
		bubble_y_offset -= 10

	active_bubble.position = Vector2(0, bubble_y_offset)

	add_child(active_bubble)


func _o4dc1c826(splat_type: String, sub_type: int, amount: int, skills = [], is_aoe: bool = false) -> void :
	if amount <= 0 && Modules.GameSettings.hide_zero_damage:
		return

	var hitsplat: Hitsplat = super._o240e27d0(splat_type, sub_type, amount) as Hitsplat

	add_child(hitsplat)

	if splat_type != "damage" and splat_type != "healing":
		skills.append(Modules._occbfc01c[sub_type])

	super._oab4c2258(hitsplat, skills)

	if splat_type == "damage" and amount > 0:
		flash_hit()
		_o41e73f77(sub_type, is_aoe)

	_oacb8e041(splat_type, amount)



func _oacb8e041(_splat_type: String, _amount: int) -> void :
	pass


func enable_interaction() -> void :
	interaction_area.monitorable = true
	interaction_area.monitoring = true

	interaction_area.show()


func disable_interaction() -> void :
	interaction_area.monitorable = false
	interaction_area.monitoring = false

	interaction_area.hide()


func _o39db525d() -> void :
	if active_bubble == null:
		return

	active_bubble.timer.start(0.1)
	active_bubble.closing = true


func _oa3c5df1c() -> Vector2:
	return position




func _o6e04ede5() -> Vector2:
	if movement_controller:
		return movement_controller._o6e04ede5()

	return position


func _o1ac1d2bd() -> bool:
	return dead or (max_health > 0 and health <= 0)


func _o20b391c1() -> bool:
	return true



func _obfc5c6d1() -> bool:

	return not _o078f9cec and animation.current_animation.begins_with("attack")


func is_ranged() -> bool:
	if not animation is PlayerAnimation:
		return false

	var weapon: Equipment = animation.equipments.get(Modules.Equipment.Weapon)

	return weapon != null and (weapon.bow or weapon.staff)


func is_magic() -> bool:
	if not animation is PlayerAnimation:
		return false

	var weapon: Equipment = animation.equipments.get(Modules.Equipment.Weapon)

	return weapon != null and weapon.staff


func _od03f9126() -> bool:
	return _o5f48a1d7(Modules.Effects.Stun) != null


func _of3af46f2() -> bool:
	return effects.has(Modules.Effects.Rooted)


func has_status_effect(effect: Modules.Effects) -> bool:
	return effects.has(effect)


func _o226a8a1d() -> String:
	return _o93a24352


func set_sprite(sprite_type: String, sprite_key: String, animation_override = "") -> void :
	key = sprite_key + str(variety_index) if variety > 1 else sprite_key

	var sprite_info: Dictionary = Utils._oeca0ba78(sprite_type, animation_override)

	animation.set_sprite(key, sprite_info)

	animation.animation.animation_finished.connect(handle_animation_finished)

	projectile_override = sprite_info.projectile_override if sprite_info and "projectile_override" in sprite_info else {}



func set_orientation(new_orientation: Orientation.Points) -> void :
	var local: bool = movement_controller != null and movement_controller.main_player

	animation.orientation = StageHold._o8f1a0656(new_orientation) if local else new_orientation






func _ob0064c54(target: EntityBase) -> void :

	if movement_controller != null and movement_controller.dashing:
		return

	set_orientation(Utils.get_orientation(grid_position, target.grid_position))


func set_entity_position(tile_x: float, tile_y: float) -> void :
	super.set_entity_position(tile_x, tile_y)
	_oa648a614()




	if entity_info and entity_info._o09fabfc1.visible:
		entity_info.hide_progress()



func set_grid_position(new_grid_position: Vector2i, _finishing = false) -> void :
	set_entity_position(float(new_grid_position.x) + 0.5, float(new_grid_position.y) + 0.5)



func set_grid_position_internal(new_grid_position: Vector2i, finishing: bool = false) -> void :
	var is_same_position: bool = new_grid_position == grid_position

	old_grid_position = grid_position





	grid_position = new_grid_position

	_oa648a614()

	if not finishing and not is_same_position and movement_controller:
		movement_controller.movement_step.emit()




	if entity_info and entity_info._o09fabfc1.visible:
		entity_info.hide_progress()



func _o77d44b6a(server_speed: int) -> void :
	speed_per_tile = int(server_speed)

	var client_speed: int = Utils._oab08f67b(server_speed, type)

	if movement_controller:
		movement_controller._o77d44b6a(client_speed)

	_o89b31401 = float(client_speed) / 64


func _od06866be() -> void :
	if movement_controller:
		movement_controller._oe2dc6207()


func _o834649cc() -> void :
	if movement_controller:
		movement_controller._oda4fd40e()
		movement_controller._o77d44b6a(Utils._oab08f67b(speed_per_tile, type))


func _oa648a614() -> void :
	if instance != Modules.INSTANCE:
		return

	var new_region = MapParser._o13d780bb(grid_position)

	if new_region != region:
		region_changed.emit(new_region)

	region = new_region



func move(
	new_path: Array[Vector2i], 
	destination: Vector2 = Vector2.ZERO, 
	origin: int = Enums.MovementOrigin.Server
) -> void :
	if movement_controller:
		movement_controller.move(new_path, destination, origin)


func move_synced(path_data: Dictionary) -> void :
	if movement_controller:
		movement_controller.move_synced(path_data)


func _o9205be2e(coordinate: Vector2i, finishing: bool = false) -> void :
	if movement_controller:
		movement_controller._o0f8424e8(coordinate, finishing)




func _o5d1bae37(coordinate: Vector2i) -> void :


	if movement_controller:
		movement_controller._o5325b021()
		movement_controller.stop()

	set_grid_position(coordinate)
	_o9205be2e(coordinate)

	_odba6b1b3()


	if has_status_effect(Modules.Effects.Resting):
		leave_bed()
		_ofcab656d()


	if _oa12c8d2e():
		set_reveal(_o89ef3944)






func _odcfc6ae2(_coordinate: Vector2i) -> bool:
	return false


func _off0efd6b() -> void :
	if dead:
		return

	_o834649cc()



	if not _obfc5c6d1():
		animation.play("idle")


func _o66642375(action: Modules.Actions) -> void :
	match action:
		Modules.Actions.Idle:
			fishing = false
			fishing_spot = ""
			animation.play("idle")

		Modules.Actions.Attack:
			attack()

		Modules.Actions.AttackBow:
			if not fishing:
				attack_bow()

		Modules.Actions.Summon:
			summon()


func handle_animation_finished(animation_name: String) -> void :
	if animation_name == "death":
		if _o5344236c():
			destroy()
		else:
			queue_free()
	else:
		if dead:
			return



		if movement_controller and movement_controller.is_moving():
			animation.play("walk")
		else:
			animation.play("idle")


func handle_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void :
	super.handle_input_event(viewport, event, shape_idx)


func handle_hover_entered() -> void :
	if dead:
		return


	if is_player() and not Modules.PVP:
		return

	Cursor.update("sword", instance, display_name, health, max_health)
	Cursor._o32cb5c09("sword", instance, display_name, health, max_health)


	if not combat_outlined:
		show_outline()


func handle_hover_exited() -> void :
	Cursor.update()
	Cursor.mouse_left(instance)

	if not combat_outlined:
		hide_outline()


func _physics_process(delta: float) -> void :
	if movement_controller:
		movement_controller.process(delta)


	if _oa12c8d2e():
		set_reveal(_o89ef3944)


	if combat_outlined and Time.get_ticks_msec() - _o0468ec10 >= 7000:
		hide_outline()
		combat_outlined = false
