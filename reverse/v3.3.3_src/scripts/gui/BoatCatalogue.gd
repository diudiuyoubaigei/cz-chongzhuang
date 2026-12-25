class_name BoatCatalogue

extends ListInterface






















@onready var detail_name: Label = $"Frame/Container/Content/Detail/Inner/Name"


@onready var _o935a7c62: Label = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Description Body/Description"


@onready var _oa2ddc184: Label = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Stats Group/Body/Stats/Capacity/Value"
@onready var _od15873c9: Label = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Stats Group/Body/Stats/Hold/Value"
@onready var _o44b78ad1: Label = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Stats Group/Body/Stats/Deck/Value"
@onready var _o39b1e45b: Label = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Stats Group/Body/Stats/Speed/Value"
@onready var _odd745754: Label = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Stats Group/Body/Stats/Stacking/Value"


@onready var _ofca93b84: PanelContainer = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Stow Note"


@onready var upgrades_group: VBoxContainer = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Upgrades Group"
@onready var _o1c854528: VBoxContainer = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Upgrades Group/Body/List"


@onready var _o44893e4a: Label = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Upgrades Group/Body/List/Ironman"


@onready var paint_group: VBoxContainer = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group"
@onready var _ob0a03847: Label = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Membership"


@onready var part_tabs: Array[Button] = [
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Parts/Hull", 
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Parts/Trim", 
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Parts/Sail", 
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Parts/Accent"
]


@onready var _ofafe1d94: Label = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Choice"


@onready var _oc539aedc: GridContainer = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Paints"


@onready var _oebd2773a: Label = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Animated"
@onready var _o844115bc: GridContainer = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Animated Paints"


@onready var sail_pattern_options: Array[BoatLiveryOption] = [
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Sail Pattern/Plain", 
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Sail Pattern/Stripes", 
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Sail Pattern/Band", 
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Sail Pattern/Emblem"
]
@onready var hull_pattern_options: Array[BoatLiveryOption] = [
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Hull Pattern/None", 
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Hull Pattern/Single", 
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Hull Pattern/Double"
]


@onready var _oc7725eca: Button = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Buttons/Reset"
@onready var apply_button: Button = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Buttons/Apply"


@onready var _o425ef3d8: TextureRect = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Preview/Stage/Hull"
@onready var _occ274df2: TextureRect = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Preview/Stage/Mast"
@onready var _oef881a8b: Button = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Preview/Rotate Left"
@onready var _o9f777d94: Button = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Paint Group/Body/List/Preview/Rotate Right"


@onready var _oc517e7db: VBoxContainer = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Price Group"


@onready var _oe6ba739c: HBoxContainer = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Price Group/Body/List/Price"
@onready var _oc3c011a7: Label = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Price Group/Body/List/Price/Key"
@onready var _o6cc54289: Label = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Price Group/Body/List/Price/Value"


@onready var _o7141855d: RichTextLabel = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Price Group/Body/List/Price/Full"


@onready var _oec951923: VBoxContainer = $"Frame/Container/Content/Detail/Inner/Scroll/Sections/Price Group/Body/List/Member Prices"
@onready var _o43e4ba80: Array[HBoxContainer] = [
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Price Group/Body/List/Member Prices/None", 
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Price Group/Body/List/Member Prices/Tier 1", 
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Price Group/Body/List/Member Prices/Tier 2", 
	$"Frame/Container/Content/Detail/Inner/Scroll/Sections/Price Group/Body/List/Member Prices/Tier 3"
]


@onready var _oa6ed5f08: PanelContainer = $"Frame/Container/Content/Detail/Inner/Pre-Sale"
@onready var _o9892b4f7: Label = $"Frame/Container/Content/Detail/Inner/Pre-Sale/Body/Badge"
@onready var _ob861c57b: Label = $"Frame/Container/Content/Detail/Inner/Pre-Sale/Body/Note"


@onready var action_button: Button = $"Frame/Container/Content/Detail/Inner/Action"


@onready var frame: NinePatchRect = $"Frame"




@onready var picker_popup: ColourPickerPopup = $"Colour Picker Popup"



@onready var _o1fbde42e: TextureRect = $"Colour Picker Popup/Frame/Container/Content/Body/Preview/Stage/Hull"
@onready var _o48aaf69c: TextureRect = $"Colour Picker Popup/Frame/Container/Content/Body/Preview/Stage/Mast"
@onready var _o05266c8e: Button = $"Colour Picker Popup/Frame/Container/Content/Body/Preview/Rotate Left"
@onready var _o4cee59e3: Button = $"Colour Picker Popup/Frame/Container/Content/Body/Preview/Rotate Right"












var _o6d1eea5b: Array[Dictionary] = [
	{"node": "Speed", "upgrade": Modules.BoatUpgrade.Speed, "level": "speed_level", "max": "speed_max", "cost": "speed_cost", "value": "speed"}, 
	{"node": "Turn", "upgrade": Modules.BoatUpgrade.Turn, "level": "turn_level", "max": "turn_max", "cost": "turn_cost", "value": "turn"}, 
	{"node": "Hold", "upgrade": Modules.BoatUpgrade.Hold, "level": "hold_level", "max": "hold_max", "cost": "hold_cost", "value": "hold"}, 
	{"node": "Crew", "upgrade": Modules.BoatUpgrade.Crew, "level": "crew_level", "max": "crew_max", "cost": "crew_cost", "value": "crew"}, 
	{"node": "Stack", "upgrade": Modules.BoatUpgrade.Stack, "level": "stack_level", "max": "stack_max", "cost": "stack_cost", "value": "stack"}
]


var viewed_tier: String = ""



var saved_livery: Dictionary = BoatLivery.create()
var edit_livery: Dictionary = BoatLivery.create()


var _o186c703f: String = ""


var selected_part: int = Modules.BoatPart.Hull


var _obe84256b: Array[BoatLiveryOption] = []


var _o7071d2fa: Array[BoatLiveryOption] = []



var buying: String = ""


var _o63ffae5f: int = 0


var paint_clock: float = -1.0


var mixing: bool = false


var mixed_colour: Color = _o2f47fb10



var _o686d4f47: Dictionary = {}





var preview_step: int = 0


var _oca393424: Dictionary = {}







const _o2f47fb10: Color = Color(0.392157, 0.219608, 0.360784)


const _ob6c3b594: PackedScene = preload("res://resources/boats/boat_livery_option.tscn")


const _of3fdb585: Texture2D = preload("res://images/sprites/items/token.png")


const _o08a99363: String = "token"


const _o63a89406: float = 10.0


const _obc8b5ae5: Color = Color(1, 1, 0, 1)


const _o59cb6a46: Array[String] = [
	"SHIPYARD_MEMBERS_NONE", "SHIPYARD_MEMBERS_TIER_1", "SHIPYARD_MEMBERS_TIER_2", "SHIPYARD_MEMBERS_TIER_3"
]


const _o082e39e5: Array[String] = [
	"JANUARY", "FEBRUARY", "MARCH", "APRIL", "MAY", "JUNE", "JULY", "AUGUST", "SEPTEMBER", "OCTOBER", "NOVEMBER", 
	"DECEMBER"
]


const _o325e7d47: Texture2D = preload("res://images/interface/icons/boat_paint_as_drawn.png")
const _o9e68dad7: Array[Texture2D] = [
	preload("res://images/interface/icons/boat_sail_plain.png"), 
	preload("res://images/interface/icons/boat_sail_stripes.png"), 
	preload("res://images/interface/icons/boat_sail_band.png"), 
	preload("res://images/interface/icons/boat_sail_emblem.png")
]
const _o3d5375cd: Array[Texture2D] = [
	preload("res://images/interface/icons/boat_hull_none.png"), 
	preload("res://images/interface/icons/boat_hull_single.png"), 
	preload("res://images/interface/icons/boat_hull_double.png")
]






func _ready() -> void :

	list_container = $"Frame/Container/Content/List Pane/Scroll/List"
	row_scene = preload("res://resources/boats/boat_element.tscn")

	super._ready()

	action_button.pressed.connect(_o6cfc36be)


	register_popups([picker_popup])

	_oe014f1b1()
	_o0aee136e()
	_o7e73dca3()
	_o2901042c()





func close(_unused = null) -> void :
	if not visible:
		return

	picker_popup.close()

	super.close()



func _o885c6528() -> void :
	var clock: float = BoatLivery._oe9db5163()


	if is_equal_approx(clock, paint_clock):
		return

	paint_clock = clock

	for option in _o7071d2fa:
		option.tick(clock)

	for rect in [_o425ef3d8, _occ274df2, _o1fbde42e, _o48aaf69c]:
		BoatLivery.tick(rect, clock)



func _oe014f1b1() -> void :
	for track in _o6d1eea5b:
		var buy: Button = _o1c854528.get_node(track.node + "/Buy")

		buy.pressed.connect(_o68cdc126.bind(track.upgrade))


func _o0aee136e() -> void :
	for index in range(part_tabs.size()):
		part_tabs[index].pressed.connect(_oba5a3409.bind(index))

	for index in range(sail_pattern_options.size()):
		sail_pattern_options[index]._oe62b22ad(index, _o9e68dad7[index])
		sail_pattern_options[index].pressed.connect(_o04421124.bind(index))

	for index in range(hull_pattern_options.size()):
		hull_pattern_options[index]._oe62b22ad(index, _o3d5375cd[index])
		hull_pattern_options[index].pressed.connect(_obb44ad62.bind(index))

	_oc7725eca.pressed.connect(_o523a52a5)
	apply_button.pressed.connect(_o1c8225ba)


	for pair in [[_oef881a8b, -1], [_o9f777d94, 1], [_o05266c8e, -1], [_o4cee59e3, 1]]:
		(pair[0] as Button).pressed.connect(handle_rotate_pressed.bind(pair[1]))



func _o2901042c() -> void :
	for stale in _obe84256b + _o7071d2fa:
		stale.get_parent().remove_child(stale)
		stale.queue_free()

	_obe84256b.clear()
	_o7071d2fa.clear()

	var as_drawn: BoatLiveryOption = add_paint_option(_oc539aedc, _obe84256b)

	as_drawn._oe62b22ad("", _o325e7d47)

	for key in Utils._o5011fbfe:

		if BoatLivery._o3c124147(key):
			add_paint_option(_o844115bc, _o7071d2fa).show_paint(key)
		else:
			add_paint_option(_oc539aedc, _obe84256b).show_paint(key)

	add_paint_option(_oc539aedc, _obe84256b)._obe9974f7("")


	_oebd2773a.visible = not _o7071d2fa.is_empty()
	_o844115bc.visible = not _o7071d2fa.is_empty()





func add_paint_option(grid: GridContainer, options: Array[BoatLiveryOption]) -> BoatLiveryOption:
	var option: BoatLiveryOption = _ob6c3b594.instantiate() as BoatLiveryOption

	grid.add_child(option)
	options.append(option)

	option.pressed.connect(_o7f98c7a2.bind(option))

	return option





func _o7e73dca3() -> void :

	picker_popup.channels._o286b5a06(false)
	picker_popup.previewed.connect(_o19693b8a)

	picker_popup.accepted.connect(_o7eee6cb2)


	picker_popup.membership_requested.connect(_oc1b00fa0)


	picker_popup.visibility_changed.connect(_o7b91a834)



func _obe9a1c0e(info: Dictionary) -> void :

	buying = ""

	set_items(info.tiers)


	if viewed_tier.is_empty() or _of0872072(viewed_tier).is_empty():
		viewed_tier = StateHub.vehicle._o54e255f8()

	select_tier(viewed_tier)


func _o4ad0108a(row_key: String) -> void :
	select_tier(row_key)


func select_tier(tier: String) -> void :
	var data: Dictionary = _of0872072(tier)

	if data.is_empty():
		return

	viewed_tier = tier


	for row_key in rows_by_key:
		rows_by_key[row_key].set_pressed_no_signal(row_key == tier)

	detail_name.text = tr(data.get("name", ""))
	_o935a7c62.text = tr(data.get("description", ""))

	_oa2ddc184.text = str(_o166d12a1(data, "crew", "capacity"))
	_od15873c9.text = str(_o166d12a1(data, "hold", "holdSlots"))
	_o44b78ad1.text = "%dx%d" % [data.get("deckWidth", 0), data.get("deckHeight", 0)]
	_o39b1e45b.text = _o9d656241(_o166d12a1(data, "speed", "movementSpeed"))

	_odd745754.text = _o30b722c2(_o166d12a1(data, "stack", "stackSize"))

	_oc517e7db.visible = not data.owned
	_oc3c011a7.text = tr(data.get("name", ""))
	_o6cc54289.text = Utils._odaa9ab7d(data.get("price", 0)) + "g"


	_ofca93b84.visible = data.owned and data.state != Modules.BoatState.Stowed

	_o6955d141(data)
	_o6375997d(data)
	_oe81fca1c(data)
	update_action(data)





func _o6955d141(data: Dictionary) -> void :
	var pre_sale: bool = data.get("pre_sale", false)
	var discount: int = int(data.get("discount", 0))

	_oa6ed5f08.visible = pre_sale


	_o7141855d.visible = pre_sale and discount > 0

	_oa4bca249(data)

	if not pre_sale:
		return


	_o9892b4f7.text = (tr("SHIPYARD_PRE_SALE_OFF") % discount) if discount > 0 else tr("SHIPYARD_PRE_SALE")
	_ob861c57b.text = tr("SHIPYARD_PRE_SALE_OWNED") if data.owned else tr("SHIPYARD_PRE_SALE_BUY")
	_o7141855d.text = "[s]%sg[/s]" % Utils._odaa9ab7d(int(data.get("full_price", 0)))





func _oa4bca249(data: Dictionary) -> void :
	var ladder: Array = data.get("ladder", [])


	_oec951923.visible = data.get("pre_sale", false) and not ladder.is_empty()
	_oe6ba739c.visible = not _oec951923.visible

	if not _oec951923.visible:
		return

	var own: int = int(data.get("membership", Enums.SubscriptionTier.None))

	for index in range(_o43e4ba80.size()):
		var row: HBoxContainer = _o43e4ba80[index]
		var title: Label = row.get_node("Key")
		var discount: Label = row.get_node("Discount")
		var value: Label = row.get_node("Value")


		row.visible = index < ladder.size()

		if not row.visible:
			continue

		discount.text = tr("SHIPYARD_DISCOUNT_OFF") % int(ladder[index].discount)
		value.text = Utils._odaa9ab7d(int(ladder[index].price)) + "g"


		if index == own:
			title.text = tr("SHIPYARD_YOUR_PRICE") % tr(_o59cb6a46[index])
		else:
			title.text = _o59cb6a46[index]

		for label in [title, discount, value]:

			if index == own:
				label.add_theme_color_override("font_color", _obc8b5ae5)
			else:
				label.remove_theme_color_override("font_color")







func _o6375997d(data: Dictionary) -> void :

	upgrades_group.visible = data.owned

	if not data.owned:
		return

	var refittable: bool = data.state == Modules.BoatState.Stowed
	var ultimate: bool = _oc98dbf9d()
	var shut: bool = false

	for track in _o6d1eea5b:
		var row: HBoxContainer = _o1c854528.get_node(track.node)
		var ceiling: int = int(data.get(track.max, 0))


		row.visible = ceiling > 0

		if not row.visible:
			continue

		var cost: int = int(data.get(track.cost, 0))
		var buy: Button = row.get_node("Buy")

		(row.get_node("Level") as Label).text = "%d / %d" % [int(data.get(track.level, 0)), ceiling]
		(row.get_node("Value") as Label).text = _oe4fb10f7(data, track)


		buy.text = tr("SHIPYARD_MAXED") if cost <= 0 else Utils._odaa9ab7d(cost) + "g"


		var locked: bool = ultimate and _odc8f121d(int(track.upgrade))

		buy.disabled = cost <= 0 or not refittable or locked
		shut = shut or locked


	_o44893e4a.visible = shut











func _oe81fca1c(data: Dictionary) -> void :

	paint_group.visible = data.owned

	if not data.owned:
		return

	var livery: Dictionary = data.get("livery", BoatLivery.create())


	if _o186c703f != viewed_tier or not BoatLivery.matches(saved_livery, livery):
		saved_livery = livery.duplicate()
		edit_livery = livery.duplicate()
		_o186c703f = viewed_tier

	_o6756e601()


func _o6756e601() -> void :
	var data: Dictionary = _of0872072(viewed_tier)
	var refittable: bool = not data.is_empty() and data.state == Modules.BoatState.Stowed
	var member: bool = _o7cca90d3()
	var part: String = BoatLivery.PARTS[selected_part]
	var paint: String = str(edit_livery.get(part, ""))


	_ob0a03847.visible = not member

	for index in range(part_tabs.size()):
		part_tabs[index].set_pressed_no_signal(index == selected_part)

	for option in _obe84256b:
		var custom: bool = option._o41b78c7e


		if custom:
			option._obe9974f7(paint if BoatLivery.is_custom(paint) else "")

		option.set_pressed_no_signal(BoatLivery.is_custom(paint) if custom else str(option.value) == paint)
		option._o8b3f5bcd( not member and not _o5e43c4c8(part, option))
		option.disabled = not refittable


	for option in _o7071d2fa:
		var key: String = str(option.value)

		option.set_pressed_no_signal(key == paint)
		option._o8b3f5bcd(false)
		option._o8fe03f20(StateHub.vehicle._od2d36744(key), StateHub.vehicle._o2bb1b6d4(key))
		option.disabled = not refittable

	_ofafe1d94.text = _o27772b52(paint)

	_o33d0ad0b(sail_pattern_options, BoatLivery._oba96718a, member, refittable, 
		Callable(BoatLivery, "is_free_sail_pattern"))
	_o33d0ad0b(hull_pattern_options, BoatLivery._o8fe164c4, member, refittable, 
		Callable(BoatLivery, "is_free_hull_pattern"))


	var changed: bool = not BoatLivery.matches(edit_livery, saved_livery)

	_oc7725eca.disabled = not changed

	_oe42dc424(changed and refittable)
	_o24a4d6d4()








func _oe42dc424(can_apply: bool) -> void :
	var pending: String = _odccd0a89()

	if pending.is_empty():
		apply_button.text = tr("SHIPYARD_LIVERY_APPLY")
		apply_button.icon = null
		apply_button.disabled = not can_apply

		return

	if not StateHub.vehicle._o2bb1b6d4(pending):
		apply_button.text = tr("SHIPYARD_PAINT_NOT_ON_SALE")
		apply_button.icon = null
		apply_button.disabled = true

		return

	apply_button.text = tr("SHIPYARD_PAINT_BUY") % Utils._odaa9ab7d(BoatLivery._o3a76dd40(pending))
	apply_button.icon = _of3fdb585
	apply_button.disabled = not buying.is_empty() or not _o37bfe348()



func _odccd0a89() -> String:
	var order: Array[int] = [selected_part]

	for index in range(BoatLivery.PARTS.size()):
		if index != selected_part:
			order.append(index)

	for index in order:
		var paint: String = str(edit_livery.get(BoatLivery.PARTS[index], ""))

		if BoatLivery._o3c124147(paint) and not StateHub.vehicle._od2d36744(paint):
			return paint

	return ""





func _o27772b52(paint: String) -> String:
	var paint_name: String = _o0cb15bcd(paint)


	if not BoatLivery._o3c124147(paint):
		return paint_name


	if StateHub.vehicle._od2d36744(paint):
		return tr("SHIPYARD_PAINT_OWNED") % paint_name

	var season: Vector2i = BoatLivery.get_season(paint)
	var text: String = paint_name


	if StateHub.vehicle._o2bb1b6d4(paint):
		text = tr("SHIPYARD_PAINT_PRICE") % [paint_name, Utils._odaa9ab7d(BoatLivery._o3a76dd40(paint))]

	if season == Vector2i.ZERO:
		return text

	return text + ". " + tr("SHIPYARD_PAINT_SEASON") % [tr(_o082e39e5[season.x - 1]), tr(_o082e39e5[season.y - 1])]









func _o33d0ad0b(options: Array[BoatLiveryOption], field: String, member: bool, refittable: bool, 
		is_free: Callable) -> void :
	var chosen: int = int(edit_livery[field])

	for index in range(options.size()):
		options[index].set_pressed_no_signal(index == chosen)
		options[index]._o8b3f5bcd( not member and not is_free.call(index) and index != int(saved_livery[field]))
		options[index].disabled = not refittable









func _o5e43c4c8(part: String, option: BoatLiveryOption) -> bool:
	var saved: String = str(saved_livery.get(part, ""))


	if option._o41b78c7e:
		return BoatLivery.is_custom(saved)


	if BoatLivery._o3c124147(str(option.value)):
		return true

	return BoatLivery._ofb041f7a(str(option.value)) or str(option.value) == saved




func _o0cb15bcd(paint: String) -> String:

	if paint.is_empty():
		return tr("SHIPYARD_AS_DRAWN")

	if BoatLivery.is_custom(paint):
		return tr("SHIPYARD_CUSTOM_PAINT")

	return tr(str(Utils._oa95857f2(paint).get("name", paint)))




func update_action(data: Dictionary) -> void :
	if not data.owned:
		action_button.text = tr("BUY") + " " + Utils._odaa9ab7d(data.get("price", 0)) + "g"
		action_button.disabled = false
	elif data.state == Modules.BoatState.Adrift:
		action_button.text = tr("SHIPYARD_RECOVER") % (Utils._odaa9ab7d(data.recovery_fee) + "g")
		action_button.disabled = false
	elif data.get("pre_sale", false):
		action_button.text = tr("SHIPYARD_PRE_SALE_LOCKED")
		action_button.disabled = true
	elif not data.selected:
		action_button.text = tr("SHIPYARD_SELECT")
		action_button.disabled = false
	else:
		action_button.text = tr("SHIPYARD_ACTIVE")
		action_button.disabled = true



func _o6cfc36be() -> void :
	var data: Dictionary = _of0872072(viewed_tier)

	if data.is_empty():
		return


	if not data.owned:
		send_purchase(viewed_tier, int(data.get("price", 0)))

		return

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	if data.state == Modules.BoatState.Adrift:
		game._oae756684(viewed_tier)
	elif not data.selected and not data.get("pre_sale", false):

		game._o1c47b148(viewed_tier)





func send_purchase(tier: String, price: int) -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	game._oa7afd5fb(tier, price)





func _o68cdc126(upgrade: int) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	game._o54d4b8cc(viewed_tier, upgrade)




func _oba5a3409(part: int) -> void :
	selected_part = part

	_o6756e601()




func _o7f98c7a2(option: BoatLiveryOption) -> void :
	var part: String = BoatLivery.PARTS[selected_part]


	if option._o41b78c7e:
		open_mixer()

		return


	if option.locked:
		open_locked(_o204fe364(part, option.value))

		return

	edit_livery[part] = str(option.value)

	_o6756e601()




func _o04421124(pattern: int) -> void :
	choose_pattern(BoatLivery._oba96718a, pattern, sail_pattern_options[pattern].locked)




func _obb44ad62(pattern: int) -> void :
	choose_pattern(BoatLivery._o8fe164c4, pattern, hull_pattern_options[pattern].locked)









func choose_pattern(field: String, pattern: int, locked: bool) -> void :
	var choice: Dictionary = _o204fe364(field, pattern)

	_o36511d72(choice)


	if locked:
		open_locked(choice)

		return

	edit_livery = choice

	_o6756e601()




func _o36511d72(livery: Dictionary) -> void :
	var patterned: bool = int(livery[BoatLivery._oba96718a]) != Modules.SailPattern.Plain\
	or int(livery[BoatLivery._o8fe164c4]) != Modules.HullPattern.None


	if patterned and str(livery.get("accent", "")).is_empty():
		livery["accent"] = _o9027f3df()






func _o9027f3df() -> String:
	var saved: String = str(saved_livery.get("accent", ""))


	if not _o7cca90d3():

		if not saved.is_empty():
			return saved

		for key in Utils._o5011fbfe:

			if BoatLivery._ofb041f7a(key):
				return key

		return ""

	for key in Utils._o5011fbfe:

		if not BoatLivery._ofb041f7a(key) and not BoatLivery._o3c124147(key):
			return key

	return "" if Utils._o5011fbfe.is_empty() else str(Utils._o5011fbfe.keys()[0])





func _o204fe364(field: String, value: Variant) -> Dictionary:
	var livery: Dictionary = edit_livery.duplicate()

	livery[field] = value

	return livery


func open_mixer() -> void :
	var paint: String = str(edit_livery.get(BoatLivery.PARTS[selected_part], ""))


	if not _o7cca90d3():
		put_back_custom()

		return

	mixing = true
	_o686d4f47 = {}


	mixed_colour = Color.html(paint) if BoatLivery.is_custom(paint) else _o2f47fb10

	picker_popup.set_title(tr("SHIPYARD_PAINT_TITLE") % tr(part_tabs[selected_part].text))
	picker_popup._od582a82b(true)

	_o24a4d6d4()

	picker_popup._oe7e49a83(mixed_colour)
	focus_overlay(picker_popup)



func put_back_custom() -> void :
	var part: String = BoatLivery.PARTS[selected_part]
	var saved: String = str(saved_livery.get(part, ""))


	if not BoatLivery.is_custom(saved):
		open_locked(edit_livery)

		return

	edit_livery[part] = saved

	_o6756e601()




func open_locked(preview: Dictionary) -> void :
	mixing = false
	_o686d4f47 = preview

	picker_popup.set_title("SHIPYARD_PAINT")
	picker_popup._od582a82b(false)

	_o24a4d6d4()

	picker_popup._oe7e49a83(_o2f47fb10)
	focus_overlay(picker_popup)




func _o19693b8a(colour: Color) -> void :
	mixed_colour = colour

	_o24a4d6d4()


func _o7eee6cb2() -> void :
	edit_livery[BoatLivery.PARTS[selected_part]] = "#" + mixed_colour.to_html(false).to_lower()

	picker_popup.close()

	_o6756e601()


func _o7b91a834() -> void :

	if picker_popup.visible:
		return

	mixing = false
	_o686d4f47 = {}

	_o24a4d6d4()


func _o523a52a5() -> void :
	edit_livery = saved_livery.duplicate()

	_o6756e601()



func _o1c8225ba() -> void :
	var pending: String = _odccd0a89()

	if pending.is_empty():
		send_livery(viewed_tier, edit_livery)

		return

	_oe2996c2c(pending)





func _oe2996c2c(paint: String) -> void :
	var price: int = BoatLivery._o3a76dd40(paint)
	var held: int = _o6c9e8448()
	var paint_name: String = _o0cb15bcd(paint)

	if held < price:
		ask_confirmation(tr("SHIPYARD_PAINT_SHORT") % [paint_name, Utils._odaa9ab7d(price), 
			Utils._odaa9ab7d(held)], _obacbfb82, "SHIPYARD_PAINT_GET_TOKENS", "CANCEL")

		return

	ask_confirmation(tr("SHIPYARD_PAINT_BUY_CONFIRM") % [paint_name, Utils._odaa9ab7d(price)], 
		_o5fea6de9.bind(paint, price), "BUY", "CANCEL")





func _o5fea6de9(paint: String, price: int) -> void :
	buying = paint
	_o63ffae5f += 1

	_o7d7989de(paint, price)
	_o6756e601()

	get_tree().create_timer(_o63a89406).timeout.connect(_oab60445f.bind(_o63ffae5f))




func _oab60445f(serial: int) -> void :

	if serial != _o63ffae5f or buying.is_empty():
		return

	Log.warning("No answer to the buy of %s after %d seconds." % [buying, int(_o63a89406)], "BoatCatalogue")

	buying = ""

	_o6756e601()





func show_notification(message: String, colour: String = "") -> void :
	if not buying.is_empty():
		buying = ""

		_o6756e601()

	super.show_notification(message, colour)


func _o6c9e8448() -> int:
	var held: int = 0

	for slot in StateHub.inventory.slots:
		if str(slot.get("key", "")) == _o08a99363:
			held += int(slot.get("count", 0))

	return held


func _o37bfe348() -> bool:
	return Network._o202f864b()





func _oc1b00fa0() -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	game.interface.toggle("in_app_store")


func _obacbfb82() -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	game.interface.in_app_store._o59798553(InAppStore.Tab.Tokens)
	game.interface.toggle("in_app_store")






func _o7d7989de(paint: String, price: int) -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.UnlockPaint, {
		"paint_string": paint, 
		"price_int": price
	})





func send_livery(tier: String, livery: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	game._oeeb8318b(tier, livery.duplicate())







func handle_rotate_pressed(step: int) -> void :
	preview_step = posmod(preview_step + step, BoatSheet._ocf4bd2b7)

	_o24a4d6d4()


func _o24a4d6d4() -> void :
	var art: Dictionary = _o3f89ea41(viewed_tier)


	if art.is_empty():
		return




	var index: int = posmod(preview_step + 2, BoatSheet._ocf4bd2b7)
	var flipped: bool = index > BoatSheet._o652d16a6
	var row: int = index if not flipped else BoatSheet._ocf4bd2b7 - index
	var livery: Dictionary = _od71f266d()

	for pair in [[_o425ef3d8, _occ274df2], [_o1fbde42e, _o48aaf69c]]:
		(pair[0] as TextureRect).flip_h = flipped
		(pair[1] as TextureRect).flip_h = flipped

		_o7afbb845(pair[0], art.hull, art.hull_mask, art, row, livery)
		_o7afbb845(pair[1], art.mast, art.mast_mask, art, row, livery)



func _od71f266d() -> Dictionary:
	if mixing:
		return _o204fe364(BoatLivery.PARTS[selected_part], "#" + mixed_colour.to_html(false).to_lower())

	if not _o686d4f47.is_empty():
		return _o686d4f47

	return edit_livery












func _o7afbb845(rect: TextureRect, sheet: Texture2D, mask: Texture2D, art: Dictionary, row: int, 
		livery: Dictionary) -> void :

	if sheet == null:
		return

	var cell: Vector2 = sheet.get_size() / Vector2(art.columns, art.rows)
	var atlas: AtlasTexture = rect.texture as AtlasTexture


	if atlas == null or atlas.atlas != sheet:
		atlas = AtlasTexture.new()
		atlas.atlas = sheet

		rect.texture = atlas


	atlas.region = Rect2(0.0, mini(row, int(art.rows) - 1) * cell.y, cell.x, cell.y)

	BoatLivery.apply(rect, mask, livery)












func _o3f89ea41(tier: String) -> Dictionary:
	if _oca393424.has(tier):
		return _oca393424[tier]

	var game: Game = get_tree().current_scene as Game
	var scene: PackedScene = game.entities._oe70426de(tier) if game else null
	var art: Dictionary = {}


	if scene == null:
		return art

	var rig: Boat = scene.instantiate() as Boat


	if rig != null:
		var hull_sprite: Sprite2D = rig.get_node_or_null("Hull")
		var mast_sprite: Sprite2D = rig.get_node_or_null("Mast")



		art = {
			"hull": hull_sprite.texture if hull_sprite != null and hull_sprite.texture != null
				else Resources._oc3880461(tier, BoatSheet._o39761fef), 
			"mast": mast_sprite.texture if mast_sprite != null and mast_sprite.texture != null
				else Resources._oc3880461(tier, BoatSheet._od1e99f6d), 
			"hull_mask": BoatLivery.get_mask(tier, BoatSheet._o39761fef), 
			"mast_mask": BoatLivery.get_mask(tier, BoatSheet._od1e99f6d), 
			"columns": maxi(rig.frames_per_direction, 1), 
			"rows": maxi(rig.direction_rows, 1)
		}

		rig.free()

	_oca393424[tier] = art

	return art






func _o7cca90d3() -> bool:
	var player: Player = _o3c6b2a4a()

	return player != null and player._o7cca90d3()





func _oc98dbf9d() -> bool:
	var player: Player = _o3c6b2a4a()

	return player != null and Utils._oc98dbf9d(player.account_type)






func _odc8f121d(upgrade: int) -> bool:
	return upgrade == Modules.BoatUpgrade.Hold or upgrade == Modules.BoatUpgrade.Stack


func _o3c6b2a4a() -> Player:
	var game: Game = get_tree().current_scene as Game

	return game.player if game else null









func _o166d12a1(data: Dictionary, wire_key: String, definition_key: String) -> int:

	return int(data.get(wire_key, 0)) if data.owned else int(data.get(definition_key, 0))






func _oe4fb10f7(data: Dictionary, track: Dictionary) -> String:

	if track.value == "speed":
		return _o9d656241(int(data.get("speed", 1000)))


	if track.value == "turn":
		return str(roundi(rad_to_deg(data.get("turn", 0.0))))


	if track.value == "stack":
		return _o30b722c2(int(data.get("stack", -1)))

	return str(int(data.get(track.value, 0)))




func _o30b722c2(stacking: int) -> String:

	return tr("SHIPYARD_STACKING_ITEM") if stacking <= 0 else str(stacking)





func _o9d656241(interval: int) -> String:
	return "%.1f" % (1000.0 / maxf(interval, 1.0))




func _of0872072(tier: String) -> Dictionary:
	return StateHub.vehicle._odc17a368(tier)



func _process(delta: float) -> void :
	super._process(delta)

	_o885c6528()
