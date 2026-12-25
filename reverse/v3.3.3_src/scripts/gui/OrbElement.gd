class_name OrbElement

extends TextureRect

















@onready var fill: TextureRect = $"Fill"


@onready var orb: TextureRect = $"Orb"


@onready var state: TextureRect = $"State"


@onready var active: TextureRect = $"Active"


@onready var text: Label = $"Text"






@export var sheet: Texture2D



@export var cell_size: int = 18





@export var frame_cell: Vector2i = Vector2i(0, 0)
@export var fill_cell: Vector2i = Vector2i(1, 0)
@export var icon_cell: Vector2i = Vector2i(0, 1)
@export var hover_cell: Vector2i = Vector2i(0, 2)
@export var active_cell: Vector2i = Vector2i(0, 3)


@export var interactive: bool = false


var _of49b7977: float = 1.0
var current_ratio: float = 1.0


var sin_timer: float = 0.0


var icon_texture: AtlasTexture
var _o75775004: AtlasTexture
var active_texture: AtlasTexture






signal orb_pressed()


signal orb_mouse_entered()


signal orb_mouse_exited()






func _ready() -> void :
	if sheet:
		orb.texture = cut(frame_cell)
		fill.texture = cut(fill_cell)

		icon_texture = cut(icon_cell)
		_o75775004 = cut(hover_cell)
		active_texture = cut(active_cell)



		state.texture = icon_texture
		state.visible = true

	mouse_filter = Control.MOUSE_FILTER_STOP if interactive else Control.MOUSE_FILTER_IGNORE




func cut(_0: Vector2i) -> AtlasTexture:
	var _1: AtlasTexture = AtlasTexture.new()

	_1.atlas = sheet
	_1.region = Rect2(_0.x * cell_size, _0.y * cell_size, cell_size, cell_size)

	return _1


func handle_mouse_entered() -> void :
	if interactive:
		orb_mouse_entered.emit()


func handle_mouse_exited() -> void :
	if interactive:
		orb_mouse_exited.emit()





func _o3b54b661(_2: int, _3: int) -> void :


	if _3 <= 0:
		return

	_of49b7977 = float(_2) / float(_3)


func _ob3105207(_4: int) -> void :
	text.text = str(_4)




func _ob4be4fdd(_5: bool) -> void :
	text.visible = _5


func _ocfe7289e() -> void :
	state.texture = _o75775004


func _ob1386bbd() -> void :
	state.texture = icon_texture


func _ob796efce() -> void :
	active.texture = active_texture
	active.visible = active_texture != null


func _od8ad35f2() -> void :
	active.visible = false


func _gui_input(_6: InputEvent) -> void :
	if not interactive:
		return

	if _6 is InputEventMouseButton and _6.pressed and _6.button_index == MOUSE_BUTTON_LEFT:
		orb_pressed.emit()


func _process(_7: float) -> void :
	current_ratio = move_toward(current_ratio, _of49b7977, 2.0 * _7)

	var _8: float = current_ratio

	if not is_equal_approx(current_ratio, _of49b7977):
		sin_timer += _7 * 5.0

		if sin_timer > TAU:
			sin_timer -= TAU

		_8 = clampf(current_ratio + sin(sin_timer) * 0.01, 0.0, 1.0)
	else:
		sin_timer = 0.0

	fill.material.set("shader_parameter/threshold", 1.0 - _8)
