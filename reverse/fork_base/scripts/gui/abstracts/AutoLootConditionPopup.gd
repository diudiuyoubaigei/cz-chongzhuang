class_name AutoLootConditionPopup

extends MenuPopup

















@onready var _o52aa56c0: VBoxContainer = $"Frame/Container/Content/Body/Tag Page"
@onready var tag_search: LineEdit = $"Frame/Container/Content/Body/Tag Page/Search"
@onready var tag_grid: GridContainer = $"Frame/Container/Content/Body/Tag Page/Scroll/List/Grid"
@onready var tag_message: PanelContainer = $"Frame/Container/Content/Body/Tag Page/Scroll/List/Message"
@onready var tag_message_label: Label = $"Frame/Container/Content/Body/Tag Page/Scroll/List/Message/Label"




@onready var _oa25cda71: VBoxContainer = $"Frame/Container/Content/Body/Rarity Page"
@onready var quick_pick_dropdown: OptionButton = $"Frame/Container/Content/Body/Rarity Page/Quick Pick/Row/Dropdown"
@onready var _o5ea8678b: VBoxContainer = $"Frame/Container/Content/Body/Rarity Page/Scroll/List/Ladder"
@onready var _o1f0e1dbd: VBoxContainer = $"Frame/Container/Content/Body/Rarity Page/Scroll/List/Other"




@onready var _oaa831525: VBoxContainer = $"Frame/Container/Content/Body/Choice Page"
@onready var choice_hint: PopupRow = $"Frame/Container/Content/Body/Choice Page/Hint"
@onready var _o8e1d5e6a: VBoxContainer = $"Frame/Container/Content/Body/Choice Page/Scroll/List"




@onready var _o41572690: VBoxContainer = $"Frame/Container/Content/Body/Search Page"
@onready var search_field: LineEdit = $"Frame/Container/Content/Body/Search Page/Search Row/Search"
@onready var _od6046ea1: Label = $"Frame/Container/Content/Body/Search Page/Search Row/Readout/Label"


@onready var _o15095d21: VBoxContainer = $"Frame/Container/Content/Body/Search Page/Scroll/List/Chosen"
@onready var _obded69fd: VBoxContainer = $"Frame/Container/Content/Body/Search Page/Scroll/List/Results"
@onready var _ob15df702: PanelContainer = $"Frame/Container/Content/Body/Search Page/Scroll/List/Message"
@onready var _o1f7a17df: Label = $"Frame/Container/Content/Body/Search Page/Scroll/List/Message/Label"




@onready var _o92a5a293: VBoxContainer = $"Frame/Container/Content/Body/Value Page"
@onready var _o4fb30804: NumberInput = $"Frame/Container/Content/Body/Value Page/Least Row/Row/Field"
@onready var _ob3d61f6f: NumberInput = $"Frame/Container/Content/Body/Value Page/Under Row/Row/Field"
@onready var value_error: PanelContainer = $"Frame/Container/Content/Body/Value Page/Error"




@onready var _oc4f068f6: VBoxContainer = $"Frame/Container/Content/Body/Odds Page"
@onready var _o470655e7: NumberInput = $"Frame/Container/Content/Body/Odds Page/Odds Row/Row/Field"
@onready var _o9f46057e: TextureButton = $"Frame/Container/Content/Body/Odds Page/Odds Row/Row/Down"
@onready var _oc07c4e99: TextureButton = $"Frame/Container/Content/Body/Odds Page/Odds Row/Row/Up"
@onready var _o01157ad1: PanelContainer = $"Frame/Container/Content/Body/Odds Page/Error"
@onready var _ode946630: Label = $"Frame/Container/Content/Body/Odds Page/Error/Label"




@onready var buttons: PopupButtons = $"Frame/Container/Content/Body/Buttons"






var _o9d0604cc: PackedScene = preload("res://resources/lists/list_static_checkbox_element.tscn")
var _o4750581f: PackedScene = preload("res://resources/auto_loot/auto_loot_tag_tile.tscn")


var state: AutoLootState = null


var kind: int = Enums.AutoLootConditionKind.Item



var choices: Array = []


var search_names: Dictionary = {}







const _obde1a5d4: Array[int] = [10, 50, 100, 500, 1000, 5000, 10000, 50000, 100000]


const _o810c6066: int = 50


const _o16cbc29b: int = -1


const _o11b69e3d: String = "AUTO_LOOT_QUICK_CUSTOM"


const _of7518b41: Dictionary = {
	Enums.AutoLootConditionKind.Item: "AUTO_LOOT_SEARCH_ITEMS", 
	Enums.AutoLootConditionKind.Tag: "AUTO_LOOT_SEARCH_TAGS", 
	Enums.AutoLootConditionKind.Mob: "AUTO_LOOT_SEARCH_MOBS"
}


const _o489a8f82: String = "_noted"






func _ready() -> void :
	super._ready()

	tag_search.text_changed.connect(_ob02603d3.unbind(1))
	quick_pick_dropdown.item_selected.connect(_o75449b60)
	search_field.text_changed.connect(handle_search_changed.unbind(1))

	_o4fb30804.text_changed.connect(_o79405b97.unbind(1))
	_ob3d61f6f.text_changed.connect(_o79405b97.unbind(1))
	_o470655e7.text_changed.connect(_o94d4ee68.unbind(1))
	_o9f46057e.pressed.connect(_o72dd91e7.bind(-1))
	_oc07c4e99.pressed.connect(_o72dd91e7.bind(1))





func _o13f9850c(auto_loot: AutoLootState, condition: Dictionary) -> void :
	state = auto_loot
	kind = condition.kind
	choices = condition.get("choices", []).duplicate()

	set_title(AutoLootText._o83faf40d(kind))
	show_page()

	match kind:

		Enums.AutoLootConditionKind.Tag:
			open_tags()


		Enums.AutoLootConditionKind.Rarity:
			open_rarity()


		Enums.AutoLootConditionKind.Item, Enums.AutoLootConditionKind.Mob:
			open_search()


		Enums.AutoLootConditionKind.Value:
			open_value(condition)


		Enums.AutoLootConditionKind.Odds:
			open_odds(condition)


		_:
			open_choices()

	_o72216186()

	open()

	_o26559020()


func show_page() -> void :
	var page: VBoxContainer = get_page(kind)

	for candidate in [_o52aa56c0, _oa25cda71, _oaa831525, _o41572690, _o92a5a293, _oc4f068f6]:
		candidate.visible = candidate == page




func get_page(condition_kind: int) -> VBoxContainer:
	match condition_kind:

		Enums.AutoLootConditionKind.Tag:
			return _o52aa56c0

		Enums.AutoLootConditionKind.Rarity:
			return _oa25cda71

		Enums.AutoLootConditionKind.Item, Enums.AutoLootConditionKind.Mob:
			return _o41572690

		Enums.AutoLootConditionKind.Value:
			return _o92a5a293

		Enums.AutoLootConditionKind.Odds:
			return _oc4f068f6

	return _oaa831525



func _o26559020() -> void :
	match kind:

		Enums.AutoLootConditionKind.Tag:
			TextEntry._o759175ee(tag_search, _of7518b41[kind])


		Enums.AutoLootConditionKind.Item, Enums.AutoLootConditionKind.Mob:
			TextEntry.request(search_field, _of7518b41[kind])



		Enums.AutoLootConditionKind.Value:
			TextEntry.request(_ob3d61f6f, "AUTO_LOOT_VALUE_UNDER")
			TextEntry.request(_o4fb30804, "AUTO_LOOT_VALUE_MIN")


		Enums.AutoLootConditionKind.Odds:
			TextEntry._o759175ee(_o470655e7, "AUTO_LOOT_ODDS_LABEL")



func _o2616622a() -> Control:
	match kind:

		Enums.AutoLootConditionKind.Tag:
			return _oecb41d80()

		Enums.AutoLootConditionKind.Rarity:
			return quick_pick_dropdown

		Enums.AutoLootConditionKind.Item, Enums.AutoLootConditionKind.Mob:
			return search_field

		Enums.AutoLootConditionKind.Value:
			return _o4fb30804

		Enums.AutoLootConditionKind.Odds:
			return _o470655e7


	if _o8e1d5e6a.get_child_count() > 0:
		return (_o8e1d5e6a.get_child(0) as ListStaticCheckboxElement).checkmark

	return _o8e1d5e6a


func _oecb41d80() -> Control:

	if tag_grid.get_child_count() == 0:
		return tag_search

	return tag_grid.get_child(0) as Control


func _o72216186() -> void :
	buttons._o0df99a29(is_ready())


func is_ready() -> bool:
	match kind:

		Enums.AutoLootConditionKind.Value:
			return _of1586aa8(_o4fb30804.text, _ob3d61f6f.text)


		Enums.AutoLootConditionKind.Odds:
			return _oa90d6d71(parse_amount(_o470655e7.text), state.min_odds, state.max_odds)

	return _o0866e29c(choices.size(), state.max_values)



func get_condition() -> Dictionary:
	match kind:

		Enums.AutoLootConditionKind.Value:
			return _ofc573686(_o4fb30804.text, _ob3d61f6f.text)

		Enums.AutoLootConditionKind.Odds:
			return {"kind": kind, "one_in": parse_amount(_o470655e7.text)}

	return {"kind": kind, "choices": choices.duplicate()}





func _o6766cfcb(key: Variant, granted: bool) -> void :

	if granted and not key in choices:
		choices.append(key)


	elif not granted:
		choices.erase(key)

	match kind:

		Enums.AutoLootConditionKind.Rarity:
			select_quick_pick()


		Enums.AutoLootConditionKind.Item, Enums.AutoLootConditionKind.Mob:
			refresh_search.call_deferred()

	_o72216186()





func fill_checkbox_list(list: VBoxContainer, values: Array) -> void :
	for child in list.get_children():
		list.remove_child(child)
		child.queue_free()

	for value in values:
		var row: ListStaticCheckboxElement = _o2cca4707()

		list.add_child(row)

		row.update(value, _o9fefd75a(kind, value))
		row._ob046165a(value in choices)
		row.ticked.connect(_o6766cfcb)

	UIManager._ocede837d(self)


func _o2cca4707() -> ListStaticCheckboxElement:
	var row: ListStaticCheckboxElement = _o9d0604cc.instantiate() as ListStaticCheckboxElement

	row.size_flags_vertical = Control.SIZE_EXPAND_FILL

	return row





func open_tags() -> void :
	tag_search.text = ""

	for child in tag_grid.get_children():
		tag_grid.remove_child(child)
		child.queue_free()

	var offered: Array[String] = []

	for entry in state.catalogue:
		add_tag_tile(entry.key, entry.icon)
		offered.append(entry.key)

	for key in choices:

		if not key in offered:
			add_tag_tile(key, "")

	refresh_tags()





func add_tag_tile(key: String, icon: String) -> void :
	var tile: AutoLootTagTile = _o4750581f.instantiate() as AutoLootTagTile

	tag_grid.add_child(tile)

	tile.update(key, icon)
	tile.picked.connect(_of025b81c)



func refresh_tags() -> void :
	var order: Array[String] = _o9567f70e(state.catalogue, choices, tag_search.text)
	var tiles: Dictionary = {}

	for child in tag_grid.get_children():
		var tile: AutoLootTagTile = child as AutoLootTagTile

		tiles[tile.key] = tile
		tile.hide()

	for order_index in order.size():
		var tile: AutoLootTagTile = tiles[order[order_index]]

		tag_grid.move_child(tile, order_index)
		tile._oca68af11(order[order_index] in choices)
		tile.show()


	tag_grid.visible = not order.is_empty()

	_od45fd6c6()
	_oee9cc302(order.size() - _o861e517e(order))
	_oebc8c49b(order.size())




func _o861e517e(order: Array[String]) -> int:
	return order.filter( func(key: String) -> bool: return key in choices).size()



func _od45fd6c6() -> void :
	var full: bool = state.max_values > 0 and choices.size() >= state.max_values

	for child in tag_grid.get_children():
		var tile: AutoLootTagTile = child as AutoLootTagTile

		tile.disabled = full and not tile.button_pressed




func _oee9cc302(matches: int) -> void :
	tag_message.hide()


	if state.catalogue.is_empty():
		tag_message_label.text = AutoLootText._o988b3fa5("AUTO_LOOT_TAGS_WAITING")
		tag_message.show()


	elif matches == 0 and not tag_search.text.strip_edges().is_empty():
		tag_message_label.text = AutoLootText._o988b3fa5("AUTO_LOOT_TAG_SEARCH_EMPTY")
		tag_message.show()





func _oebc8c49b(shown: int) -> void :
	var columns: int = tag_grid.columns

	for tile_index in shown:
		var tile: Control = tag_grid.get_child(tile_index) as Control
		var column: int = tile_index % columns


		tile.focus_neighbor_left = _oa2166fb3(tile_index - 1, shown) if column > 0 else ^""
		tile.focus_neighbor_right = _oa2166fb3(tile_index + 1, shown) if column < columns - 1 else ^""
		tile.focus_neighbor_top = _oa2166fb3(tile_index - columns, shown)
		tile.focus_neighbor_bottom = _oa2166fb3(tile_index + columns, shown)

	UIManager._ocede837d(self)





func _oa2166fb3(tile_index: int, shown: int) -> NodePath:

	if tile_index < 0 or tile_index >= shown:
		return ^""

	return tag_grid.get_child(tile_index).get_path()






func _of025b81c(key: String, chosen: bool) -> void :

	if chosen and not key in choices:
		choices.append(key)


	elif not chosen:
		choices.erase(key)

	_od45fd6c6()
	_o72216186()


func _ob02603d3() -> void :
	refresh_tags()




func open_rarity() -> void :
	fill_checkbox_list(_o5ea8678b, AutoLootText.LADDER)
	fill_checkbox_list(_o1f0e1dbd, AutoLootText._o8b4002b8)

	quick_pick_dropdown.clear()
	quick_pick_dropdown.add_item(_o11b69e3d, _o16cbc29b)
	quick_pick_dropdown.set_item_disabled(0, true)

	for rung in AutoLootText._o6fdc7992():
		quick_pick_dropdown.add_item(AutoLootText._ob4065034(rung), rung)

	select_quick_pick()


func select_quick_pick() -> void :
	quick_pick_dropdown.select(quick_pick_dropdown.get_item_index(_oa7e04c52(choices)))





func _o75449b60(index: int) -> void :
	var rung: int = quick_pick_dropdown.get_item_id(index)


	if rung == _o16cbc29b:
		return

	choices = _o3d763c7e(choices, rung)

	for list in [_o5ea8678b, _o1f0e1dbd]:
		for child in list.get_children():
			var row: ListStaticCheckboxElement = child as ListStaticCheckboxElement

			row._ob046165a(row.key in choices)

	_o72216186()




func open_choices() -> void :
	choice_hint.set_text(AutoLootText._o460ce842(kind))

	fill_checkbox_list(_o8e1d5e6a, _oa9a1c487(kind, choices))




func open_search() -> void :
	search_field.text = ""
	search_field.placeholder_text = _of7518b41[kind]


	if kind == Enums.AutoLootConditionKind.Item:
		search_names = _o34f581c7(Utils.item_definitions)
	else:
		search_names = _oc722dfe4(Utils.mob_definitions)

	refresh_search()




func refresh_search() -> void :
	var limit: int = state.max_values
	var full: bool = limit > 0 and choices.size() >= limit
	var query: String = search_field.text.strip_edges()
	var hits: Array[String] = []


	if not full and not query.is_empty():
		hits = _o980d1ce3(search_names, query, choices)

	_od6046ea1.text = AutoLootSection._o32583024 % [choices.size(), limit]

	_o7cb0a361(_o15095d21, choices, true)
	_o7cb0a361(_obded69fd, hits.slice(0, _o810c6066), false)

	_o15095d21.visible = _o15095d21.get_child_count() > 0
	_obded69fd.visible = _obded69fd.get_child_count() > 0

	var message: String = _o1630dadf(full, query, hits.size())

	_ob15df702.visible = message != ""
	_o1f7a17df.text = message








func _o1630dadf(full: bool, query: String, found: int) -> String:

	if full:
		return AutoLootText._o988b3fa5("AUTO_LOOT_SEARCH_FULL")


	if query.is_empty():
		return AutoLootText._o988b3fa5("AUTO_LOOT_SEARCH_HINT")


	if found == 0:
		return AutoLootText._o988b3fa5("AUTO_LOOT_SEARCH_EMPTY")


	if found > _o810c6066:
		return AutoLootText._o988b3fa5("AUTO_LOOT_SEARCH_MORE") % (found - _o810c6066)

	return ""






func _o7cb0a361(list: VBoxContainer, keys: Array, granted: bool) -> void :
	var rebuilt: bool = list.get_child_count() != keys.size()


	while list.get_child_count() > keys.size():
		var surplus: Node = list.get_child(-1)

		list.remove_child(surplus)
		surplus.queue_free()


	while list.get_child_count() < keys.size():
		var row: ListStaticCheckboxElement = _o2cca4707()

		list.add_child(row)

		row.ticked.connect(_o6766cfcb)

	for row_index in keys.size():
		var row: ListStaticCheckboxElement = list.get_child(row_index) as ListStaticCheckboxElement

		row.update(keys[row_index], search_names.get(keys[row_index], AutoLootText._odd352b32(kind, keys[row_index])))
		row._ob046165a(granted)


	if rebuilt:
		UIManager._ocede837d(self)


func handle_search_changed() -> void :
	refresh_search()






func open_value(condition: Dictionary) -> void :
	var highest: int = condition.get("max", AutoLootState._o4e01cb61)
	var under: int = AutoLootState._o4e01cb61


	if highest != AutoLootState._o4e01cb61:
		under = highest + 1

	set_field(_o4fb30804, _o804f80c2(condition.get("min", AutoLootState._o4e01cb61)))
	set_field(_ob3d61f6f, _o804f80c2(under))

	_o79405b97()



func _o79405b97() -> void :
	value_error.visible = _o8263c151(_o4fb30804.text, _ob3d61f6f.text)

	_o72216186()






func open_odds(condition: Dictionary) -> void :
	set_field(_o470655e7, _o804f80c2(condition.get("one_in", AutoLootState._o4e01cb61)))

	_ode946630.text = AutoLootText._oa8e18314(state.min_odds, state.max_odds)

	_o94d4ee68()


func _o94d4ee68() -> void :
	var one_in: int = parse_amount(_o470655e7.text)


	_o01157ad1.visible = one_in != AutoLootState._o4e01cb61 and not _oa90d6d71(one_in, state.min_odds, state.max_odds)

	_o72216186()




func _o72dd91e7(direction: int) -> void :
	var current: int = parse_amount(_o470655e7.text)
	var stepped: int = _o6b506cab(current, direction)


	if stepped == current:
		return

	set_field(_o470655e7, _o804f80c2(stepped))

	_o94d4ee68()





func set_field(field: NumberInput, text: String) -> void :
	field.text = text
	field.old_text = text







static func _o9fefd75a(condition_kind: int, value: int) -> String:
	match condition_kind:

		Enums.AutoLootConditionKind.Rarity:
			return AutoLootText._o59031a7a(value)


		Enums.AutoLootConditionKind.Roll:
			return AutoLootText._o29f2ce66(value)

		Enums.AutoLootConditionKind.Flag:
			return AutoLootText._ofafcf819(value)

	return AutoLootText._odd352b32(condition_kind, value)







static func _oa9a1c487(condition_kind: int, chosen: Array) -> Array[int]:
	var values: Array[int] = []

	match condition_kind:

		Enums.AutoLootConditionKind.Skill:
			values = _o155ebb07(Utils.item_definitions)

		Enums.AutoLootConditionKind.Killed:
			values.assign(Enums.AutoLootKill.values())

		Enums.AutoLootConditionKind.Roll:
			values.assign(Enums.AutoLootRoll.values())

		Enums.AutoLootConditionKind.Flag:
			values.assign(Enums.AutoLootFlag.values())

	for value in chosen:

		if not value in values:
			values.append(value)

	return values




static func _o155ebb07(definitions: Dictionary) -> Array[int]:
	var skills: Array[int] = []

	for key in definitions:
		var requirements: Dictionary = definitions[key].get("requirements", {})

		for field in ["skill", "secondSkill"]:

			if requirements.has(field) and not int(requirements[field]) in skills:
				skills.append(int(requirements[field]))

	skills.sort_custom( func(a: int, b: int) -> bool: return AutoLootText._o830c29c2(a) < AutoLootText._o830c29c2(b))

	return skills






static func _oa7e04c52(chosen: Array) -> int:
	var ladder: Array = chosen.filter( func(rarity: int) -> bool: return rarity in AutoLootText.LADDER)
	var start: int = AutoLootText._o47f0423c(ladder)


	if start in AutoLootText._o6fdc7992():
		return start

	return _o16cbc29b






static func _o3d763c7e(chosen: Array, rung: int) -> Array:
	var picked: Array = []

	picked.append_array(AutoLootText.LADDER.slice(AutoLootText.LADDER.find(rung)))

	for rarity in chosen:

		if not rarity in AutoLootText.LADDER:
			picked.append(rarity)

	return picked






static func _o0866e29c(count: int, limit: int) -> bool:

	if limit <= 0:
		return count > 0

	return count > 0 and count <= limit







static func _o9567f70e(catalogue: Array, chosen: Array, query: String) -> Array[String]:
	var order: Array[String] = []
	var needle: String = query.strip_edges().to_lower()

	order.assign(chosen)

	for entry in catalogue:
		var key: String = entry.key


		if key in chosen:
			continue


		if needle.is_empty() or AutoLootText._od4f78355(key).to_lower().contains(needle) or key.contains(needle):
			order.append(key)

	return order





static func _o34f581c7(definitions: Dictionary) -> Dictionary:
	var names: Dictionary = {}

	for key in definitions:

		if key.ends_with(_o489a8f82):
			continue

		names[key] = definitions[key].get("name", key)

	return names




static func _oc722dfe4(definitions: Dictionary) -> Dictionary:
	var names: Dictionary = {}

	for key in definitions:
		names[key] = definitions[key].get("name", key)

	return names







static func _o980d1ce3(names: Dictionary, query: String, chosen: Array) -> Array[String]:
	var needle: String = query.strip_edges().to_lower()
	var found: Array[String] = []

	for key in names:

		if key in chosen or not String(names[key]).to_lower().contains(needle):
			continue

		found.append(key)

	found.sort_custom( func(a: String, b: String) -> bool: return _o7a52ce7b(names, needle, a, b))

	return found








static func _o7a52ce7b(names: Dictionary, needle: String, a: String, b: String) -> bool:
	var name_a: String = String(names[a]).to_lower()
	var name_b: String = String(names[b]).to_lower()
	var prefix_a: bool = name_a.begins_with(needle)


	if prefix_a != name_b.begins_with(needle):
		return prefix_a


	if name_a == name_b:
		return a < b

	return name_a < name_b





static func parse_amount(text: String) -> int:
	var trimmed: String = text.strip_edges().to_lower()


	if trimmed.is_empty():
		return AutoLootState._o4e01cb61

	return int(Utils._ob31cb750(trimmed))




static func _o804f80c2(amount: int) -> String:

	if amount == AutoLootState._o4e01cb61:
		return ""

	return str(amount)






static func _ofc573686(least_text: String, under_text: String) -> Dictionary:
	var highest: int = parse_amount(under_text)


	if highest != AutoLootState._o4e01cb61:
		highest -= 1

	return {
		"kind": Enums.AutoLootConditionKind.Value, 
		"min": parse_amount(least_text), 
		"max": highest
	}






static func _o8263c151(least_text: String, under_text: String) -> bool:
	var under: int = parse_amount(under_text)


	if under == AutoLootState._o4e01cb61:
		return false

	return maxi(parse_amount(least_text), 0) >= under






static func _of1586aa8(least_text: String, under_text: String) -> bool:

	if parse_amount(least_text) == AutoLootState._o4e01cb61 and parse_amount(under_text) == AutoLootState._o4e01cb61:
		return false

	return not _o8263c151(least_text, under_text)






static func _oa90d6d71(one_in: int, lowest: int, highest: int) -> bool:
	return one_in >= lowest and one_in <= highest







static func _o6b506cab(current: int, direction: int) -> int:

	if direction > 0:
		for step in _obde1a5d4:

			if step > current:
				return step

		return current


	if current == AutoLootState._o4e01cb61:
		return current

	for step_index in range(_obde1a5d4.size() - 1, -1, -1):

		if _obde1a5d4[step_index] < current:
			return _obde1a5d4[step_index]

	return current
