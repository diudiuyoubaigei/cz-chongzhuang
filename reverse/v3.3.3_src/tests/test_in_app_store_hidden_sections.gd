extends GutTest












var store: InAppStore






const _o6015dba0: String = "res://scenes/gui/elements/in_app_purchase.tscn"


const _oeaf33974: String = "cosmetic_sets"






func _o7594f807() -> void :
	store = (load(_o6015dba0) as PackedScene).instantiate() as InAppStore

	add_child_autofree(store)


func _o340f3960() -> void :
	assert_true(InAppStore.Tab.CosmeticSets in InAppStore._o6536d92b, "the section is on the hidden list")
	assert_false(store._of43dd3d0.visible, "so its entry is not shown")

	for entry in [store._oafd63e8f, store._of87d0cf1, store._o4f47fbc2, store._o5b82094d, store._o2e43ce33]:
		assert_true(entry.visible, "%s keeps its entry" % entry.name)


func _ode479b0a() -> void :
	assert_eq(InAppStore._oa7868a5c[InAppStore.Tab.CosmeticSets], _oeaf33974, "the section still names its store")
	assert_eq(store._o792f2c1d[InAppStore.Tab.CosmeticSets], store._o833ff436, "and still shows the catalogue")
	assert_true(store._of43dd3d0.pressed.is_connected(store._o5805d691), "its entry still opens it")


func _o28566410() -> void :
	store._o5c8d8ee2({"restricted_tabs": ["misc"]})

	assert_false(store._of43dd3d0.visible, "still hidden")
	assert_false(store._o2e43ce33.visible, "and the restricted section is hidden as before")


func _ocf26df5f() -> void :
	store._o5c8d8ee2({"restricted_tabs": ["membership", "cosmetics"]})

	assert_eq(store._o178f2862(), InAppStore.Tab.CosmeticPieces, "it skips the bundles for the next section on the rail")
