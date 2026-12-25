class_name StoreInputMenu

extends MenuPopup

















@onready var _o1c50c062: PopupRow = $"Frame/Container/Content/Body/Item"


@onready var stats: HBoxContainer = $"Frame/Container/Content/Body/Stats"
@onready var _o54569588: PopupStatBlock = $"Frame/Container/Content/Body/Stats/Attack"
@onready var _o9fae5788: PopupStatBlock = $"Frame/Container/Content/Body/Stats/Defense"
@onready var _o8718cb1b: PopupStatBlock = $"Frame/Container/Content/Body/Stats/Bonuses"




@onready var _ocf5f030c: ScrollContainer = $"Frame/Container/Content/Body/Description Scroll"
@onready var description_row: PopupRow = $"Frame/Container/Content/Body/Description Scroll/Description"


@onready var requirement_row: PopupRow = $"Frame/Container/Content/Body/Requirement"


@onready var _oe31e4bfa: PopupRow = $"Frame/Container/Content/Body/Formation Warning"


@onready var amount_input: ItemAmountInput = $"Frame/Container/Content/Body/Amount/Row"






var key: String = ""


var item_key: String = ""


var item_name: String = ""


var description: String = ""
var price: int = 0


var count: int = -1


var attack_stats: Dictionary = {}
var defense_stats: Dictionary = {}
var bonuses: Dictionary = {}
var requirements: Dictionary = {}







const _o3f4666c4: Array = [
	["crush", "CRUSH"], ["slash", "SLASH"], ["stab", "STAB"], ["archery", "ARCHERY"], ["magic", "MAGIC"]
]


const _o49a06717: Array = [
	["accuracy", "ACCURACY"], ["strength", "STRENGTH_NAME"], ["archery", "ARCHERY"], ["magic", "MAGIC"]
]


const _ob426712f: Color = Color(1, 0.75, 0.3, 1)






func update(store_key: String, store_element: StoreElement) -> void :
	key = store_key
	item_key = store_element.key
	item_name = store_element.display_name
	description = store_element.description
	price = store_element.price
	count = store_element.count
	attack_stats = store_element.attack_stats
	defense_stats = store_element.defense_stats
	bonuses = store_element.bonuses
	requirements = store_element.requirements

	_o1c50c062.set_text(item_name)

	var has_stats: bool = Utils._oa8669682(attack_stats, defense_stats, bonuses)


	stats.visible = has_stats
	_ocf5f030c.visible = not has_stats

	if has_stats:
		fill_block(_o54569588, attack_stats, _o3f4666c4)
		fill_block(_o9fae5788, defense_stats, _o3f4666c4)
		fill_block(_o8718cb1b, bonuses, _o49a06717)
	else:
		description_row.set_text(Utils._o21becd7d(description))


		_ocf5f030c.scroll_vertical = 0

	_o86abd3a9()
	_o2dbf0c4a()


func display() -> void :

	amount_input._oa1252523(count if count > 0 else 10000)
	amount_input.set_amount(1)

	open()


	if not Modules._o8fc0f70e:
		TextEntry.request(amount_input.field, "ENTER_AMOUNT")


	if InputDeviceManager._ode4fd6e0():
		amount_input._ob3ba77c6()









func fill_block(block: PopupStatBlock, values: Dictionary, figures: Array) -> void :
	block.visible = Utils._oaaa10845(values)

	if not block.visible:
		return

	var lines: Array = []

	for figure in figures:
		lines.append([tr(figure[1]), str(int(values.get(figure[0], 0)))])

	block.populate(lines)





func _o86abd3a9() -> void :
	requirement_row.visible = requirements.skill != -1

	if not requirement_row.visible:
		return

	requirement_row.set_text(_od52ae463())
	requirement_row.label.self_modulate = Color.from_string(Utils._of1a99818(requirements), Color.WHITE)



func _o2dbf0c4a() -> void :
	var formation: String = str(Utils._o18db31c8(item_key).get("petFormation", ""))

	_oe31e4bfa.visible = not formation.is_empty() and formation in StateHub._od650a7c6


	if not _oe31e4bfa.visible:
		return

	var definition: Dictionary = PetFormation._oa2d2261a(Utils._ob74447c1(), formation)

	_oe31e4bfa.set_text(tr("STORE_FORMATION_OWNED") % PetFormationPopup._o05298d50(formation, definition))
	_oe31e4bfa.label.self_modulate = _ob426712f




func _od52ae463() -> String:

	if requirements.second_skill == -1:
		return tr("ITEM_REQUIREMENT") % [int(requirements.level), Utils._o830c29c2(requirements.skill)]

	return tr("ITEM_REQUIREMENT_TWO") % [int(requirements.level), Utils._o830c29c2(requirements.skill), 
		int(requirements.second_level), Utils._o830c29c2(requirements.second_skill)]



func handle_accepted() -> void :
	var formatted: String = Utils._ob31cb750(amount_input.field.text)


	if not formatted.is_valid_int():
		return

	Network.send(Packets.Store, Opcodes.Store.Buy, {
		"key_string" = key, 
		"itemKey_string" = item_key, 
		"count_s32" = amount_input.get_amount()
	})

	close()

	accepted.emit()
