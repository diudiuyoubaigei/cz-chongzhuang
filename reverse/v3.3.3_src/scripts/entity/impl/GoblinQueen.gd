class_name GoblinQueen

extends BossMob

















var queen_animation: GoblinQueenAnimation


var _oe0bb98e5: Vector2i
var _o244db2f8: bool = false






const _ode510bb3: String = "idle"
const _o97722b0f: String = "idle_alt"


const _oba82018b: float = 0.25


const _odb818df7: String = "staff"
const _odd62ec9e: String = "staff_loop"


const _ofad3d87b: Array[String] = ["spawn", "slam", "slam_break"]


const _o992f7afa: Array[String] = ["hammer", "slam", "slam_break", "wand"]



const _o5748fef1: int = 0






func _ready() -> void :

	projectile_spawn_offset = Vector2(0, -24)
	artwork_row = _o5748fef1

	super._ready()

	queen_animation = animation as GoblinQueenAnimation





func play_clip(clip: String) -> void :

	if dead:
		return

	if clip == _ode510bb3:
		release_sequence()
		return

	queen_animation._oe20de3a5 = true

	animation.play(clip)


	if clip in _ofad3d87b:
		set_on_field(true)




func _o66642375(action: Modules.Actions) -> void :
	if dead:
		return

	if action == Modules.Actions.Idle:
		release_sequence()





func handle_animation_finished(animation_name: String) -> void :
	if animation_name == "death":
		super.handle_animation_finished(animation_name)
		return

	if dead:
		return

	if animation_name in _o992f7afa:
		set_on_field(false)
		_oddc44bf0()


		release_sequence()
	elif animation_name == _odb818df7:
		animation.play(_odd62ec9e)
	elif animation_name == _ode510bb3 or animation_name == _o97722b0f:
		play_next_idle(animation_name)
	else:
		release_sequence()





func _odcfc6ae2(coordinate: Vector2i) -> bool:

	if not queen_animation.current_animation in _o992f7afa or not animation.animation.is_playing():
		return false

	_oe0bb98e5 = coordinate
	_o244db2f8 = true

	return true


func _oddc44bf0() -> void :
	if not _o244db2f8:
		return

	_o244db2f8 = false

	_o5d1bae37(_oe0bb98e5)


func release_sequence() -> void :
	queen_animation._oe20de3a5 = false

	animation.play(_ode510bb3)




func play_next_idle(finished: String) -> void :
	var swap: bool = randf() < _oba82018b
	var other: String = _o97722b0f if finished == _ode510bb3 else _ode510bb3


	if swap:
		animation.play(other)
	else:
		animation.animation.play(finished)
		animation.animation.seek(0, true)




func death(skip_animation: bool = false) -> void :
	if queen_animation:
		queen_animation._oe20de3a5 = false


	_oddc44bf0()
	set_on_field(true)

	super.death(skip_animation)
