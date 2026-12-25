class_name Crab

extends AmbientCreature











var _o974f8864: Vector2 = Vector2.ZERO






enum State{IDLE, SIDESTEP, DIG_IN, BURIED, DIG_OUT}


const _o4fec0031: String = "res://images/sprites/ambient/crab.png"
const COLUMNS: int = 4
const ROWS: int = 11
const _of96f2cb3: int = 1
const _o13c35154: int = 4
const _o18bee133: int = 9
const _o78532c12: int = 10


const _o79222e8e: float = 5.0


const _oa84840ac: float = 2.5
const _o1fdaf88d: float = 4.0


const _o28795611: float = 1.5
const _o3a8cfa1f: float = 4.0
const _ob3034eaa: float = 5.0
const _obd16e620: float = 10.0


const _o3eb4381b: float = 12.0
const _o749f7265: float = 40.0
const _oc4aaceec: float = 12.0


const _oe12b6538: float = 0.25
const _obacb0c33: float = 0.16
const _oea4f0e3a: float = 0.15






func build() -> void :
	build_sprite(_o4fec0031, COLUMNS, ROWS, _o79222e8e)

	idle()




func step(delta: float) -> void :
	state_time -= delta

	var threat: float = controller._ofc515293(position)
	var tile: float = float(MapParser.tile_size)

	match state:
		State.IDLE, State.SIDESTEP:
			if threat <= _oa84840ac * tile:
				dig_in()
			elif state == State.IDLE and state_time <= 0.0:
				sidestep()
			elif state == State.SIDESTEP and _o73e87162(_o974f8864, _oc4aaceec, delta):
				idle()

		State.DIG_IN:
			if _o4746716e():
				set_state(State.BURIED, rng.randf_range(_ob3034eaa, _obd16e620))

		State.BURIED:

			if state_time <= 0.0 and threat > _o1fdaf88d * tile:
				set_state(State.DIG_OUT)
				play_row(_o78532c12, COLUMNS, _oea4f0e3a, false)

		State.DIG_OUT:
			if _o4746716e():
				idle()

	_of5f3e47d(delta)


func idle() -> void :
	set_state(State.IDLE, rng.randf_range(_o28795611, _o3a8cfa1f))
	play_row(_of96f2cb3, COLUMNS, _oe12b6538)


func sidestep() -> void :
	var reach: float = rng.randf_range(_o3eb4381b, _o749f7265) * (1.0 if rng.randf() < 0.5 else -1.0)

	_o974f8864 = Vector2(clampf(position.x + reach, area.position.x, area.end.x), position.y)


	if not controller._o66de870e(position, _o974f8864):
		idle()
		return

	set_state(State.SIDESTEP)
	play_row(_o13c35154, COLUMNS, _obacb0c33)


func dig_in() -> void :
	set_state(State.DIG_IN)
	play_row(_o18bee133, COLUMNS, _oea4f0e3a, false)
