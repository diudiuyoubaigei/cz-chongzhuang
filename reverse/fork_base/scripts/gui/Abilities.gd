class_name Abilities

extends ContainerNode









@onready var abilities: Control = $"Frame/Abilities"
@onready var spells: Control = $"Frame/Spells"


@onready var selected_spell: AbilitySlotElement = $"Frame/Spells/Selected Spell"


@onready var _o56398109: Button = $"Frame/Top Tabs/Abilities"
@onready var _oa59ebeda: Button = $"Frame/Top Tabs/Spells"





@onready var _o23417e64: GridContainer = $"Frame/Abilities/Scroll/Columns/Passive Column/Passive Grid"
@onready var _o43bf3319: GridContainer = $"Frame/Abilities/Scroll/Columns/Active Column/Active Grid"


@onready var _o5c840561: Label = $"Frame/Abilities/Scroll/Columns/Passive Column/Passive Header"
@onready var _o969b0ce8: Label = $"Frame/Abilities/Scroll/Columns/Active Column/Active Header"


@onready var _o7475cc8a: GridContainer = $"Frame/Spells/Scroll/Grid"







var inventory: ContainerNode



var spell_queue: Array = []


var magic_level: int = 1



var spell_definitions: Dictionary = {}


var _o8ee15f74: Dictionary = {}


var scrolls: Array = []




var ability_ranks: Dictionary = {}


var ability_slot_element: PackedScene = preload("res://resources/ability_slot_element.tscn")




var spell_slot_element: PackedScene = preload("res://resources/spell_slot_element.tscn")











const _obf732452: float = 260.0


const _ob8331f4b: String = "spellbook:tab"
const _o77fef3e0: String = "spellbook:%s"


const _o403fdfe1: String = "spellbook:shown"










func _ready() -> void :

	tab_rail = $"Frame/Top Tabs"

	container_type = Modules.ContainerType.Ability




	grid = _o23417e64
	scroll = $"Frame/Abilities/Scroll"

	selected_spell.icon.texture = null



	selected_spell.spell_dropped.connect(_o35797840)

	_o5c840561.text = tr("abilities:TAB_PASSIVE_HEADER")
	_o969b0ce8.text = tr("abilities:TAB_ACTIVE_HEADER")


	if "spells" in Utils.spells_definitions:
		spell_queue = Utils.spells_definitions.spells.duplicate()

	for info in spell_queue:
		spell_definitions[info.key] = info

	StateHub.colosseum.changed.connect(_odc473b91)
	_odc473b91()


	LessonTargets.register(_ob8331f4b, _oa59ebeda)
	LessonTargets._o28395965(_o403fdfe1, _o5d0f5f46)


	ControlFlash._oaaafe6f3(_o7475cc8a)




func _odc473b91() -> void :
	var shown: bool = StateHub.colosseum._o2335fb9f()
	var casting: bool = StateHub.colosseum._o4eb66b6b()

	_oa59ebeda.visible = casting or not shown


	if not _oa59ebeda.visible and spells.visible:
		handle_abilities_pressed()

	_o330c17b2()


	if visible:
		update_spells_state()



func _o330c17b2() -> void :
	var levels: Dictionary = StateHub.colosseum._o5142948e if StateHub.colosseum._o4eb66b6b() else {}


	if levels == _o8ee15f74:
		return

	_o8ee15f74 = levels.duplicate()

	for child in _o7475cc8a.get_children():
		if child is AbilitySlotElement and spell_definitions.has(child.key):
			child.set_slot(Modules.AbilityCategory.Spell, _o714398b8(spell_definitions[child.key]))






func _o714398b8(info: Dictionary) -> Dictionary:

	if not _o8ee15f74.has(info.key):
		return info

	var arena: Dictionary = info.duplicate()

	arena.level = int(_o8ee15f74[info.key])
	arena.erase("manaCost")

	return arena



func _o546305d2() -> int:

	if StateHub.colosseum._o4eb66b6b():
		return int(StateHub.colosseum._o73f50fb1.get(Modules.Skills.Magic, 1))

	return magic_level


func update(equipments: Array) -> void :
	scrolls = []

	for equipment in equipments:
		if equipment.scrolls.size() == 0:
			continue

		for item_scroll in equipment.scrolls:
			if not scrolls.has(item_scroll):
				scrolls.append(item_scroll)







func _o075fa9b9(allocations: Dictionary) -> void :
	clear_ability_grids()



	ability_ranks = allocations.duplicate()



	var keys: Array = allocations.keys()
	keys.sort_custom(_o6854559f)

	for key in keys:
		var rank: int = allocations[key]

		if rank < 1:
			continue

		spawn_ability_slot(key)






func _o6854559f(a: String, b: String) -> bool:
	var entry_a: Dictionary = AbilityCatalog.get_entry(a)
	var entry_b: Dictionary = AbilityCatalog.get_entry(b)

	var branch_a: int = AbilityCatalog._off62db59.get(entry_a.get("branch", ""), 99)
	var branch_b: int = AbilityCatalog._off62db59.get(entry_b.get("branch", ""), 99)

	if branch_a != branch_b:
		return branch_a < branch_b

	var tier_a: int = int(entry_a.get("tier", 0))
	var tier_b: int = int(entry_b.get("tier", 0))

	if tier_a != tier_b:
		return tier_a < tier_b

	return a < b







func _o03acdfe5(key: String, new_rank: int) -> void :
	var existing: AbilitySlotElement = _o21c1d509(key)



	if new_rank >= 1:
		ability_ranks[key] = new_rank
	else:
		ability_ranks.erase(key)

	if new_rank >= 1 and existing == null:
		spawn_ability_slot(key)
	elif new_rank == 0 and existing != null:
		discard_ability_slot(existing)
	elif existing != null:


		apply_ability_tooltip(existing, key)



func clear_ability_grids() -> void :
	for slot in _o23417e64.get_children():
		discard_ability_slot(slot)

	for slot in _o43bf3319.get_children():
		discard_ability_slot(slot)










func discard_ability_slot(slot: Node) -> void :
	var parent: Node = slot.get_parent()

	if parent != null:
		parent.remove_child(slot)

	slot.queue_free()






func spawn_ability_slot(key: String) -> void :
	var entry: Dictionary = AbilityCatalog.get_entry(key)

	if entry.is_empty():
		return

	var target_grid: GridContainer = _o23417e64 if AbilityCatalog._o7ada88b0(key) else _o43bf3319
	var element: AbilitySlotElement = ability_slot_element.instantiate()

	target_grid.add_child(element)



	element.set_slot(Modules.AbilityCategory.Ability, {
		"key": key, 
		"name": AbilityCatalog.get_display_name(key)
	})




	apply_ability_tooltip(element, key)



	if element.icon.texture == null:
		element.icon.texture = Resources._ofda864d3(key)

	element._o8b3f5bcd(true)




	element.gui_input.connect(_od28dffb2.bind(element))



	if not AbilityCatalog._o7ada88b0(key):
		element.pressed.connect(AbilityCatalog.cast.bind(key))







func apply_ability_tooltip(element: AbilitySlotElement, key: String) -> void :
	var tooltip: Tooltip = element.slot_container

	if key.is_empty():
		return tooltip.set_text("")

	tooltip.set_text(_o29d61ddb(key))











func _o29d61ddb(key: String) -> String:
	var entry: Dictionary = AbilityCatalog.get_entry(key)
	var rank: int = int(ability_ranks.get(key, 0))
	var meta: String = tr("abilities:DETAIL_META") % [int(entry.get("tier", 1)), rank, AbilityCatalog._o1b466b4e(key)]




	var lines: Array[String] = [
		"[center]" + AbilityCatalog.get_display_name(key) + "[/center]", 
		"[center]" + meta + "[/center]"
	]

	var description_key: String = "description:ability." + key + ".description"
	var description: String = tr(description_key)

	if description != description_key:
		lines.append("\n" + _ob1385b39(description))



	var scaling_key: String = "description:ability." + key + ".rank." + str(rank)
	var scaling: String = tr(scaling_key)

	if rank >= 1 and scaling != scaling_key:
		lines.append("\n" + _ob1385b39(tr("abilities:RANK_LADDER_LABEL") % rank + "  " + scaling))

	return "\n".join(lines)















func _ob1385b39(text: String) -> String:
	var font: Font = get_theme_default_font()
	var font_size: int = get_theme_default_font_size()

	if font == null:
		return text

	var lines: PackedStringArray = []
	var current: String = ""

	for word in text.split(" "):
		var candidate: String = word if current.is_empty() else current + " " + word



		if not current.is_empty() and font.get_string_size(candidate, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > _obf732452:
			lines.append(current)

			current = word

			continue

		current = candidate

	lines.append(current)

	return "\n".join(lines)






func _o21c1d509(key: String) -> AbilitySlotElement:
	var slot: Node = _o23417e64.get_node_or_null(key)

	if slot != null:
		return slot as AbilitySlotElement

	slot = _o43bf3319.get_node_or_null(key)

	return slot as AbilitySlotElement





func _o7f820a83(info: Dictionary) -> void :
	if not "key" in info or not "remaining_ms" in info:
		return

	var ability: AbilitySlotElement = _o21c1d509(info.key)

	if not ability:
		return

	var remaining_ms: int = int(info.remaining_ms)



	if remaining_ms <= 0:
		return ability.clear_cooldown()

	ability._o0907f51e(int(ceil(remaining_ms / 1000.0)))


func _od5b8e042(key: String) -> void :
	selected_spell.icon.texture = Resources._o51070885(key)




	var spell: AbilitySlotElement = _o7475cc8a.get_node_or_null(key)

	selected_spell.slot_container.set_text(spell.slot_container.text if spell != null else "")


func _o4cfd0005() -> void :
	selected_spell.icon.texture = null


	selected_spell.slot_container.set_text("")



func _od1b0062b(info: Dictionary) -> void :
	if not "key" in info or not "duration" in info:
		return

	var spell: AbilitySlotElement = _o7475cc8a.get_node_or_null(info.key)

	if not spell:
		return Log.error("Could not find the spell with the key: " + info.key, "Abilities")

	var duration: int = int(floor(int(info.duration) / 10))

	spell._o0907f51e(duration)

	if selected_spell.key == info.key:
		selected_spell._o0907f51e(duration)


func _o35797840(key: String) -> void :
	Network.send(Packets.SpellBook, Opcodes.SpellBook.Select, {
		"key_string" = key
	})


func handle_selected_spell_pressed() -> void :
	Network.send(Packets.SpellBook, Opcodes.SpellBook.Deselect)


func create_spell(info: Dictionary) -> void :
	var element: AbilitySlotElement = spell_slot_element.instantiate()

	_o7475cc8a.add_child(element)

	element.set_slot(Modules.AbilityCategory.Spell, _o714398b8(info))
	element._o8b3f5bcd(_o546305d2() >= element.level and _oeafcf56f(element.ability_requirements))

	element.pressed.connect(_o35797840.bind(info.key))
	element.drag_position.connect(_o8a44023f)

	LessonTargets.register(_o77fef3e0 % info.key, element)
	element.drag_and_drop.connect(_o6328883b)
	element.gui_input.connect(_od28dffb2.bind(element))


func _o212e217b(new_level: int) -> void :
	magic_level = new_level

	if visible:
		update_spells_state()


func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory



func update_spells_state() -> void :
	for child in _o7475cc8a.get_children():
		child._o8b3f5bcd(_o546305d2() >= child.level and _oeafcf56f(child.ability_requirements))


func _oeafcf56f(requirements: Array) -> bool:
	for requirement in requirements:

		if scrolls.has(requirement.key):
			continue

		if not inventory._of080ff9c(requirement.key, int(requirement.count)):
			return false

	return true


func handle_visibility_toggled() -> void :
	if visible:
		update_spells_state()


func _o5d0f5f46() -> bool:
	return spells.is_visible_in_tree()


func handle_abilities_pressed() -> void :
	abilities.show()
	spells.hide()

	_o56398109.set_pressed_no_signal(true)
	_oa59ebeda.set_pressed_no_signal(false)


func handle_spells_pressed() -> void :
	abilities.hide()
	spells.show()

	_o56398109.set_pressed_no_signal(false)
	_oa59ebeda.set_pressed_no_signal(true)






func _process(_delta: float) -> void :
	super._process(_delta)

	if spell_queue.size() > 0:
		create_spell(spell_queue.pop_front())
