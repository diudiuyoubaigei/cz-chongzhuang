class_name FishJump

extends AmbientCreature









var wait: float = 0.0






const _ofc0dfc9b: String = "res://images/sprites/effects/fishjump.png"
const _o7d54b368: String = "res://images/sprites/effects/fishsplash.png"


const _of0aa5793: float = 0.7


const _o267a4423: float = 0.5


const _o46bcd290: float = 3.0
const _o3ca93b1a: float = 7.0


const _oe50bfee3: int = 4


const _od226906c: float = 12.0






func build() -> void :
	wait = rng.randf_range(_o267a4423, _o3ca93b1a)




func step(delta: float) -> void :
	wait -= delta


	if wait > 0.0:
		return

	wait = rng.randf_range(_o46bcd290, _o3ca93b1a) * controller._o51f02894()

	splash()


func splash() -> void :
	for attempt in _oe50bfee3:
		var point: Vector2 = _oc453d290()


		if not controller.is_water(point):
			continue

		controller._o929a95d4(_ofc0dfc9b if rng.randf() < _of0aa5793 else _o7d54b368, point + Vector2(0, _od226906c))

		return
