class_name AutoLootPresetsPopup

extends MenuPopup














@onready var _o41fda264: Label = $"Frame/Container/Content/Body/Valuables/Row/Text/Description"


@onready var _ofc063dd4: Button = $"Frame/Container/Content/Body/Everything/Row/Use"
@onready var _ocb37a81a: Button = $"Frame/Container/Content/Body/Valuables/Row/Use"
@onready var _oc4be2e38: Button = $"Frame/Container/Content/Body/Clutter/Row/Use"
@onready var _o8f3df34e: Button = $"Frame/Container/Content/Body/Collector/Row/Use"






var state: AutoLootState = null






enum Preset{EVERYTHING, VALUABLES, CLUTTER, COLLECTOR}


const _odac82f62: String = "AUTO_LOOT_PRESET_"


const VALUABLES_MIN_VALUE: int = 5000
const VALUABLES_ONE_IN: int = 500


const CLUTTER_UNDER_VALUE: int = 100


const _oaf762e3b: String = "#pets"






func _ready() -> void :
	super._ready()

	_ofc063dd4.pressed.connect(_o33bf9b19.bind(Preset.EVERYTHING))
	_ocb37a81a.pressed.connect(_o33bf9b19.bind(Preset.VALUABLES))
	_oc4be2e38.pressed.connect(_o33bf9b19.bind(Preset.CLUTTER))
	_o8f3df34e.pressed.connect(_o33bf9b19.bind(Preset.COLLECTOR))




func _o81af541d(auto_loot: AutoLootState) -> void :
	state = auto_loot

	_o41fda264.text = AutoLootText._o988b3fa5("AUTO_LOOT_PRESET_VALUABLES_DESC") %\
	AutoLootText._oc995d04c(VALUABLES_MIN_VALUE)

	open()


func _o2616622a() -> Control:
	return _ofc063dd4




func _o33bf9b19(preset: int) -> void :

	if state.rules.is_empty():
		apply_preset(preset)

		return

	var menu: Menu = owner as Menu

	menu.ask_confirmation(AutoLootText._o988b3fa5("AUTO_LOOT_REPLACE_CONFIRM") % get_preset_name(preset), 
		apply_preset.bind(preset), "AUTO_LOOT_REPLACE")





func apply_preset(preset: int) -> void :
	var built: Dictionary = _o6bec0514(preset)
	var block: Dictionary = AutoLootSection._oc86e16ac(state, built.rules)

	block.default_action = built.default_action

	state.edit(block)

	close()




static func get_preset_name(preset: int) -> String:
	return AutoLootText._o988b3fa5(_odac82f62 + Preset.keys()[preset])










static func _o6bec0514(preset: int) -> Dictionary:
	var kind: Dictionary = Enums.AutoLootConditionKind
	var loot: int = Enums.AutoLootAction.Loot
	var skip: int = Enums.AutoLootAction.Skip
	var rare_up: Array = AutoLootText.LADDER.slice(AutoLootText.LADDER.find(Enums.ItemRarity.Rare))

	match preset:

		Preset.VALUABLES:
			return _od43004ea(skip, [
				_o1b91d36f(loot, [_oc6ce560b(kind.Rarity, rare_up)]), 
				_o1b91d36f(loot, [{"kind": kind.Value, "min": VALUABLES_MIN_VALUE, "max": AutoLootState._o4e01cb61}]), 
				_o1b91d36f(loot, [{"kind": kind.Odds, "one_in": VALUABLES_ONE_IN}])
			])


		Preset.CLUTTER:
			return _od43004ea(loot, [
				_o1b91d36f(skip, [
					_oc6ce560b(kind.Rarity, [Enums.ItemRarity.Common]), 
					{"kind": kind.Value, "min": AutoLootState._o4e01cb61, "max": CLUTTER_UNDER_VALUE - 1}
				])
			])


		Preset.COLLECTOR:
			return _od43004ea(skip, [
				_o1b91d36f(loot, [_oc6ce560b(kind.Flag, [Enums.AutoLootFlag.New])]), 
				_o1b91d36f(loot, [_oc6ce560b(kind.Tag, [_oaf762e3b])])
			])


	return _od43004ea(loot, [])





static func _od43004ea(default_action: int, rules: Array) -> Dictionary:
	return {"default_action": default_action, "rules": rules}





static func _o1b91d36f(action: int, conditions: Array) -> Dictionary:
	return {"action": action, "status": Enums.AutoLootRuleStatus.Active, "conditions": conditions}





static func _oc6ce560b(condition_kind: int, values: Array) -> Dictionary:
	var listed: Array = []

	listed.append_array(values)

	return {"kind": condition_kind, "choices": listed}
