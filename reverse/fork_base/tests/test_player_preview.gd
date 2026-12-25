extends GutTest


























var preview: PlayerPreview


var saved_hide_equipment: bool = false






const _o303cc11d: PackedScene = preload("res://resources/player_preview.tscn")


const _od3ba14e0: PackedScene = preload("res://resources/player_avatar.tscn")


const _ofa33b5ba: PackedScene = preload("res://scenes/entities/character.tscn")


const _od46bbef3: PackedScene = preload("res://scenes/entities/player_animation.tscn")


const APPEARANCE: Dictionary = {
	"skin_type": 0, 
	"skin_colour": 0, 
	"hair_type": 0, 
	"hair_colour": 0, 
	"eyes_type": 0, 
	"eyes_colour": 0, 
	"chest_type": 0, 
	"chest_colour": 0, 
	"legs_type": 0
}


const _ofe91e026: Vector2 = Vector2(82, 82)


const _oa6aee987: int = 12







func before_all() -> void :

	saved_hide_equipment = Modules.GameSettings.hide_equipment
	Modules.GameSettings.hide_equipment = false

func after_all() -> void :
	Modules.GameSettings.hide_equipment = saved_hide_equipment

func _o7594f807() -> void :
	preview = _o303cc11d.instantiate() as PlayerPreview


	add_child_autofree(preview)










func _ode9b312b(pieces: Dictionary) -> PlayerAnimation:
	var character: Character = _ofa33b5ba.instantiate() as Character
	var rig: PlayerAnimation = _od46bbef3.instantiate() as PlayerAnimation


	for stock in [rig.shadow_sprite, rig.base_sprite, rig.mask_sprite]:
		autofree(stock)


	character.instance = "rig"
	character.add_child(rig)
	add_child_autofree(character)


	character.get_node("Animation").set_process(false)
	rig.set_process(false)

	for equipment in rig.equipments.values():
		autofree(equipment)

	for layer in rig.shadow_caster.layers:
		autofree(layer)

	rig._o884ba5ff()

	for type in Modules.Equipment.size():

		if not type in pieces:
			continue


		rig.equip(type, {"key": pieces[type], "mounted": type == Modules.Equipment.Mount})

	rig.update_appearance(APPEARANCE.duplicate())


	rig.set_orientation(Orientation.Points.Down)
	rig.set_orientation(Orientation.Points.Down)

	return rig





func get_slots(rig: PlayerAnimation) -> Array[Dictionary]:
	var slots: Array[Dictionary] = []

	for type in rig.equipments:
		slots.append((rig.equipments[type] as Equipment)._of7e17d14())

	return slots





func _odd42e7a7(sprite: Sprite2D) -> Array[String]:
	var names: Array[String] = []

	for child in sprite.get_children():
		names.append(String(child.name))

	return names






func _of2e5432f(rig: PlayerAnimation, label: String) -> void :
	assert_eq(preview.base_sprite.texture, rig.base_sprite.texture, label + ": the body is the same sheet")
	assert_eq(preview.base_sprite.position, rig.base_sprite.position, label + ": the body sits at the same height")

	for layer_name in ["Eyes", "Hair", "Legs", "Chest"]:
		var shown: bool = rig.base_sprite.get_node(layer_name).visible

		assert_eq(preview.base_sprite.get_node(layer_name).visible, shown, label + ": " + layer_name + " matches the rig")

	for type in preview.layers:
		var equipment: Equipment = rig.equipments[type] as Equipment
		var layer: Sprite2D = preview.layers[type] as Sprite2D
		var slot: String = Modules._o128a04ca[type]


		if equipment.is_empty():
			assert_null(layer.texture, label + ": the empty " + slot + " slot draws nothing")
			continue

		assert_eq(layer.texture, equipment.sprite.texture, label + ": " + slot + " wears the same art")
		assert_eq(layer.visible, equipment.sprite.visible, label + ": " + slot + " is covered as on the rig")

	assert_eq(_odd42e7a7(preview.base_sprite), _odd42e7a7(rig.base_sprite), label + ": the layers stack as on the rig")
	assert_eq(preview.mount_back.visible, rig.mount_back.visible, label + ": the mount shows as on the rig")


	if rig.mount_back.visible:
		assert_eq(preview.mount_back.texture, rig.mount_back.texture, label + ": the back half is the same art")
		assert_eq(preview.mount_front.texture, rig.mount_front.texture, label + ": the front half is the same art")





func _oab45dab6() -> void :
	var pieces: Dictionary = {
		Modules.Equipment.Helmet: "hellkeeperhelm", 
		Modules.Equipment.Chestplate: "copperchestplate", 
		Modules.Equipment.Legplates: "copperlegplates", 
		Modules.Equipment.Boots: "bronzeboots", 
		Modules.Equipment.Weapon: "scimitar", 
		Modules.Equipment.Shield: "bronzeshield", 
		Modules.Equipment.Cape: "quiverleather", 
		Modules.Equipment.Ring: "ringironantique", 
		Modules.Equipment.Pendant: "necklacestringberyl", 
		Modules.Equipment.Arrows: "arrowcopper"
	}

	preview._o5bc477ad(APPEARANCE, get_slots(_ode9b312b(pieces)))

	for type in pieces:
		var layer: Sprite2D = preview.layers.get(type) as Sprite2D
		var slot: String = Modules._o128a04ca[type]


		if layer == null:
			assert_false(type in preview.worn, slot + " has no layer, so it is not counted as drawn")
			continue

		assert_eq(layer.texture, Utils._oe7274a75(type, pieces[type]), slot + " wears its own art")
		assert_true(layer.visible, slot + " is on show, since nothing worn covers it")

	assert_eq(preview.worn.size(), 7, "the seven drawn pieces are the ones counted as worn")
	assert_false(preview.chest_sprite.visible, "the chestplate covers the shirt")
	assert_false(preview.legs_sprite.visible, "the legplates cover the trousers")
	assert_false(preview.hair_sprite.visible, "a helmet that says nothing about hair hides it")
	assert_true(preview.eyes_sprite.visible, "a closed helmet leaves the face alone")
	assert_true(preview.base_sprite.visible, "the body carries it all")


func _o6aee61e1() -> void :
	var loadouts: Dictionary = {
		"armour": {
			Modules.Equipment.Helmet: "hellkeeperhelm", 
			Modules.Equipment.Chestplate: "copperchestplate", 
			Modules.Equipment.Legplates: "copperlegplates", 
			Modules.Equipment.Boots: "bronzeboots", 
			Modules.Equipment.Weapon: "scimitar", 
			Modules.Equipment.Shield: "bronzeshield", 
			Modules.Equipment.Cape: "quiverleather"
		}, 
		"outfit over armour with a cosmetic hat": {
			Modules.Equipment.Skin: "deathskin", 
			Modules.Equipment.Helmet: "hellkeeperhelm", 
			Modules.Equipment.HelmetSkin: "toyhat", 
			Modules.Equipment.Chestplate: "copperchestplate", 
			Modules.Equipment.Legplates: "copperlegplates"
		}, 
		"outfit that keeps the hair": {
			Modules.Equipment.Skin: "rosepetaldress"
		}, 
		"whole-body outfit": {
			Modules.Equipment.Skin: "theshadeskin", 
			Modules.Equipment.Helmet: "hellkeeperhelm"
		}, 
		"transparent helmet": {
			Modules.Equipment.Helmet: "flamehelmet"
		}, 
		"transparent helmet under a cosmetic hat": {
			Modules.Equipment.Helmet: "flamehelmet", 
			Modules.Equipment.HelmetSkin: "jesterhat"
		}, 
		"archer cosmetic": {
			Modules.Equipment.Weapon: "scimitar", 
			Modules.Equipment.WeaponSkin: "spartanbow", 
			Modules.Equipment.Shield: "bronzeshield", 
			Modules.Equipment.ShieldSkin: "heartshield"
		}, 
		"foreground cape cosmetic over an outfit": {
			Modules.Equipment.Cape: "quiverleather", 
			Modules.Equipment.CapeSkin: "santacape", 
			Modules.Equipment.Skin: "deathskin"
		}, 
		"foreground cape": {
			Modules.Equipment.Cape: "royalcape"
		}, 
		"foreground cape under a cosmetic hat": {
			Modules.Equipment.Cape: "royalcape", 
			Modules.Equipment.HelmetSkin: "toyhat"
		}, 
		"reversed weapon": {
			Modules.Equipment.Weapon: "bronzegreatsword"
		}, 
		"reversed weapon under a plain cosmetic": {
			Modules.Equipment.Weapon: "bronzegreatsword", 
			Modules.Equipment.WeaponSkin: "dragonskull"
		}, 
		"mount": {
			Modules.Equipment.Mount: "horse", 
			Modules.Equipment.HelmetSkin: "voiddragoneyes"
		}, 
		"single-sheet mount": {
			Modules.Equipment.Mount: "sled"
		}
	}

	for label in loadouts:
		var rig: PlayerAnimation = _ode9b312b(loadouts[label])

		preview._o5bc477ad(APPEARANCE, get_slots(rig))

		_of2e5432f(rig, label)



func _od21d48c3() -> void :
	preview._o5bc477ad(APPEARANCE, get_slots(_ode9b312b({
		Modules.Equipment.Helmet: "flamehelmet", 
		Modules.Equipment.Chestplate: "copperchestplate", 
		Modules.Equipment.Legplates: "copperlegplates"
	})))

	preview._o5bc477ad(APPEARANCE, get_slots(_ode9b312b({
		Modules.Equipment.Boots: "bronzeboots"
	})))

	assert_null(preview.layers[Modules.Equipment.Helmet].texture, "the emptied helmet slot draws nothing")
	assert_null(preview.layers[Modules.Equipment.Chestplate].texture, "the emptied chestplate slot draws nothing")
	assert_null(preview.layers[Modules.Equipment.Legplates].texture, "the emptied legplates slot draws nothing")
	assert_true(preview.chest_sprite.visible, "the shirt shows where the chestplate was")
	assert_true(preview.legs_sprite.visible, "the trousers show where the legplates were")
	assert_true(preview.hair_sprite.visible, "the hair shows with nothing on the head")
	assert_true(preview.eyes_sprite.visible, "the eyes the transparent helmet took are back")
	assert_eq(preview.base_sprite.texture, preview._o9653607b(), "the head the transparent helmet took is back")


func _o674169c4() -> void :
	preview._o5bc477ad(APPEARANCE, get_slots(_ode9b312b({})))

	for type in preview.layers:
		assert_null(preview.layers[type].texture, Modules._o128a04ca[type] + " draws nothing")

	assert_true(preview.worn.is_empty(), "nothing is counted as worn")
	assert_true(preview.base_sprite.visible, "the body is on show")
	assert_eq(preview.base_sprite.texture, preview._o9653607b(), "the body is the look")
	assert_false(preview.mount_back.visible, "no mount shows without one")



func _oe4673c96() -> void :
	var lift: float = Utils._o18db31c8("horse").get("offsetY", 0)

	preview._o5bc477ad(APPEARANCE, get_slots(_ode9b312b({
		Modules.Equipment.Mount: "horse", 
		Modules.Equipment.Helmet: "hellkeeperhelm"
	})))

	assert_true(preview.mount_back.visible, "the back half is on show")
	assert_true(preview.mount_front.visible, "the front half is on show")
	assert_eq(preview.mount_back.texture, Utils._oe7274a75(Modules.Equipment.Mount, "horse_back"), "the back half is the horse")
	assert_eq(preview.mount_front.texture, Utils._oe7274a75(Modules.Equipment.Mount, "horse_front"), "the front half is the horse")
	assert_true(preview.base_sprite.visible, "the rider stays on the mount")
	assert_true(preview.layers[Modules.Equipment.Helmet].visible, "the rider keeps its gear on")
	assert_ne(lift, 0.0, "the horse is a mount that lifts its rider")
	assert_eq(preview.base_sprite.position.y, preview._o90b835dc.y + lift, "the rider sits in the saddle")
	assert_lt(preview.mount_back.get_index(), preview.base_sprite.get_index(), "the back half draws behind the rider")
	assert_gt(preview.mount_front.get_index(), preview.base_sprite.get_index(), "the front half draws over the rider")




func _o9a2985ee() -> void :
	preview._o5bc477ad(APPEARANCE, get_slots(_ode9b312b({Modules.Equipment.Chestplate: "copperchestplate"})))
	preview.preview_item("horse")

	assert_true(preview.loadout.is_empty(), "a single pick drops the character")
	assert_null(preview.layers[Modules.Equipment.Chestplate].texture, "nothing of the character stays under the pick")
	assert_true(preview.mount_back.visible, "the mount is on show")
	assert_false(preview.base_sprite.visible, "the store shows the animal it sells, without a rider")


func _o22df1d10() -> void :
	preview.preview_item("flamehelmet")

	var headless: Texture2D = Resources._o3b24dc59(Resources._o13860ab5, 0, 0)

	assert_eq(preview.layers[Modules.Equipment.Helmet].texture, Utils._oe7274a75(Modules.Equipment.Helmet, "flamehelmet"), "the helmet is on")
	assert_false(preview.eyes_sprite.visible, "the transparent helmet takes the eyes")
	assert_eq(preview.base_sprite.texture, headless, "the transparent helmet takes the head")


func _oe37b10b1() -> void :
	await wait_process_frames(2)

	preview._o5bc477ad(APPEARANCE, get_slots(_ode9b312b({
		Modules.Equipment.Mount: "chariot", 
		Modules.Equipment.HelmetSkin: "voiddragoneyes"
	})))

	var zoom: float = preview.gfx.scale.x
	var sprite_centre: Vector2 = preview._oc3321669.position + preview._o90b835dc + preview.base_sprite.offset

	assert_false(preview.fit_artwork, "the store does not fit its art")
	assert_eq(preview.gfx.position, (preview.stage.size / 2.0 - sprite_centre * zoom).floor(), "the body stays on the ground line")


func _o22a613f2() -> void :
	preview.preview_item("nightcap_lilac")

	assert_true(preview._o081ba374.visible, "the cap is on show")
	assert_not_null(preview._o081ba374.texture, "the cap has its strip")
	assert_false(preview.hair_sprite.visible, "the hair is under the cap")

	for step in PlayerPreview._o6c551ed1.size():
		var facing: String = Orientation.get_suffix(preview._o3ff5c169())
		var frame_size: Vector2 = preview.base_sprite.texture.get_size() / Vector2(preview.base_sprite.hframes, preview.base_sprite.vframes)
		var frame_corner: Vector2 = preview.base_sprite.position + preview.base_sprite.offset - frame_size / 2.0
		var head: Vector2i = preview._ob483a518(preview.base_sprite.frame)
		var head_centre: float = head.x + _oa6aee987 / 2.0
		var cap_centre: float = preview._o081ba374.position.x + preview._o081ba374.texture.get_height() / 2.0


		if preview.base_sprite.flip_h:
			head_centre = frame_size.x - head_centre

		assert_between(head.y, 8, 14, facing + ": the head top is read from the art")
		assert_eq(preview._o081ba374.position.y + PlayerPreview._obe90de3b.y, frame_corner.y + head.y, facing + ": the cap sits on the head top")
		assert_almost_eq(cap_centre, frame_corner.x + head_centre, 1.0, facing + ": the cap is centred on the head")
		assert_eq(preview._o081ba374.flip_h, preview._o3ff5c169() == Orientation.Points.Left, facing + ": the cap turns with the body")

		preview.turn(1)

	preview._o11688f87()

	assert_false(preview._o081ba374.visible, "the cap comes off with the pick")
	assert_true(preview.hair_sprite.visible, "and the hair is back")




func _ocd582868() -> void :
	var avatar: PlayerPreview = _od3ba14e0.instantiate() as PlayerPreview

	add_child_autofree(avatar)

	await wait_process_frames(2)

	assert_false(avatar.get_node("Container/Controls").visible, "the rotate and walk row is hidden")
	assert_eq(avatar.custom_minimum_size, Vector2(88, 88), "the avatar asks for no more than its slot")
	assert_eq(avatar.stage.size, _ofe91e026, "the stage takes the whole slot inside the frame")
	assert_eq(avatar.gfx.scale, Vector2.ONE, "the character is drawn at its own size")
	assert_true(avatar.fit_artwork, "the avatar fits its art")


func _ob61f0751() -> void :
	var avatar: PlayerPreview = _od3ba14e0.instantiate() as PlayerPreview
	var slots: Array[Dictionary] = get_slots(_ode9b312b({
		Modules.Equipment.Helmet: "hellkeeperhelm", 
		Modules.Equipment.Mount: "horse"
	}))

	avatar._o5bc477ad(APPEARANCE, slots)

	add_child_autofree(avatar)

	assert_eq(avatar.layers[Modules.Equipment.Helmet].texture, Utils._oe7274a75(Modules.Equipment.Helmet, "hellkeeperhelm"), "the helmet is on")
	assert_true(avatar.mount_back.visible, "the mount is under the rider")
	assert_true(avatar.base_sprite.visible, "the rider is on it")



func _o80281f52() -> void :
	var avatar: PlayerPreview = _od3ba14e0.instantiate() as PlayerPreview

	add_child_autofree(avatar)

	await wait_process_frames(2)

	for mount in ["horse", "chariot"]:
		avatar._o5bc477ad(APPEARANCE, get_slots(_ode9b312b({
			Modules.Equipment.Mount: mount, 
			Modules.Equipment.HelmetSkin: "voiddragoneyes", 
			Modules.Equipment.Weapon: "scimitar"
		})))

		var drawn: Rect2 = avatar._od662ac58()
		var start: Vector2 = avatar.gfx.position + drawn.position * avatar.gfx.scale
		var end: Vector2 = start + drawn.size * avatar.gfx.scale

		assert_true(drawn.has_area(), mount + ": the art is measured")
		assert_gte(start.x, 0.0, mount + ": nothing is cut off on the left")
		assert_gte(start.y, 0.0, mount + ": the hat is not cut off at the top")
		assert_lte(end.x, avatar.stage.size.x, mount + ": nothing is cut off on the right")
		assert_lte(end.y, avatar.stage.size.y, mount + ": the mount is not cut off at the bottom")
		assert_almost_eq(start.y, avatar.stage.size.y - end.y, 1.0, mount + ": the margins above and below match")
