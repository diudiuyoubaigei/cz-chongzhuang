class_name Floater

extends Node2D





















@onready var sprite: Sprite2D = $"Sprite"



@onready var hitbox: Area2D = $"Hitbox"



@onready var prompt_label: Label = $"Prompt"



@onready var prompt_ring: ColorRect = $"Ring"


@onready var _o9eeb700f: FightMeter = $"Meter"






var anchor: Vector2 = Vector2.ZERO


var origin: Vector2 = Vector2.ZERO


var _o621f7528: float = 0.0
var flight_elapsed: float = 0.0


var _o1f1119f8: float = 0.0


var flying: bool = false



var _oc1e10078: bool = false


var _o39713813: bool = false
var sink_elapsed: float = 0.0


var state: int = FishingConstants._o4aadb91f


var clock: float = 0.0



var biting: bool = false




var _o45b9e229: float = 0.0
var bite_elapsed: float = 0.0



var _oc928e9ec: bool = false
var running: bool = false



var hold_linger: float = 0.0




var reeling: bool = false




var warning: bool = false



var ring_radius: float = 0.0
var _o17b2c3e1: Color = Color.TRANSPARENT



var _o6224308f: float = 0.0



var prompt_clock: float = 0.0



var drawn_biting: bool = false


var _o840ab3b3: Color = _o6932c4ee



var _o5e7a462e: float = 0.0



var ring_centre: Vector2 = Vector2.ZERO



var clip: int = CLIP_THROW
var clip_elapsed: float = 0.0






const _o9fb49071: int = 10
const _oc20e6dff: int = 4



const CLIP_THROW: int = 0
const CLIP_SPLASH: int = 1
const CLIP_IDLE: int = 2
const _o3fd3ce17: int = 3


const _o39cdcb17: Array[int] = [4, 10, 5, 8]


const _ob15eb4e1: float = 20.0


const _o734137bc: float = 12.0


const _o4624a07b: float = 1.6



const _o17b8b383: float = 1.2



const _o153cd4bd: float = 0.32
const _o9cfcd29d: float = 0.055


const _o0ce3700f: float = 0.4


const _o4b277c2f: float = 9.0




const _o4438d880: float = 9.0
const _o68930fb5: float = 14.0




const _obe5cba32: float = 11.0
const _o039cc729: float = 8.0
const _oa4623123: float = 0.4






const _o0324eee8: float = 3.0



const _obc48580d: float = 1.45


const _of8350e53: float = 4.0



const _od3f9fb4f: float = 3.0
const _of2e03471: float = 1.8


const _o40398025: float = 2.0




const _o67638b63: float = 2.0



const _o55039242: float = 64.0



const _odd56dbaf: float = 0.14
const _of24de3f4: float = 0.09






const _o734e24da: float = 0.5






const _o1f42cbf6: float = 1.25
const _o64f4cf60: float = 0.2








const _o69179ab3: float = 0.18



const _o6932c4ee: Color = Color(0.55, 0.95, 0.6, 0.9)




const _o766d019c: Color = Color(0.24, 1.0, 0.34, 1.0)







const _o9c87a4ea: Color = Color(1.0, 0.78, 0.22, 0.9)
const _o4cf25080: Color = Color(1.0, 0.68, 0.0, 1.0)


const _oa6d85eb3: Color = Color(1.0, 0.13, 0.16, 1.0)
const _o1436c170: Color = Color(1.0, 0.95, 0.6, 1.0)




const _oa598a3c0: float = 0.25







signal landed(position: Vector2)



signal clicked










func _ready() -> void :
	sprite.hframes = _o9fb49071
	sprite.vframes = _oc20e6dff

	hitbox.input_event.connect(_oc7e48a24)



	prompt_ring.material = Utils._o53d41bf3(prompt_ring.material as ShaderMaterial)

	prompt_ring.size = Vector2(_o55039242, _o55039242)

	_o27abf79a("quad_px", _o55039242)
	_o27abf79a("thickness", _o67638b63 * 0.5)
	_o27abf79a("track_alpha", _oa598a3c0)








func _oc8242c72(from: Vector2, to: Vector2) -> void :
	origin = from
	anchor = to
	position = from

	var tiles: float = from.distance_to(to) / float(maxi(MapParser.tile_size, 1))

	_o621f7528 = _o153cd4bd + tiles * _o9cfcd29d
	_o1f1119f8 = FishingConstants._o98edeeb7 + tiles * FishingConstants._o3a7cab8d
	flight_elapsed = 0.0
	flying = true
	_oc1e10078 = false
	_o39713813 = false
	sink_elapsed = 0.0

	sprite.rotation = 0.0
	sprite.modulate.a = 1.0

	play_clip(CLIP_THROW)





func _oea5a75d7(at: Vector2) -> void :
	origin = at
	anchor = at
	position = at
	flying = false
	_oc1e10078 = false
	_o39713813 = false

	play_clip(CLIP_IDLE)





func _o092525f5(clickable: bool) -> void :
	hitbox.input_pickable = clickable





func _oc7e48a24(_viewport: Node, event: InputEvent, _shape: int) -> void :
	var button: InputEventMouseButton = event as InputEventMouseButton

	if button == null or not button.pressed or button.button_index != MOUSE_BUTTON_LEFT:
		return

	get_viewport().set_input_as_handled()

	clicked.emit()







func _oa8129852(open: bool, window_ms: int = 0) -> void :
	biting = open

	if not open:
		return

	bite_elapsed = 0.0
	_o45b9e229 = float(window_ms) / 1000.0







func _o2d9121f1(active: bool, pulling: bool, held: bool = false, strained: bool = false) -> void :

	var was_pulling: bool = running

	_oc928e9ec = active
	running = pulling
	reeling = active and held
	warning = active and strained


	if not active:
		hold_linger = 0.0

	elif was_pulling and not running:
		hold_linger = _o734e24da





func _oe8bbf1af() -> void :
	prompt_ring.visible = _o6224308f > 0.0

	if not prompt_ring.visible:
		return



	prompt_ring.position = ring_centre - prompt_ring.size * 0.5

	var colour: Color = _o17b2c3e1



	colour.a *= _o6224308f




	if not drawn_biting and not is_holding():
		var pulse: float = 0.5 + 0.5 * cos(prompt_clock * TAU / _o1f42cbf6)

		colour.a *= lerpf(1.0 - _o64f4cf60, 1.0, pulse)

	_o27abf79a("radius", ring_radius)
	_o27abf79a("ring_color", colour)




	_o27abf79a("bite", 1.0 if drawn_biting else 0.0)
	_o27abf79a("remaining", _o33a610ae())





func _o27abf79a(uniform: String, value: Variant) -> void :
	(prompt_ring.material as ShaderMaterial).set_shader_parameter(uniform, value)







func is_holding() -> bool:
	return running or hold_linger > 0.0



func _o33a610ae() -> float:
	if _o45b9e229 <= 0.0:
		return 0.0

	return clampf(1.0 - bite_elapsed / _o45b9e229, 0.0, 1.0)




func set_state(new_state: int) -> void :
	state = new_state
















func _o7509326c(to: Vector2) -> bool:

	if flying or _o39713813:
		return false

	origin = global_position
	anchor = to
	position = origin

	var tiles: float = origin.distance_to(to) / float(maxi(MapParser.tile_size, 1))

	_o621f7528 = _o153cd4bd + tiles * _o9cfcd29d
	_o1f1119f8 = FishingConstants._o98edeeb7 + tiles * FishingConstants._o3a7cab8d
	flight_elapsed = 0.0
	flying = true
	_oc1e10078 = true


	_o2d9121f1(false, false)
	_oa8129852(false)

	sprite.modulate.a = 1.0

	play_clip(CLIP_THROW)

	return true


func sink() -> void :
	if _o39713813:
		return

	_o39713813 = true
	sink_elapsed = 0.0








func _od7527f3f(delta: float) -> void :

	if hold_linger > 0.0:
		hold_linger = maxf(hold_linger - delta, 0.0)

	var wanted: bool = _oc928e9ec or biting



	if wanted and _o6224308f <= 0.0:
		prompt_clock = 0.0
		_o5e7a462e = 0.0
		ring_radius = _o5269792d()
		_o17b2c3e1 = _o86a53d3f()
	else:
		prompt_clock += delta

	var span: float = _odd56dbaf if wanted else _of24de3f4

	_o6224308f = move_toward(_o6224308f, 1.0 if wanted else 0.0, delta / maxf(span, 0.001))



	if wanted:
		drawn_biting = biting

		var blend: float = 1.0 - exp( - delta / maxf(_o69179ab3, 0.001))

		ring_radius = _od213261e(ring_radius, _o5269792d(), delta)
		_o17b2c3e1 = _o17b2c3e1.lerp(_o86a53d3f(), blend)






func _oa94a8cd1() -> void :


	ring_centre = anchor.round() - position

	prompt_label.visible = _o6224308f > 0.0 and not drawn_biting

	if not prompt_label.visible:
		return



	if _oc928e9ec and not biting:
		refresh_prompt_word()

	var tint: Color = _o840ab3b3

	tint.a *= _o6224308f

	prompt_label.modulate = tint

	var drawn: Vector2 = prompt_label.size * prompt_label.scale



	var bop: float = sin(prompt_clock * TAU / _of2e03471) * _od3f9fb4f



	prompt_label.position = ring_centre + Vector2(
		- drawn.x / 2.0, - ring_radius - _of8350e53 - drawn.y + bop)





func _o4449ab5f() -> void :

	if not _o9eeb700f.visible:
		return

	_o9eeb700f.modulate.a = _o6224308f

	var drawn: Vector2 = _o9eeb700f._o7d7ede33()
	var word_height: float = prompt_label.size.y * prompt_label.scale.y
	var word_top: float = ring_centre.y - ring_radius - _of8350e53 - word_height - _od3f9fb4f

	var seat: Vector2 = Vector2(ring_centre.x - drawn.x / 2.0, word_top - _o40398025 - drawn.y)



	_o9eeb700f.position = (position + seat).round() - position









func refresh_prompt_word() -> void :

	if is_holding():
		prompt_label.text = tr("F_LET_GO")
		_o840ab3b3 = _oa6d85eb3

	elif warning:
		prompt_label.text = tr("F_EASE_OFF")
		_o840ab3b3 = _o9c87a4ea
	else:
		prompt_label.text = tr("F_REEL")
		_o840ab3b3 = _o6932c4ee













func _od213261e(current: float, target: float, delta: float) -> float:
	var omega: float = 2.0 / maxf(_o69179ab3, 0.001)
	var scaled: float = omega * delta


	var decay: float = 1.0 / (1.0 + scaled + 0.48 * scaled * scaled + 0.235 * scaled * scaled * scaled)

	var gap: float = current - target
	var step: float = (_o5e7a462e + omega * gap) * delta

	_o5e7a462e = (_o5e7a462e - omega * step) * decay

	return target + (gap + step) * decay




func _o5269792d() -> float:


	var radius: float = _o68930fb5 if is_holding() else _o4438d880



	if biting:
		var swell: float = clampf(1.0 - bite_elapsed / _oa4623123, 0.0, 1.0)

		radius = _obe5cba32 + _o039cc729 * swell * swell



	if reeling:
		radius += _o0324eee8


	var scaled: float = radius * _obc48580d if Modules._o8fc0f70e else radius





	return scaled if biting else roundf(scaled)




func _o86a53d3f() -> Color:
	if biting:
		return _o1436c170

	if is_holding():
		return _oa6d85eb3




	if warning:
		return _o4cf25080 if reeling else _o9c87a4ea


	return _o766d019c if reeling else _o6932c4ee


func step_flight(delta: float) -> void :
	flight_elapsed += delta

	var progress: float = clampf(flight_elapsed / maxf(_o621f7528, 0.001), 0.0, 1.0)
	var flat: Vector2 = origin.lerp(anchor, progress)


	var lift: float = _o1f1119f8 * 4.0 * progress * (1.0 - progress)

	position = flat - Vector2(0.0, lift)


	var ahead: Vector2 = anchor - origin
	var slope: float = _o1f1119f8 * 4.0 * (1.0 - 2.0 * progress)

	sprite.rotation = Vector2(ahead.x, ahead.y - slope).angle()




	var along: float = 1.0 - progress if _oc1e10078 else progress

	show_frame(int(along * _o39cdcb17[CLIP_THROW]))

	if progress < 1.0:
		return

	flying = false


	if _oc1e10078:
		queue_free()

		return

	position = anchor
	sprite.rotation = 0.0

	play_clip(CLIP_SPLASH)

	landed.emit(anchor)


func step_water(delta: float) -> void :


	if biting or state == FishingConstants._o38bcdf8d:
		position = anchor
	else:
		position = anchor + Vector2(0.0, sin(clock * TAU / _o4624a07b) * _o17b8b383)



	if clip != CLIP_SPLASH:
		play_water_clip()

	_o55c8454f(delta)






func play_clip(new_clip: int) -> void :
	clip = new_clip
	clip_elapsed = 0.0

	show_frame(0)







func show_frame(index: int) -> void :
	sprite.frame = clip * _o9fb49071 + clampi(index, 0, _o39cdcb17[clip] - 1)




func _oe22bf14d() -> float:
	match clip:
		CLIP_SPLASH:
			return _ob15eb4e1
		_o3fd3ce17:
			return _o734137bc



	return float(_o39cdcb17[CLIP_IDLE]) / _o4624a07b




func _o55c8454f(delta: float) -> void :
	clip_elapsed += delta

	var index: int = int(clip_elapsed * _oe22bf14d())


	if clip == CLIP_SPLASH:
		if index >= _o39cdcb17[CLIP_SPLASH]:
			play_water_clip()
		else:
			show_frame(index)

		return

	show_frame(index % _o39cdcb17[clip])



func play_water_clip() -> void :
	var wanted: int = _o3fd3ce17 if biting or state == FishingConstants._o38bcdf8d else CLIP_IDLE

	if wanted != clip:
		play_clip(wanted)


func step_sink(delta: float) -> void :
	sink_elapsed += delta

	var progress: float = clampf(sink_elapsed / _o0ce3700f, 0.0, 1.0)

	position = anchor + Vector2(0.0, _o4b277c2f * progress)
	sprite.modulate.a = 1.0 - progress

	if progress >= 1.0:
		queue_free()


func _o814408cf() -> Vector2:
	return global_position




func _process(delta: float) -> void :
	clock += delta

	_od7527f3f(delta)



	if biting:
		bite_elapsed += delta

	if flying:
		step_flight(delta)
	elif _o39713813:
		step_sink(delta)
	else:
		step_water(delta)






	_oa94a8cd1()
	_oe8bbf1af()
	_o4449ab5f()
