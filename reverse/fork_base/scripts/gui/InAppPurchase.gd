class_name InAppStore

extends Menu




















@onready var _oafd63e8f: Button = $"Frame/Container/Content/Sections/Inner/Scroll/Grid/Membership"
@onready var _obc7c147d: Button = $"Frame/Container/Content/Sections/Inner/Scroll/Grid/Featured"
@onready var _of87d0cf1: Button = $"Frame/Container/Content/Sections/Inner/Scroll/Grid/Cosmetics"
@onready var _of43dd3d0: Button = $"Frame/Container/Content/Sections/Inner/Scroll/Grid/Cosmetic Sets"
@onready var _o4f47fbc2: Button = $"Frame/Container/Content/Sections/Inner/Scroll/Grid/Cosmetic Pieces"
@onready var _o5b82094d: Button = $"Frame/Container/Content/Sections/Inner/Scroll/Grid/Tokens"
@onready var _o2e43ce33: Button = $"Frame/Container/Content/Sections/Inner/Scroll/Grid/Misc"
@onready var _o2483479d: Button = $"Frame/Container/Content/Sections/Inner/Scroll/Grid/Pets"


@onready var token_amount_label: Label = $"Frame/Container/Header/Elements/Tokens/Amount"




@onready var _o833ff436: HBoxContainer = $"Frame/Container/Content/Panels/Catalogue Panel"


@onready var catalogue_search: LineEdit = $"Frame/Container/Content/Panels/Catalogue Panel/List Pane/Inner/Search"


@onready var catalogue_list: VBoxContainer = $"Frame/Container/Content/Panels/Catalogue Panel/List Pane/Inner/Scroll/List"


@onready var _od5b6ff24: Label = $"Frame/Container/Content/Panels/Catalogue Panel/List Pane/Loading"
@onready var _o1a7c7319: Label = $"Frame/Container/Content/Panels/Catalogue Panel/List Pane/Empty"
@onready var _o0240fa0a: Label = $"Frame/Container/Content/Panels/Catalogue Panel/List Pane/Search Empty"


@onready var preview: PlayerPreview = $"Frame/Container/Content/Panels/Catalogue Panel/Detail Pane/Preview"



@onready var item_stage: NinePatchRect = $"Frame/Container/Content/Panels/Catalogue Panel/Detail Pane/Stage"
@onready var _o3e74fada: PetFormationPreview = $"Frame/Container/Content/Panels/Catalogue Panel/Detail Pane/Stage/Formation"
@onready var _odce95383: CenterContainer = $"Frame/Container/Content/Panels/Catalogue Panel/Detail Pane/Stage/Bed"
@onready var item_icon: TextureRect = $"Frame/Container/Content/Panels/Catalogue Panel/Detail Pane/Stage/Bed/Icon"


@onready var _o1b35fe3a: ScrollContainer = $"Frame/Container/Content/Panels/Catalogue Panel/Detail Pane/Info/Scroll"
@onready var _o479ceffc: Label = $"Frame/Container/Content/Panels/Catalogue Panel/Detail Pane/Info/Scroll/Content/Name"
@onready var _o14507ae5: Label = $"Frame/Container/Content/Panels/Catalogue Panel/Detail Pane/Info/Scroll/Content/Description"


@onready var catalogue_purchase_button: Button = $"Frame/Container/Content/Panels/Catalogue Panel/Detail Pane/Purchase"




@onready var _o569ded17: VBoxContainer = $"Frame/Container/Content/Panels/Membership Panel"


@onready var tier_buttons: Array[Button] = [
	$"Frame/Container/Content/Panels/Membership Panel/Table Pane/Inner/Columns/Header Row/Row/Tier 1", 
	$"Frame/Container/Content/Panels/Membership Panel/Table Pane/Inner/Columns/Header Row/Row/Tier 2", 
	$"Frame/Container/Content/Panels/Membership Panel/Table Pane/Inner/Columns/Header Row/Row/Tier 3"
]


@onready var _oaf4529a1: VBoxContainer = $"Frame/Container/Content/Panels/Membership Panel/Table Pane/Inner/Scroll/Features"


@onready var _o294a348f: Button = $"Frame/Container/Content/Panels/Membership Panel/Checkout/Row/Duration/One Time"
@onready var _o7074886c: Button = $"Frame/Container/Content/Panels/Membership Panel/Checkout/Row/Duration/Monthly"
@onready var _o686c2065: Button = $"Frame/Container/Content/Panels/Membership Panel/Checkout/Row/Duration/Yearly"


@onready var membership_purchase_button: Button = $"Frame/Container/Content/Panels/Membership Panel/Checkout/Row/Purchase"




@onready var _od5d726fd: NinePatchRect = $"Frame/Container/Content/Panels/Tokens Panel"
@onready var _o6eba220b: GridContainer = $"Frame/Container/Content/Panels/Tokens Panel/Inner/Grid"


@onready var _o22084533: NinePatchRect = $"Frame/Container/Content/Panels/Misc Panel"
@onready var _ode1b4e41: GridContainer = $"Frame/Container/Content/Panels/Misc Panel/Inner/Grid"




@onready var confirmation: MenuPopup = $"Confirmation"
@onready var confirmation_row: PopupRow = $"Confirmation/Frame/Container/Content/Body/Info"


@onready var error: MenuPopup = $"Error"
@onready var error_row: PopupRow = $"Error/Frame/Container/Content/Body/Info"


@onready var information: MenuPopup = $"Information"


@onready var _o8d25880e: RichTextLabel = $"Information/Frame/Container/Content/Body/Details/Text"


@onready var input_menu: StoreInputMenu = $"Input Menu"


@onready var processing: ProcessingPopup = $"Processing"






var rail_buttons: Array[Button] = []


var _o792f2c1d: Array[Control] = []


var selected_tab: int = _o4b4a3dd9



var built: bool = false


var restricted_tabs: Array[int] = []


var asked_tab: int = -1




var _o7df662fb: Array = []


var _o2b028af4: bool = false


var featured_pending: bool = false
var _odfb817d2: int = 0




var selected_tier: int = 0


var selected_duration: String = _o094af314




var inventory: ContainerNode


var player_appearance: Dictionary = {}


var catalogue_key: String = ""


var _oea0a6523: String = _of37473c7


var loading: bool = false


var request_time: int = 0


var opened_by_server: bool = false


var selected_row: StoreElement


var row_queue: Array = []


var search_query: String = ""




var _o0fba320f: String = ""



var _o6190ecf3: String = ""


var pending_lootbox_key: String = ""






enum Tab{Membership, Featured, Cosmetics, CosmeticSets, CosmeticPieces, Tokens, Misc, Pets}


enum Stage{Player, Formation, Icon}


const _o4b4a3dd9: int = Tab.Membership



const _o6536d92b: Array[int] = [Tab.CosmeticSets]


const _ob93282a0: PackedScene = preload("res://resources/store_element.tscn")
const _o979a9f17: PackedScene = preload("res://resources/membership_feature_element.tscn")


const _oa7868a5c: Dictionary = {
	Tab.Cosmetics: "cosmetics", 
	Tab.CosmeticSets: "cosmetic_sets", 
	Tab.CosmeticPieces: "cosmetics_set_pieces", 
	Tab.Pets: "pet_supplies_tokens"
}


const _o8aee832a: Dictionary = {
	"membership": Tab.Membership, 
	"featured": Tab.Featured, 
	"cosmetics": Tab.Cosmetics, 
	"cosmetic_sets": Tab.CosmeticSets, 
	"cosmetic_pieces": Tab.CosmeticPieces, 
	"tokens": Tab.Tokens, 
	"misc": Tab.Misc, 
	"pets": Tab.Pets
}


const _of37473c7: String = "token"


const _o854fec81: int = 12



const _offd5d963: int = 1000



const _o094af314: String = "monthly"



const _o1a32c333: String = "manage_subscription"




const _o304f82d8: Array = [
	{"one_time": "k.membership.tier.1", "monthly": "k.membership.tier.1.monthly", "yearly": "k.membership.tier.1.yearly"}, 
	{"one_time": "k.membership.tier.2", "monthly": "k.membership.tier.2.monthly", "yearly": "k.membership.tier.2.yearly"}, 
	{"one_time": "k.membership.tier.3", "monthly": "k.membership.tier.3.monthly", "yearly": "k.membership.tier.3.yearly"}
]




const _oc8d31dc8: Array = [
	"k.membership.tier.1", 
	"k.membership.tier.2", 
	"k.membership.tier.3"
]



const _o69ade4f2: Array = [
	"k.membership.tier.1.onetime", 
	"k.membership.tier.2.onetime", 
	"k.membership.tier.3.onetime"
]




const _of4cad644: Array = [
	{"monthly": "k-membership-tier-1-monthly", "yearly": "k-membership-tier-1-yearly"}, 
	{"monthly": "k-membership-tier-2-monthly", "yearly": "k-membership-tier-2-yearly"}, 
	{"monthly": "k-membership-tier-3-monthly", "yearly": "k-membership-tier-3-yearly"}
]



const _o56280dc4: Dictionary = {
	"steam": [
		{"one_time": "$6.99", "monthly": "$5.99", "yearly": "$59.99"}, 
		{"one_time": "$16.99", "monthly": "$15.99", "yearly": "$159.99"}, 
		{"one_time": "$34.99", "monthly": "$31.49", "yearly": "$314.99"}
	], 
	"android": [
		{"one_time": "$6.99", "monthly": "$5.99", "yearly": "$59.99"}, 
		{"one_time": "$15.99", "monthly": "$14.99", "yearly": "$149.99"}, 
		{"one_time": "$39.99", "monthly": "$34.49", "yearly": "$349.99"}
	], 
	"apple": [
		{"one_time": "$7.99", "monthly": "$6.99", "yearly": "$69.99"}, 
		{"one_time": "$21.99", "monthly": "$19.99", "yearly": "$199.99"}, 
		{"one_time": "$49.99", "monthly": "$44.99", "yearly": "$449.99"}
	]
}


const BASE_PLATFORM: String = "steam"


const _o334a22a6: Dictionary = {
	"steam": {
		"k_tokens_15": "$4.99", 
		"k_tokens_45": "$9.99", 
		"k_tokens_135": "$24.99", 
		"k_tokens_315": "$49.99", 
		"k_tokens_715": "$99.99", 
		"k_tokens_1550": "$199.99"
	}, 
	"android": {
		"k_tokens_15": "$4.99", 
		"k_tokens_45": "$9.99", 
		"k_tokens_135": "$24.99", 
		"k_tokens_315": "$49.99", 
		"k_tokens_715": "$99.99", 
		"k_tokens_1550": "$199.99"
	}, 
	"apple": {
		"k_tokens_15": "$6.99", 
		"k_tokens_45": "$12.99", 
		"k_tokens_135": "$31.99", 
		"k_tokens_315": "$62.99", 
		"k_tokens_715": "$125.99", 
		"k_tokens_1550": "$249.99"
	}
}


const _oa8880621: Dictionary = {
	"k_tokens_15": 15, 
	"k_tokens_45": 45, 
	"k_tokens_135": 135, 
	"k_tokens_315": 315, 
	"k_tokens_715": 715, 
	"k_tokens_1550": 1550
}


const _o1224dde0: Dictionary = {
	"steam": {
		"k_lootbox_weapons": "$15.99", 
		"k_lootbox_pets": "$15.99", 
		"k_lootbox_outfits": "$15.99", 
		"k_lootbox_backslot": "$15.99"
	}, 
	"android": {
		"k_lootbox_weapons": "$15.99", 
		"k_lootbox_pets": "$15.99", 
		"k_lootbox_outfits": "$15.99", 
		"k_lootbox_backslot": "$15.99"
	}, 
	"apple": {
		"k_lootbox_weapons": "$21.99", 
		"k_lootbox_pets": "$21.99", 
		"k_lootbox_outfits": "$21.99", 
		"k_lootbox_backslot": "$21.99"
	}
}



const _o92bf5eae: Dictionary = {
	"k_lootbox_weapons": "patreonlootboxweapons", 
	"k_lootbox_pets": "patreonlootboxpets", 
	"k_lootbox_outfits": "patreonlootboxoutfits", 
	"k_lootbox_backslot": "patreonlootboxbackslot"
}




const FEATURES: Array = [
	{"name": "STORE_FEATURE_PREFIX_CROWN", "type": "bool", "tiers": [true, true, true]}, 
	{"name": "STORE_FEATURE_DISCORD_RANK", "type": "bool", "tiers": [true, true, true]}, 
	{"name": "STORE_FEATURE_DISCORD_CHANNELS", "type": "bool", "tiers": [true, true, true]}, 
	{"name": "STORE_FEATURE_SNEAK_PEEKS", "type": "bool", "tiers": [true, true, true]}, 
	{"name": "STORE_FEATURE_OUTBID_NOTIFICATIONS", "type": "bool", "tiers": [true, true, true]}, 
	{"name": "STORE_FEATURE_PRICE_HISTORY", "type": "bool", "tiers": [true, true, true]}, 
	{"name": "STORE_FEATURE_MEMBER_EMOJIS", "type": "bool", "tiers": [true, true, true]}, 
	{"name": "STORE_FEATURE_FREE_DUNGEON", "type": "bool", "tiers": [true, true, true]}, 
	{"name": "STORE_FEATURE_MEMBER_AREA", "type": "bool", "tiers": [false, true, true]}, 
	{"name": "STORE_FEATURE_BETA_ACCESS", "type": "bool", "tiers": [false, true, true]}, 
	{"name": "STORE_FEATURE_CHAT_COOLDOWN", "type": "seconds", "tiers": [20, 15, 10]}, 
	{"name": "STORE_FEATURE_TOKENS_MONTH", "type": "value", "tiers": [15, 35, 75]}, 
	{"name": "STORE_FEATURE_BANK_TABS", "type": "value", "tiers": [4, 8, 12]}, 
	{"name": "STORE_FEATURE_EXCHANGE_SLOTS", "type": "value", "tiers": [1, 3, 5]}, 
	{"name": "STORE_FEATURE_EXCHANGE_TAX", "type": "percent", "tiers": [10, 5, 0]}, 
	{"name": "STORE_FEATURE_AUTO_LOOT", "type": "value", "tiers": [3, 5, 8]}, 
	{"name": "STORE_FEATURE_PETS_OUT", "type": "value", "tiers": [2, 3, 5]}, 
	{"name": "STORE_FEATURE_CHARACTER_SLOTS", "type": "value", "tiers": [8, 12, 15]}, 
	{"name": "STORE_FEATURE_HOUSE_PIECES", "type": "value", "tiers": [3600, 6000, 12800]}, 
	{"name": "STORE_FEATURE_HOUSE_DECORATIONS", "type": "value", "tiers": [256, 384, 768]}, 
	{"name": "STORE_FEATURE_AFK_RETALIATE", "type": "minutes", "tiers": [20, 30, 45]}, 
	{"name": "STORE_FEATURE_BONUS_TOKENS", "type": "percent", "tiers": [5, 10, 15]}
]






func _ready() -> void :
	rail_buttons = [
		_oafd63e8f, _obc7c147d, _of87d0cf1, _of43dd3d0, _o4f47fbc2, 
		_o5b82094d, _o2e43ce33, _o2483479d
	]

	_o792f2c1d = [
		_o569ded17, _o833ff436, _o833ff436, _o833ff436, _o833ff436, 
		_od5d726fd, _o22084533, _o833ff436
	]

	for index in rail_buttons.size():
		rail_buttons[index].pressed.connect(_o5805d691.bind(index))


	for card in _o6eba220b.get_children():
		(card as BundleCard).purchase_requested.connect(_o2e61f3a0)

	for card in _ode1b4e41.get_children():
		(card as BundleCard).purchase_requested.connect(_o40395e8d)

	Payment.prices_changed.connect(_of04f115c)
	Payment.purchase_submitted.connect(_o8f11e020)
	Payment.purchase_answered.connect(_off0a9de0)

	_odce95383.resized.connect(_o279467e3)

	_o3ae10007()
	_of04f115c()
	_o1ed75363()

	show_tab(_o4b4a3dd9)





func _o3ae10007() -> void :

	register_popups([confirmation, error, information, input_menu, processing])

	confirmation.accepted.connect(_o1618ca20)
	information.accepted.connect(_oa9d5c1bd)
	processing.timed_out.connect(_o6ab9aa81)


	error.accepted.connect(error.close)



func open() -> void :
	prepare_visit()
	select_tab(_o85c2e565())

	super.open()




func display() -> void :
	prepare_visit()

	opened_by_server = true

	super.open()


func close(_unused = null) -> void :
	super.close()

	release_catalogue_store()
	_oe7810e8c()
	clear_search()

	opened_by_server = false


func prepare_visit() -> void :
	if not built:
		built = true

		_ob5f3663d()


	handle_duration_pressed(_o094af314)
	select_tier(selected_tier)

	_o93a78bb6()
	_oe7810e8c()
	clear_search()
	_ocdcd0984()


	_o2b028af4 = false

	request_featured()


func _ocdcd0984() -> void :
	super._ocdcd0984()

	_o0bc0232d()




func _o5805d691(index: int) -> void :

	if index == selected_tab and visible:
		show_tab(index)

		return

	select_tab(index)


func select_tab(index: int) -> void :
	show_tab(index)
	_o85217f1b(index)


func show_tab(index: int) -> void :
	selected_tab = index


	for i in rail_buttons.size():
		rail_buttons[i].set_pressed_no_signal(i == index)

	for panel in _o792f2c1d:
		panel.hide()

	_o792f2c1d[index].show()


	if _o2b8d7004(index) and InputDeviceManager._ode4fd6e0():
		TextEntry.request(catalogue_search, "SEARCH_ITEM")


func _o85217f1b(index: int) -> void :

	if not index in _oa7868a5c:
		release_catalogue_store()


	if index == Tab.Featured:
		show_featured()
	elif index in _oa7868a5c:
		catalogue_key = _oa7868a5c[index]

		_o764c4638()
		send_store_request()


func send_store_request() -> void :
	request_time = Time.get_ticks_msec()

	Network.send(Packets.Store, Opcodes.Store.Open, {"key_string": catalogue_key})




func request_featured() -> void :
	featured_pending = true
	_odfb817d2 = Time.get_ticks_msec()

	Network.send(Packets.Store, Opcodes.Store.Featured)


func show_featured() -> void :

	if _o2b028af4 and _o7df662fb.is_empty():
		select_tab(_o178f2862())

		return


	if _o2b028af4:
		load_catalogue(_o7df662fb, _of37473c7)

		return

	_o764c4638()


	if not featured_pending:
		request_featured()



func _o1ed75363() -> void :
	for index in rail_buttons.size():
		var shown: bool = not index in _o6536d92b and not index in restricted_tabs


		if index == Tab.Featured:
			shown = shown and not _o7df662fb.is_empty()

		rail_buttons[index].visible = shown


func leave_hidden_tab() -> void :
	if rail_buttons[selected_tab].visible:
		return


	if visible:
		select_tab(_o178f2862())
	else:
		show_tab(_o178f2862())





func _o59798553(tab: int) -> void :
	asked_tab = tab



func _o85c2e565() -> int:
	var tab: int = asked_tab

	asked_tab = -1

	if tab >= 0 and tab < rail_buttons.size() and rail_buttons[tab].visible:
		return tab

	return _o178f2862()

func _o178f2862() -> int:
	for offset in rail_buttons.size():
		var index: int = (_o4b4a3dd9 + offset) % rail_buttons.size()


		if rail_buttons[index].visible:
			return index

	return _o4b4a3dd9


func _o2b8d7004(index: int) -> bool:
	return index == Tab.Featured or index in _oa7868a5c




func _o420b3907(info: Dictionary) -> void :
	if not "key" in info:
		return Log.warning("No key identifier found for the store.", "InAppStore")

	var tab: Variant = _oa7868a5c.find_key(info.key)

	if opened_by_server:
		opened_by_server = false


		if tab == null:
			Log.warning("Store %s has no section in the in-app store." % info.key, "InAppStore")
			select_tab(_o178f2862())

			return

		show_tab(tab)

		catalogue_key = info.key

	elif info.key != catalogue_key or not _o2b8d7004(selected_tab) or not loading:
		return

	load_catalogue(info.get("items", []), info.get("currency", _of37473c7))
	_o0bc0232d()



func _o4e04b863(info: Dictionary) -> void :

	if not featured_pending:
		return

	featured_pending = false
	_o2b028af4 = true
	_o7df662fb = info.get("items", [])

	_o1ed75363()


	if selected_tab == Tab.Featured and loading:
		show_featured()

	else:
		leave_hidden_tab()




func handle_update(info: Dictionary) -> void :

	if catalogue_key.is_empty() or loading:
		return

	for item in info.get("items", []):
		var row: StoreElement = _o3a8d7586(item.key)


		if row == null:
			if item.count > 0:
				row_queue.append(item)

			continue


		if item.count == 0 and not item.original:
			remove_row(row)
		else:
			row.update(item)

	_o33103cd3()
	_oaab79c0d()
	_o0bc0232d()


func _o764c4638() -> void :
	clear_rows()

	loading = true

	_oaab79c0d()





func load_catalogue(items: Array, currency: String) -> void :
	clear_rows()

	loading = false
	_oea0a6523 = currency
	row_queue = items.duplicate()

	build_queued_rows()


func build_queued_rows() -> void :
	for i in mini(_o854fec81, row_queue.size()):
		create_row(row_queue.pop_front())

	_oaab79c0d()


	UIManager._ocede837d(self)




func create_row(info: Dictionary) -> void :
	var row: StoreElement = _ob93282a0.instantiate() as StoreElement

	catalogue_list.add_child(row)


	row.store_key = info.get("store_key", catalogue_key)
	row.currency = info.get("currency", _oea0a6523)
	row.toggle_mode = true

	row.update(info)
	row.pressed.connect(select_row.bind(row))

	row.visible = _oe579c1e4(row)


	if selected_row == null and row.visible:
		select_row(row)


func select_row(row: StoreElement) -> void :
	selected_row = row


	for child in catalogue_list.get_children():
		(child as Button).set_pressed_no_signal(child == row)

	match get_stage(row.key, row.store_key):

		Stage.Formation:
			show_formation_stage(row.key)


		Stage.Icon:
			show_icon_stage(row.key)


		_:
			show_player_stage(row.key)

	var description: String = Utils._o21becd7d(row.description)

	_o479ceffc.text = row.display_name
	_o14507ae5.text = description
	_o14507ae5.visible = not description.is_empty()


	_o1b35fe3a.scroll_vertical = 0

	_o33103cd3()






func get_stage(key: String, store_key: String) -> Stage:

	if Utils._o18db31c8(key).has("petFormation"):
		return Stage.Formation


	if Utils._o8b72bffa(key) or store_key != _oa7868a5c[Tab.Pets]:
		return Stage.Player

	return Stage.Icon




func show_player_stage(key: String) -> void :
	item_stage.hide()
	preview.show()
	preview.preview_item(key)




func show_formation_stage(key: String) -> void :
	var formation: String = str(Utils._o18db31c8(key).petFormation)

	preview.hide()
	_odce95383.hide()
	item_stage.show()
	_o3e74fada.show()
	_o3e74fada.display(PetFormation._oa2d2261a(Utils._ob74447c1(), formation), [])




func show_icon_stage(key: String) -> void :
	preview.hide()
	_o3e74fada.hide()
	item_stage.show()
	_odce95383.show()

	item_icon.texture = Resources.get_item_icon(key)

	_o279467e3()


func _o279467e3() -> void :

	if item_icon.texture == null:
		return

	var art: Vector2 = item_icon.texture.get_size()

	item_icon.custom_minimum_size = art * get_icon_scale(art, _odce95383.size)





static func get_icon_scale(art: Vector2, room: Vector2) -> int:

	if art.x <= 0 or art.y <= 0:
		return 1

	return maxi(1, floori(minf(room.x / art.x, room.y / art.y)))


func select_first_visible_row() -> void :
	for child in catalogue_list.get_children():
		if child.visible:
			select_row(child as StoreElement)

			return

	clear_selection()


func clear_selection() -> void :
	selected_row = null

	show_player_stage("")

	_o479ceffc.text = "STORE_SELECT_ITEM"
	_o14507ae5.visible = false

	_o33103cd3()


func handle_catalogue_purchase_pressed() -> void :
	if selected_row == null:
		return

	input_menu.update(selected_row.store_key, selected_row)
	input_menu.display()


func _o33103cd3() -> void :

	if selected_row == null:
		catalogue_purchase_button.text = "BUY"
		catalogue_purchase_button.disabled = true

		return

	catalogue_purchase_button.text = tr("STORE_PURCHASE_PRICE") % _o4c7c72d0(selected_row)


	catalogue_purchase_button.disabled = selected_row.count == 0 or selected_row.locked or selected_row.favour_locked


func _o4c7c72d0(row: StoreElement) -> String:

	if row.currency == _of37473c7:
		return tr("STORE_TOKEN_AMOUNT") % row.price

	return str(row.price)


func remove_row(row: StoreElement) -> void :
	catalogue_list.remove_child(row)
	row.queue_free()


	if row == selected_row:
		select_first_visible_row()


func clear_rows() -> void :
	row_queue.clear()


	for child in catalogue_list.get_children():
		catalogue_list.remove_child(child)
		child.queue_free()

	clear_selection()


func _o3a8d7586(item_key: String) -> StoreElement:
	for child in catalogue_list.get_children():
		if (child as StoreElement).key == item_key:
			return child

	return null


func _oe579c1e4(row: StoreElement) -> bool:

	if search_query.is_empty():
		return true

	return row.key.to_lower().contains(search_query) or tr(row.display_name).to_lower().contains(search_query)


func handle_search_text_changed(new_text: String) -> void :
	search_query = new_text.strip_edges().to_lower()

	for child in catalogue_list.get_children():
		child.visible = _oe579c1e4(child as StoreElement)


	if selected_row == null or not selected_row.visible:
		select_first_visible_row()

	_oaab79c0d()


func clear_search() -> void :
	catalogue_search.text = ""


	if not search_query.is_empty():
		handle_search_text_changed("")


func _oaab79c0d() -> void :
	var total: int = catalogue_list.get_child_count() + row_queue.size()
	var showing: bool = false

	for child in catalogue_list.get_children():
		if child.visible:
			showing = true

			break

	_od5b6ff24.visible = loading
	_o1a7c7319.visible = not loading and total == 0


	_o0240fa0a.visible = not loading and total > 0 and row_queue.is_empty() and not showing


func release_catalogue_store() -> void :
	if catalogue_key.is_empty():
		return

	Network.send(Packets.Store, Opcodes.Store.Close, {"key_string": catalogue_key})

	catalogue_key = ""


func _o0bc0232d() -> void :
	if inventory:
		token_amount_label.text = str(inventory.get_count(_of37473c7))




func _ob5f3663d() -> void :
	for feature in FEATURES:
		var row: MembershipFeatureElement = _o979a9f17.instantiate() as MembershipFeatureElement

		_oaf4529a1.add_child(row)
		row.update(tr(feature.name), _o32aed0f3(feature))

	_ofc16b6ac()





func _o32aed0f3(feature: Dictionary) -> Array:
	var values: Array = []

	for value in feature.tiers:
		match feature.type:

			"bool":
				values.append(value)


			"seconds":
				values.append(tr("STORE_FEATURE_SECONDS") % value)

			"minutes":
				values.append(tr("STORE_FEATURE_MINUTES") % value)

			"percent":
				values.append(tr("STORE_FEATURE_PERCENT") % value)


			_:
				values.append(Utils._obad342f3(value))

	return values


func select_tier(index: int) -> void :
	selected_tier = index


	for i in tier_buttons.size():
		tier_buttons[i].set_pressed_no_signal(i == index)

	_ofc16b6ac()
	_o389bbe58()


func _ofc16b6ac() -> void :
	for row in _oaf4529a1.get_children():
		(row as MembershipFeatureElement)._ocea7d837(selected_tier)


func handle_duration_pressed(duration: String) -> void :
	selected_duration = duration

	_o294a348f.set_pressed_no_signal(duration == "one_time")
	_o7074886c.set_pressed_no_signal(duration == "monthly")
	_o686c2065.set_pressed_no_signal(duration == "yearly")

	_o389bbe58()


func _o389bbe58() -> void :
	membership_purchase_button.text = tr("STORE_PURCHASE_PRICE") % _oc019fb0d()


func _oc019fb0d() -> String:
	var price: String = Payment._o3a76dd40(_o0b8e252d(), _oe6ae56b5())


	if price.is_empty():
		price = _o56280dc4[get_platform_key()][selected_tier][selected_duration]

	return _o79168d10(price, selected_duration)


func _o79168d10(price: String, duration: String) -> String:
	match duration:
		"monthly":
			return tr("STORE_PRICE_MONTHLY") % price

		"yearly":
			return tr("STORE_PRICE_YEARLY") % price


		_:
			return price




func _o0b8e252d() -> String:
	if Modules._o0f1d47ce:
		if selected_duration == "one_time":
			return _o69ade4f2[selected_tier]

		return _oc8d31dc8[selected_tier]

	return _o304f82d8[selected_tier][selected_duration]




func _oe6ae56b5() -> String:
	if not Modules._o0f1d47ce or selected_duration == "one_time":
		return ""

	return _of4cad644[selected_tier][selected_duration]


func open_manage_subscriptions() -> void :
	if Modules._o239d60dc:
		OS.shell_open("https://apps.apple.com/account/subscriptions")
	elif Modules._o0f1d47ce:
		OS.shell_open("https://play.google.com/store/account/subscriptions")


func handle_membership_purchase_pressed() -> void :

	if selected_duration != "one_time" and Modules._o2344158c:
		if Modules._o239d60dc or Modules._o0f1d47ce:
			show_confirmation(tr("STORE_SUBSCRIPTION_ACTIVE_MANAGE"), _o1a32c333)
		else:
			show_error(tr("STORE_SUBSCRIPTION_ACTIVE_CANCEL"))

		return

	var product_id: String = _o0b8e252d()
	var base_plan: String = _oe6ae56b5()
	var price: String = _oc019fb0d()


	if Modules._o239d60dc and Payment._o3a76dd40(product_id, base_plan).is_empty():
		var base_price: String = _o56280dc4[BASE_PLATFORM][selected_tier][selected_duration]

		price = tr("STORE_APPLE_PRICE_FEE") % [price, _o79168d10(base_price, selected_duration)]

	show_confirmation(tr("STORE_CONFIRM_MEMBERSHIP") % price, product_id, base_plan)




func _o93a78bb6() -> void :
	for card in _o6eba220b.get_children():
		var bundle: BundleCard = card as BundleCard

		bundle._o3b6bae43(tr("STORE_TOKEN_AMOUNT") % _oa8880621[bundle.key])

	for card in _ode1b4e41.get_children():
		var lootbox: BundleCard = card as BundleCard

		lootbox._o3b6bae43(Utils._o18db31c8(_o92bf5eae[lootbox.key]).get("name", ""))


func _of04f115c() -> void :
	for card in _o6eba220b.get_children():
		var bundle: BundleCard = card as BundleCard

		bundle._o37415e7c(_ob4781194(_o334a22a6, bundle.key))

	for card in _ode1b4e41.get_children():
		var lootbox: BundleCard = card as BundleCard

		lootbox._o37415e7c(_ob4781194(_o1224dde0, lootbox.key))

	_o389bbe58()


func _o2e61f3a0(key_name: String) -> void :
	show_confirmation(tr("STORE_CONFIRM_PURCHASE") % _oaac9d1c8(_o334a22a6, key_name), _o45e6d6e6(key_name))



func _o40395e8d(key_name: String) -> void :
	pending_lootbox_key = key_name

	var definition: Dictionary = Utils._o18db31c8(_o92bf5eae.get(key_name, ""))

	information.set_title(definition.name if "name" in definition else "")


	var description: String = Utils._o21becd7d(definition.description) if "description" in definition else ""

	_o8d25880e.text = "[center]" + description + "[/center]"


	_o8d25880e.scroll_to_line(0)

	information.open()



func _oa9d5c1bd() -> void :
	information.close()

	var price: String = _oaac9d1c8(_o1224dde0, pending_lootbox_key)

	show_confirmation(tr("STORE_CONFIRM_PURCHASE") % price, _o45e6d6e6(pending_lootbox_key))




func handle_cosmetic_bank_pressed() -> void :
	CosmeticBank._o74148ee5()

	close()




func get_platform_key() -> String:
	if Modules._o239d60dc: return "apple"
	if Modules._o0f1d47ce: return "android"
	return "steam"


func _o45e6d6e6(product_key: String) -> String:
	return product_key.replace("_", ".")



func _ob4781194(prices: Dictionary, product_key: String) -> String:
	var price: String = Payment._o3a76dd40(_o45e6d6e6(product_key))


	if price.is_empty():
		return prices[get_platform_key()][product_key]

	return price


func _oaac9d1c8(prices: Dictionary, product_key: String) -> String:
	var price: String = _ob4781194(prices, product_key)


	if Modules._o239d60dc and Payment._o3a76dd40(_o45e6d6e6(product_key)).is_empty():
		return tr("STORE_APPLE_PRICE_FEE") % [price, prices[BASE_PLATFORM][product_key]]

	return price






func _o97ac6bdb(product_id: String, base_plan: String = "") -> void :

	if Modules._o239d60dc or Modules._o0f1d47ce:

		if not Payment.purchase(product_id, base_plan):
			show_error(tr("STORE_ERROR_GENERIC"))

			return


		processing.open()

		return


	if Integration._o86e21978.is_empty():
		show_error(tr("STORE_ERROR_STEAM"))

		return

	Network.send(Packets.Payment, Opcodes.Payment.Request, {
		"platform_byte" = Modules.PurchasePlatform.Steam, 
		"productId_string" = product_id, 
		"userId_string" = Integration._o86e21978
	})


func _o8f11e020() -> void :

	if not visible:
		return

	show_notification(tr("STORE_PURCHASE_SUBMITTED"))




func _off0a9de0(failed: bool) -> void :

	if not processing.visible:
		return

	processing.close()


	if failed:
		show_error(tr("STORE_ERROR_GENERIC"))


func _o6ab9aa81() -> void :
	show_notification(tr("STORE_PROCESSING_SLOW"))





func _oe7810e8c() -> void :
	confirmation.close()
	error.close()
	information.close()
	input_menu.close()
	processing.close()




func show_confirmation(text: String, product_id: String, base_plan: String = "") -> void :
	confirmation_row.set_text(text)
	_o0fba320f = product_id
	_o6190ecf3 = base_plan

	confirmation.open()


func _o1618ca20() -> void :
	confirmation.close()

	if _o0fba320f == _o1a32c333:
		open_manage_subscriptions()
		return

	_o97ac6bdb(_o0fba320f, _o6190ecf3)


func show_error(text: String) -> void :
	error_row.set_text(text)

	error.open()




func _oce8466ad(new_inventory: ContainerNode) -> void :
	inventory = new_inventory


func _o49a8d4fc(appearance: Dictionary) -> void :
	player_appearance = appearance

	preview._ob980e1c5(appearance)






func _o5c8d8ee2(info: Dictionary) -> void :
	if "restricted_tabs" not in info:
		return

	restricted_tabs.clear()

	for tab_name in info.restricted_tabs:

		if tab_name in _o8aee832a:
			restricted_tabs.append(_o8aee832a[tab_name])

		elif tab_name in _oa7868a5c.values():
			restricted_tabs.append(_oa7868a5c.find_key(tab_name))

	_o1ed75363()


	leave_hidden_tab()





func _notification(what: int) -> void :

	if what != NOTIFICATION_APPLICATION_FOCUS_OUT and what != NOTIFICATION_APPLICATION_PAUSED:
		return


	if processing != null:
		processing.close()


func _process(_delta: float) -> void :
	if not row_queue.is_empty():
		build_queued_rows()

	var now: int = Time.get_ticks_msec()

	if featured_pending and now - _odfb817d2 > _offd5d963:
		request_featured()


	if loading and not catalogue_key.is_empty() and now - request_time > _offd5d963:
		send_store_request()
