class_name BundleCard

extends PanelContainer













@onready var icon_rect: TextureRect = $"Content/Frame/Icon"


@onready var caption_label: Label = $"Content/Name"


@onready var purchase_button: Button = $"Content/Purchase"






@export var key: String = ""


@export var icon: Texture2D


@export var frame_count: int = 1


var elapsed: float = 0.0


var frame: int = 0






const _oc4439e7a: int = 48


const _ob856a4c8: float = 0.3






signal purchase_requested(key: String)






func _ready() -> void :
	icon_rect.texture = icon

	purchase_button.pressed.connect(handle_purchase_pressed)


	if frame_count > 1:
		frame = get_index() % frame_count

	set_process(_ocf4db252())




func _o3b6bae43(_0: String) -> void :
	caption_label.text = _0




func _o37415e7c(_1: String) -> void :
	purchase_button.text = _1


func _ocf4db252() -> bool:
	return frame_count > 1 and icon is AtlasTexture


func handle_purchase_pressed() -> void :
	purchase_requested.emit(key)


func _process(_2: float) -> void :
	if not is_visible_in_tree():
		return

	elapsed += _2

	if elapsed < _ob856a4c8:
		return

	elapsed = 0.0
	frame = (frame + 1) % frame_count

	var _3: AtlasTexture = icon as AtlasTexture

	_3.region.position.x = frame * _oc4439e7a
