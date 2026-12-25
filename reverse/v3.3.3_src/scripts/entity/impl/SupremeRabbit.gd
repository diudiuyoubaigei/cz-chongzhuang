class_name SupremeRabbit

extends BossMob























var _o082c15a9: SupremeRabbitAnimation


var lunge_phase: LungePhase = LungePhase.None


var _occ791ab3: float = 0.0


var _o3ee69205: float = 0.0


var _occ27c7be: Vector2i = Vector2i.ZERO



var facing_locked: bool = false






const _oe026bfb3: String = "attack_sword_draw"


const _of588b11c: String = "attack_sword_draw_finish"



const _oa4f662dc: float = 0.5



enum LungePhase{None, Drawing, Vanished}






func _ready() -> void :


	uses_basic_attack = true

	action_clips = {Modules.Actions.Idle: "idle"}

	super._ready()


	_o082c15a9 = animation as SupremeRabbitAnimation









func handle_lunge(facing: Orientation.Points, destination: Vector2i, windup: float, vanish_seconds: float) -> void :
	if dead or _o082c15a9 == null:
		return

	_occ27c7be = destination



	facing_locked = false
	set_orientation(facing)
	facing_locked = true

	_o082c15a9.replay(_oe026bfb3)
	_o082c15a9._o4aace898(windup)

	var now: float = Time.get_ticks_msec() / 1000.0

	_occ791ab3 = now + windup
	_o3ee69205 = _occ791ab3 + vanish_seconds
	lunge_phase = LungePhase.Drawing


func _ob832d51b() -> void :
	if lunge_phase == LungePhase.None:
		return

	var now: float = Time.get_ticks_msec() / 1000.0

	if lunge_phase == LungePhase.Drawing:



		if now < _occ791ab3 and grid_position != _occ27c7be:
			return

		_o714a0a19()
		return

	if now < _o3ee69205:
		return




	if grid_position != _occ27c7be and now < _o3ee69205 + _oa4f662dc:
		return

	reveal()



func _o714a0a19() -> void :
	lunge_phase = LungePhase.Vanished

	set_on_field(false)



func reveal() -> void :
	lunge_phase = LungePhase.None


	if grid_position != _occ27c7be:
		if movement_controller:
			movement_controller._o5325b021()
			movement_controller.stop()

		set_grid_position(_occ27c7be)
		_o9205be2e(_occ27c7be)

	set_on_field(true)

	_o082c15a9.replay(_of588b11c)



func is_lunging() -> bool:
	return lunge_phase != LungePhase.None or facing_locked




func cancel_lunge() -> void :
	lunge_phase = LungePhase.None
	facing_locked = false

	set_on_field(true)



func set_orientation(new_orientation: Orientation.Points) -> void :
	if facing_locked:
		return

	super.set_orientation(new_orientation)



func attack() -> void :
	if is_lunging():
		return

	super.attack()






func _oe69c2c5c(effect: Modules.Effects) -> void :
	if is_lunging() and effect == Modules.Effects.Stun:
		return

	super._oe69c2c5c(effect)



func _o66642375(action: Modules.Actions) -> void :
	if is_lunging():
		return

	super._o66642375(action)







func handle_animation_finished(animation_name: String) -> void :
	if lunge_phase != LungePhase.None:
		return

	if animation_name.begins_with(_of588b11c):
		facing_locked = false

	super.handle_animation_finished(animation_name)


func death(skip_animation: bool = false) -> void :
	cancel_lunge()

	super.death(skip_animation)


func spawn() -> void :
	cancel_lunge()

	super.spawn()


func _physics_process(delta: float) -> void :
	super._physics_process(delta)

	_ob832d51b()
