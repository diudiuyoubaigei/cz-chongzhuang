extends GutTest











const FRAMES: int = 13
const IDLE_FRAMES: int = 4
const DEATH_FRAMES: int = 13


const _o7e46dcf9: int = 250
const _o5157baa5: int = 100








func build(_0: Dictionary) -> AnimationPlayer:
	var _1: AnimationPlayer = Utils._o6b65d908(_0)

	autofree(_1)

	return _1




func _o91df344c(_2: int) -> Dictionary:
	var _3: Dictionary = {
		"horizontal_frames": FRAMES, 
		"animations": [{"idle_down": IDLE_FRAMES}, {"death": DEATH_FRAMES}]
	}

	if _2 > 0:
		_3.death_speed = _2

	return _3


func _ofc710649() -> void :
	var _4: AnimationPlayer = build(_o91df344c(_o5157baa5))

	assert_almost_eq(_4.get_animation("death").length, (DEATH_FRAMES - 1) * _o5157baa5 / 1000.0, 0.001, "the death runs at its own speed")
	assert_almost_eq(_4.get_animation("idle_down").length, (IDLE_FRAMES - 1) * _o7e46dcf9 / 1000.0, 0.001, "the idle keeps the default")


func _o1e656582() -> void :
	var _5: AnimationPlayer = build(_o91df344c(0))

	assert_almost_eq(_5.get_animation("death").length, (DEATH_FRAMES - 1) * _o7e46dcf9 / 1000.0, 0.001, "the death runs at the idle speed")
