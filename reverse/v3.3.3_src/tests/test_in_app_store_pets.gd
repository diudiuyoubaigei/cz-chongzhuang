extends GutTest














var store: InAppStore


var saved_owned: Array[String] = []






const _o6015dba0: String = "res://scenes/gui/elements/in_app_purchase.tscn"
const _od2636097: String = "res://scenes/gui/popups/store/purchase_prompt.tscn"
const _o51dfdffd: String = "res://resources/store_element.tscn"


const PET_STORE: String = "pet_supplies_tokens"
const SCROLL: String = "formation_orbit"
const _o8bcb6dcf: String = "orbit"
const PET: String = "raccoonpet"
const _ofcd65b36: String = "pet_food_kibble_sack"
const _o89c49725: String = "perk_quick_learner_bronze"


const _of8be05e7: String = "cosmetics"






func _o7594f807() -> void :
	saved_owned = StateHub._od650a7c6.duplicate()

	store = (load(_o6015dba0) as PackedScene).instantiate() as InAppStore

	add_child_autofree(store)


func _o8d502f94() -> void :
	StateHub._od650a7c6.assign(saved_owned)
	Network.send_queue.clear()




func _od94dd425() -> void :
	assert_eq(InAppStore.Tab.Pets, InAppStore.Tab.size() - 1, "last in rail order")
	assert_eq(store.rail_buttons[InAppStore.Tab.Pets], store._o2483479d, "its entry")
	assert_eq(store._o2483479d.get_index(), store._o2483479d.get_parent().get_child_count() - 1, "drawn last on the rail")
	assert_eq(store._o792f2c1d[InAppStore.Tab.Pets], store._o833ff436, "shows the catalogue")
	assert_eq(InAppStore._oa7868a5c[InAppStore.Tab.Pets], PET_STORE, "of the pet supplies")
	assert_eq(InAppStore._o8aee832a["pets"], InAppStore.Tab.Pets, "named pets in the hidden sections")
	assert_true(store._o2b8d7004(InAppStore.Tab.Pets), "a catalogue tab")
	assert_true(store._o2483479d.visible, "shown while nothing hides it")


func _o224423f3() -> void :
	store.opened_by_server = true
	store._o420b3907({"key": PET_STORE, "items": []})

	assert_eq(store.selected_tab, InAppStore.Tab.Pets, "on Pets")
	assert_eq(store.catalogue_key, PET_STORE, "listing the pet supplies")




func _o71d277ed() -> void :
	store._o5c8d8ee2({"restricted_tabs": ["misc"]})

	assert_false(store._o2e43ce33.visible, "the first list hides Misc")

	store._o5c8d8ee2({"restricted_tabs": ["tokens"]})

	assert_true(store._o2e43ce33.visible, "the next list brings Misc back")
	assert_false(store._o5b82094d.visible, "and hides what it names")
	assert_eq(store.restricted_tabs, [InAppStore.Tab.Tokens] as Array[int], "holding only that one")

	store._o5c8d8ee2({"restricted_tabs": []})

	assert_true(store.restricted_tabs.is_empty(), "an empty list hides nothing")
	assert_true(store._o5b82094d.visible, "so Tokens is back")



func _oece42ef3() -> void :
	store._o5c8d8ee2({"restricted_tabs": [PET_STORE, "no_such_section"]})

	assert_false(store._o2483479d.visible, "Pets is hidden while Where's Mochi is unfinished")
	assert_eq(store.restricted_tabs, [InAppStore.Tab.Pets] as Array[int], "the unknown name is skipped")

	store._o5c8d8ee2({"restricted_tabs": []})

	assert_true(store._o2483479d.visible, "and shows once the quest is done")


func _o80cf4ff0() -> void :
	store.show_tab(InAppStore.Tab.Pets)
	store._o5c8d8ee2({"restricted_tabs": ["pets"]})

	assert_ne(store.selected_tab, InAppStore.Tab.Pets, "the store leaves the hidden section")




func _o72d05070() -> void :
	assert_eq(store.get_stage(SCROLL, PET_STORE), InAppStore.Stage.Formation, "a scroll walks its formation")
	assert_eq(store.get_stage(PET, PET_STORE), InAppStore.Stage.Player, "a pet stands on the player preview")
	assert_eq(store.get_stage(_ofcd65b36, PET_STORE), InAppStore.Stage.Icon, "a food crate is its icon")
	assert_eq(store.get_stage(_o89c49725, PET_STORE), InAppStore.Stage.Icon, "and so is a perk charm")
	assert_eq(store.get_stage(PET, _of8be05e7), InAppStore.Stage.Player, "a cosmetics pet as before")
	assert_eq(store.get_stage("anything", _of8be05e7), InAppStore.Stage.Player, "and every cosmetic as before")


func _o39832773() -> void :
	store.show_formation_stage(SCROLL)

	assert_false(store.preview.visible, "the player preview steps aside")
	assert_true(store.item_stage.visible, "for the stage")
	assert_true(store._o3e74fada.visible, "walking a formation")
	assert_false(store._odce95383.visible, "with no icon")
	assert_eq(store._o3e74fada.definition, PetFormation._oa2d2261a(Utils._ob74447c1(), _o8bcb6dcf), 
		"the one the scroll unlocks")


func _o40812d9b() -> void :
	store.show_icon_stage(_ofcd65b36)

	assert_false(store.preview.visible, "the player preview steps aside")
	assert_true(store._odce95383.visible, "for the icon")
	assert_false(store._o3e74fada.visible, "with no formation")
	assert_not_null(store.item_icon.texture, "the item's own")

	var art: Vector2 = store.item_icon.texture.get_size()
	var factor: float = store.item_icon.custom_minimum_size.x / art.x

	assert_gt(factor, 0.0, "sized")
	assert_eq(factor, floorf(factor), "at a whole scale")
	assert_eq(store.item_icon.custom_minimum_size.y, art.y * factor, "the same both ways")

	store.clear_selection()

	assert_true(store.preview.visible, "clearing the pick shows the player preview")
	assert_false(store.item_stage.visible, "and puts the stage away")


func _od6dfaa8f() -> void :
	assert_eq(InAppStore.get_icon_scale(Vector2(16, 16), Vector2(190, 170)), 10, "limited by the shorter side")
	assert_eq(InAppStore.get_icon_scale(Vector2(16, 16), Vector2(8, 8)), 1, "never under 1")
	assert_eq(InAppStore.get_icon_scale(Vector2(16, 32), Vector2(190, 190)), 5, "kept in proportion")






func _od8296eb9(item_key: String) -> StoreInputMenu:
	var prompt: StoreInputMenu = (load(_od2636097) as PackedScene).instantiate() as StoreInputMenu
	var row: StoreElement = (load(_o51dfdffd) as PackedScene).instantiate() as StoreElement

	add_child_autofree(prompt)
	autofree(row)

	row.key = item_key
	row.display_name = item_key
	prompt.update(PET_STORE, row)

	return prompt


func _oaad59bf4() -> void :
	StateHub._od650a7c6.assign([_o8bcb6dcf])

	var prompt: StoreInputMenu = _od8296eb9(SCROLL)
	var definition: Dictionary = PetFormation._oa2d2261a(Utils._ob74447c1(), _o8bcb6dcf)

	assert_true(prompt._oe31e4bfa.visible, "the warning shows")
	assert_eq(prompt._oe31e4bfa.text, tr("STORE_FORMATION_OWNED") % PetFormationPopup._o05298d50(_o8bcb6dcf, 
		definition), "naming the formation")


func _o58f971b7() -> void :
	StateHub._od650a7c6.assign(["conga"])

	assert_false(_od8296eb9(SCROLL)._oe31e4bfa.visible, "a scroll for one you lack")
	assert_false(_od8296eb9(_ofcd65b36)._oe31e4bfa.visible, "a food")
	assert_false(_od8296eb9(PET)._oe31e4bfa.visible, "a pet")
