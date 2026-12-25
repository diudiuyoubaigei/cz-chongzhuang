extends GutTest












var game: Game


var cast: FishingCast


var floater: Floater


var saved_hearing: bool = false






const ANGLER: String = "angler-test"


const TARGET: Vector2 = Vector2(4000, 3000)
const _of117c8e3: Vector2 = Vector2(3960, 2980)






func _o7594f807() -> void :
	saved_hearing = Modules.GameSettings.hear_other_gathering


	Modules.GameSettings.hear_other_gathering = false

	game = Game.new()
	game.entities = EntityController.new()

	cast = autofree(FishingCast.new())
	cast.game = game

	floater = (cast._oc03f3844.instantiate() as Floater)

	add_child_autofree(floater)


func _o8d502f94() -> void :
	Modules.GameSettings.hear_other_gathering = saved_hearing

	game.entities.free()


	game.teleport_camera_timer.free()
	game.free()


func _o37e30cba() -> void :
	cast.throw_float(ANGLER, floater, TARGET)

	assert_false(floater.flying, "nothing flies")
	assert_eq(floater.position, TARGET, "the float sits on its tile")


func _o63313c4c() -> void :
	var _0: Node2D = Node2D.new()

	add_child_autofree(_0)
	_0.position = _of117c8e3
	game.entities.entities[ANGLER] = _0

	cast.throw_float(ANGLER, floater, TARGET)

	assert_true(floater.flying, "the float is in the air")
	assert_eq(floater.origin, _of117c8e3, "thrown from the angler")
