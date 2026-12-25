extends GutTest









const APPEARANCE: Dictionary = {
	"skin_type": 0, "skin_colour": 5, "hair_type": 18, "hair_colour": 2, "eyes_type": 9, "eyes_colour": 6, 
	"chest_type": 7, "chest_colour": 9, "legs_type": 9
}


const _o6ee259e1: String = "royalcape"
const _obae05f01: String = "copperchestplate"
const _o9d3739ab: String = "leatherleggings"
const _o39d6c0e3: String = "oldmanskin"
const _of6906296: String = "coppersword"
const _o48b089ab: String = "woodenshield"


const _od46bbef3: String = "res://scenes/entities/player_animation.tscn"
const _o7dd86d36: String = "GFX/Decoupler/Base Sprite"






func _o9a50e27d() -> void :
	var portrait: Sprite2D = _o59b73946([
		_o88f5aacd(Enums.Equipment.Chestplate, _obae05f01), _o88f5aacd(Enums.Equipment.Legplates, _o9d3739ab), 
		_o88f5aacd(Enums.Equipment.Cape, _o6ee259e1, true)
	])

	assert_eq(_o3fbdbc8d(portrait), str(Enums.Equipment.Cape), "the cape is drawn last")

	for layer in ["Chest", "Legs", Enums.Equipment.Chestplate, Enums.Equipment.Legplates]:
		assert_gt(_oe44b07db(portrait, Enums.Equipment.Cape), _oe44b07db(portrait, layer), "over %s" % layer)


func _o613c7e1d() -> void :
	var portrait: Sprite2D = _o59b73946([
		_o88f5aacd(Enums.Equipment.Chestplate, _obae05f01), _o88f5aacd(Enums.Equipment.Skin, _o39d6c0e3), 
		_o88f5aacd(Enums.Equipment.Legplates, _o9d3739ab), _o88f5aacd(Enums.Equipment.Cape, _o6ee259e1, true)
	])

	for layer in ["Chest", "Legs", Enums.Equipment.Skin, Enums.Equipment.Legplates]:
		assert_gt(_oe44b07db(portrait, Enums.Equipment.Cape), _oe44b07db(portrait, layer), "over %s" % layer)


func _oaa22bfb0() -> void :
	var portrait: Sprite2D = _o59b73946([
		_o88f5aacd(Enums.Equipment.Chestplate, _obae05f01), _o88f5aacd(Enums.Equipment.Cape, _o6ee259e1)
	])

	assert_eq(_oe44b07db(portrait, Enums.Equipment.Cape), 0, "behind the body")

	PaperDoll._ob915665d(portrait, false, false, true)

	assert_eq(_o3fbdbc8d(portrait), str(Enums.Equipment.Cape), "over the back")

	PaperDoll._ob915665d(portrait, true, true, true)

	assert_eq(_oe44b07db(portrait, Enums.Equipment.Cape), 0, "a background cape stays under, facing away too")


func _o340e7b66() -> void :
	var state: SceneState = (load(_od46bbef3) as PackedScene).get_state()
	var rig_layers: Array[String] = []

	for index in state.get_node_count():

		if String(state.get_node_path(index, true)) == "./" + _o7dd86d36:
			rig_layers.append(String(state.get_node_name(index)))

	assert_eq(rig_layers, PaperDoll._o90af0134)


func _oc5c8abda() -> void :
	var portrait: Sprite2D = _o59b73946([
		_o88f5aacd(Enums.Equipment.Weapon, _of6906296), _o88f5aacd(Enums.Equipment.Shield, _o48b089ab), 
		_o88f5aacd(Enums.Equipment.Skin, _o39d6c0e3), _o88f5aacd(Enums.Equipment.Legplates, _o9d3739ab)
	])

	for held in [Enums.Equipment.Weapon, Enums.Equipment.Shield]:
		for layer in [Enums.Equipment.Skin, Enums.Equipment.Legplates]:
			assert_gt(_oe44b07db(portrait, held), _oe44b07db(portrait, layer), "%s over %s" % [held, layer])

	var weapon: int = _oe44b07db(portrait, Enums.Equipment.Weapon)

	assert_gt(weapon, _oe44b07db(portrait, Enums.Equipment.Shield), "the weapon over the shield")


func _oc78681d7() -> void :
	var portrait: Sprite2D = _o59b73946([
		_o88f5aacd(Enums.Equipment.Chestplate, _obae05f01), _o88f5aacd(Enums.Equipment.Weapon, _of6906296)
	])

	PaperDoll._ob915665d(portrait, false, false, true)

	var weapon: int = _oe44b07db(portrait, Enums.Equipment.Weapon)

	assert_eq(weapon, _oe44b07db(portrait, "Legs") + 1, "after the legs")
	assert_lt(weapon, _oe44b07db(portrait, "Chest"), "under the chest")






func _o59b73946(slots: Array) -> Sprite2D:
	var portrait: Sprite2D = Sprite2D.new()

	portrait.hframes = 4
	portrait.vframes = 12

	add_child_autofree(portrait)

	PaperDoll.build(portrait, slots, APPEARANCE)

	return portrait






func _o88f5aacd(type: int, key: String, foreground: bool = false) -> Dictionary:
	return {
		"type": type, "key": key, "path_type": Utils._o143660f5(type), "transparent": false, "show_hair": false, 
		"override_base": false, "foreground": foreground, "background": false
	}





func _oe44b07db(portrait: Sprite2D, layer: Variant) -> int:
	return portrait.get_node(str(layer)).get_index()




func _o3fbdbc8d(portrait: Sprite2D) -> String:
	return String(portrait.get_child(portrait.get_child_count() - 1).name)
