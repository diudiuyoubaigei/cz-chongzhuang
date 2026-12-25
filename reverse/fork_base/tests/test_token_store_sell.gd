extends GutTest












var token_store: TokenStore


var bag: Bag






const _of7e02ce4: String = "fish_anniversary_3rd"
const _o8993376f: String = "coin_anniversary_3rd"


const STORE_KEY: String = "anniversarystore"


const _o5c7c985a: String = "TOKEN_STORE"






func _o7594f807() -> void :
	token_store = (load("res://scenes/gui/elements/token_store.tscn") as PackedScene).instantiate() as TokenStore

	add_child_autofree(token_store)

	bag = Bag.new()
	bag.grid = VBoxContainer.new()
	bag.add_child(bag.grid)

	add_child_autofree(bag)

	token_store._oc92617fd = true
	token_store._oce8466ad(bag)






func give(_0: String, _1: int, _2: bool = false) -> SlotElement:
	var _3: SlotElement = bag._o74ba09fb()

	_3._o68835b94(_0, _1, {}, _2)

	return _3





func _o8a9aca62(_4: bool, _5: Array) -> Dictionary:
	return {
		"key": STORE_KEY, 
		"currency": "anniversarytoken", 
		"restricted": _4, 
		"tokens": 70, 
		"items": [{"key": "daggerlight", "count": -1, "price": 4000, "original": true, "unlock_level": 0}], 
		"allowed_items": _5
	}






func _od4feb7d3(_6: int, _7: int, _8: int) -> Dictionary:
	return {"key": STORE_KEY, "index": _6, "total_cost": _8, "count": _7}


func quote_fish() -> void :
	give(_of7e02ce4, 12)

	token_store._o420b3907(_o8a9aca62(true, [_of7e02ce4]))
	token_store.handle_select(_od4feb7d3(0, 12, 240))




func _oeda82e43(_9: String) -> void :
	assert_eq(token_store._o7e2be842, -1, _9 + ": nothing is picked")
	assert_null(token_store._ob3ff7313.texture, _9 + ": the item slot is empty")
	assert_eq(token_store._o4f556d29.text, "", _9 + ": nothing is paid")
	assert_true(bag.reserved.is_empty(), _9 + ": no bag slot stays dimmed")




func _o3f028d15() -> void :
	token_store._o420b3907(_o8a9aca62(true, [_of7e02ce4]))

	assert_true(token_store._o67871f8a(), "the inventory docks")
	assert_true(token_store.sale_strip.visible, "the strip shows")


func _o890bda4b() -> void :
	token_store._o420b3907(_o8a9aca62(true, []))

	assert_false(token_store._o67871f8a(), "the inventory stays away")
	assert_false(token_store.sale_strip.visible, "the strip is hidden")


func _oafa179bf() -> void :
	token_store._o420b3907(_o8a9aca62(false, [_of7e02ce4]))

	assert_false(token_store._o67871f8a(), "the inventory stays away")
	assert_false(token_store.sale_strip.visible, "the strip is hidden")



func _oea1f257c() -> void :
	watch_signals(token_store)

	token_store._o420b3907(_o8a9aca62(true, [_of7e02ce4]))
	token_store._o420b3907(_o8a9aca62(true, [_of7e02ce4]))

	assert_signal_emit_count(token_store, "docking_changed", 1, "only the change is announced")

	token_store._o420b3907(_o8a9aca62(true, []))

	assert_signal_emit_count(token_store, "docking_changed", 2, "the next store takes the dock away")
	assert_false(token_store._o67871f8a(), "and the inventory goes")


func _o11524084() -> void :
	token_store._oc92617fd = false
	token_store._o420b3907(_o8a9aca62(true, [_of7e02ce4]))

	assert_false(token_store._o67871f8a(), "off the list, nothing docks")


func _o6a89b8d8() -> void :
	var _10: SlotElement = give(_of7e02ce4, 20)
	var _11: SlotElement = give(_of7e02ce4, 30, true)

	give(_of7e02ce4, 12)

	assert_eq(token_store.get_input_max_count(_10), 32, "both unnoted stacks")
	assert_eq(token_store.get_input_max_count(_11), 30, "the noted stack alone")




func _o8bdc94f5() -> void :
	quote_fish()

	assert_eq(token_store._ob3ff7313.texture, bag.grid.get_child(0).icon_texture.texture, "the stack is drawn")
	assert_eq(token_store._o0fe4d4fa.text, "12", "with its count")
	assert_eq(token_store._o4f556d29.text, "240", "beside what it pays")
	assert_eq(token_store.sale_return_icon.texture, Resources.get_item_icon(_o8993376f, 240), "in the anniversary coin")
	assert_eq(bag.reserved, [0, 12], "the slots it takes are dimmed")


func _o41196755() -> void :
	give(_of7e02ce4, 12)

	var _12: Dictionary = _o8a9aca62(true, [_of7e02ce4])

	_12.currency = "halloweentoken"

	token_store._o420b3907(_12)
	token_store.handle_select(_od4feb7d3(0, 12, 240))

	assert_null(token_store.sale_return_icon.texture, "no icon is invented")
	assert_eq(token_store._o4f556d29.text, "240", "the amount still shows")


func _o78e30546() -> void :
	give(_of7e02ce4, 12)

	token_store._o420b3907(_o8a9aca62(true, [_of7e02ce4]))

	var _13: Dictionary = _od4feb7d3(0, 12, 240)

	_13.key = "colosseum"

	token_store.handle_select(_13)

	_oeda82e43("another store's quote")


func _oed14e182() -> void :
	quote_fish()

	token_store._o1d08a5fc()

	_oeda82e43("after the sale")


func _ocf3a25bc() -> void :
	quote_fish()

	token_store._o91582b42.pressed.emit()

	_oeda82e43("the item slot")

	quote_fish()

	token_store._oa9e14f51.pressed.emit()

	_oeda82e43("the payout slot")


func _o12218780() -> void :
	quote_fish()

	token_store._o9f6bdf37()

	_oeda82e43("the undo")


func _o7ce7e705() -> void :
	quote_fish()

	token_store.close()

	_oeda82e43("closing")


func _oce7dfddc() -> void :
	token_store._o420b3907(_o8a9aca62(true, [_of7e02ce4]))
	token_store._ob2ca23ae({"currency": "anniversarytoken", "tokens": 310})

	assert_eq(token_store.token_amount_label.text, "310", "the header shows the new balance")




func _oe29cb136() -> void :
	token_store._o420b3907(_o8a9aca62(true, []))

	assert_eq(token_store.title_label.text, "TOKEN_STORE_ANNIVERSARYTOKEN", "the anniversary store is named for its tokens")


func _o54383689() -> void :
	var _14: Dictionary = _o8a9aca62(true, [])

	_14.currency = "mysterytoken"

	token_store._o420b3907(_14)

	assert_eq(token_store.title_label.text, _o5c7c985a, "the scene's title stays")






class Bag extends ContainerNode:

	var reserved: Array = []


	func _od86fe15e(_15: int, _16: int) -> Array[int]:
		reserved = [_15, _16]

		return []


	func _oecb4c6db() -> void :
		reserved = []
