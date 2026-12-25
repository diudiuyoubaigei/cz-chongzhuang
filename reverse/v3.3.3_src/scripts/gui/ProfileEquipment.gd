class_name ProfileEquipment

extends PanelContainer










@onready var username_label: Label = $"Container/Left/Left Top/Labels/Username"
@onready var _o73d6eebf: Label = $"Container/Left/Left Top/Labels/Account Type"
@onready var membership_label: Label = $"Container/Left/Left Top/Labels/Membership"


@onready var _ob3df2878: Label = $"Container/Left/Left Bottom/Total Weight"


@onready var equipments: Control = $"Container/Left/Left Bottom/Equipments"


@onready var toolbelt: Control = $"Container/Left/Toolbelt/Row/Belt Slots"


@onready var _oa9377c24: Control = $"Container/Left/Toolbelt"


@onready var _o568fbe61: Button = $"Container/Left/Left Bottom/Equipments/Arrows"


@onready var player_sprite: Sprite2D = $"Container/Left/Left Bottom/Player Sprite"


@onready var left_button: TextureButton = $"Container/Left/Left Bottom/Arrows/Left"
@onready var _o6ec3653d: TextureButton = $"Container/Left/Left Bottom/Arrows/Right"


@onready var stats: NinePatchRect = $"Container/Stats"


@onready var attack_stats_label: RichTextLabel = $"Container/Stats/Grid/Attack Stats Panel/Attack Stats"
@onready var _o6ae7abc7: RichTextLabel = $"Container/Stats/Grid/Defense Stats Panel/Defense Stats"
@onready var _oe0a6f3d4: RichTextLabel = $"Container/Stats/Grid/Bonuses Panel/Bonuses"
@onready var set_bonus_label: RichTextLabel = $"Container/Stats/Grid/Set Bonus Panel/Set Bonus"


@onready var skills: NinePatchRect = $"Container/Skills"
@onready var _o9f5a4324: GridContainer = $"Container/Skills/Scroll/Container"


@onready var card: Profile = owner as Profile






var _o4f8a6baf: PackedScene = preload("res://resources/slot_enchant_element.tscn")


var skill_element: PackedScene = preload("res://resources/skill_element.tscn")



var selected_direction: int = 0
var _o8e034498: Array[String] = ["Down", "Right", "Up", "Left"]



var attack_stats: Dictionary = Utils._o59605080()
var defense_stats: Dictionary = Utils._o59605080()
var bonuses: Dictionary = Utils._o1851f924()


var total_weight: float = 0


var active_sets: Array = []




var override_base: bool = false
var transparent: bool = false
var foreground: bool = false
var background: bool = false


var show_hair_helmet: bool = false
var show_hair_helmet_skin: bool = false
var show_hair_skin: bool = false


var skin_type: int = 0
var skin_colour: int = 0


var base_texture: Texture2D = preload("res://images/sprites/player/base.png")
var _o18660f52: Texture2D = preload("res://images/sprites/player/base_nohead.png")


var _oe1f66c8f: Texture2D = preload("res://images/interface/misc/green_bar.png")
var _o0aaed9e4: Texture2D = preload("res://images/interface/misc/yellow_bar.png")
var _oeb8a0573: Texture2D = preload("res://images/interface/misc/red_bar.png")


var _o0201fd37: ShaderMaterial = preload("res://shaders/greyscale.tres")



var _o61f76b6f: bool = false






const _oce0c6a26: Dictionary = {
	Enums.Equipment.ToolAxe: "TOOLBELT_AXE", 
	Enums.Equipment.ToolPickaxe: "TOOLBELT_PICKAXE", 
	Enums.Equipment.ToolFishingRod: "TOOLBELT_FISHING_ROD", 
	Enums.Equipment.ToolScythe: "TOOLBELT_SCYTHE"
}


const _ocf627a6b: String = "profile:toolbelt"



const _o37f9ece6: String = "profile:toolbelt:%d"







func _ready() -> void :
	left_button.pressed.connect(_o6619b321)
	_o6ec3653d.pressed.connect(_o899f3786)

	LessonTargets.register(_ocf627a6b, _oa9377c24)


	ControlFlash._oaaafe6f3(equipments)
	ControlFlash._oaaafe6f3(toolbelt)

	for type in _oce0c6a26:
		var slot: Button = _o43037bd4(type)


		if slot != null:
			LessonTargets.register(_o37f9ece6 % type, slot)


	for child in _o257ba7e5():
		(child as Button).pressed.connect(unequip.bind(child))









func _obe24d645(player_name: String, other_account_type: int, other_rank: int, other_total_weight: float, skills_list: Array) -> void :

	ensure_skills_built()

	stats.hide()
	skills.show()


	username_label.text = player_name
	_ob3df2878.text = tr("TOTAL_WEIGHT") + ": " + str(snapped(other_total_weight, 0.001)) + " kg"
	_o73d6eebf.text = Utils._o601f60d6(other_account_type, true)


	membership_label.text = Utils._oa255453f(other_rank)


	for skill in skills_list:
		var element: SkillElement = _oe4f9250b(skill.type)


		if element:
			element.update(skill.level, skill.percentage, skill.experience, skill.next_experience)

	var pacifist: bool = Utils._o90c9778b(other_account_type)


	for element in _o9f5a4324.get_children():
		element.visible = not (pacifist and Utils._o86271237(element.type))


func _o108db5bc() -> void :
	refresh_sheet_labels()

	stats.show()
	skills.hide()


func update(equipment_data: Array[Dictionary], appearance: Dictionary) -> void :

	PaperDoll.clear_layers(player_sprite)

	_obb387b7b()



	_o92e2db0d()


	transparent = false
	show_hair_helmet = false
	show_hair_helmet_skin = false
	show_hair_skin = false
	override_base = false
	foreground = false
	background = false


	if "skin_type" in appearance and "skin_colour" in appearance:
		skin_type = appearance.skin_type
		skin_colour = appearance.skin_colour


	if "eyes_type" in appearance:
		PaperDoll.add_appearance_layer(player_sprite, "Eyes", appearance.eyes_type, Resources._offdc30a4, appearance.eyes_colour)


	if "hair_type" in appearance and "hair_colour" in appearance:
		PaperDoll.add_appearance_layer(player_sprite, "Hair", appearance.hair_type, Resources._o50284d46, appearance.hair_colour)


	if "legs_type" in appearance:
		PaperDoll.add_appearance_layer(player_sprite, "Legs", appearance.legs_type, Resources._o5aa8c843)


	if "chest_type" in appearance:
		PaperDoll.add_appearance_layer(player_sprite, "Chest", appearance.chest_type, Resources._o761a1d5f, appearance.chest_colour)


	for slot in equipment_data:
		var equipment_element: Button = _o43037bd4(slot.type)


		if not equipment_element:
			continue



		if slot.type == Modules.Equipment.Helmet and slot.transparent:
			transparent = true


		if slot.type == Modules.Equipment.Helmet and slot.show_hair:
			show_hair_helmet = true


		if slot.type == Modules.Equipment.HelmetSkin and slot.show_hair:
			show_hair_helmet_skin = true


		if slot.type == Modules.Equipment.Skin and slot.show_hair:
			show_hair_skin = true


		if slot.override_base:
			override_base = true


		if slot.foreground:
			foreground = true


		if slot.background:
			background = true


		if not Utils._oa37df30c(slot.type):
			add_slot_stats(slot)


		PaperDoll.add_equipment_layer(player_sprite, slot)


		_o2b5a44c7(slot.durability, equipment_element, slot.get("key", "") != "")


		_o93e6121e(slot.enchantments, equipment_element)


		update_slot_tooltip(equipment_element, slot.key if "key" in slot else "", slot.get("charges", 0), slot.get("enchantments", {}))


		var icon: TextureRect = equipment_element.get_node("Icon") as TextureRect


		if slot.type == Modules.Equipment.Arrows:
			update_slot_count(equipment_element, str(slot.count) if slot.count > 1 else "")



		if slot.type == Modules.Equipment.Shield:
			var charges: int = slot.get("charges", 0)

			update_slot_count(equipment_element, str(charges) if charges > 0 else "")


		if not icon:
			continue


		if not "key" in slot or slot.key == "":
			icon.texture = Resources._o8eeb8d0b[slot.type]

		else:
			icon.texture = Resources.get_item_icon(slot.key, slot.count)


	_o17f3ef87()


	update_appearance()


	_o546a4071()





func _o43037bd4(type: int) -> Button:

	if not Modules._o128a04ca.has(type):
		return null

	var container: Control = toolbelt if Utils._oa37df30c(type) else equipments

	return container.get_node_or_null(Modules._o128a04ca[type]) as Button


func _o257ba7e5() -> Array[Node]:
	var elements: Array[Node] = equipments.get_children()

	elements.append_array(toolbelt.get_children())

	return elements




func add_slot_stats(slot: Dictionary) -> void :
	for stat in Utils._o59605080():
		attack_stats[stat] += slot.attack_stats[stat]
		defense_stats[stat] += slot.defense_stats[stat]

	for bonus in Utils._o1851f924():
		bonuses[bonus] += slot.bonuses[bonus]


func _o58010f6b(new_weight: float) -> void :
	total_weight = snapped(new_weight, 0.001)
	_ob3df2878.text = tr("TOTAL_WEIGHT") + ": " + str(total_weight) + " kg"


func unequip(slot: Button) -> void :

	if card.displaying_others:


		if Modules.ADMIN and not card._o2b2ab286.is_empty():
			Utils._o821e1252(slot, card._o2b2ab286)

		return

	Utils._o821e1252(slot)




func update_appearance() -> void :
	var skin_sprite: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Skin)) as Sprite2D
	var weapon_skin_sprite: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.WeaponSkin)) as Sprite2D
	var helmet_skin_sprite: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.HelmetSkin)) as Sprite2D
	var shield_skin_sprite: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.ShieldSkin)) as Sprite2D


	var helmet: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Helmet)) as Sprite2D
	var chestplate: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Chestplate)) as Sprite2D
	var legplates: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Legplates)) as Sprite2D


	var hair_sprite: Sprite2D = player_sprite.get_node_or_null("Hair") as Sprite2D
	var eyes_sprite: Sprite2D = player_sprite.get_node_or_null("Eyes") as Sprite2D
	var legs_sprite: Sprite2D = player_sprite.get_node_or_null("Legs") as Sprite2D
	var chest_sprite: Sprite2D = player_sprite.get_node_or_null("Chest") as Sprite2D
	var shield_sprite: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Shield)) as Sprite2D


	if skin_type in Resources._o4d5f6938 and skin_colour in Resources._o4d5f6938[skin_type]:
		player_sprite.texture = Resources._o3b24dc59(Resources._o4d5f6938, skin_type, skin_colour)

	else:
		player_sprite.texture = base_texture



	if transparent and not helmet_skin_sprite:

		if skin_type in Resources._o13860ab5 and skin_colour in Resources._o13860ab5[skin_type]:
			player_sprite.texture = Resources._o3b24dc59(Resources._o13860ab5, skin_type, skin_colour)

		else:
			player_sprite.texture = _o18660f52


	if shield_skin_sprite and shield_sprite:
		shield_sprite.visible = false


	if skin_sprite:

		if override_base:
			player_sprite.texture = skin_sprite.texture





		if helmet:
			helmet.visible = false


		if chestplate:
			chestplate.visible = false


		if legplates:
			legplates.visible = false


		if legs_sprite:
			legs_sprite.visible = false


		if chest_sprite:
			chest_sprite.visible = false

	else:

		if helmet_skin_sprite and helmet:
			helmet.visible = false
			helmet_skin_sprite.visible = true


		if legs_sprite:
			legs_sprite.visible = not legplates


		if chest_sprite:
			chest_sprite.visible = not chestplate





	if hair_sprite:

		if skin_sprite and not show_hair_skin:
			hair_sprite.visible = false

		elif helmet_skin_sprite:
			hair_sprite.visible = show_hair_helmet_skin

		elif skin_sprite:
			hair_sprite.visible = show_hair_skin

		elif helmet:
			hair_sprite.visible = show_hair_helmet

		else:
			hair_sprite.visible = true




	if eyes_sprite:
		eyes_sprite.visible = not transparent and not override_base


		if transparent and helmet_skin_sprite:
			eyes_sprite.visible = true


	if weapon_skin_sprite:
		var weapon: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Weapon)) as Sprite2D


		if weapon:
			weapon.visible = false


	var cape_sprite: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.Cape)) as Sprite2D
	var cape_skin_sprite: Sprite2D = player_sprite.get_node_or_null(str(Modules.Equipment.CapeSkin)) as Sprite2D


	if cape_skin_sprite:

		if cape_sprite:
			cape_sprite.visible = false







func _o2b5a44c7(percentage: int, equipment_element: Button, has_item: bool = true) -> void :
	var icon: TextureRect = equipment_element.get_node_or_null("Icon") as TextureRect
	var broken: bool = has_item and percentage == 0


	if icon:
		icon.material = _o0201fd37 if broken else null
		icon.modulate = EquipmentDisplay._o4209d053 if broken else Color.WHITE

	var durability_bar: TextureProgressBar = equipment_element.get_node_or_null("Durability")


	if not durability_bar:
		return

	durability_bar.visible = percentage > 0
	durability_bar.value = percentage


	if percentage <= 45:
		durability_bar.texture_progress = _oeb8a0573

	elif percentage <= 75:
		durability_bar.texture_progress = _o0aaed9e4

	elif percentage <= 100:
		durability_bar.texture_progress = _oe1f66c8f


func _o93e6121e(enchantments: Dictionary, equipment_element: Button) -> void :

	var enchantments_icons: Control = equipment_element.get_node_or_null("Enchantments")


	if not enchantments_icons:
		return


	for enchantment in enchantments_icons.get_children():
		enchantment.queue_free()


	if enchantments.size() > 0:
		for id in enchantments.keys():
			var enchantment: Dictionary = enchantments[id]


			var level: int = int(enchantment.get("level", 0))

			_o157185a4(int(id), level, enchantments_icons)


func _o157185a4(id: int, level: int, enchantments_icons: Control) -> void :

	if not EnchantData._o7b35eb6e(id):
		return Log.warning("Could not find enchantment with ID: " + str(id), "Profile")


	var enchant_element: SlotEnchantElement = _o4f8a6baf.instantiate()

	enchantments_icons.add_child(enchant_element)

	enchant_element.update(id, level)



func _o92e2db0d() -> void :
	for child in _o257ba7e5():
		update_slot_tooltip(child, "")




func update_slot_tooltip(equipment_element: Node, key: String, charges: int = 0, enchantments: Dictionary = {}) -> void :
	var tooltip: Tooltip = equipment_element.get_node_or_null("Tooltip") as Tooltip


	if not tooltip:
		return


	if key == "":
		return tooltip.set_text(_oecb0ec5d(equipment_element))


	var item_definition: Dictionary = Utils._o18db31c8(key)
	var label: String = item_definition.name if "name" in item_definition else ""


	var bait: String = Utils._oc8562a19(key, charges)


	if not bait.is_empty():
		label += "\n" + bait


	var untradeable: String = Utils._oeb14d728(key)


	if not untradeable.is_empty():
		label += "\n" + untradeable

	var enchantment_lines: Array[String] = EnchantData._ofc7649b2(enchantments, key)


	if not enchantment_lines.is_empty():
		label += "\n" + "\n".join(enchantment_lines)

	tooltip.set_text(label)






func _oecb0ec5d(equipment_element: Node) -> String:
	var type: int = Modules.Equipment.get(String(equipment_element.name), -1)


	if not _oce0c6a26.has(type):
		return ""

	return tr(_oce0c6a26[type]) + "\n" + tr("TOOLBELT_HINT")



func update_slot_count(equipment_element: Node, amount: String) -> void :
	var count: Label = equipment_element.get_node_or_null("Count") as Label


	if not count:
		return

	count.text = amount


func _o546a4071() -> void :
	var frame_index: int = 0
	var current_direction: String = _o8e034498[selected_direction]
	var flipped: bool = current_direction == "Left"


	if current_direction == "Down":
		frame_index = 0

	elif current_direction == "Right" or current_direction == "Left":
		frame_index = 4

	elif current_direction == "Up":
		frame_index = 8


	player_sprite.frame = frame_index
	player_sprite.flip_h = flipped

	for child in player_sprite.get_children():
		child.frame = frame_index
		child.flip_h = flipped


	PaperDoll._ob915665d(player_sprite, foreground, background, current_direction == "Up")


func _obb387b7b() -> void :
	attack_stats = Utils._o59605080()
	defense_stats = Utils._o59605080()
	bonuses = Utils._o1851f924()
	active_sets = []

	_o17f3ef87()


func _o17f3ef87() -> void :
	attack_stats_label.text = Utils._o0ec8d398(tr("ATTACK_STATS"), attack_stats)
	_o6ae7abc7.text = Utils._o0ec8d398(tr("DEFENSE_STATS"), defense_stats)
	_oe0a6f3d4.text = Utils._o51bbdcf8(bonuses)


	_o92bf3371()


	_o58010f6b(total_weight)

	_ocd4143b1()







func _ocd4143b1() -> void :
	for label in [attack_stats_label, _o6ae7abc7, _oe0a6f3d4, set_bonus_label]:


		label.get_parent().visible = not label.get_parsed_text().strip_edges().is_empty()


func _oa772af1c(sets: Array) -> void :
	active_sets = sets

	_o92bf3371()


	_ocd4143b1()


func _o92bf3371() -> void :

	if active_sets.is_empty():
		set_bonus_label.text = ""
		return

	var bonus_text: String = "[u]" + tr("SET_BONUS") + "[/u]"


	for set_key in active_sets:
		bonus_text += "\n" + Utils._o7ac35a1f(set_key).get("name", set_key)

	set_bonus_label.text = bonus_text



func refresh_sheet_labels() -> void :
	username_label.text = Modules.DISPLAY_NAME
	_ob3df2878.text = tr("TOTAL_WEIGHT") + ": " + str(total_weight) + " kg"
	_o73d6eebf.text = Utils._o601f60d6(StateHub.player.account_type, true)

	_o4e1b788d()


func _o4e1b788d() -> void :
	var rank: int = StateHub.player.rank


	if StateHub.player._o7cca90d3():
		membership_label.text = Utils._oa255453f(rank) + " until " + _o3e7fea95(StateHub.player.membership_expiration)

	else:
		membership_label.text = Utils._oa255453f(rank)




func _o3e7fea95(expiration_epoch: int) -> String:
	var date_time: Dictionary = Time.get_datetime_dict_from_unix_time(expiration_epoch)
	var time_format: String = str(date_time["hour"]) + ":" + ("0" + str(date_time["minute"]) if date_time["minute"] < 10 else str(date_time["minute"]))

	return "\n" + card._o5283490a(expiration_epoch) + " " + time_format


func _o6619b321() -> void :

	selected_direction = (selected_direction - 1) % _o8e034498.size()

	_o546a4071()


func _o899f3786() -> void :

	selected_direction = (selected_direction + 1) % _o8e034498.size()

	_o546a4071()


func _oe4f9250b(type: int) -> SkillElement:
	for child in _o9f5a4324.get_children():

		if child.type == type:
			return child

	return null


func ensure_skills_built() -> void :

	if _o61f76b6f:
		return

	_o61f76b6f = true

	create_skills()


func create_skills() -> void :
	for i in Modules._occbfc01c:

		if Utils._oae716bb4(i):
			continue

		var skill: SkillElement = skill_element.instantiate() as SkillElement

		_o9f5a4324.add_child(skill)


		skill.name = Modules._occbfc01c[i]
		skill.type = i


		skill._o388eb121.texture = Resources._o85e94027[i]






func _o8f7d8430(equipment: Array) -> Array[Dictionary]:
	var worn: Dictionary = {}
	var slots: Array[Dictionary] = []

	for slot in equipment:
		worn[int(slot.get("type", -1))] = slot

	for type in Modules.Equipment.values():
		var piece: Equipment = Equipment.new()

		piece.type = type as Modules.Equipment


		if worn.has(type):
			piece.equip(worn[type])

		slots.append(piece._of7e17d14())

		piece.free()

	return slots




func _oeaf9d9fa(slots: Array[Dictionary]) -> float:
	var weight: float = 0.0

	for slot in slots:
		weight += float(Utils._o18db31c8(str(slot.get("key", ""))).get("weight", 0.0))

	return weight
