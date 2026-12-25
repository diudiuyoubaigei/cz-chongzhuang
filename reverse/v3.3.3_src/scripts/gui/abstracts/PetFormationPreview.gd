class_name PetFormationPreview

extends Control














var definition: Dictionary = PetFormation._o5099e668[PetFormation.TRAIL]
var pet_keys: Array[String] = []
var pet_ids: Array[int] = []


var walkers: Array[Dictionary] = []


var _o5d41fff6: int = PetHandler._o45c397c3


var clock: float = 0.0
var track: PetFormation.Track = PetFormation.Track.new()
var frame: PetFormation.Frame = PetFormation.Frame.new()


var owner_rig: PlayerPreview = null
var front: Control = null


var _o4c20c8a8: String = ""


var _o6186326d: Vector2 = Vector2.ZERO
var owner_facing: Vector2 = Vector2.DOWN
var _o1e7785ed: bool = false


var zoom: float = 1.0



var reach: Rect2 = Rect2( - _odf78cac8 * TILE / 2.0, _odf78cac8 * TILE)
var origin: Vector2 = Vector2.ZERO






const _o5aab3085: Array[String] = ["rat", "cat", "doggo"]


const _o29daf9a2: PackedScene = preload("res://resources/profile/pet_formation_owner.tscn")
const _o97eeb2e6: Texture2D = preload("res://images/sprites/shadow.png")


const TILE: float = 16.0
const _odf78cac8: Vector2 = Vector2(9.0, 5.0)


const _ocb763467: float = 3.5
const _oe5175c24: float = 2.0
const _of1be4175: float = 2.0


const _o44ad38e6: float = 3.0


const _o3145953d: float = 7.0



const _o63a27f9d: int = 16
const _o27fe4c12: int = 4
const _o499de5f1: float = 1.0
const _o06f23b88: Color = Color(1, 1, 1, 1)
const _o4f6f10b7: Color = Color(0, 0, 0, 1)
const _oca80c82b: Color = PetFormationRow._occb5d959


const _of2bd6b75: int = 220
const _o70938521: Rect2 = Rect2(-8.0, -8.0, 16.0, 16.0)


const WALK_SPEED: float = 0.5
const _o09976228: float = 0.25



const _o3ef6f912: int = 220






func _ready() -> void :
	owner_rig = _o29daf9a2.instantiate() as PlayerPreview
	front = Control.new()
	front.mouse_filter = Control.MOUSE_FILTER_IGNORE

	add_child(owner_rig)
	add_child(front)

	owner_rig.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	front.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	front.draw.connect(_o657e47c0)
	resized.connect(_o7869b4b7)
	StateHub.player.changed.connect(_o388996b5)
	StateHub.equipment.changed.connect(_o388996b5)

	_o388996b5()



func _o388996b5() -> void :
	var equipment: Array[Dictionary] = StateHub.equipment.slots
	var keys: Array = equipment.map( func(slot: Dictionary) -> String: return str(slot.get("key", "")))
	var look: String = str(StateHub.player.appearance) + str(keys)


	if look == _o4c20c8a8:
		return

	_o4c20c8a8 = look
	owner_rig._o5bc477ad(StateHub.player.appearance, equipment)

	_o7291f49e()
	restart()
	_o7869b4b7()
	step(0.0)






func display(formation: Dictionary, pets: Array[Dictionary]) -> void :
	definition = formation
	pet_keys.clear()
	pet_ids.clear()
	walkers.clear()

	for entry in pets:
		pet_keys.append(str(entry.key))
		pet_ids.append(int(entry.id))


	if pets.is_empty():
		pet_keys = _o5aab3085.duplicate()
		pet_ids.assign(range(_o5aab3085.size()))

	for index in pet_keys.size():
		var key: String = pet_keys[index]
		var item: Dictionary = Utils._o18db31c8(key + Utils._o963865ed)
		var info: Dictionary = Utils._oeca0ba78("pets", str(item.get("animation", "")))
		var sheet: Texture2D = Resources._o54e57178(key) as Texture2D

		walkers.append({
			"id": pet_ids[index], "key": key, "sheet": sheet, "info": info, "rows": get_rows(info), 
			"feet": get_feet(sheet, info), 
			"art": get_art(sheet, info), "position": Vector2.INF, "walking": false, "facing": Vector2.DOWN
		})

	_o7291f49e()
	restart()
	_o7869b4b7()
	step(0.0)
	queue_redraw()





func set_order(ids: Array[int]) -> void :
	var placed: Array[Dictionary] = []

	for id in ids:
		for walker in walkers:

			if walker.id == id:
				placed.append(walker)

	walkers = placed
	pet_ids.clear()
	pet_keys.clear()
	track.members.clear()

	for index in walkers.size():
		pet_ids.append(int(walkers[index].id))
		pet_keys.append(str(walkers[index].key))
		track.members[walkers[index].id] = index

	queue_redraw()



func restart() -> void :
	clock = _ocb763467
	track = PetFormation.Track.new()
	track.heading = Vector2.RIGHT
	owner_facing = Vector2.RIGHT
	_o6186326d = _o765dec41(clock)

	for index in walkers.size():
		var walker: Dictionary = walkers[index]

		walker.position = Vector2.INF
		walker.walking = false
		walker.facing = Vector2.DOWN
		track.members[walker.id] = index



func _o7291f49e() -> void :
	var owner_art: Rect2 = _o180c627c()
	var lap: float = (_ocb763467 + _oe5175c24) * 2.0

	restart()
	step(0.0)

	reach = Rect2(_o6186326d + owner_art.position, owner_art.size)

	for sample in _of2bd6b75:
		step(lap / _of2bd6b75)

		reach = reach.merge(Rect2(_o6186326d + owner_art.position, owner_art.size))

		for walker in walkers:
			reach = reach.merge(Rect2(walker.position + walker.art.position, walker.art.size))




func step(delta: float) -> void :
	var previous: Vector2 = _o6186326d

	clock += delta
	_o6186326d = _o765dec41(clock)
	_o1e7785ed = _o6186326d.distance_to(previous) / maxf(delta, 0.001) > WALK_SPEED * TILE and delta > 0.0


	if _o1e7785ed:
		owner_facing = (_o6186326d - previous).normalized()

	track.update(_o6186326d, delta, clock, TILE, definition)

	frame.count = track.get_count()
	frame.time = clock
	frame.origin = _o6186326d
	frame.heading = track.heading
	frame.velocity = track.velocity
	frame.spin = track.spin
	frame.path = track.path
	frame.tile = TILE

	for index in walkers.size():
		var walker: Dictionary = walkers[index]
		var target: Vector2 = _o6186326d

		frame.slot = index
		frame._ofc6b6da1 = PetFormation.get_seed(str(walker.key) + str(index))


		if PetFormation._oc0eda819(definition):
			target += PetFormation.get_offset(definition, frame)
		else:
			target += PetFormation._obf06989b(frame)

		var before: Vector2 = walker.position


		if before == Vector2.INF:
			walker.position = target
			before = target
		else:
			walker.position = PetFormation.follow(before, target, delta, _o3ef6f912, TILE)

		var speed: float = (walker.position - before).length() / maxf(delta, 0.001) / TILE

		walker.walking = speed > (_o09976228 if walker.walking else WALK_SPEED) and delta > 0.0


		if walker.walking:
			walker.facing = (walker.position - before).normalized()









func draw_sprite(canvas: CanvasItem, sheet: Texture2D, info: Dictionary, loop: Dictionary, at: Vector2, feet: float) -> void :
	var grid: Vector2i = _o32acd6cb(info)
	var cell: Vector2 = Vector2(sheet.get_width() / float(grid.x), sheet.get_height() / float(grid.y))
	var column: int = int(clock * _o3145953d) % int(loop.frames)
	var region: Rect2 = Rect2(Vector2(column * cell.x, int(loop.row) * cell.y), cell)
	var centre: Vector2 = origin + (at + _o32f99a10(info)) * zoom
	var drawn: Vector2 = cell * zoom
	var shadow_size: Vector2 = Vector2(_o97eeb2e6.get_width(), _o97eeb2e6.get_height()) * zoom

	canvas.draw_texture_rect(_o97eeb2e6, Rect2(centre + Vector2(0.0, (feet - _o44ad38e6) * zoom) - shadow_size / 2.0, shadow_size), false)


	if loop.flipped:
		canvas.draw_set_transform(Vector2(centre.x * 2.0, 0.0), 0.0, Vector2(-1.0, 1.0))

	canvas.draw_texture_rect_region(sheet, Rect2(centre - drawn / 2.0, drawn), region)
	canvas.draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)






func draw_spot_number(canvas: CanvasItem, walker: Dictionary, spot: int) -> void :
	var font: Font = get_theme_default_font()
	var text: String = str(spot + 1)
	var width: float = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, _o63a27f9d).x
	var head: Vector2 = origin + (walker.position + Vector2(0.0, walker.art.position.y - _o499de5f1)) * zoom
	var at: Vector2 = Vector2(roundf(head.x - width / 2.0), roundf(head.y))
	var colour: Color = _oca80c82b if walker.id == _o5d41fff6 else _o06f23b88

	canvas.draw_string_outline(font, at, text, HORIZONTAL_ALIGNMENT_LEFT, -1, _o63a27f9d, _o27fe4c12, _o4f6f10b7)
	canvas.draw_string(font, at, text, HORIZONTAL_ALIGNMENT_LEFT, -1, _o63a27f9d, colour)



func _o657e47c0() -> void :
	draw_pets(front, true)

	for spot in walkers.size():
		draw_spot_number(front, walkers[spot], spot)





func draw_pets(canvas: CanvasItem, in_front: bool) -> void :
	var drawn: Array[Dictionary] = []

	for walker in walkers:


		if walker.sheet == null or (walker.position.y >= _o6186326d.y) != in_front:
			continue

		drawn.append(walker)

	drawn.sort_custom( func(a: Dictionary, b: Dictionary) -> bool: return a.position.y < b.position.y)

	for walker in drawn:
		draw_sprite(canvas, walker.sheet, walker.info, get_loop(walker.rows, walker.walking, walker.facing), 
			walker.position, walker.feet)



func _o7869b4b7() -> void :
	var most: float = floorf(minf(size.x / (_odf78cac8.x * TILE), size.y / (_odf78cac8.y * TILE)))

	zoom = maxf(1.0, most)


	while zoom > 1.0 and not fits(zoom):
		zoom -= 1.0


	origin = size / 2.0 + Vector2(0.0, _o63a27f9d / 2.0) - reach.get_center() * zoom

	_o5386c03d()


func _o5386c03d() -> void :
	owner_rig.set_pose(Orientation._o74cf157d(owner_facing.angle()), _o1e7785ed)
	owner_rig._o907e3974(origin + _o6186326d * zoom, zoom)



func _o180c627c() -> Rect2:
	owner_rig.set_pose(Orientation.Points.Right, false)

	var art: Rect2 = owner_rig._od662ac58()


	if not art.has_area():
		return _o70938521

	return art.merge(Rect2( - art.end.x, art.position.y, art.size.x, art.size.y))




func fits(step_zoom: float) -> bool:
	return reach.size.x * step_zoom <= size.x and reach.size.y * step_zoom + _o63a27f9d <= size.y




func _o765dec41(time: float) -> Vector2:
	var span: float = _of1be4175 * TILE
	var lap: float = fposmod(time, (_ocb763467 + _oe5175c24) * 2.0)


	if lap < _ocb763467:
		return Vector2( - span / 2.0, 0.0)

	lap -= _ocb763467


	if lap < _oe5175c24:
		return Vector2(lerpf( - span / 2.0, span / 2.0, smoothstep(0.0, 1.0, lap / _oe5175c24)), 0.0)

	lap -= _oe5175c24


	if lap < _ocb763467:
		return Vector2(span / 2.0, 0.0)

	lap -= _ocb763467

	return Vector2(lerpf(span / 2.0, - span / 2.0, smoothstep(0.0, 1.0, lap / _oe5175c24)), 0.0)




static func _o32acd6cb(info: Dictionary) -> Vector2i:
	var columns: int = maxi(int(info.get("horizontal_frames", 1)), 1)
	var rows: int = maxi(maxi(int(info.get("vertical_frames", 1)), (info.get("animations", []) as Array).size()), 1)

	return Vector2i(columns, rows)






static func get_art(sheet: Texture2D, info: Dictionary) -> Rect2:
	var grid: Vector2i = _o32acd6cb(info)
	var bounds: Rect2 = SpriteBounds.measure(sheet, grid.x, grid.y, 0)
	var offset: Vector2 = _o32f99a10(info)


	if not bounds.has_area():
		return Rect2(_o70938521.position + offset, _o70938521.size)

	return Rect2(bounds.position + offset, bounds.size)





static func _o32f99a10(info: Dictionary) -> Vector2:
	return Vector2(float(info.get("offset_x", 0)), float(info.get("offset_y", CharacterAnimation._o335c8d1f)))





static func get_feet(sheet: Texture2D, info: Dictionary) -> float:
	var grid: Vector2i = _o32acd6cb(info)
	var bounds: Rect2 = SpriteBounds.measure(sheet, grid.x, grid.y, 0)


	if not bounds.has_area():
		return TILE / 2.0

	return bounds.end.y




static func get_rows(info: Dictionary) -> Dictionary:
	var rows: Dictionary = {}
	var listed: Array = info.get("animations", [])

	for index in listed.size():
		for loop_name in listed[index]:
			var frames: Variant = listed[index][loop_name]


			if frames is String:
				rows[loop_name] = rows.get(frames, {"row": index, "frames": 1})
			else:
				rows[loop_name] = {"row": index, "frames": int(frames)}

	return rows






static func get_loop(rows: Dictionary, walking: bool, facing: Vector2) -> Dictionary:
	var gait: String = "walk_" if walking else "idle_"
	var side: String = "down"
	var flipped: bool = false


	if absf(facing.x) > absf(facing.y):
		side = "right"
		flipped = facing.x < 0.0
	elif facing.y < 0.0:
		side = "up"

	var loop: Dictionary = rows.get(gait + side, rows.get("idle_down", {"row": 0, "frames": 1}))

	return {"row": int(loop.row), "frames": maxi(int(loop.frames), 1), "flipped": flipped}


func _draw() -> void :
	draw_pets(self, false)


	front.queue_redraw()


func _process(delta: float) -> void :

	if not is_visible_in_tree():
		return

	step(delta)
	_o5386c03d()
	queue_redraw()
