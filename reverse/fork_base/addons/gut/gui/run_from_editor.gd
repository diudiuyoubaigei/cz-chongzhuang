




extends Node2D

var GutLoader: Object

func _init() -> void :
	GutLoader = load("res://addons/gut/gut_loader.gd")


@warning_ignore("unsafe_method_access")
func _ready() -> void :
	_post_ready.call_deferred()


func _post_ready():
	var _0: Node = load("res://addons/gut/gui/GutRunner.tscn").instantiate()
	get_tree().root.add_child(_0)
	_0.run_from_editor()
