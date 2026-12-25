extends "res://scripts/utils/Storage.gd"













var saves: Array = []










func save(_0: Dictionary, _1: bool = false, _2 = "settings.kd") -> void :
	saves.append(_2)
