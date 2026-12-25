class_name AbilitySheet

extends Node2D












@onready var front: Sprite2D = $"Front"


@onready var back: Sprite2D = $"Back"






var style: String = ""


var definition: Dictionary = {}


var playback: SheetPlayback


var host: Character


var remaining: float = -1.0


var _ob52c52ea: float = 0.0


var bound: bool = false
var closing: bool = false


var raised: bool = false


var _oda441a8d: int = 0


var landed_at: Vector2 = Vector2.ZERO


var floor_mark: Sprite2D






const _o79bacec6: int = 5
const _o9272d232: int = 2



const _o1d4e759e: float = -14.0



const _o2a88abbc: float = 0.15
const _o84d2dfe1: float = 0.2


const _ocb2ff4b9: float = 0.25



const _o2f26575b: float = 0.6


const _o0f898bba: float = 6.0


const _o4c9b0b5b: String = "_back"










func play(new_style: String, angle: float = 0.0, character: Character = null) -> void :
	style = new_style
	definition = AbilitySheets._o32849a46.get(style, {})
	host = character
	_oda441a8d = Time.get_ticks_msec()

	if host != null:
		landed_at = host.position

	load_sheet(angle)
	_of1297e26(angle)


	if "status" in definition:
		visible = false
		return


	if definition.get("channel", false):
		remaining = _o0f898bba

	show_frame()




func load_sheet(angle: float) -> void :
	if not "columns" in definition:
		front.visible = false
		return

	var sheet_key: String = definition.get("sheet", style)

	front.texture = Resources._o0ffa3c53(sheet_key)
	front.hframes = definition.columns
	front.vframes = definition.get("rows", 1)

	var aimed: bool = definition.get("aimed", false)
	var mirrored: bool = aimed and AbilitySheets._o7631543e(angle)


	if definition.get("leans", false):
		mirrored = cos(angle) > 0.0

	front.flip_h = mirrored
	front.z_index = _o9272d232 if _o8fecb49b(angle) else _o79bacec6

	if not definition.get("back", false):
		return

	back.texture = Resources._o0ffa3c53(sheet_key + _o4c9b0b5b)
	back.hframes = front.hframes
	back.vframes = front.vframes
	back.flip_h = mirrored
	back.visible = back.texture != null




func _o8fecb49b(angle: float) -> bool:
	if definition.get("under", false):
		return true

	var row: int = AbilitySheets._o66c9f0d8(angle)


	if "under_from_row" in definition and row >= int(definition.under_from_row):
		return true

	return "under_rows" in definition and row <= int(definition.under_rows)





static func _o4a776e69(sheet_definition: Dictionary, character: Character) -> Vector2:

	if sheet_definition.get("ground", false):
		return Vector2.ZERO


	var rise: float = AbilitySheets._o317b00e7 if sheet_definition.get("lifted", false) else AbilitySheets._o27800675

	if _o6f953089(sheet_definition) and character != null and character.is_mob():
		rise += maxf(0.0, _o1d4e759e - _ob06c9d5e(character)) / 2.0

	return Vector2(0.0, - rise)




static func _o6f953089(sheet_definition: Dictionary) -> bool:
	return sheet_definition.get("impact", false) and not sheet_definition.get("back", false)\
	and not "status" in sheet_definition




static func _ob06c9d5e(character: Character) -> float:
	var bounds: Rect2 = character.measure_artwork_bounds()


	if bounds.size == Vector2.ZERO:
		return _o1d4e759e

	var sprite: Sprite2D = character.animation.base_sprite

	return character.animation.position.y + sprite.position.y + sprite.offset.y + bounds.position.y


func _o5410c888() -> bool:
	return definition.get("impact", false) and Time.get_ticks_msec() - _oda441a8d <= _ocb2ff4b9 * 1000.0




func _of1297e26(angle: float) -> void :
	if not "columns" in definition:
		return

	playback = SheetPlayback.new(definition.columns)


	if "phases" in definition:
		for phase in range(definition.phases.size()):
			playback._o931bb30c(phase, int(definition.phases[phase][0]), float(definition.phases[phase][1]) / 1000.0, 
				phase == AbilitySheets._o8b153267)

		return

	var row: int = AbilitySheets._o66c9f0d8(angle) if definition.get("aimed", false) else int(definition.get("row", 0))

	playback._o931bb30c(row, int(definition.frames), float(definition.ms) / 1000.0, definition.get("loop", false))


func show_frame() -> void :
	if playback == null:
		return

	front.frame = playback.get_frame()

	if back.visible:
		back.frame = front.frame

	if "floor_mark" in definition:
		refresh_floor_mark()



func refresh_floor_mark() -> void :
	if floor_mark != null:
		floor_mark.frame = back.frame
		return

	var cut: Array = definition.floor_mark


	if not back.visible or not is_instance_valid(host) or host.get_parent() == null:
		return

	if front.frame % front.hframes < int(cut[1]):
		return

	back.material = _o45075899(float(cut[0]), true, false)

	floor_mark = Sprite2D.new()
	floor_mark.name = style + "_floor"
	floor_mark.texture = back.texture
	floor_mark.hframes = back.hframes
	floor_mark.vframes = back.vframes
	floor_mark.frame = back.frame
	floor_mark.flip_h = back.flip_h
	floor_mark.z_index = _o9272d232
	floor_mark.material = _o45075899(float(cut[0]), false, true)

	host.get_parent().add_child(floor_mark)

	floor_mark.position = landed_at + position






func _o45075899(cut_row: float, upper_visible: bool, lower_visible: bool) -> ShaderMaterial:
	var split: ShaderMaterial = ShaderMaterial.new()

	split.shader = AbilitySheets._of3fbaa4e
	split.set_shader_parameter("frame_grid", Vector2(front.hframes, front.vframes))
	split.set_shader_parameter("cut_row", cut_row)
	split.set_shader_parameter("upper_visible", upper_visible)
	split.set_shader_parameter("lower_visible", lower_visible)

	return split




func _o7d50260b(seconds: float) -> void :
	remaining = maxf(seconds, 0.0)


func stop() -> void :
	if closing:
		return

	closing = true

	uncover()


	if playback != null and "phases" in definition and playback._o7d2c6850(AbilitySheets._o97a4f33a):
		return

	queue_free()





func _o95b65fce(delta: float) -> bool:
	var has_status: bool = is_instance_valid(host) and host.effects.has(definition.status)

	if not bound:
		if has_status:
			bound = true
			visible = true

			host._o0c486716(definition.status, true)
			show_frame()


			if "raises" in definition:
				raised = true
				host._oe8106177(float(definition.raises), _o2a88abbc)

			return true

		_ob52c52ea += delta


		if _ob52c52ea >= _o2f26575b:
			queue_free()

		return false


	if not has_status:
		stop()

	return true


func uncover() -> void :
	if bound and is_instance_valid(host) and "status" in definition:
		host._o0c486716(definition.status, false)


	if raised and is_instance_valid(host):
		host._oe8106177(0.0, _o84d2dfe1 if is_inside_tree() and not is_queued_for_deletion() else 0.0)

	bound = false
	raised = false


func _exit_tree() -> void :
	uncover()

	if is_instance_valid(floor_mark):
		floor_mark.queue_free()


func _process(delta: float) -> void :
	if "status" in definition and not closing and not _o95b65fce(delta):
		return


	if remaining >= 0.0 and not closing:
		remaining -= delta

		if remaining <= 0.0:
			stop()
			return


	if playback == null:
		if closing:
			queue_free()

		return

	playback.advance(delta)

	if playback.finished:
		queue_free()
		return

	show_frame()
