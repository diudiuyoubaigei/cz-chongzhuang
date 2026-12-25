class_name AnimatedSignInButton

extends TextureButton









@export var spritesheet: Texture2D


var current_frame: int = 0


var elapsed: float = 0.0


var hovering: bool = false






const _o7f498bb7: int = 7


const _o30a42394: int = 128
const _odb22e763: int = 48


const _obe131bf4: float = 8.0






func _ready() -> void :
	if not spritesheet:
		return


	texture_pressed = _o7329bf30(2, 0)


	var _0: AtlasTexture = _o7329bf30(3, 0)
	texture_disabled = _0


	texture_normal = _o7329bf30(0, 0)
	texture_hover = _o7329bf30(1, 0)


	mouse_entered.connect(handle_mouse_entered)
	mouse_exited.connect(handle_mouse_exited)


func _o7329bf30(_1: int, _2: int) -> AtlasTexture:
	var _3: AtlasTexture = AtlasTexture.new()
	_3.atlas = spritesheet
	_3.region = Rect2(_2 * _o30a42394, _1 * _odb22e763, _o30a42394, _odb22e763)
	return _3


func handle_mouse_entered() -> void :
	hovering = true


func handle_mouse_exited() -> void :
	hovering = false


func _process(_4: float) -> void :
	if not spritesheet or disabled:
		return

	elapsed += _4

	if elapsed >= 1.0 / _obe131bf4:
		elapsed -= 1.0 / _obe131bf4
		current_frame = (current_frame + 1) % _o7f498bb7


		texture_normal = _o7329bf30(0, current_frame)
		texture_hover = _o7329bf30(1, current_frame)
