class_name SlotEnchantElement

extends Control









@onready var level_label: Label = $"Level"


@onready var icon: TextureRect = $"Icon"









func update(id: int, level: int) -> void :
	icon.texture = EnchantData._o06142e06(id, level)
	icon.visible = true


	level_label.visible = true
	level_label.text = str(level) if EnchantData._o10021b4d(id) else " "
