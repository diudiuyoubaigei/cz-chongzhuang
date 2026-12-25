extends GutTest









var gui: GUI






const APPEARANCE: Dictionary = {
	"skin_type": 0, "skin_colour": 5, "hair_type": 18, "hair_colour": 2, "eyes_type": 9, "eyes_colour": 6, 
	"chest_type": 7, "chest_colour": 9, "legs_type": 9
}


const GEAR: Dictionary = {
	Enums.Equipment.Chestplate: "copperchestplate", 
	Enums.Equipment.Weapon: "coppersword", 
	Enums.Equipment.Shield: "woodenshield", 
	Enums.Equipment.Legplates: "leatherleggings", 
	Enums.Equipment.Cape: "royalcape"
}







func _o8f0eab90() -> void :
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	var page: ProfileEquipment = gui.profile.equipment_page
	var slots: Array[Dictionary] = get_slots()
	var portrait: Sprite2D = Sprite2D.new()

	portrait.hframes = page.player_sprite.hframes
	portrait.vframes = page.player_sprite.vframes

	add_child_autofree(portrait)

	page.update(slots, APPEARANCE)
	PaperDoll.build(portrait, slots, APPEARANCE)

	assert_eq(page.player_sprite.texture, portrait.texture, "the same base")
	assert_eq(describe(page.player_sprite), describe(portrait), "the same layers")
	assert_eq(page.player_sprite.get_child_count(), 9, "four appearance parts and five pieces")


func get_slots() -> Array[Dictionary]:
	var slots: Array[Dictionary] = []

	for type in GEAR:
		slots.append({
			"type": type, "key": GEAR[type], "count": 1, "durability": -1, "enchantments": {}, 
			"path_type": Utils._o143660f5(type), "transparent": false, "show_hair": false, "override_base": false, 
			"foreground": Utils._o18db31c8(GEAR[type]).get("foreground", false), "background": false, 
			"attack_stats": Utils._o59605080(), "defense_stats": Utils._o59605080(), 
			"bonuses": Utils._o1851f924()
		})

	return slots




func describe(doll: Sprite2D) -> Array:
	var layers: Array = []

	for layer in doll.get_children():
		layers.append([layer.name, (layer as Sprite2D).texture, (layer as Sprite2D).visible])

	return layers
