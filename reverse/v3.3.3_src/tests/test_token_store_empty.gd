extends GutTest










var token_store: TokenStore






const ITEM_KEY: String = "daggerlight"


const _o15a0222d: Dictionary = {"key": "halloweeneventstore", "currency": "halloweentoken", "tokens": 0, "items": []}






func _o7594f807() -> void :
	token_store = (load("res://scenes/gui/elements/token_store.tscn") as PackedScene).instantiate() as TokenStore

	add_child_autofree(token_store)


func _oe74fb6ce() -> Dictionary:
	return {
		"key": "anniversarystore", 
		"currency": "anniversarytoken", 
		"tokens": 70, 
		"items": [{"key": ITEM_KEY, "count": -1, "price": 4000, "original": true, "unlock_level": 0}]
	}


func _o77bedd99() -> void :
	assert_not_null(token_store.empty_state, "the scene wires an empty state")
	assert_eq((token_store.empty_state as Label).text, "STORE_COMING_SOON", "it carries the coming-soon key")


func _o8459e427() -> void :
	token_store._o420b3907(_o15a0222d)

	assert_true(token_store.empty_state.visible, "the coming-soon line shows")
	assert_null(token_store.selected_store_element, "nothing is selected")
	assert_null(token_store.item_icon.texture, "no item is drawn")
	assert_eq(token_store.item_description.text, "", "no item is described")


func _oc58bfa6e() -> void :
	token_store._o420b3907(_oe74fb6ce())

	assert_false(token_store.empty_state.visible, "the coming-soon line is hidden")
	assert_not_null(token_store.selected_store_element, "the first item is selected")
	assert_eq(token_store.tokens, 70, "the balance is the one the server sent")


func _o807b11e3() -> void :
	token_store._o420b3907(_oe74fb6ce())
	token_store._o420b3907(_o15a0222d)

	assert_true(token_store.empty_state.visible, "the coming-soon line shows")
	assert_null(token_store.item_icon.texture, "the last store's item is gone")
	assert_eq(token_store.tokens, 0, "the balance is this store's")
