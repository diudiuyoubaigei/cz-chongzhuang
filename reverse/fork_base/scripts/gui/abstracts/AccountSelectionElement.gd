class_name AccountSelectionElement

extends Button




@onready var icon_texture: TextureRect = $"Container/Icon"


@onready var name_label: Label = $"Container/Name"


var account_type: Modules.AccountType


func update(_0: Modules.AccountType) -> void :
	account_type = _0
	icon_texture.texture = _of0a89f30()
	name_label.text = Utils._o601f60d6(account_type)


func _of0a89f30() -> Texture2D:
	return Resources._oecb7688d.get(account_type)
