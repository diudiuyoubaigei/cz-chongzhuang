class_name SelectionArrow

extends Node2D











@onready var sprite: Sprite2D = $"Sprite"






const _oe46a8c7c: Texture = preload("res://images/interface/misc/arrow_yellow_16.png")
const _obd0f817b: Texture = preload("res://images/interface/misc/arrow_red_16.png")






func set_color(_0: bool) -> void :
	sprite.texture = _obd0f817b if _0 else _oe46a8c7c
