extends GutTest




















var gui: GUI


var saved_fade_duration: float = 0.0


var saved_slots: Array = []


var saved_definitions: Dictionary = {}






const _ofcd39658: String = "res://scenes/entities/player.tscn"
const _o89ca83f6: String = "Player Animation"


const AXE: String = "ironaxe"
const _o5bd85a61: String = "ironpickaxe"
const _o180b7fe2: String = "ironscythe"
const _o31b63197: String = "fishing_rod_t1"
const _o8cffadde: String = "fishing_rod_t2"
const SWORD: String = "ironsword"



const _o330db0ca: String = "bowzon"
const STAFF: String = "chaosstaff"
const _o4971f2cb: String = "ironspear"
const _oedafe101: Array[String] = [_o330db0ca, STAFF, SWORD, _o4971f2cb, ""]


const _o82cfcbb0: Array[String] = [AXE, _o5bd85a61, _o180b7fe2]


const TOOLS: Dictionary = {
	AXE: Enums.Equipment.ToolAxe, 
	_o5bd85a61: Enums.Equipment.ToolPickaxe, 
	_o180b7fe2: Enums.Equipment.ToolScythe, 
	_o31b63197: Enums.Equipment.ToolFishingRod, 
	_o8cffadde: Enums.Equipment.ToolFishingRod
}


const _o7939ad6d: int = 99








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_slots = StateHub.equipment.slots.duplicate()

	for key in TOOLS:
		saved_definitions[key] = Utils.item_definitions[key].duplicate(true)
		Utils.item_definitions[key]["toolbelt"] = TOOLS[key]


func _o8d502f94() -> void :
	for key in saved_definitions:
		Utils.item_definitions[key] = saved_definitions[key]

	saved_definitions.clear()

	StateHub.equipment.set_slots(saved_slots)

	await wait_process_frames(1)




func make_gui() -> GUI:
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	gui.inventory._obb391281([])

	return gui





func make_player(equipments: Dictionary = {}, held_tool: String = "") -> Player:
	var player: Player = (load(_ofcd39658) as PackedScene).instantiate() as Player
	var rig: PlayerAnimation = player.get_node(_o89ca83f6) as PlayerAnimation


	for stock in [rig.shadow_sprite, rig.base_sprite, rig.mask_sprite]:
		autofree(stock)

	add_child_autofree(player)

	for equipment in rig.equipments.values():
		autofree(equipment)

	for layer in rig.shadow_caster.layers:
		autofree(layer)

	player._o97410544({
		"instance": "1-toolbelt", 
		"x": 10.0, 
		"y": 12.0, 
		"name": "Hazel", 
		"movement_speed": 250, 
		"level": 3, 
		"pvp": false, 
		"rank": Modules.Ranks.None, 
		"account_type": Modules.AccountType.Normal, 
		"name_icons": [], 
		"equipments": equipments, 
		"held_tool": held_tool, 
		"appearance": {}, 
		"guild": {}, 
		"element_statuses": []
	})

	return player





func worn(key: String, enchantments: Dictionary = {}) -> Dictionary:
	return {"key": key, "count": 1, "durability": -1, "enchantments": enchantments}





func _oa912649d(type: int, value: int) -> Dictionary:
	var attack: Dictionary = Utils._o59605080()
	var defense: Dictionary = Utils._o59605080()
	var bonuses: Dictionary = Utils._o1851f924()

	for stat in attack:
		attack[stat] = value
		defense[stat] = value

	for bonus in bonuses:
		bonuses[bonus] = value

	return {"type": type, "attack_stats": attack, "defense_stats": defense, "bonuses": bonuses}





func _o2d02cce9(index: int, key: String) -> Dictionary:
	return {"index": index, "key": key, "count": 1, "tab": 0, "locked": false, "durability": -1, "enchantments": {}}




func _o9cb5d29f(menu: ActionMenu) -> Array[String]:
	var types: Array[String] = []

	for child in menu.buttons.get_children():
		types.append((child as ActionButton).type)

	return types




func _o869e21cd(key: String) -> ActionMenu:
	var menu: ActionMenu = gui.inventory.action_menu
	var slot: SlotElement = gui.inventory.grid.get_child(3) as SlotElement

	gui.inventory.set_slot(_o2d02cce9(3, key))
	gui.inventory.set_action_menu_properties(slot)

	menu.update(3, slot)

	return menu




func get_label(control: Control) -> Tooltip:
	return control.get_node_or_null(ActionMenu._o3102f925) as Tooltip




func _oa178c702(weapon: String) -> Dictionary:
	var equipments: Dictionary = {}

	if not weapon.is_empty():
		equipments[Modules.Equipment.Weapon] = worn(weapon)

	for key in TOOLS:
		equipments[TOOLS[key]] = worn(key)

	return equipments




func _o0d51a644(rig: PlayerAnimation) -> int:
	return rig.base_sprite.get_node("Weapon").get_index()




func _o7d2c4fcf() -> void :
	StateHub.equipment.set_slots([_oa912649d(Modules.Equipment.Weapon, 3), _oa912649d(Modules.Equipment.Helmet, 2), 
		_oa912649d(Modules.Equipment.ToolAxe, 50), _oa912649d(Modules.Equipment.ToolFishingRod, 70)])

	assert_eq(StateHub.equipment._o839c0caa().slash, 5, "attack from the weapon and helmet only")
	assert_eq(StateHub.equipment._od1fd04aa().crush, 5, "defense likewise")
	assert_eq(StateHub.equipment._ob10c4225().strength, 5, "bonuses likewise")



func _o13fd389a() -> void :
	make_gui()

	var page: ProfileEquipment = gui.profile.equipment_page
	var slots: Array[Dictionary] = [_oa912649d(Modules.Equipment.Weapon, 3), _oa912649d(Modules.Equipment.ToolPickaxe, 40), 
		_oa912649d(_o7939ad6d, 9)]

	for slot in slots:
		slot.merge({"key": "", "durability": -1, "enchantments": {}, "count": -1, "path_type": "", "transparent": false, 
			"show_hair": false, "override_base": false, "foreground": false, "background": false})

	page.update(slots, {})

	assert_eq(page.attack_stats.slash, 3, "the belt adds no attack")
	assert_eq(page.defense_stats.crush, 3, "nor defense")
	assert_eq(page.bonuses.accuracy, 3, "nor bonuses")

	var axe: Button = page.toolbelt.get_node("ToolAxe") as Button
	var pickaxe: Button = page.toolbelt.get_node("ToolPickaxe") as Button

	assert_eq((pickaxe.get_node("Icon") as TextureRect).texture, Resources._o8eeb8d0b[Modules.Equipment.ToolPickaxe], 
		"an empty belt slot shows its own art")
	assert_string_contains((axe.get_node("Tooltip") as Tooltip).text, tr("TOOLBELT_AXE"), "an empty belt slot names itself")
	assert_string_contains((axe.get_node("Tooltip") as Tooltip).text, tr("TOOLBELT_HINT"), "and says what the belt does")
	assert_eq((page.equipments.get_node("Weapon/Tooltip") as Tooltip).text, "", "any other empty slot stays silent")


func _o3a0d6a8b() -> void :
	make_gui()

	var page: ProfileEquipment = gui.profile.equipment_page

	assert_eq(page.equipments.get_child_count(), 16, "the doll has its sixteen slots")
	assert_eq(page.toolbelt.get_child_count(), 4, "the strip has the four belt slots")

	for type in [Modules.Equipment.ToolAxe, Modules.Equipment.ToolPickaxe, Modules.Equipment.ToolFishingRod, Modules.Equipment.ToolScythe]:
		assert_null(page.equipments.get_node_or_null(Modules._o128a04ca[type]), "no belt slot on the doll")
		assert_eq(page._o43037bd4(type), page.toolbelt.get_node(Modules._o128a04ca[type]), "found in the strip")

	assert_eq(page._o43037bd4(Modules.Equipment.Weapon), page.equipments.get_node("Weapon"), "the weapon on the doll")
	assert_null(page._o43037bd4(_o7939ad6d), "an unknown slot has no button")
	assert_eq(page._o257ba7e5().size(), 20, "every slot is wired and cleared")


func _o54a48f73() -> void :
	make_gui()

	var page: ProfileEquipment = gui.profile.equipment_page
	var axe: Button = page.toolbelt.get_node("ToolAxe") as Button
	var connected: bool = false

	for connection in axe.pressed.get_connections():
		connected = connected or (connection.callable as Callable).get_method() == "unequip"

	assert_true(connected, "the press unequips")


func _o16f0a9c0() -> void :
	make_gui()

	var page: ProfileEquipment = gui.profile.equipment_page


	gui.profile.show()
	gui.profile.select_page(Enums.ProfilePage.Equipment)

	await wait_process_frames(2)


	for button in page._o257ba7e5():
		(button as Control).focus_mode = Control.FOCUS_ALL

	var axe: Button = page.toolbelt.get_node("ToolAxe") as Button
	var pickaxe: Button = page.toolbelt.get_node("ToolPickaxe") as Button
	var scythe: Button = page.toolbelt.get_node("ToolScythe") as Button
	var arrows: Button = page.equipments.get_node("Arrows") as Button
	var helmet: Button = page.equipments.get_node("Helmet") as Button

	assert_eq(axe.find_valid_focus_neighbor(SIDE_RIGHT), pickaxe, "right along the row")
	assert_eq(pickaxe.find_valid_focus_neighbor(SIDE_LEFT), axe, "left along the row")
	assert_eq(axe.find_valid_focus_neighbor(SIDE_LEFT), axe, "the row ends at the axe")
	assert_eq(scythe.find_valid_focus_neighbor(SIDE_RIGHT), scythe, "and at the scythe")
	assert_eq(axe.find_valid_focus_neighbor(SIDE_TOP), axe, "nothing above the strip")
	assert_eq(axe.find_valid_focus_neighbor(SIDE_BOTTOM), arrows, "down into the doll on the left")
	assert_eq(scythe.find_valid_focus_neighbor(SIDE_BOTTOM), helmet, "and on the right")
	assert_eq(arrows.find_valid_focus_neighbor(SIDE_TOP), axe, "back up from the doll on the left")
	assert_eq(helmet.find_valid_focus_neighbor(SIDE_TOP), scythe, "and on the right")




func _o6f790446() -> void :
	for key in [AXE, ""]:
		var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Equipment, Opcodes.Equipment.Hold)

		outgoing.write_string("1-toolbelt")
		outgoing.write_string(key)

		var info: Dictionary = EquipmentHandler.read(IncomingPacket.new(outgoing.buffer))

		assert_eq(info, {"opcode": Opcodes.Equipment.Hold, "instance": "1-toolbelt", "key": key}, "decoded")



func _oaf9687a5() -> void :
	var player: Player = make_player({Modules.Equipment.Weapon: worn(SWORD), Modules.Equipment.ToolAxe: worn(AXE)})
	var rig: PlayerAnimation = player.animation
	var weapon: Equipment = rig.equipments[Modules.Equipment.Weapon]
	var skin: Equipment = rig.equipments[Modules.Equipment.WeaponSkin]

	assert_eq(weapon.sprite.texture, Utils._oe7274a75(Modules.Equipment.Weapon, SWORD), "the sword is drawn")

	rig._ob6d7ccbb(AXE)

	assert_eq(weapon.sprite.texture, Utils._oe7274a75(Modules.Equipment.Weapon, AXE), "the axe is drawn")
	assert_eq(weapon.key, SWORD, "the slot still holds the sword")
	assert_true(weapon.e_visible, "the weapon layer shows")
	assert_false(skin.e_visible, "over the weapon skin")

	rig.equip(Modules.Equipment.Helmet, {"key": "ironhelmet"})

	assert_eq(weapon.sprite.texture, Utils._oe7274a75(Modules.Equipment.Weapon, AXE), "a rebuild keeps the axe out")

	rig._ob6d7ccbb("")

	assert_eq(weapon.sprite.texture, Utils._oe7274a75(Modules.Equipment.Weapon, SWORD), "the sword is back")


func _o74dcd413() -> void :
	var player: Player = make_player({Modules.Equipment.Weapon: worn(SWORD), Modules.Equipment.ToolAxe: worn(AXE)}, AXE)
	var rig: PlayerAnimation = player.animation

	assert_eq(rig.equipments[Modules.Equipment.Weapon].sprite.texture, Utils._oe7274a75(Modules.Equipment.Weapon, AXE), 
		"the axe is out")
	assert_null(rig.equipments[Modules.Equipment.ToolAxe].sprite, "the belt has no layer of its own")


func _o41eba2e3() -> void :
	var rig: PlayerAnimation = make_player().animation

	rig.equip(_o7939ad6d, {"key": AXE})
	rig._o2b5a44c7(_o7939ad6d, 50)

	assert_false(rig.equipments.has(_o7939ad6d), "no piece was made for it")





func _ob5d8c0d8() -> void :
	for weapon in _oedafe101:
		var player: Player = make_player(_oa178c702(weapon))
		var rig: PlayerAnimation = player.animation
		var layer: Equipment = rig.equipments[Modules.Equipment.Weapon]
		var label: String = weapon if not weapon.is_empty() else "empty hands"

		for tool in _o82cfcbb0:
			rig._ob6d7ccbb(tool)
			rig.play("idle")
			player._o66642375(Modules.Actions.Attack)

			assert_eq(rig.current_animation, "attack", tool + " swings as itself under " + label)
			assert_eq(layer.sprite.texture, Utils._oe7274a75(Modules.Equipment.Weapon, tool), tool + " is drawn under " + label)
			assert_true(layer.e_visible, tool + " shows under " + label)

		rig._ob6d7ccbb(_o31b63197)
		rig.play("idle")
		player._o66642375(Modules.Actions.AttackBow)

		assert_eq(rig.current_animation, "attack_bow", "the rod casts under " + label)
		assert_eq(layer.sprite.texture, Utils._oe7274a75(Modules.Equipment.Weapon, _o31b63197), "the rod is drawn under " + label)

		rig._ob6d7ccbb("")
		rig.play("idle")
		player._o66642375(Modules.Actions.Attack)

		assert_eq(rig.current_animation, "attack_bow" if weapon == _o330db0ca else "attack", label + " swings as itself once the tool is away")



func _od7b6e6f3() -> void :
	var sword_rig: PlayerAnimation = make_player(_oa178c702(SWORD)).animation

	sword_rig.set_orientation(Orientation.Points.Up)

	var plain_index: int = _o0d51a644(sword_rig)

	for weapon in _oedafe101:
		var rig: PlayerAnimation = make_player(_oa178c702(weapon)).animation
		var label: String = weapon if not weapon.is_empty() else "empty hands"

		rig.set_orientation(Orientation.Points.Up)

		var own_index: int = _o0d51a644(rig)

		for tool in _o82cfcbb0:
			rig._ob6d7ccbb(tool)

			assert_eq(_o0d51a644(rig), plain_index, tool + " takes the plain place under " + label)

		rig._ob6d7ccbb("")

		assert_eq(_o0d51a644(rig), own_index, label + " gets its own place back")

	var spear_rig: PlayerAnimation = make_player(_oa178c702(_o4971f2cb)).animation

	spear_rig.set_orientation(Orientation.Points.Up)

	assert_ne(_o0d51a644(spear_rig), plain_index, "the spear keeps a place of its own")




func _o3bf01a41() -> void :
	var player: Player = make_player({Modules.Equipment.Weapon: worn(_o31b63197), Modules.Equipment.ToolFishingRod: worn(_o8cffadde)})
	var rig: PlayerAnimation = player.animation

	assert_eq(rig.get_tool(Modules.Skills.Fishing), rig.equipments[Modules.Equipment.Weapon], "the rod in the hand, always")

	rig.equip(Modules.Equipment.Weapon, {"key": SWORD})

	assert_eq(rig.get_tool(Modules.Skills.Fishing), rig.equipments[Modules.Equipment.ToolFishingRod], "a sword hands over to the belt")
	assert_null(rig.get_tool(Modules.Skills.Lumberjacking), "no axe anywhere")
	assert_null(rig.get_tool(Modules.Skills.Cooking), "a skill with no tool")

	rig.unequip(Modules.Equipment.ToolFishingRod)

	assert_null(rig.get_tool(Modules.Skills.Fishing), "no rod left")


func _of6a1a349() -> void :
	var range_enchant: Dictionary = {Enums.Enchantment.FishingRange: {"level": 2}}
	var player: Player = make_player({Modules.Equipment.Weapon: worn(SWORD), Modules.Equipment.ToolFishingRod: worn(_o31b63197, range_enchant)})
	var cast: FishingCast = autofree(FishingCast.new())

	cast.player = player

	assert_true(cast._o26384c78(), "the belt rod counts")
	assert_eq(cast._oa8243c85(Enums.Enchantment.FishingRange), 2, "and its enchantment applies")

	player.animation.unequip(Modules.Equipment.ToolFishingRod)

	assert_false(cast._o26384c78(), "a sword alone is no rod")
	assert_eq(cast._oa8243c85(Enums.Enchantment.FishingRange), 0, "nor any enchantment")




func _o0669ec6d() -> void :
	make_gui()

	var menu: ActionMenu = _o869e21cd(AXE)

	assert_eq(_o9cb5d29f(menu), [Modules._oa5ebe96e.Equip, Modules._oa5ebe96e.Wield, Modules._oa5ebe96e.DropOne], 
		"Equip, then Wield")
	assert_eq(get_label(menu._obb6cc386(Modules._oa5ebe96e.Equip)).text, "TOOLBELT_EQUIP", "Equip reads as the belt")
	assert_eq(get_label(menu._obb6cc386(Modules._oa5ebe96e.Wield)).text, "WIELD", "Wield says so")
	assert_eq(menu._o99914516(), Modules._oa5ebe96e.Equip, "a double click belts it")


func _ob334423c() -> void :
	make_gui()

	var menu: ActionMenu = _o869e21cd(AXE)
	var equip: ActionButton = menu._obb6cc386(Modules._oa5ebe96e.Equip) as ActionButton
	var wield: ActionButton = menu._obb6cc386(Modules._oa5ebe96e.Wield) as ActionButton
	var hand: Dictionary = Resources._o288e26dc[Modules._oa5ebe96e.Equip]

	assert_eq(equip.texture_normal, Resources._o31a0d6d3.normal, "Equip shows the belt")
	assert_eq(equip.texture_hover, Resources._o31a0d6d3.hover, "and its hover")
	assert_eq(equip.texture_pressed, Resources._o31a0d6d3.pressed, "and its press")
	assert_eq(wield.texture_normal, hand.normal, "Wield shows the hand")


func _o0c5d9dbd() -> void :
	make_gui()

	var menu: ActionMenu = _o869e21cd(SWORD)
	var equip: ActionButton = menu._obb6cc386(Modules._oa5ebe96e.Equip) as ActionButton

	assert_eq(equip.texture_normal, Resources._o288e26dc[Modules._oa5ebe96e.Equip].normal, "the sword keeps its art")


func _o9ad20161() -> void :
	make_gui()

	var menu: ActionMenu = _o869e21cd(_o31b63197)

	assert_eq(_o9cb5d29f(menu), [Modules._oa5ebe96e.Equip, Modules._oa5ebe96e.Wield, Modules._oa5ebe96e.DropOne], 
		"Equip, then Wield")


func _oabf6184c() -> void :
	make_gui()

	var menu: ActionMenu = _o869e21cd(SWORD)

	assert_eq(_o9cb5d29f(menu), [Modules._oa5ebe96e.Equip, Modules._oa5ebe96e.DropOne], "no Wield")
	assert_eq(get_label(menu._obb6cc386(Modules._oa5ebe96e.Equip)).text, "OPTION_EQUIP", "and a plain Equip label, not the belt")
