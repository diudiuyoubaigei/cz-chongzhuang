class_name StatusEffect

extends Sprite2D








var one_shot: bool = false


var animation: AnimationPlayer


var frames: int = 0


var stages: Array = []


var _of8572205: float = 0.0


var _of6ebbb16: int = 0


var stage: int = -1



var back: Sprite2D



var playback: SheetPlayback



var _o156e571d: int = 0







const _o78a64b03: float = 0.15


const _o4c9b0b5b: String = "_back"


const _o9311f89f: int = 2


const _ob022c16b: String = "_closing"






func _ready() -> void :

	if playback:
		vframes = playback.steps.size()
		frame = playback.get_frame()

		set_process(true)

		return

	_o05a78610()

	add_child(animation)

	animation.play("effect")

	animation.animation_finished.connect(animation_finished)


func _o05a78610() -> void :
	if frames > 0:
		hframes = frames
		animation = Utils._o5610db73(".", frames, _o78a64b03, frames * _o78a64b03)
	elif name == "boulder" or name == "iceball":
		hframes = 7
		animation = Utils._o5610db73(".", 7, _o78a64b03, 1.05)
	elif name == "poisonball" or name == "lavaball":
		hframes = 8
		animation = Utils._o5610db73(".", 8, _o78a64b03, 1.2)
	elif name.begins_with("balloon"):
		hframes = 5
		animation = Utils._o5610db73(".", 5, _o78a64b03, 0.95)
	elif name.begins_with("armour"):


		hframes = 4
		animation = Utils._o5610db73(".", 4, _o78a64b03, 0.6)
	else:
		animation = Utils._o5610db73()







static func _o8dbd9390(elapsed: float, duration: float, count: int) -> int:
	if duration <= 0.0 or count <= 0:
		return 0

	return clampi(floori(elapsed / duration * count), 0, count - 1)







func _o850310d7(columns: int, phases: Array) -> void :
	playback = SheetPlayback.new(columns)
	hframes = columns

	for phase in range(phases.size()):
		playback._o931bb30c(phase, int(phases[phase][0]), float(phases[phase][1]) / 1000.0, 
			phase == AbilitySheets._o8b153267)



func finish() -> void :
	if playback == null or not playback._o7d2c6850(AbilitySheets._o97a4f33a):
		queue_free()
		return


	name = str(name) + _ob022c16b




func _o72607969(shift: float) -> void :
	var split: ShaderMaterial = material as ShaderMaterial


	if split == null:
		split = ShaderMaterial.new()
		split.shader = AbilitySheets._of3fbaa4e
		material = split

	split.set_shader_parameter("frame_grid", Vector2(hframes, vframes))
	split.set_shader_parameter("cut_row", float(_o156e571d))
	split.set_shader_parameter("upper_shift", shift)



func update(key: String) -> void :

	if one_shot and animation:
		animation.get_animation("effect").loop_mode = Animation.LOOP_NONE

	var effect_texture: Texture = Resources._o0ffa3c53(key)

	if effect_texture == null:
		return

	texture = effect_texture

	if back:
		back.texture = Resources._o0ffa3c53(key + _o4c9b0b5b)
		sync_back()



func _o2be4f83d() -> void :
	back = Sprite2D.new()
	back.name = "Back"
	back.centered = centered
	back.offset = offset


	back.z_index = _o9311f89f - z_index

	add_child(back)

	frame_changed.connect(sync_back)


func sync_back() -> void :
	back.hframes = hframes
	back.vframes = vframes
	back.frame = frame
	back.flip_h = flip_h







func _o66bc68e4(stage_keys: Array, duration: float, remaining: float) -> void :
	stages = stage_keys
	_of8572205 = duration
	_of6ebbb16 = Time.get_ticks_msec() - int((duration - remaining) * 1000.0)
	stage = -1

	_o5da0ca10()
	set_process(true)


func _o5da0ca10() -> void :
	var next: int = _o8dbd9390((Time.get_ticks_msec() - _of6ebbb16) / 1000.0, _of8572205, stages.size())

	if next == stage:
		return

	stage = next

	var stage_texture: Texture = Resources._o0ffa3c53(str(stages[stage]))

	if stage_texture:
		texture = stage_texture

	if back:
		back.texture = Resources._o0ffa3c53(str(stages[stage]) + _o4c9b0b5b)
		sync_back()


func animation_finished(_name: String) -> void :
	if one_shot:
		queue_free()


func _process(delta: float) -> void :
	if playback:
		playback.advance(delta)

		if playback.finished:
			queue_free()
			return

		frame = playback.get_frame()

		return

	if stages.is_empty():
		set_process(false)
		return

	_o5da0ca10()

	if stage == stages.size() - 1:
		set_process(false)
