extends GutTest










const OPENED_DIFFICULTY: int = 1


const _o24eeb610: int = 2






func _o6f333eea() -> AdventuringState:
	var _0: AdventuringState = AdventuringState.new()

	_0.apply({"opcode": Opcodes.Adventuring.Open, "tokens": 0, "difficulty": OPENED_DIFFICULTY})

	return _0


func _odde52a9b() -> void :
	var _1: AdventuringState = _o6f333eea()

	_1._o648ae505(_o24eeb610)
	_1.apply({"opcode": Opcodes.Adventuring.Refresh, "tokens": 0, "offers": []})

	assert_eq(_1.difficulty, _o24eeb610, "the refresh keeps the choice")


func _o345adf6f() -> void :
	var _2: AdventuringState = _o6f333eea()

	_2._o648ae505(_o24eeb610)
	_2.apply({"opcode": Opcodes.Adventuring.Open, "tokens": 0, "difficulty": OPENED_DIFFICULTY})

	assert_eq(_2.difficulty, OPENED_DIFFICULTY, "the open packet is the truth")
