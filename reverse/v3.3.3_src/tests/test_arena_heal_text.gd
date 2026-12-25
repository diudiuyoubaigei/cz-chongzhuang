extends GutTest














var saved_shares: Dictionary = {}
var _o319c4a57: int = 0
var _oe2406222: int = 0






func _o7594f807() -> void :
	saved_shares = StateHub.colosseum.heal_shares
	_o319c4a57 = StateHub.player.max_health
	_oe2406222 = StateHub.player.max_mana


func _o8d502f94() -> void :
	StateHub.colosseum.heal_shares = saved_shares
	StateHub.player.max_health = _o319c4a57
	StateHub.player.max_mana = _oe2406222


func _o2d409353() -> void :
	StateHub.colosseum.heal_shares = {}

	assert_eq(Utils._o0681bfa9("potion_healing"), -1)
	assert_eq(Utils._odcfe439f("potion_healing", "description:item.potion_healing;healAmount=125"), 
		"description:item.potion_healing;healAmount=125")
	assert_true(Utils._o2bd740f4(Utils._o18db31c8("potion_healing"), "potion_healing").contains("+125"))


func _o74f4e472() -> void :
	StateHub.colosseum.heal_shares = {"potion_healing": 0.1}
	StateHub.player.max_health = 3157

	assert_eq(Utils._o0681bfa9("potion_healing"), 315)
	assert_eq(Utils._odcfe439f("potion_healing", "description:item.potion_healing;healAmount=125"), 
		"description:item.potion_healing;healAmount=315")
	assert_true(Utils._o2bd740f4(Utils._o18db31c8("potion_healing"), "potion_healing").contains("+315"))


func _o854358e0() -> void :
	StateHub.colosseum.heal_shares = {"potion_mana": 0.3}
	StateHub.player.max_health = 3157
	StateHub.player.max_mana = 2300

	assert_eq(Utils._o0681bfa9("potion_mana"), 690)
	assert_eq(Utils._odcfe439f("potion_mana", "description:item.potion_mana;manaAmount=65"), 
		"description:item.potion_mana;manaAmount=690")
	assert_true(Utils._o2bd740f4(Utils._o18db31c8("potion_mana"), "potion_mana").contains("+690"))


func _o0135098a() -> void :
	StateHub.colosseum.heal_shares = {"potion_healing": 0.1}

	assert_eq(Utils._o0681bfa9("cookedshark"), -1)
