extends GutTest











var saved_fade_duration: float = 0.0






const _oc86a02cb: String = "res://scenes/gui/elements/abilities.tscn"
const _o367b2125: String = "res://scenes/gui/elements/divinity.tscn"


const REAL_DIVINITY: int = 50
const ARENA_DIVINITY: int = 12


const LOW_PRAYER: int = 5
const HIGH_PRAYER: int = 30


const _o1e27da7e: int = 99
const ARENA_MAGIC: int = 40
const LOW_SPELL_LEVEL: int = 3
const HIGH_SPELL_LEVEL: int = 57


const LOW_SPELL: Dictionary = {"key": "breeze", "name": "Breeze", "level": 1, "manaCost": 3}
const HIGH_SPELL: Dictionary = {"key": "heat", "name": "Heat", "level": 19, "manaCost": 9}






func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	StateHub.colosseum.clear()


func _o8d502f94() -> void :
	StateHub.colosseum.clear()









func _o42188376(participant: bool, phase: int = Modules.ColosseumPhase.Combat, seat: int = Modules.ColosseumClass.Warrior) -> Dictionary:
	var levels: Dictionary = {Modules.Skills.Divinity: ARENA_DIVINITY, Modules.Skills.Magic: ARENA_MAGIC} if participant else {}
	var casting: bool = participant and seat == Modules.ColosseumClass.Mage
	var spell_levels: Dictionary = {LOW_SPELL.key: LOW_SPELL_LEVEL, HIGH_SPELL.key: HIGH_SPELL_LEVEL} if casting else {}

	return {
		"opcode": Opcodes.Minigame.Update, 
		"participant": participant, 
		"draft_pending": false, 
		"practice": false, 
		"phase": phase, 
		"wave": 1, 
		"max_waves": 40, 
		"act": 1, 
		"environment": "colosseum", 
		"difficulty": Modules.ColosseumDifficulty.Normal, 
		"peril": 0, 
		"tokens": 0, 
		"laurels": 0, 
		"streak": 0, 
		"intermission": 1800, 
		"mutator": Modules.ColosseumMutator.None, 
		"class": seat, 
		"points": 0, 
		"modifiers": {}, 
		"boons": [], 
		"levels": levels, 
		"axes": [], 
		"spell_levels": spell_levels
	}






func _o50e6e6c9(path: String) -> Control:
	var panel: Control = (load(path) as PackedScene).instantiate() as Control

	panel.visible = false

	add_child_autofree(panel)

	return panel




func _o322781aa() -> void :
	var abilities: Abilities = _o50e6e6c9(_oc86a02cb) as Abilities

	abilities.handle_spells_pressed()

	assert_true(abilities._oa59ebeda.visible, "the tab shows outside a run")

	StateHub.colosseum.apply(_o42188376(true))

	assert_false(abilities._oa59ebeda.visible, "the run hides the Spells tab")
	assert_false(abilities.spells.visible, "and the spellbook")
	assert_true(abilities.abilities.visible, "the Abilities tab shows instead")

	StateHub.colosseum.apply(_o42188376(true, Modules.ColosseumPhase.Ended))

	assert_true(abilities._oa59ebeda.visible, "the tab returns with the run over")



func _o8ec08bba() -> void :
	var abilities: Abilities = _o50e6e6c9(_oc86a02cb) as Abilities

	abilities.spell_definitions = {LOW_SPELL.key: LOW_SPELL, HIGH_SPELL.key: HIGH_SPELL}
	abilities.create_spell(LOW_SPELL)
	abilities.create_spell(HIGH_SPELL)
	abilities._o212e217b(_o1e27da7e)
	abilities.handle_spells_pressed()

	var low: AbilitySlotElement = abilities._o7475cc8a.get_child(0) as AbilitySlotElement
	var high: AbilitySlotElement = abilities._o7475cc8a.get_child(1) as AbilitySlotElement

	StateHub.colosseum.apply(_o42188376(true, Modules.ColosseumPhase.Combat, Modules.ColosseumClass.Mage))
	abilities.update_spells_state()

	assert_true(abilities._oa59ebeda.visible, "a mage keeps the Spells tab")
	assert_true(abilities.spells.visible, "and the spellbook")
	assert_eq(abilities._o546305d2(), ARENA_MAGIC, "the run casts at the arena level")
	assert_eq(high.level, HIGH_SPELL_LEVEL, "a spell is slotted at its arena level")
	assert_eq(low.modulate, AbilitySlotElement._o38106789, "a spell under the arena level is open")
	assert_eq(high.modulate, AbilitySlotElement._o6326423e, "one above it is greyed, the real level aside")

	StateHub.colosseum.apply(_o42188376(true, Modules.ColosseumPhase.Ended, Modules.ColosseumClass.Mage))
	abilities.update_spells_state()

	assert_eq(abilities._o546305d2(), _o1e27da7e, "the real level returns with the run over")
	assert_eq(high.level, HIGH_SPELL.level, "and the data level")
	assert_eq(high.modulate, AbilitySlotElement._o38106789, "the real level opens both")


func _o5de4a505() -> void :
	var abilities: Abilities = _o50e6e6c9(_oc86a02cb) as Abilities

	StateHub.colosseum.apply(_o42188376(false))

	assert_true(abilities._oa59ebeda.visible, "a spectator keeps the Spells tab")





func _ocb2611c1() -> void :
	var divinity: Divinity = _o50e6e6c9(_o367b2125) as Divinity

	divinity.handle_list([{"key": "low", "level": LOW_PRAYER}, {"key": "high", "level": HIGH_PRAYER}])
	divinity._o582d7c4e({"level": REAL_DIVINITY})
	divinity.open()

	var low: DivinityElement = divinity.grid.get_child(0) as DivinityElement
	var high: DivinityElement = divinity.grid.get_child(1) as DivinityElement

	assert_false(high.disabled, "the real level opens both")

	StateHub.colosseum.apply(_o42188376(false))

	assert_eq(divinity._o546305d2(), REAL_DIVINITY, "a spectator prays at the real level")

	StateHub.colosseum.apply(_o42188376(true))

	assert_true(divinity.visible, "the run leaves the panel open")
	assert_eq(divinity._o546305d2(), ARENA_DIVINITY, "the run prays at the arena level")
	assert_false(low.disabled, "a prayer under the arena level is open")
	assert_true(high.disabled, "one above it is greyed")

	StateHub.colosseum.apply(_o42188376(true, Modules.ColosseumPhase.Ended))

	assert_false(high.disabled, "the real level returns with the run over")
