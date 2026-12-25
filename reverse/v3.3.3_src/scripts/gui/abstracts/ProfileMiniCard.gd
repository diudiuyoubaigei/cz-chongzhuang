class_name ProfileMiniCard

extends NinePatchRect









@onready var container: VBoxContainer = $"Container"


@onready var header: PanelContainer = $"Container/Header"


@onready var banner: ProfileBanner = $"Container/Banner"
@onready var name_label: Label = $"Container/Banner/Row/Name"






var look: ProfileLook


var floor_height: float = 0.0






func _ready() -> void :
	look = ProfileLook.new(self, container, header, banner)
	floor_height = custom_minimum_size.y





func display(_0: Dictionary, _1: String) -> void :
	look._o85a1bfe5(_0)

	name_label.text = _1


	custom_minimum_size.y = maxf(floor_height, container.get_combined_minimum_size().y + container.offset_top - container.offset_bottom)








func _o5d4b1c5a(_2: String, _3: String, _4: int, _5: int) -> void :
	look.apply(_2, _3, _4, _5)
