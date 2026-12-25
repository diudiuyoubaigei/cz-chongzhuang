class_name GiftExchange

extends Menu















@onready var _o7c4a7c75: Label = $"Frame/Container/Content/Panel/Scroll/Body/Intro"
@onready var _o37118c50: Label = $"Frame/Container/Content/Panel/Scroll/Body/Wishes"


@onready var clue_grid: GridContainer = $"Frame/Container/Content/Panel/Scroll/Body/Clues"


@onready var _oa874f4df: HBoxContainer = $"Frame/Container/Content/Panel/Scroll/Body/Gift"
@onready var _o458ae605: NinePatchRect = $"Frame/Container/Content/Panel/Scroll/Body/Gift/Slot"
@onready var _ofb22d8ac: TextureRect = $"Frame/Container/Content/Panel/Scroll/Body/Gift/Slot/Icon"
@onready var _o09d61529: Label = $"Frame/Container/Content/Panel/Scroll/Body/Gift/Label"


@onready var match_button: Button = $"Frame/Container/Content/Panel/Scroll/Body/Match"


@onready var back_button: Button = $"Frame/Container/Content/Footer/Elements/Back"
@onready var date_label: Label = $"Frame/Container/Content/Footer/Elements/Date"
@onready var action_button: Button = $"Frame/Container/Content/Footer/Elements/Action"


@onready var _of18df5fe: Button = $"Clue Template"




@onready var wrap_confirm: MenuPopup = $"Wrap Confirm"


@onready var _oa4ea0e53: Label = $"Wrap Confirm/Frame/Container/Content/Body/Info/Label"



@onready var _o1606a6b0: PopupButtons = $"Wrap Confirm/Frame/Container/Content/Body/Buttons"






var inventory: Inventory


var state: Dictionary = {}


var picked: Array[String] = []


var _od3ed8cd6: int = -1






const _o8674783c: String = "winterlight_wrapping_paper"


const _oa709a800: String = "GIFT_EXCHANGE_CLUE_"







signal guide_requested()






func _ready() -> void :
	back_button.pressed.connect(guide_requested.emit)
	action_button.pressed.connect(_o6cfc36be)
	match_button.pressed.connect(_of53b1eeb)


	back_overlays = [wrap_confirm]


	register_popups([wrap_confirm])

	wrap_confirm.set_title("GIFT_EXCHANGE_WRAP")
	_o1606a6b0._o1c05e338("CONFIRM", "CANCEL")
	wrap_confirm.accepted.connect(_o0e4a6317)

	draw()




func _oce8466ad(new_inventory: Inventory) -> void :
	inventory = new_inventory


	if not inventory.updated.is_connected(_o775d1dd7):
		inventory.updated.connect(_o775d1dd7)





func _o3285d6ae(info: Dictionary) -> void :
	var docked: bool = _o67871f8a()

	state = info


	if get_stage() != Enums.GiftExchangeStage.Signup:
		picked.clear()


	if get_stage() != Enums.GiftExchangeStage.Letter:
		wrap_confirm.close()
		_od3ed8cd6 = -1


	match_button.disabled = false

	draw()

	if docked != _o67871f8a():
		docking_changed.emit()


func open() -> void :

	match_button.disabled = false

	draw()

	super.open()


func close(_unused = null) -> void :
	if not visible:
		return

	wrap_confirm.close()
	_od3ed8cd6 = -1

	if inventory:
		inventory._oecb4c6db()

	super.close()


func _o67871f8a() -> bool:
	return super._o67871f8a() and get_stage() == Enums.GiftExchangeStage.Letter


func get_stage() -> int:
	return int(state.get("stage", Enums.GiftExchangeStage.None))


func draw() -> void :
	var stage: int = get_stage()

	_o7c4a7c75.text = _o39704953(stage)
	_o37118c50.text = _oc6700902(stage)
	_o37118c50.visible = not _o37118c50.text.is_empty()

	_ocf6cc139(stage)
	_o65cbc5d7(stage)
	_o1510650a(stage)

	match_button.visible = stage == Enums.GiftExchangeStage.Reveal and bool(state.get("can_match", false))

	refresh_reservations()




func _o39704953(stage: int) -> String:
	match stage:
		Enums.GiftExchangeStage.Signup:
			return tr("GIFT_EXCHANGE_SIGNUP_INTRO")
		Enums.GiftExchangeStage.Signed:
			return tr("GIFT_EXCHANGE_SIGNED_INTRO")
		Enums.GiftExchangeStage.Elsewhere:
			return tr("GIFT_EXCHANGE_ELSEWHERE_INTRO").replace("{{name}}", String(state.get("elsewhere", "")))
		Enums.GiftExchangeStage.Letter:
			return tr("GIFT_EXCHANGE_LETTER_INTRO")
		Enums.GiftExchangeStage.Wrapped:
			return tr("GIFT_EXCHANGE_WRAPPED_INTRO")
		Enums.GiftExchangeStage.Reveal:
			return _o31a7c108()
		Enums.GiftExchangeStage.Missed:
			return tr("GIFT_EXCHANGE_MISSED_INTRO")

	return tr("GIFT_EXCHANGE_NONE_INTRO")


func _o31a7c108() -> String:
	var giver: String = String(state.get("giver", ""))
	var item: String = get_item_name(String(state.get("gift_key", "")), int(state.get("gift_count", 0)))

	match int(state.get("received", Enums.GiftExchangeGift.None)):
		Enums.GiftExchangeGift.Gift:

			if bool(state.get("matched", false)):
				return tr("GIFT_EXCHANGE_REVEAL_GIFT").replace("{{name}}", giver).replace("{{item}}", item) + "\n" + tr("GIFT_EXCHANGE_MATCHED")

			return tr("GIFT_EXCHANGE_REVEAL_GIFT").replace("{{name}}", giver).replace("{{item}}", item)
		Enums.GiftExchangeGift.Keepsake:
			return tr("GIFT_EXCHANGE_REVEAL_KEEPSAKE").replace("{{name}}", giver).replace("{{item}}", item)
		Enums.GiftExchangeGift.Present:
			return tr("GIFT_EXCHANGE_REVEAL_PRESENT")

	return tr("GIFT_EXCHANGE_REVEAL_NONE")




func _oc6700902(stage: int) -> String:

	if stage == Enums.GiftExchangeStage.Letter or stage == Enums.GiftExchangeStage.Wrapped:
		return tr("GIFT_EXCHANGE_THEIR_WISHES").replace("{{a}}", _o5026e514(state.get("wish_a", ""))).replace("{{b}}", _o5026e514(state.get("wish_b", "")))


	if stage == Enums.GiftExchangeStage.Signed:
		return tr("GIFT_EXCHANGE_YOUR_WISHES").replace("{{a}}", _o5026e514(state.get("own_a", ""))).replace("{{b}}", _o5026e514(state.get("own_b", "")))

	return ""




func _ocf6cc139(stage: int) -> void :
	for child in clue_grid.get_children():
		clue_grid.remove_child(child)
		child.queue_free()

	clue_grid.visible = stage == Enums.GiftExchangeStage.Signup

	if not clue_grid.visible:
		return

	for clue in state.get("clues", []):
		var button: Button = _of18df5fe.duplicate() as Button

		button.visible = true
		button.text = _o5026e514(clue)
		button.set_meta("clue", String(clue))
		button.set_pressed_no_signal(clue in picked)
		button.toggled.connect(_obe9d4f0b.bind(String(clue)))

		clue_grid.add_child(button)




func _o65cbc5d7(stage: int) -> void :
	var key: String = ""
	var count: int = 0

	if stage == Enums.GiftExchangeStage.Wrapped:
		key = String(state.get("wrapped_key", ""))
		count = int(state.get("wrapped_count", 0))
	elif stage == Enums.GiftExchangeStage.Reveal:
		key = String(state.get("gift_key", ""))
		count = int(state.get("gift_count", 0))

	_oa874f4df.visible = not key.is_empty()

	if key.is_empty():
		return

	_ofb22d8ac.texture = Resources.get_item_icon(key)
	_o458ae605.texture = Resources._o2f5f2a1b(int(Utils._o18db31c8(key).get("rarity", Modules.ItemRarity.Common)), key)


	var line: String = "GIFT_EXCHANGE_WRAPPED_GIFT" if stage == Enums.GiftExchangeStage.Wrapped else "GIFT_EXCHANGE_OPENED_GIFT"

	_o09d61529.text = tr(line).replace("{{item}}", get_item_name(key, count))




func _o1510650a(stage: int) -> void :
	var waiting_draw: bool = stage == Enums.GiftExchangeStage.Signup or stage == Enums.GiftExchangeStage.Signed
	var waiting_reveal: bool = stage == Enums.GiftExchangeStage.Letter or stage == Enums.GiftExchangeStage.Wrapped

	if waiting_draw:
		date_label.text = tr("GIFT_EXCHANGE_DRAW_DATE").replace("{{date}}", Utils._o3b94163b(int(state.get("draw", 0))))
	elif waiting_reveal:
		date_label.text = tr("GIFT_EXCHANGE_REVEAL_DATE").replace("{{date}}", Utils._o3b94163b(int(state.get("reveal", 0))))
	else:
		date_label.text = ""


	if stage == Enums.GiftExchangeStage.Letter:
		date_label.text = tr("GIFT_EXCHANGE_LETTER_HINT") + "\n" + date_label.text

	action_button.visible = stage == Enums.GiftExchangeStage.Signup
	action_button.disabled = picked.size() != 2





func _obe9d4f0b(pressed: bool, clue: String) -> void :
	if pressed and clue not in picked:
		picked.append(clue)
	elif not pressed:
		picked.erase(clue)


	if picked.size() > 2:
		picked.pop_front()


	for child in clue_grid.get_children():
		var button: Button = child as Button

		button.set_pressed_no_signal(String(button.get_meta("clue", "")) in picked)

	action_button.disabled = picked.size() != 2


func _o6cfc36be() -> void :

	if get_stage() != Enums.GiftExchangeStage.Signup or picked.size() != 2:
		return

	Network.send(Packets.GiftExchange, Opcodes.GiftExchange.Signup, {
		"first_string" = picked[0], 
		"second_string" = picked[1]
	})


func _of53b1eeb() -> void :
	match_button.disabled = true

	Network.send(Packets.GiftExchange, Opcodes.GiftExchange.Match)





func _ob80d8660(slot_index: int, count: int = 1) -> void :
	if get_stage() != Enums.GiftExchangeStage.Letter or not inventory:
		return

	var slot: SlotElement = inventory.grid.get_child(slot_index) as SlotElement


	if not slot or slot.is_empty() or slot.is_locked() or _o033a9547(slot):
		return

	_od3ed8cd6 = slot_index
	_oa4ea0e53.text = tr("GIFT_EXCHANGE_WRAP_CONFIRM").replace("{{item}}", get_item_name(slot.key, slot.count))

	wrap_confirm.open()


func _o0e4a6317() -> void :
	wrap_confirm.close()

	if _od3ed8cd6 < 0:
		return

	Network.send(Packets.GiftExchange, Opcodes.GiftExchange.Wrap, {"index_short" = _od3ed8cd6})

	_od3ed8cd6 = -1





func _o775d1dd7(type: Modules.ContainerType, key: String) -> void :
	if visible:
		refresh_reservations()


func refresh_reservations() -> void :
	if not inventory or not visible:
		return

	var letter: bool = get_stage() == Enums.GiftExchangeStage.Letter

	for child in inventory.grid.get_children():
		var slot: SlotElement = child as SlotElement

		if not slot:
			continue

		if letter and not slot.is_empty() and _o033a9547(slot):
			slot._ofa41f7ba()
		else:
			slot.unreserve()





func _o033a9547(slot: SlotElement) -> bool:
	return slot.key == _o8674783c or slot.noted or slot.untradeable or slot.locked




func _o5026e514(clue: String) -> String:
	if clue.is_empty():
		return ""

	return tr(_oa709a800 + clue.to_upper())





func get_item_name(key: String, count: int) -> String:
	var item: String = Utils._o18db31c8(key).get("name", key)

	return item if count <= 1 else "%s x %s" % [Utils._odaa9ab7d(count), item]
