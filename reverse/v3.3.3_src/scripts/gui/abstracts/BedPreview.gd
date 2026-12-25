class_name BedPreview

extends NinePatchRect
















@onready var stage: Control = $"Stage"


@onready var art: Node2D = $"Stage/Art"


@onready var _ocf9c4337: Sprite2D = $"Stage/Art/Bed"


@onready var sleeper_layer: Node2D = $"Stage/Art/Sleeper"






@export var bed_key: String = _oc963080b


var cap_key: String = ""






const _oc963080b: String = "furniture_oak_bed_red"


const _oa66ccdcc: String = "down"






func _ready() -> void :
	stage.resized.connect(_o48ae09e9)

	refresh()




func _o0f05f4bc(key: String) -> void :
	cap_key = key


	if is_node_ready():
		refresh()


func refresh() -> void :
	for strip in sleeper_layer.get_children():
		sleeper_layer.remove_child(strip)
		strip.queue_free()

	_o2215d014()

	var pillow: Dictionary = _o7b55142a()
	var point: Vector2 = Vector2(float(pillow.get("x", 0)), float(pillow.get("y", 0)))

	add_strip(Decoration._oabe13c5e, point, false)


	if not cap_key.is_empty():
		add_strip(Decoration._oae8326b5(cap_key, false), point, bool(pillow.get("capFlipped", false)))

	add_strip(Decoration._o4757b337, point, false)

	_o48ae09e9()


func _o2215d014() -> void :
	var definition: Dictionary = Utils._oc4d05beb(bed_key)
	var entry: Dictionary = definition.get("rotations", {}).get(_oa66ccdcc, {})
	var texture: Texture2D = Resources._o7fa4534d(entry.get("sprite", bed_key + "_" + _oa66ccdcc))

	_ocf9c4337.texture = texture


	if texture == null:
		return

	var frame_width: int = int(entry.get("width", definition.get("width", 1))) * MapParser.tile_size

	_ocf9c4337.hframes = maxi(texture.get_width() / maxi(frame_width, 1), 1)



func _o7b55142a() -> Dictionary:
	var definition: Dictionary = Utils._oc4d05beb(bed_key)
	var entry: Dictionary = definition.get("rotations", {}).get(_oa66ccdcc, {})
	var pillows: Array = entry.get("restOffsets", definition.get("restOffsets", []))

	return pillows[0] if not pillows.is_empty() else {}







func add_strip(texture_key: String, point: Vector2, mirrored: bool) -> void :
	var texture: Texture2D = Resources._o0ffa3c53(texture_key)

	if texture == null:
		return

	var size: int = texture.get_height()
	var frames: int = maxi(texture.get_width() / size, 1)
	var sprite: Sprite2D = Sprite2D.new()

	sprite.name = texture_key.get_file()
	sprite.texture = texture
	sprite.hframes = frames
	sprite.offset = Vector2(size, size) / 2.0 - Decoration._o5d5e5e5e
	sprite.position = point
	sprite.flip_h = mirrored

	var strip: AnimationPlayer = Utils._o5610db73(".", frames, Decoration._o52522ec0, frames * Decoration._o52522ec0)

	sprite.add_child(strip)
	sleeper_layer.add_child(sprite)
	strip.play("effect")


func _od662ac58() -> Rect2:
	var drawn: Rect2 = _o2f3ef2cb(_ocf9c4337)

	for strip in sleeper_layer.get_children():
		var sprite: Sprite2D = strip as Sprite2D
		var frame: Rect2 = _o2f3ef2cb(sprite)

		drawn = drawn.merge(frame) if drawn.has_area() else frame

	return drawn




func _o2f3ef2cb(sprite: Sprite2D) -> Rect2:
	if sprite.texture == null:
		return Rect2()

	var size: Vector2 = Vector2(sprite.texture.get_width() / float(sprite.hframes), sprite.texture.get_height())

	return Rect2(sprite.position + sprite.offset - size / 2.0, size)


func _o48ae09e9() -> void :
	var drawn: Rect2 = _od662ac58()


	if not drawn.has_area():
		return

	var zoom: int = maxi(1, floori(minf(stage.size.x / drawn.size.x, stage.size.y / drawn.size.y)))

	art.scale = Vector2(zoom, zoom)
	art.position = (stage.size / 2.0 - drawn.get_center() * zoom).floor()
