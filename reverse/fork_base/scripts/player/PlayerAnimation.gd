class_name PlayerAnimation

extends CharacterAnimation




















@onready var equipments: Dictionary = {}




@onready var hair_sprite: Sprite2D = $"GFX/Decoupler/Base Sprite/Hair"
@onready var _o01fae911: Sprite2D = $"GFX/Decoupler/Mask Sprite/Hair"


@onready var eyes_sprite: Sprite2D = $"GFX/Decoupler/Base Sprite/Eyes"
@onready var _of34609b7: Sprite2D = $"GFX/Decoupler/Mask Sprite/Eyes"


@onready var legs_sprite: Sprite2D = $"GFX/Decoupler/Base Sprite/Legs"
@onready var _oec482b08: Sprite2D = $"GFX/Decoupler/Mask Sprite/Legs"


@onready var chest_sprite: Sprite2D = $"GFX/Decoupler/Base Sprite/Chest"
@onready var _ob16136e4: Sprite2D = $"GFX/Decoupler/Mask Sprite/Chest"





@onready var mount_back: Sprite2D = $"GFX/Decoupler/Mount Back"



@onready var mount_front: Sprite2D = $"GFX/Decoupler/Mount Front"





@onready var _o970b7b40: Marker2D = $"GFX/Decoupler/Cast Origin"






var pvp: bool = false



var base_texture: Texture2D = preload("res://images/sprites/player/bases/skin_2.png")
var _o18660f52: Texture2D = preload("res://images/sprites/player/bases_headless/skin_2.png")




var _ocda9dfd4: Sprite2D = Sprite2D.new()


var _o487a2c72: int = 1


var skin_type: int = 0
var skin_colour: int = 0
var hair_type: int = 0
var hair_colour: int = 0
var eyes_type: int = 0
var eyes_colour: int = 0
var chest_type: int = 0
var chest_colour: int = 0
var legs_type: int = 0


var last_sound_frame: int = -1




var base_children: Array[Node] = []
var mask_children: Array[Node] = []
var _od856d75d: bool = false



var cached_clip: String = ""
var _oe7f46e6f: bool = false
var _o905244f0: bool = false
var _o23556212: bool = false


var fishing_weapon_borrowed: bool = false



var held_tool: String = ""












const _o4ae7f053: Array = [0.0, -1.0, -1.0, 0.0]








const _o2133997e: Dictionary = {
	Orientation.Points.Down: Vector2(-8.0, 12.0), 
	Orientation.Points.Up: Vector2(15.0, -9.0), 
	Orientation.Points.Right: Vector2(17.0, -10.0), 
	Orientation.Points.Left: Vector2(-17.0, -10.0)
}


const _oa5f4cfa7: int = 9



const _o447bfea5: int = 2
const _oc4f80779: int = 3






signal equipment_updated


signal animation_sound






func _ready() -> void :
	animation = $"Base Animation"
	base_sprite = $"GFX/Decoupler/Base Sprite"





	mask_sprite = $"GFX/Decoupler/Mask Sprite"


	_o33fd6148 = false




	shadow_sprite = $"GFX/Decoupler/Shadow"


	OmniaCompat.set_override_snap_2d_transforms($"GFX")

	for type in Modules._o128a04ca:
		equipments[type] = Equipment.new()
		(equipments[type] as Equipment).type = type


	for child in base_sprite.get_children():

		if child.name in Modules.Equipment:
			var equipment_mask_sprite = child.duplicate()
			var equipment: Equipment = equipments[Modules.Equipment[child.name]] as Equipment

			equipment.sprite = child as Sprite2D;
			equipment.mask_sprite = equipment_mask_sprite

			mask_sprite.add_child(equipment_mask_sprite)



			var equipment_shadow_sprite: Sprite2D = child.duplicate() as Sprite2D

			equipment_shadow_sprite.name = child.name + " Shadow"
			equipment.shadow_sprite = equipment_shadow_sprite


	_o71c11452()

	_o4762ed41()

	character = get_parent()








func _o527ac7e0(aboard: bool) -> void :
	boarded = aboard



	base_sprite.z_index = 1 if aboard else 3
	mask_sprite.z_index = 4
	mount_back.z_index = _od1ac69f9 if aboard else _o447bfea5
	mount_front.z_index = _od1ac69f9 if aboard else _oc4f80779








func _o4762ed41() -> void :
	base_children = base_sprite.get_children()
	mask_children = []

	for child in base_children:
		mask_children.append(mask_sprite.get_node_or_null(String(child.name)))

	_od856d75d = mask_sprite.get_child_count() == base_children.size()





func _o46736850(child: Node, index: int) -> void :
	base_sprite.move_child(child, index)







func _o71c11452() -> void :
	shadow_caster._oc1956575(shadow_sprite, _oa70c008a)



	shadow_caster._ofa69f186()

	shadow_caster.add_layer(_ocda9dfd4, base_sprite)

	for equipment in equipments.values():
		if equipment.shadow_sprite != null and equipment.sprite != null:
			shadow_caster.add_layer(equipment.shadow_sprite, equipment.sprite, base_sprite)




	var hair_shadow: Sprite2D = hair_sprite.duplicate() as Sprite2D

	shadow_caster.add_layer(hair_shadow, hair_sprite, base_sprite)




	for mount_source in [mount_back, mount_front]:
		var mount_layer: Sprite2D = mount_source.duplicate() as Sprite2D

		shadow_caster.add_layer(mount_layer, mount_source)



func _o7af33ce0() -> void :



	disable_dynamic_shadow()

	base_sprite.texture = base_texture
	mask_sprite.texture = base_texture

	base_sprite.hframes = 4
	base_sprite.vframes = 12

	mask_sprite.hframes = 4
	mask_sprite.vframes = 12

	for equipment in equipments.values():
		equipment.set_visibility(true)

	animation.current_animation = "idle_down"

	set_orientation(Orientation.Points.Down)



func equip(type: int, data = {}) -> void :

	if not type in equipments:
		Log.debug("Could not equip with ID " + str(type) + " equipment does not exist.", "Animation")
		return


	if "key" in data and data.key == "":
		return unequip(type)

	data.type = type

	equipments[type].equip(data)

	update_equipment_appearance()


	if type == Modules.Equipment.Cape or type == Modules.Equipment.CapeSkin:
		update_cape()


func unequip(type: int, count = -1) -> void :

	if not type in equipments:
		Log.debug("Could not unequip with ID " + str(type) + " equipment does not exist.", "Animation")
		return

	equipments[type].unequip(count)

	update_equipment_appearance()


	if type == Modules.Equipment.Cape or type == Modules.Equipment.CapeSkin:
		update_cape()


func _o884ba5ff() -> void :
	for type in Modules.Equipment:
		unequip(Modules.Equipment[type])


func _o2b5a44c7(type: int, durability: float) -> void :

	if not type in equipments:
		return

	equipments[type].durability = durability





func _ob6d7ccbb(key: String) -> void :
	var weapon: Equipment = equipments[Modules.Equipment.Weapon] as Equipment

	held_tool = key


	if held_tool.is_empty():
		weapon.draw(weapon.key)

	update_equipment_appearance()


	_o91334d84()






func get_tool(skill: int) -> Equipment:
	var belt: int = Utils._o50d82569.get(skill, -1)


	if belt == -1:
		return null

	var weapon: Equipment = equipments[Modules.Equipment.Weapon] as Equipment


	if Utils._o67e8aa85(weapon.key) == belt:
		return weapon

	var tool: Equipment = equipments[belt] as Equipment


	return null if tool.is_empty() else tool








func _oc6fae2cd(field: String, default: Variant) -> Variant:
	var weapon_skin: Equipment = equipments[Modules.Equipment.WeaponSkin] as Equipment
	var key: String = (equipments[Modules.Equipment.Weapon] as Equipment).key


	if not held_tool.is_empty():
		key = held_tool
	elif not weapon_skin.is_empty() and weapon_skin.e_visible:
		key = weapon_skin.key


	if key.is_empty():
		return default

	return Utils._o18db31c8(key).get(field, default)


func _od8ff61f1() -> bool:
	return _oc6fae2cd("weaponType", "") == "bow"




func update_equipment_appearance() -> void :

	fishing_weapon_borrowed = false


	equipment_updated.emit()


	var skin: Equipment = equipments[Modules.Equipment.Skin] as Equipment
	var weapon_skin: Equipment = equipments[Modules.Equipment.WeaponSkin] as Equipment
	var cape_skin: Equipment = equipments[Modules.Equipment.CapeSkin] as Equipment
	var weapon: Equipment = equipments[Modules.Equipment.Weapon] as Equipment
	var helmet: Equipment = equipments[Modules.Equipment.Helmet] as Equipment
	var chestplate: Equipment = equipments[Modules.Equipment.Chestplate] as Equipment
	var legplates: Equipment = equipments[Modules.Equipment.Legplates] as Equipment
	var cape: Equipment = equipments[Modules.Equipment.Cape] as Equipment
	var shield: Equipment = equipments[Modules.Equipment.Shield] as Equipment
	var helmet_skin: Equipment = equipments[Modules.Equipment.HelmetSkin] as Equipment
	var shield_skin: Equipment = equipments[Modules.Equipment.ShieldSkin] as Equipment




	if Modules.GameSettings.hide_equipment and character.instance == Modules.INSTANCE:
		return show_base_appearance()


	var hide_cosmetics: bool = pvp or Modules._oa9bec664

	_o82457d79(skin, hide_cosmetics)
	_o91334d84()


	var has_skin = not skin.is_empty() and skin.e_visible and not hide_cosmetics
	var has_helmet_skin = not helmet_skin.is_empty() and not hide_cosmetics
	var has_weapon_skin = not weapon_skin.is_empty() and not hide_cosmetics
	var has_cape_skin = not cape_skin.is_empty() and not hide_cosmetics
	var has_shield_skin = not shield_skin.is_empty() and not hide_cosmetics


	helmet_skin.set_visibility(has_helmet_skin)
	weapon_skin.set_visibility(has_weapon_skin)
	cape_skin.set_visibility(has_cape_skin)
	shield_skin.set_visibility(has_shield_skin)


	helmet.set_visibility( not has_helmet_skin and not has_skin)
	chestplate.set_visibility( not has_skin)
	legplates.set_visibility( not has_skin)
	weapon.set_visibility( not has_weapon_skin)
	cape.set_visibility( not has_cape_skin)
	shield.set_visibility( not has_shield_skin)


	_o82457d79(skin, hide_cosmetics)
	cape_skin.set_visibility( not hide_cosmetics)


	if helmet.transparent and not helmet_skin.e_visible:
		if skin_type in Resources._o13860ab5 and skin_colour in Resources._o13860ab5[skin_type]:
			base_sprite.texture = Resources._o3b24dc59(Resources._o13860ab5, skin_type, skin_colour)
			mask_sprite.texture = Resources._o3b24dc59(Resources._o13860ab5, skin_type, skin_colour)






	if has_skin and not skin.show_hair:
		hair_sprite.visible = false
	elif has_helmet_skin:
		hair_sprite.visible = helmet_skin.show_hair
	elif has_skin:
		hair_sprite.visible = skin.show_hair
	elif not helmet.is_empty():
		hair_sprite.visible = helmet.show_hair
	else:
		hair_sprite.visible = true


	if not held_tool.is_empty():
		weapon.draw(held_tool)
		weapon.set_visibility(true)
		weapon_skin.set_visibility(false)


	if has_weapon_skin and weapon_skin._o08f5cdf9:
		shield.set_visibility(false)
		shield_skin.set_visibility(false)

	_o01fae911.visible = hair_sprite.visible

	chest_sprite.visible = chestplate.is_empty() and not has_skin
	_ob16136e4.visible = chestplate.is_empty() and not has_skin

	legs_sprite.visible = legplates.is_empty() and not has_skin
	_oec482b08.visible = legplates.is_empty() and not has_skin


	eyes_sprite.visible = not helmet.transparent and not skin.override_base
	_of34609b7.visible = not helmet.transparent and not skin.override_base


	if helmet.transparent and not helmet_skin.is_empty():
		eyes_sprite.visible = true
		_of34609b7.visible = true


	_oa0d3189d()


func _oa0d3189d() -> void :
	var mount: Equipment = equipments[Modules.Equipment.Mount] as Equipment


	mount_back.visible = mount._o911ab359()
	mount_front.visible = mount._o911ab359()


	if not mount._o911ab359():
		update_mount_offset_x(0)
		_o90553e51(0)

		_o59e917d8()
		return


	if mount.layered:
		mount_back.texture = Utils._oe7274a75(Modules.Equipment.Mount, mount.key + "_back")
		mount_front.texture = Utils._oe7274a75(Modules.Equipment.Mount, mount.key + "_front")
	else:
		mount_back.texture = Utils._oe7274a75(Modules.Equipment.Mount, mount.key)
		mount_front.texture = null

	_o487a2c72 = mount_back.hframes * mount_back.vframes


	update_mount_offset_x(mount.offset_x)
	_o90553e51(mount.offset_y)

	_o59e917d8()


func _o752eeb3b(state: bool) -> void :
	var mount: Equipment = equipments[Modules.Equipment.Mount] as Equipment

	mount.mounted = state

	_oa0d3189d()


func update_mount_offset_x(offset_x: int = 0) -> void :
	mount_back.position.x = offset_x
	mount_front.position.x = offset_x

	base_sprite.position.x = offset_x
	mask_sprite.position.x = offset_x


func _o90553e51(offset_y: int = 0) -> void :
	var base_offset_y: int = -8


	base_sprite.position.y = base_offset_y + offset_y - _ob4b9fb6a
	mask_sprite.position.y = base_offset_y + offset_y - _ob4b9fb6a

	base_sprite.offset.y = base_offset_y
	mask_sprite.offset.y = base_offset_y



func _o82457d79(skin: Equipment, hide_cosmetics: bool) -> void :

	if not skin.override_base or hide_cosmetics or skin.key == "":

		update_skin_texture()

		skin.set_visibility( not hide_cosmetics)
		return


	base_sprite.texture = skin.sprite.texture
	mask_sprite.texture = skin.sprite.texture

	skin.set_visibility( not hide_cosmetics)


func update_skin_texture() -> void :


	if skin_type in Resources._o4d5f6938 and skin_colour in Resources._o4d5f6938[skin_type]:
		base_sprite.texture = Resources._o3b24dc59(Resources._o4d5f6938, skin_type, skin_colour)
		mask_sprite.texture = Resources._o3b24dc59(Resources._o4d5f6938, skin_type, skin_colour)
	else:
		base_sprite.texture = base_texture
		mask_sprite.texture = base_texture


func update_appearance(info: Dictionary) -> void :
	if "skin_type" in info and "skin_colour" in info:
		skin_type = int(info.skin_type)
		skin_colour = int(info.skin_colour)

		update_equipment_appearance()


	if "hair_type" in info and "hair_colour" in info:
		hair_type = int(info.hair_type)
		hair_colour = int(info.hair_colour)


		if hair_type in Resources._o50284d46 and hair_colour in Resources._o50284d46[hair_type]:
			hair_sprite.texture = Resources._o3b24dc59(Resources._o50284d46, hair_type, hair_colour)
			_o01fae911.texture = hair_sprite.texture


	if "eyes_type" in info:
		eyes_type = int(info.eyes_type)
		eyes_colour = int(info.eyes_colour)


		if eyes_type in Resources._offdc30a4 and eyes_colour in Resources._offdc30a4[eyes_type]:
			eyes_sprite.texture = Resources._o3b24dc59(Resources._offdc30a4, eyes_type, eyes_colour)
			_of34609b7.texture = eyes_sprite.texture


	if "chest_type" in info:
		chest_type = int(info.chest_type)
		chest_colour = int(info.chest_colour)


		if chest_type in Resources._o761a1d5f and chest_colour in Resources._o761a1d5f[chest_type]:
			chest_sprite.texture = Resources._o3b24dc59(Resources._o761a1d5f, chest_type, chest_colour)
			_ob16136e4.texture = chest_sprite.texture


	if "legs_type" in info:
		var legs: int = int(info.legs_type)

		legs_type = legs

		if legs in Resources._o5aa8c843:
			legs_sprite.texture = Resources._o3b24dc59(Resources._o5aa8c843, legs)
			_oec482b08.texture = legs_sprite.texture


	if Modules.GameSettings.hide_equipment and character.instance == Modules.INSTANCE:
		show_base_appearance()


func hide_all_equipments() -> void :

	update_skin_texture()

	for equipment in equipments.values():
		equipment.set_visibility(false)




func _o76b0e78d(state: bool) -> void :
	if state:
		update_equipment_appearance()

		return

	show_base_appearance()






func show_base_appearance() -> void :
	hide_all_equipments()

	hair_sprite.visible = true
	_o01fae911.visible = true

	eyes_sprite.visible = true
	_of34609b7.visible = true

	chest_sprite.visible = true
	_ob16136e4.visible = true

	legs_sprite.visible = true
	_oec482b08.visible = true



	_oa0d3189d()


func _oa5a863da(new_attack_style: int) -> void :
	var weapon: Equipment = equipments[Modules.Equipment.Weapon] as Equipment

	weapon.attack_style = new_attack_style as Modules.AttackStyle


func _o494a2d21() -> void :
	hide_all_equipments()
	super._o494a2d21()


func set_orientation(new_orientation: Orientation.Points) -> void :

	var changed: bool = orientation != new_orientation

	super.set_orientation(new_orientation)





	if changed:
		last_sound_frame = base_sprite.frame

	update_cape()
	_o91334d84()
	_o59e917d8()


func _o91334d84() -> void :
	move_weapon(3 if orientation == Orientation.Points.Up else -1)


func update_cape() -> void :

	var index = 0
	var skin_index = base_sprite.get_node("Skin").get_index()


	if is_foreground():
		index = 8 if skin_index == 7 else 9


	if is_background():
		return _o89568a43(0)



	_o89568a43(-1 if orientation == Orientation.Points.Up else index + 1)


func _o59e917d8() -> void :
	var mount: Equipment = equipments[Modules.Equipment.Mount] as Equipment


	if mount.offset_x == 0:
		return


	if orientation == Orientation.Points.Up or orientation == Orientation.Points.Down:
		update_mount_offset_x(0)
	elif orientation == Orientation.Points.Right:
		update_mount_offset_x( - mount.offset_x)
	else:
		update_mount_offset_x(mount.offset_x)


func move_weapon(index: int) -> void :


	if _oc6fae2cd("overrideZ", false):
		index = -1 if orientation == Orientation.Points.Up else 5

	var weapon_element = base_sprite.get_node("Weapon")
	var weapon_skin_element = base_sprite.get_node("WeaponSkin")

	_o46736850(weapon_element, index)
	_o46736850(weapon_skin_element, index)



func _o89568a43(index: int) -> void :
	var cape_element = base_sprite.get_node("Cape")
	var cape_skin_element = base_sprite.get_node("CapeSkin")

	_o46736850(cape_element, index)
	_o46736850(cape_skin_element, index)


func is_foreground() -> bool:
	var cape = equipments[Modules.Equipment.Cape] as Equipment
	var cape_skin = equipments[Modules.Equipment.CapeSkin] as Equipment


	if cape_skin.is_empty():
		return cape.foreground


	return cape_skin.foreground


func is_background() -> bool:
	var cape = equipments[Modules.Equipment.Cape] as Equipment
	var cape_skin = equipments[Modules.Equipment.CapeSkin] as Equipment


	if cape_skin.is_empty():
		return cape.background


	return cape_skin.background


func _o6c0a056d(flash_material: ShaderMaterial) -> void :
	super._o6c0a056d(flash_material)

	for child in base_sprite.get_children():
		if child is Sprite2D and child.visible:
			child.use_parent_material = true


func _of868ff44() -> void :
	for child in base_sprite.get_children():
		if child is Sprite2D:
			child.use_parent_material = false

	super._of868ff44()











func _o7119b390() -> Vector2:
	var weapon_element: Sprite2D = base_sprite.get_node_or_null("Weapon") as Sprite2D

	if weapon_element == null or weapon_element.texture == null:
		return global_position

	var offset: Vector2 = _o2133997e.get(orientation, _o2133997e[Orientation.Points.Down])

	offset.y += _o106f1ba2()

	return weapon_element.global_position + offset * weapon_element.global_scale




func get_cast_origin_position() -> Vector2:
	return _o970b7b40.global_position + Vector2(0.0, _o106f1ba2()) * _o970b7b40.global_scale







func _o106f1ba2() -> float:
	var column: int = base_sprite.frame % maxi(base_sprite.hframes, 1)

	return _o4ae7f053[column] if column < _o4ae7f053.size() else 0.0



func _process(_delta: float) -> void :

	var current_clip: String = animation.current_animation

	if current_clip != cached_clip:
		cached_clip = current_clip
		_oe7f46e6f = current_clip.begins_with("walk_")
		_o905244f0 = current_clip.begins_with("idle")
		_o23556212 = current_clip.begins_with("attack")


	if last_sound_frame != base_sprite.frame and _oe7f46e6f:
		if base_sprite.frame % 4 == 1 or base_sprite.frame % 4 == 3:
			animation_sound.emit()

			last_sound_frame = base_sprite.frame

	base_sprite.flip_h = orientation == Orientation.Points.Left


	mask_sprite.frame = base_sprite.frame
	mask_sprite.flip_h = base_sprite.flip_h


	if mount_back.visible:
		mount_back.frame = base_sprite.frame % _o487a2c72
		mount_back.flip_h = base_sprite.flip_h

		if mount_front.texture:
			mount_front.frame = base_sprite.frame % _o487a2c72
			mount_front.flip_h = base_sprite.flip_h



	if shadow_caster.active:
		shadow_caster.sync()


	var fishing: bool = character.fishing
	var fishing_hold: bool = fishing and _o905244f0
	var fishing_weapon_frame: int = base_sprite.frame + _oa5f4cfa7 * base_sprite.hframes if fishing_hold else 0






	var holds_rod: bool = fishing or character._o078f9cec or (fishing_weapon_borrowed and _o23556212)

	if holds_rod != fishing_weapon_borrowed:
		fishing_weapon_borrowed = holds_rod

		if holds_rod:
			(equipments[Modules.Equipment.Weapon] as Equipment).set_visibility(true)
			(equipments[Modules.Equipment.WeaponSkin] as Equipment).set_visibility(false)
		else:
			update_equipment_appearance()







	var base_frame: int = base_sprite.frame
	var base_flip: bool = base_sprite.flip_h

	for index in base_children.size():
		var child: Sprite2D = base_children[index]



		if fishing_hold and child.name == "Weapon":
			child.frame = fishing_weapon_frame
		else:
			child.frame = base_frame

		child.flip_h = base_flip


		if _od856d75d:
			var mask_sprite_child: Sprite2D = mask_children[index]

			if mask_sprite_child == null:
				continue

			mask_sprite_child.frame = child.frame
			mask_sprite_child.flip_h = base_flip
