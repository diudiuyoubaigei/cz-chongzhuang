class_name AnimatedSpriteSheet

extends TextureRect










@export var spritesheet: Texture2D:
	set(_0):
		spritesheet = _0
		if is_node_ready():
			reset()


@export var frame_size: Vector2i = Vector2i(70, 66)



@export var frame_count: int = 1


@export var fps: float = 12.0



@export var loop: bool = true


var current_frame: int = 0


var _o71c4c8c2: int = 1


var elapsed: float = 0.0


var atlas: AtlasTexture


var playing: bool = false






signal finished






func _ready() -> void :
	reset()


func reset() -> void :
	current_frame = 0
	elapsed = 0.0

	if not spritesheet:
		return

	atlas = AtlasTexture.new()
	atlas.atlas = spritesheet
	texture = atlas

	_o71c4c8c2 = frame_count if frame_count > 0 else maxi(1, spritesheet.get_width() / frame_size.x)

	show_frame(0)


func _o51de6544() -> void :
	reset()

	playing = true


func show_frame(_1: int) -> void :
	atlas.region = Rect2(_1 * frame_size.x, 0, frame_size.x, frame_size.y)


func _process(_2: float) -> void :
	if not atlas or _o71c4c8c2 <= 1 or fps <= 0.0 or not is_visible_in_tree():
		return


	if not loop and not playing:
		return

	elapsed += _2

	var _3: float = 1.0 / fps

	while elapsed >= _3:
		elapsed -= _3


		if not loop and current_frame + 1 >= _o71c4c8c2:
			playing = false
			finished.emit()

			return

		current_frame = (current_frame + 1) % _o71c4c8c2
		show_frame(current_frame)
