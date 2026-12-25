extends GutTest










var gui: GUI
var game: Node
var player: Player






const _o12cd8d38: Vector2i = Vector2i(400, 300)
const _o967776b2: Vector2i = Vector2i(1617, 533)






func _o7594f807() -> void :
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	player = Player.new()
	game = load("res://scripts/Game.gd").new()
	game.set("interface", gui)
	game.set("player", player)


func _o8d502f94() -> void :
	game.free()
	player.free()


func _o9c69e504() -> void :
	player.grid_position = _o12cd8d38

	assert_eq(game.call("get_map_position"), _o12cd8d38, "outdoors, where you stand")

	game.set("outdoor_position", _o12cd8d38)
	gui.housing.is_inside_house = true
	player.grid_position = _o967776b2

	assert_eq(game.call("get_map_position"), _o12cd8d38, "indoors, the doorstep you came in from")

	gui.housing.is_inside_house = false

	assert_eq(game.call("get_map_position"), _o967776b2, "back outdoors, where you stand again")


func _oc6d18fe9() -> void :
	gui.housing.is_inside_house = true
	player.grid_position = _o967776b2

	assert_eq(game.call("get_map_position"), _o967776b2, "no doorstep yet")

	gui.housing.is_inside_house = false
