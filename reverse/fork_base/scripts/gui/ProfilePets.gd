class_name ProfilePets

extends NinePatchRect





























@onready var card: Profile = owner as Profile




@onready var tiles: Array[PetTileElement] = [
	$"Body/Summons/Tiles/Tile 1", $"Body/Summons/Tiles/Tile 2", $"Body/Summons/Tiles/Tile 3", $"Body/Summons/Tiles/Tile 4", 
	$"Body/Summons/Tiles/Tile 5"
]




@onready var identity: PanelContainer = $"Body/Pane/Identity"
@onready var sprite: TextureRect = $"Body/Pane/Identity/Row/Sprite Bed/Sprite"



@onready var _o02e95044: TextureRect = $"Body/Pane/Identity/Row/Lines/Name Plate/Row/Lead"
@onready var name_label: Label = $"Body/Pane/Identity/Row/Lines/Name Plate/Row/Name"
@onready var rename_button: TextureButton = $"Body/Pane/Identity/Row/Lines/Name Plate/Row/Rename"
@onready var _o6cedb931: Label = $"Body/Pane/Identity/Row/Lines/Name Plate/Row/Species"
@onready var _o39439262: TextureRect = $"Body/Pane/Identity/Row/Lines/Name Plate/Row/Bound"


@onready var _oc0db9ec0: Label = $"Body/Pane/Identity/Row/Lines/Unregistered"


@onready var _o5f288a8f: HBoxContainer = $"Body/Pane/Identity/Row/Lines/Level Row"
@onready var level_label: Label = $"Body/Pane/Identity/Row/Lines/Level Row/Level"
@onready var _o375c79de: PanelContainer = $"Body/Pane/Identity/Row/Lines/Level Row/Bar"
@onready var level_progress: TextureProgressBar = $"Body/Pane/Identity/Row/Lines/Level Row/Bar/Progress"
@onready var _o909926e2: TextureRect = $"Body/Pane/Identity/Row/Lines/Level Row/Experience Icon"
@onready var experience_label: Label = $"Body/Pane/Identity/Row/Lines/Level Row/Experience"



@onready var _o1884a7b8: HBoxContainer = $"Body/Pane/Identity/Row/Lines/Satiety Row"
@onready var _o618391ed: TextureRect = $"Body/Pane/Identity/Row/Lines/Satiety Row/Satiety Icon"
@onready var _od35f32e9: StatBarElement = $"Body/Pane/Identity/Row/Lines/Satiety Row/Satiety"
@onready var _o25fadf9e: Label = $"Body/Pane/Identity/Row/Lines/Satiety Row/Percent"
@onready var _od2d16c76: Tooltip = $"Body/Pane/Identity/Row/Lines/Satiety Row/Well Fed"
@onready var _oc889667b: Button = $"Body/Pane/Identity/Row/Lines/Satiety Row/Feed"





@onready var _o84010ab5: PanelContainer = $"Body/Pane/Perks"
@onready var perks_readout: Label = $"Body/Pane/Perks/Content/Header/Row/Readout"
@onready var _o0e09b21a: Array[PetPerkRow] = [
	$"Body/Pane/Perks/Content/Scroll/Rows/Perk 1", $"Body/Pane/Perks/Content/Scroll/Rows/Perk 2", 
	$"Body/Pane/Perks/Content/Scroll/Rows/Perk 3", $"Body/Pane/Perks/Content/Scroll/Rows/Perk 4", 
	$"Body/Pane/Perks/Content/Scroll/Rows/Perk 5", $"Body/Pane/Perks/Content/Scroll/Rows/Perk 6"
]




@onready var _o62d223b5: PanelContainer = $"Body/Pane/Default"





@onready var actions: HBoxContainer = $"Body/Pane/Actions"
@onready var pack_button: Button = $"Body/Pane/Actions/Pack"
@onready var _o18eae5bd: Button = $"Body/Pane/Actions/Lead"
@onready var _oe8e9c415: Button = $"Body/Pane/Actions/Rest"
@onready var keeper_button: Button = $"Body/Pane/Actions/Keeper"




@onready var _o21087048: PanelContainer = $"Body/Pane/Empty"
@onready var _oef70a12d: TextureRect = $"Body/Pane/Empty/Content/Slot/Icon"
@onready var _o57a5e03a: Label = $"Body/Pane/Empty/Content/Title"
@onready var _o5a1292df: Label = $"Body/Pane/Empty/Content/Help"
@onready var _o7daa3bbe: Label = $"Body/Pane/Empty/Content/Keeper"





@onready var den_popup: PetDenPopup = card.get_node("Pet Den Popup")
@onready var feed_popup: PetFeedPopup = card.get_node("Pet Feed Popup")
@onready var rename_popup: MenuPopup = card.get_node("Pet Rename Popup")
@onready var membership_popup: MenuPopup = card.get_node("Pet Membership Popup")
@onready var formation_popup: PetFormationPopup = card.get_node("Pet Formation Popup")


@onready var rename_field: LineEdit = card.get_node("Pet Rename Popup/Frame/Container/Content/Body/Field")







var selected_id: int = PetHandler._o45c397c3


var _o54d667ab: Tooltip
var _oc1f8dac4: Tooltip
var rest_tooltip: Tooltip
var feed_tooltip: Tooltip
var _o51b449f0: Tooltip



var _o08d86a52: bool = false
var _ofa8a7b38: int = Enums.PetKeeperView.Register
var _o3b20768f: Vector2i = Vector2i.ZERO






const _oeb2043b3: int = 100


const SLOTS: int = 5


const _o89d1fa81: String = "%d/%d"


const _o693c2baf: int = 2


const _oc5f994ec: int = 25000



const _of77a7972: int = 3


const _od883d270: Color = Color(1.45, 1.05, 0.25, 1)



const _o5260c9a8: Color = Color(1, 0.35, 0.29, 1)
const _o67a00f99: Color = Color(1, 0.85, 0.4, 1)
const _o86cff617: Color = Color(1, 1, 1, 1)
const _obe43e846: Color = Color(0.72, 0.72, 0.72, 1)



const _o7891670f: StyleBox = preload("res://styles/frames/text_plate.tres")


const _o5971f84d: Texture2D = preload("res://images/interface/pets/satiety.png")
const _o7134f665: Texture2D = preload("res://images/interface/pets/satiety_empty.png")


const _o86a727d5: String = "ratpet"


const _o105e052b: float = 68.0


const _of78099dc: int = 0


enum PerkTarget{OWNER, PET, OTHER_PETS}


const _oe3b59678: Dictionary = {
	Enums.PetPerkEffect.CombatExperience: "PETS_EFFECT_COMBAT_EXPERIENCE", 
	Enums.PetPerkEffect.PetExperience: "PETS_EFFECT_PET_EXPERIENCE", 
	Enums.PetPerkEffect.BiteSpeed: "PETS_EFFECT_BITE_SPEED", 
	Enums.PetPerkEffect.DropChance: "PETS_EFFECT_DROP_CHANCE", 
	Enums.PetPerkEffect.DivinityExperience: "PETS_EFFECT_DIVINITY_EXPERIENCE", 
	Enums.PetPerkEffect.SkillingPetChance: "PETS_EFFECT_SKILLING_PET_CHANCE", 
	Enums.PetPerkEffect.GatherChance: "PETS_EFFECT_GATHER_CHANCE", 
	Enums.PetPerkEffect.HungerRate: "PETS_EFFECT_HUNGER_RATE", 
	Enums.PetPerkEffect.WeightRelief: "PETS_EFFECT_WEIGHT_RELIEF", 
	Enums.PetPerkEffect.GoldFind: "PETS_EFFECT_GOLD_FIND", 
	Enums.PetPerkEffect.StaminaRegen: "PETS_EFFECT_STAMINA_REGEN", 
	Enums.PetPerkEffect.HearthExperience: "PETS_EFFECT_HEARTH_EXPERIENCE", 
	Enums.PetPerkEffect.Durability: "PETS_EFFECT_DURABILITY", 
	Enums.PetPerkEffect.WellFedDuration: "PETS_EFFECT_WELL_FED_DURATION", 
	Enums.PetPerkEffect.GatheringExperience: "PETS_EFFECT_GATHERING_EXPERIENCE", 
	Enums.PetPerkEffect.PackLeader: "PETS_EFFECT_PACK_LEADER", 
	Enums.PetPerkEffect.FoodEfficiency: "PETS_EFFECT_FOOD_EFFICIENCY", 
	Enums.PetPerkEffect.ArtisanExperience: "PETS_EFFECT_ARTISAN_EXPERIENCE", 
	Enums.PetPerkEffect.BagSlots: "PETS_EFFECT_BAG_SLOTS", 
	Enums.PetPerkEffect.AdventuringTokens: "PETS_EFFECT_ADVENTURING_TOKENS"
}


const _oa982b412: Dictionary = {
	Enums.PetPerkEffect.BagSlots: PerkTarget.PET, 
	Enums.PetPerkEffect.PetExperience: PerkTarget.PET, 
	Enums.PetPerkEffect.HungerRate: PerkTarget.PET, 
	Enums.PetPerkEffect.WellFedDuration: PerkTarget.PET, 
	Enums.PetPerkEffect.FoodEfficiency: PerkTarget.PET, 
	Enums.PetPerkEffect.PackLeader: PerkTarget.OTHER_PETS
}


const _o274ef8b7: Array[Enums.PetPerkEffect] = [Enums.PetPerkEffect.WeightRelief, Enums.PetPerkEffect.StaminaRegen]


const _o95fd0663: int = 100


const _oae49da16: Array[String] = ["PETS_PERK_RARITY_BASIC", "PETS_PERK_RARITY_RARE", "PETS_PERK_RARITY_LEGENDARY"]






func _ready() -> void :
	for index in tiles.size():
		tiles[index].pressed.connect(_oc2baf790.bind(index))

	for row in _o0e09b21a:
		row.charm_dropped.connect(_o1129afa2)

	_o54d667ab = Tooltip.attach(pack_button, "Tooltip")
	_oc1f8dac4 = Tooltip.attach(_o18eae5bd, "Tooltip")
	rest_tooltip = Tooltip.attach(_oe8e9c415, "Tooltip")
	feed_tooltip = Tooltip.attach(_oc889667b, "Tooltip")
	_o51b449f0 = Tooltip.attach(keeper_button, "Tooltip")

	Tooltip.attach(_o39439262, "Tooltip").set_text("PETS_BOUND_TOOLTIP")
	Tooltip.attach(rename_button, "Tooltip").set_text("PETS_RENAME")

	rename_button.pressed.connect(_o5f108791)
	pack_button.pressed.connect(_o86dbb665)
	_o18eae5bd.pressed.connect(_o644e0f0e)
	_oe8e9c415.pressed.connect( func() -> void : send_rest(selected_id))
	_oc889667b.pressed.connect(_ocfbad5e7)
	keeper_button.pressed.connect(_od14b68de)

	den_popup.summon_requested.connect(_o41c422b9)
	den_popup.rest_requested.connect(send_rest)
	den_popup.bond_requested.connect(_o554b8c97)
	den_popup.bond_item_requested.connect(_o18eb62c1)
	den_popup.register_requested.connect(handle_register_requested)
	den_popup.register_item_requested.connect(_o8ed11d75)
	den_popup.adopt_requested.connect(handle_adopt_requested)

	feed_popup.feed_requested.connect(_od64adb5a)
	feed_popup.accepted.connect(_o60344e34)

	rename_popup.accepted.connect(_o31070235)
	rename_field.text_submitted.connect(_o31070235.unbind(1))

	membership_popup.accepted.connect(_o18c1923b)

	formation_popup.formation_chosen.connect(_o43da4318)
	formation_popup.unlock_requested.connect(_o9b1a016c)
	formation_popup.arrange_requested.connect(_o1072875b)

	_o91a22875(_od35f32e9)

	_oef70a12d.texture = Resources.get_item_icon(_o86a727d5)


	StateHub.pets_changed.connect(_ob58560d7)
	StateHub.pet_changed.connect(_ob58560d7.unbind(1))
	visibility_changed.connect(handle_visibility_changed)


	set_process(false)






func select_pet(id: int) -> void :

	if id != selected_id:
		close_pack()

	selected_id = id


	if is_visible_in_tree():
		refresh()


func refresh() -> void :

	if card.displaying_others:
		draw_other()
	else:
		draw_own()


func draw_own() -> void :
	var den: Dictionary = StateHub.pets
	var out: Array[Dictionary] = _o4f66a68c(den)
	var cap: int = clampi(StateHub._o1b5342b0, 1, SLOTS)


	if not has_id(out, selected_id):
		selected_id = int(out[0].id) if not out.is_empty() else PetHandler._o45c397c3

	for index in SLOTS:
		var tile: PetTileElement = tiles[index]

		tile.visible = true
		tile.size_flags_vertical = Control.SIZE_EXPAND_FILL


		if index < out.size():
			tile._o59422602(out[index], int(out[index].id), index == 0, _o2e7530a2(out[index]), 
				_o2e12ec5f(out[index], index == 0))
			tile.set_pressed_no_signal(int(out[index].id) == selected_id)

		elif index < cap:
			tile._o70b2025f("PETS_TILE_FREE_EMPTY" if den.is_empty() else "PETS_TILE_FREE_HELP")

		else:
			tile._oe9f7babf(_o98210de7(index))


	if den.is_empty():
		show_empty("PETS_EMPTY_TITLE", "PETS_EMPTY_HELP", true)

	elif out.is_empty():
		show_empty("PETS_NONE_OUT_TITLE", "PETS_NONE_OUT_HELP", false)
	else:
		draw_pet(den[selected_id], true, int(den[selected_id].get("summon_index", -1)) == 0)

	card._o5961ee23(Enums.ProfilePage.Pets, tiles[0])
	card._od03d5cb7()


func draw_other() -> void :
	var pets: Array = card.view.get("pets", [])
	var shown: int = mini(pets.size(), SLOTS)


	if selected_id >= pets.size():
		selected_id = 0 if not pets.is_empty() else PetHandler._o45c397c3

	for index in SLOTS:
		var tile: PetTileElement = tiles[index]


		tile.visible = index < shown
		tile.size_flags_vertical = Control.SIZE_FILL


		if index >= shown:
			continue

		tile._o59422602(pets[index], index, false, false, "")
		tile.set_pressed_no_signal(index == selected_id)


	if pets.is_empty():
		show_empty("PETS_NONE_OUT_OTHER", "", false)
	else:

		draw_pet(pets[selected_id], false, selected_id == 0)


	card._o5961ee23(Enums.ProfilePage.Pets, tiles[0] if shown > 0 else null)
	card._od03d5cb7()







func draw_pet(entry: Dictionary, own: bool, lead: bool) -> void :
	var key: String = str(entry.get("key", ""))
	var level: int = int(entry.get("level", 1))
	var registered: bool = _o700b9953(entry)

	identity.visible = true
	_o84010ab5.visible = registered
	_o62d223b5.visible = not registered
	actions.visible = own
	_o21087048.visible = false

	draw_sprite(key)

	_o02e95044.visible = own and lead
	name_label.text = Utils._o96694261(key, str(entry.get("name", "")))
	_o6cedb931.text = Utils._o3b7d4d2d(key)
	level_label.text = tr("PETS_LEVEL") % level


	_o6cedb931.visible = registered


	_o39439262.visible = own and registered


	rename_button.visible = own and registered


	_o5f288a8f.visible = registered
	_oc0db9ec0.visible = not registered


	if own:
		level_label.remove_theme_stylebox_override("normal")
	else:
		level_label.add_theme_stylebox_override("normal", _o7891670f)

	level_label.size_flags_horizontal = Control.SIZE_FILL if own else Control.SIZE_EXPAND_FILL
	level_label.size_flags_vertical = Control.SIZE_SHRINK_CENTER if own else Control.SIZE_FILL


	_o909926e2.visible = own
	_o375c79de.visible = own
	experience_label.visible = own
	_o1884a7b8.visible = own and registered


	if own:
		draw_actions(entry)


	if not registered:
		return


	if own:
		draw_progress(entry)
		_ocf54490e(entry)

	_o3a8d4c02(entry, own, lead)




func draw_progress(entry: Dictionary) -> void :
	var experience: int = int(entry.get("experience", 0))
	var start: int = int(entry.get("level_start", 0))
	var next: int = int(entry.get("level_next", 0))


	if next <= start:
		level_progress.value = 1.0
		experience_label.text = tr("PETS_TOP_LEVEL")
		experience_label.modulate = _o67a00f99

		return

	level_progress.value = clampf(float(experience - start) / float(next - start), 0.0, 1.0)
	experience_label.text = Utils._odaa9ab7d(floori(experience / float(_oeb2043b3))) + " / "\
	+ Utils._odaa9ab7d(floori(next / float(_oeb2043b3)))
	experience_label.modulate = _o86cff617





func _ocf54490e(entry: Dictionary) -> void :
	var never_hungry: bool = _o7f43cd95(entry)
	var satiety_max: int = maxi(int(entry.get("satiety_max", 0)), 1)
	var well_fed_left: int = _odaf505d9(entry)

	_o618391ed.texture = _o7134f665 if _o2e7530a2(entry) else _o5971f84d

	_od35f32e9.update(satiety_max if never_hungry else int(entry.get("satiety", 0)), satiety_max, false)

	_o25fadf9e.text = _o2118f45e(entry)
	_o25fadf9e.modulate = _o2098451d(entry)

	_od2d16c76.visible = well_fed_left > 0
	_od2d16c76.set_text(tr("PETS_WELL_FED_LEFT") % Utils._oae91a6b2(well_fed_left))


	_oc889667b.disabled = never_hungry
	feed_tooltip.set_text(tr("PETS_NEVER_HUNGRY") if never_hungry else "")






func draw_actions(entry: Dictionary) -> void :
	var pet_name: String = Utils._o96694261(str(entry.get("key", "")), str(entry.get("name", "")))
	var pack_size: int = int(entry.get("pack_size", 0))
	var pack_used: int = int(entry.get("pack_used", 0))
	var lead: bool = int(entry.get("summon_index", -1)) == 0
	var registered: bool = _o700b9953(entry)
	var hungry: bool = _o2e7530a2(entry)


	pack_button.visible = registered



	if pack_size > 0:
		pack_button.text = _o89d1fa81 % [pack_used, pack_size]
		_o54d667ab.set_text(tr("PETS_PACK_HUNGRY_TOOLTIP") % pet_name if hungry else tr("PETS_PACK_TOOLTIP"))
	else:
		pack_button.text = ""
		_o54d667ab.set_text(tr("PETS_NO_PACK_TOOLTIP"))

	pack_button.disabled = pack_size <= 0 or hungry


	if hungry:
		close_pack()

	_o18eae5bd.disabled = lead
	_oc1f8dac4.set_text(tr("PETS_ALREADY_LEAD") % pet_name if lead else tr("PETS_LEAD_TOOLTIP"))


	_oe8e9c415.disabled = pack_used > 0


	if not registered:
		rest_tooltip.set_text(tr("PETS_DEFAULT_REST_TOOLTIP") % pet_name)
	else:
		rest_tooltip.set_text(tr("PETS_PACK_NOT_EMPTY") % pet_name if pack_used > 0 else "")

	_o76831352(entry)





func _o76831352(entry: Dictionary) -> void :
	keeper_button.visible = _o08d86a52 and _oe642a13d(entry, _ofa8a7b38)


	if not keeper_button.visible:
		return

	var state: Dictionary = den_popup.get_keeper_action(entry)

	keeper_button.text = str(state.text)
	_o51b449f0.set_text(str(state.tooltip))








func _o3a8d4c02(entry: Dictionary, own: bool, lead: bool) -> void :
	var perks: Array = entry.get("perks", [])
	var level: int = int(entry.get("level", 1))
	var slots_open: int = int(entry.get("slots_open", _o42087289(level))) if own else _o42087289(level)
	var slots_max: int = int(entry.get("slots_max", PetHandler._o5eccee40))
	var active: bool = bool(entry.get("perks_active", true)) if own else true
	var held: int = 0
	var pet_name: String = Utils._o96694261(str(entry.get("key", "")), str(entry.get("name", "")))

	for index in PetHandler._o5eccee40:
		var row: PetPerkRow = _o0e09b21a[index]
		var perk: String = str(perks[index]) if index < perks.size() else ""

		row.inventory = card.inventory


		row.visible = index < slots_max

		if not row.visible:
			continue


		if not perk.is_empty():
			var fixed: bool = is_built_in(entry, index)
			var waiting: bool = index >= slots_open

			held += 1
			row._o0c139f21(index, perk, active and not waiting, 
				_o137e1793(perk, pet_name, own, active, lead, fixed), own, fixed, _ocbf33c14(perk, lead, waiting, index))

		elif index < slots_open:
			row._ob881ec3d(index, own)

		else:
			row._oe9f7babf(index, _o6fed7952(index))


	if not active:
		perks_readout.text = tr("PETS_PERKS_OFF")
		perks_readout.modulate = _o5260c9a8
	else:
		perks_readout.text = tr("PETS_PERKS_COUNT") % [held, slots_open]
		perks_readout.modulate = _obe43e846








func _ocbf33c14(perk: String, lead: bool, waiting: bool, index: int) -> String:

	if waiting:
		return tr("PETS_PERK_WAITING") % _o6fed7952(index)


	if not lead and _o43f787cc(perk):
		return tr("PETS_LEAD_ONLY")

	return ""






func show_empty(title_key: String, help_key: String, keeper: bool) -> void :
	identity.visible = false
	_o84010ab5.visible = false
	actions.visible = false
	_o21087048.visible = true

	_o57a5e03a.text = title_key
	_o5a1292df.text = help_key
	_o5a1292df.visible = not help_key.is_empty()
	_o7daa3bbe.visible = keeper





func draw_sprite(key: String) -> void :
	var sheet: Texture2D = Resources._o54e57178(key) as Texture2D


	if sheet == null:
		sprite.texture = null
		sprite.custom_minimum_size = Vector2.ZERO

		return

	var definition: Dictionary = Utils._o18db31c8(key + Utils._o963865ed)
	var info: Dictionary = Utils._oeca0ba78("pets", str(definition.get("animation", "")))
	var columns: int = maxi(int(info.get("horizontal_frames", 1)), 1)
	var rows: int = maxi(int(info.get("vertical_frames", 1)), 1)
	var frame_size: Vector2 = Vector2(sheet.get_width() / float(columns), sheet.get_height() / float(rows))
	var bounds: Rect2 = SpriteBounds.measure(sheet, columns, rows, _of78099dc)


	if not bounds.has_area():
		bounds = Rect2( - frame_size / 2.0, frame_size)

	var atlas: AtlasTexture = AtlasTexture.new()
	var zoom: int = maxi(1, floori(minf(_o105e052b / bounds.size.x, _o105e052b / bounds.size.y)))

	atlas.atlas = sheet
	atlas.region = Rect2(frame_size / 2.0 + bounds.position, bounds.size)

	sprite.texture = atlas
	sprite.custom_minimum_size = bounds.size * zoom




func handle_visibility_changed() -> void :

	if not is_visible_in_tree():
		close_pack()
		leave_keeper_mode()

		return

	refresh()


func _ob58560d7() -> void :

	if is_visible_in_tree() and not card.displaying_others:
		refresh()

	_ob6b686c4()


func _ob6b686c4() -> void :

	if den_popup.visible:
		display_den()


	if feed_popup.visible:

		if not StateHub.pets.has(feed_popup._o5a2a3c79):
			feed_popup.close()
		else:
			feed_popup.display(StateHub.pets[feed_popup._o5a2a3c79], _od21b43e4())


	if formation_popup.visible:
		formation_popup.display(StateHub._o76d6ef83, StateHub._od650a7c6, _oe8d65a7a(), StateHub._ob54e031b)


func _ob7e2bc2c() -> Array[Control]:
	return [den_popup, feed_popup, rename_popup, membership_popup, formation_popup]






func _oc2baf790(index: int) -> void :
	var tile: PetTileElement = tiles[index]

	match tile.mode:

		PetTileElement.TileMode.PET:
			select_pet(tile._o5a2a3c79)


		PetTileElement.TileMode.FREE:
			tile.set_pressed_no_signal(false)


			if not StateHub.pets.is_empty():
				open_den()


		PetTileElement.TileMode.LOCKED:
			tile.set_pressed_no_signal(false)
			membership_popup.open()



func _o18c1923b() -> void :
	membership_popup.close()

	card._oc1b00fa0()




func open_den() -> void :
	display_den()
	den_popup.open()

	var rows: Array[Node] = den_popup.list.get_children() + den_popup._o95d2cc79.get_children()


	if not rows.is_empty():
		card._o068b0d11[den_popup] = (rows[0] as PetDenRow)._o588ff071


func display_den() -> void :
	den_popup.keeper = _o08d86a52
	den_popup._ofa8a7b38 = _ofa8a7b38
	den_popup.display(StateHub.pets, StateHub._o1b5342b0, _o6be5edef(), _oe302467e())




func _o41c422b9(id: int) -> void :
	var cap: int = StateHub._o1b5342b0


	if _oe4d48b82(StateHub.pets) >= cap:

		if cap < _o34c53a9e():
			membership_popup.open()
		else:
			card.show_notification(tr("PETS_SUMMON_FULL") % cap)

		return

	Network.send(Packets.Pet, Opcodes.Pet.Summon, {
		"id_u16" = id
	})




func _o554b8c97(id: int) -> void :
	var entry: Dictionary = StateHub.pets.get(id, {})
	var item_key: String = str(entry.get("key", "")) + Utils._o963865ed
	var held: Dictionary = _o6be5edef()


	if entry.is_empty() or not held.has(item_key):
		return

	_oa3082eb5(entry, int(held[item_key]))






func _o18eb62c1(key: String, index: int) -> void :
	var targets: Array[Dictionary] = PetDenPopup._o3ad16f23(StateHub.pets, key)


	if targets.size() > 1:
		den_popup._oa5183c14(key)

		return


	if targets.is_empty():
		return

	_oa3082eb5(targets[0], index)





func _oa3082eb5(entry: Dictionary, index: int) -> void :
	var key: String = str(entry.get("key", ""))
	var item_key: String = key + Utils._o963865ed
	var item_name: String = tr(str(Utils._o18db31c8(item_key).get("name", item_key)))

	card.ask_confirmation(tr("PETS_BOND_CONFIRM") % [item_name, Utils._o96694261(key, str(entry.get("name", "")))], 
		_o0d447678.bind(int(entry.id), index), "PETS_BOND", "CANCEL")





func _o0d447678(id: int, index: int) -> void :
	Network.send(Packets.Pet, Opcodes.Pet.Bond, {
		"id_u16" = id, 
		"index_u16" = index
	})








func _oc33320fb(view: int) -> void :
	var player: Player = get_player()

	_o08d86a52 = true
	_ofa8a7b38 = view
	_o3b20768f = player.grid_position if player != null else Vector2i.ZERO


	if not _oe642a13d(StateHub.pets.get(selected_id, {}), view):
		for entry in StateHub.pets.values():
			if _oe642a13d(entry, view):
				select_pet(int(entry.get("id", PetHandler._o45c397c3)))
				break


	set_process(player != null)

	refresh()
	open_den()


func leave_keeper_mode() -> void :

	if not _o08d86a52:
		return

	_o08d86a52 = false
	den_popup.keeper = false

	set_process(false)


	if is_visible_in_tree():
		refresh()

	_ob6b686c4()


func _od14b68de() -> void :
	var entry: Dictionary = StateHub.pets.get(selected_id, {})


	if not _oe642a13d(entry, _ofa8a7b38):
		return


	if _o700b9953(entry):
		handle_adopt_requested(selected_id)
	else:
		handle_register_requested(selected_id)




func handle_register_requested(id: int) -> void :
	var entry: Dictionary = StateHub.pets.get(id, {})
	var pet_name: String = Utils._o96694261(str(entry.get("key", "")), str(entry.get("name", "")))

	card.ask_confirmation(tr("PETS_REGISTER_CONFIRM") % pet_name, _o84e144b4.bind(id, PetHandler._o45c397c3), "PETS_REGISTER", 
		"CANCEL")





func _o8ed11d75(key: String, index: int) -> void :
	card.ask_confirmation(tr("PETS_REGISTER_CONFIRM") % Utils._o3b7d4d2d(key), 
		_o84e144b4.bind(PetHandler._o45c397c3, index), "PETS_REGISTER", "CANCEL")





func _o84e144b4(id: int, index: int) -> void :
	Network.send(Packets.Pet, Opcodes.Pet.Register, {
		"id_u16" = id, 
		"index_u16" = index
	})





func handle_adopt_requested(id: int) -> void :
	var entry: Dictionary = StateHub.pets.get(id, {})
	var pet_name: String = Utils._o96694261(str(entry.get("key", "")), str(entry.get("name", "")))


	if int(entry.get("pack_used", 0)) > 0:
		card.show_notification(tr("PETS_ADOPT_PACK") % pet_name)

		return

	card.ask_confirmation(tr("PETS_ADOPT_CONFIRM") % [pet_name, Utils._odaa9ab7d(_oc5f994ec)], 
		_o3563b8a5.bind(id), "PETS_ADOPT", "CANCEL")




func _o3563b8a5(id: int) -> void :
	Network.send(Packets.Pet, Opcodes.Pet.Adopt, {
		"id_u16" = id
	})


func get_player() -> Player:
	var game: GameBase = get_tree().current_scene as GameBase if is_inside_tree() else null


	if game == null:
		return null

	return game.player




func _od8749721(player: Player) -> bool:
	var offset: Vector2i = (player.grid_position - _o3b20768f).abs()

	return maxi(offset.x, offset.y) > _of77a7972





func _o3bb83833() -> void :
	formation_popup._o6796efb9(StateHub._o76d6ef83, StateHub._od650a7c6, _oe8d65a7a(), StateHub._ob54e031b)


	card._o068b0d11[formation_popup] = formation_popup._o2616622a()





func _o43da4318(key: String) -> void :
	Network.send(Packets.Pet, Opcodes.Pet.Formation, {
		"key_string" = key
	})




func _o9b1a016c(key: String) -> void :
	var definition: Dictionary = PetFormation._oa2d2261a(Utils._ob74447c1(), key)

	card.ask_confirmation(tr("PETS_FORMATION_UNLOCK_CONFIRM") % [PetFormationPopup._o05298d50(key, definition), 
		PetFormationPopup._o3a76dd40(definition)], _o67371e31.bind(key), "PETS_FORMATION_UNLOCK", "CANCEL")





func _o67371e31(key: String) -> void :
	Network.send(Packets.Pet, Opcodes.Pet.UnlockFormation, {
		"key_string" = key
	})







func _o1072875b(random_on: bool, first: int, second: int) -> void :
	Network.send(Packets.Pet, Opcodes.Pet.Arrange, {
		"random_bool" = random_on, 
		"first_u16" = first, 
		"second_u16" = second
	})




func _o5f108791() -> void :
	var entry: Dictionary = StateHub.pets.get(selected_id, {})


	if entry.is_empty() or not _o700b9953(entry):
		return

	rename_field.text = Utils._o96694261(str(entry.key), str(entry.get("name", "")))
	rename_popup.open()

	TextEntry.request(rename_field, "PETS_RENAME")



func _o31070235() -> void :
	var new_name: String = rename_field.text.strip_edges()


	if new_name.length() < _o693c2baf or new_name.length() > rename_field.max_length:
		return

	Network.send(Packets.Pet, Opcodes.Pet.Rename, {
		"id_u16" = selected_id, 
		"name_string" = new_name
	})

	rename_popup.close()



func _o86dbb665() -> void :
	var pack: Node = _o3d0558b4()


	if pack != null and pack.visible and pack._o5a2a3c79 == selected_id:
		pack.close()

		return


	if pack != null:
		pack._o5a2a3c79 = selected_id

	Network.send(Packets.Pet, Opcodes.Pet.OpenPack, {
		"id_u16" = selected_id
	})


func _o644e0f0e() -> void :
	Network.send(Packets.Pet, Opcodes.Pet.Lead, {
		"id_u16" = selected_id
	})




func send_rest(id: int) -> void :

	if _o3d0558b4() != null and _o3d0558b4()._o5a2a3c79 == id:
		close_pack()

	Network.send(Packets.Pet, Opcodes.Pet.Rest, {
		"id_u16" = id
	})




func _ocfbad5e7() -> void :
	var entry: Dictionary = StateHub.pets.get(selected_id, {})


	if entry.is_empty():
		return

	feed_popup.display(entry, _od21b43e4())
	feed_popup.open()


	if feed_popup.list.get_child_count() > 0:
		card._o068b0d11[feed_popup] = (feed_popup.list.get_child(0) as PetFoodRow)._oc889667b




func _od64adb5a(food: String) -> void :
	Network.send(Packets.Pet, Opcodes.Pet.Feed, {
		"id_u16" = feed_popup._o5a2a3c79, 
		"food_string" = food
	})


func _o60344e34() -> void :
	Network.send(Packets.Pet, Opcodes.Pet.FeedAll)

	feed_popup.close()











func _o1129afa2(slot_index: int, inventory_index: int) -> void :
	var entry: Dictionary = StateHub.pets.get(selected_id, {})
	var perk: String = _o3df3c0e3(_o3bfecbe9(inventory_index))


	if entry.is_empty() or perk.is_empty():
		return

	var pet_name: String = Utils._o96694261(str(entry.key), str(entry.get("name", "")))


	if not _o700b9953(entry):
		card.show_notification(tr("misc:PET_NOT_REGISTERED").replace("{{name}}", pet_name))

		return

	var slot: int = _o84733f57(entry, perk, slot_index)


	if slot < 0:
		card.show_notification(tr("PETS_DRAG_TO_REPLACE") % pet_name)

		return


	if is_built_in(entry, slot):
		card.show_notification(tr("misc:PET_BUILT_IN"))

		return

	var perks: Array = entry.get("perks", [])
	var replaced: String = str(perks[slot]) if slot < perks.size() else ""


	if not replaced.is_empty() and _o04a24780(replaced, perk) and _o1cf9f4ac(perk) <= _o1cf9f4ac(replaced):
		card.show_notification(tr("misc:PET_PERK_LOWER").replace("{{name}}", pet_name))

		return

	card.ask_confirmation(_o2a7b7b3a(perk, slot, pet_name, replaced), 
		_o1e48964f.bind(selected_id, slot, inventory_index), "PETS_APPLY", "CANCEL")








func _o2a7b7b3a(perk: String, slot: int, pet_name: String, replaced: String) -> String:

	if replaced.is_empty():
		return tr("PETS_APPLY_CONFIRM") % [Utils._o63c90fc9(perk), slot + 1, pet_name]

	return tr("PETS_APPLY_REPLACE_CONFIRM") % [Utils._o63c90fc9(perk), slot + 1, pet_name, Utils._o63c90fc9(replaced)]






func _o1e48964f(id: int, slot: int, inventory_index: int) -> void :
	Network.send(Packets.Pet, Opcodes.Pet.ApplyPerk, {
		"id_u16" = id, 
		"slot_u8" = slot, 
		"index_u16" = inventory_index
	})







func _o84733f57(entry: Dictionary, perk: String, dropped: int = -1) -> int:
	var perks: Array = entry.get("perks", [])

	for index in perks.size():

		if not str(perks[index]).is_empty() and _o04a24780(str(perks[index]), perk):
			return index


	if dropped >= 0:
		return dropped

	for index in mini(int(entry.get("slots_open", 0)), perks.size()):

		if str(perks[index]).is_empty():
			return index

	return -1





func _ob80d8660(index: int) -> void :
	var pack: Node = _o3d0558b4()


	if pack != null and pack.visible:
		return

	_o1129afa2(-1, index)




func _o3d0558b4() -> Node:
	var game: GameBase = get_tree().current_scene as GameBase if is_inside_tree() else null


	if game == null:
		return null

	return game.interface.pet_pack


func close_pack() -> void :
	var pack: Node = _o3d0558b4()


	if pack != null and pack.visible:
		pack.close()






func _o4f66a68c(den: Dictionary) -> Array[Dictionary]:
	var out: Array[Dictionary] = []

	for entry in den.values():

		if int(entry.get("summon_index", -1)) >= 0:
			out.append(entry)

	out.sort_custom( func(a: Dictionary, b: Dictionary) -> bool: return int(a.summon_index) < int(b.summon_index))

	return out


func _oe8d65a7a() -> Array[Dictionary]:
	var out: Array[Dictionary] = _o4f66a68c(StateHub.pets)

	out.sort_custom( func(a: Dictionary, b: Dictionary) -> bool:
		return int(a.get("formation_spot", -1)) < int(b.get("formation_spot", -1)))

	return out





func has_id(pets: Array, id: int) -> bool:
	for entry in pets:

		if int(entry.get("id", PetHandler._o45c397c3)) == id:
			return true

	return false





func _o2e12ec5f(entry: Dictionary, lead: bool) -> String:
	var lines: PackedStringArray = []


	if not _o700b9953(entry):
		lines.append(tr("PETS_NOT_REGISTERED"))


	if lead:
		lines.append(tr("PETS_LEAD_TOOLTIP"))


	if _o2e7530a2(entry):
		lines.append(tr("PETS_HUNGRY_TOOLTIP"))

	return "\n".join(lines)











func _o137e1793(perk: String, pet_name: String, own: bool, active: bool, lead: bool, fixed: bool) -> String:
	var definition: Dictionary = Utils._o1f615253(perk)
	var effect: int = int(definition.get("effect", -1))
	var rarity: int = clampi(int(definition.get("rarity", 0)), 0, _oae49da16.size() - 1)
	var target: PerkTarget = _oa982b412.get(effect, PerkTarget.OWNER)
	var lines: PackedStringArray = [
		Utils._o63c90fc9(perk), 
		tr(_oae49da16[rarity]), 
		_o37a9cde0(definition)
	]

	match target:

		PerkTarget.PET:
			lines.append(tr("PETS_PERK_FOR_PET") % pet_name)


		PerkTarget.OTHER_PETS:
			lines.append(tr("PETS_PERK_FOR_OTHERS" if own else "PETS_PERK_FOR_OWNER_PETS") % pet_name)


		_:
			lines.append(tr("PETS_PERK_FOR_YOU" if own else "PETS_PERK_FOR_OWNER") % pet_name)


	if target != PerkTarget.PET:
		lines.append(tr("PETS_PERK_LEAD_ONLY") % pet_name)


	if _o274ef8b7.has(effect):
		lines.append(tr("PETS_PERK_OFF_PVP"))


	if own and not active:
		lines.append(tr("PETS_PERK_OFF_HUNGRY") % pet_name)


	if fixed:
		lines.append(tr("PETS_BUILT_IN_TOOLTIP"))
	elif own:
		lines.append(tr("PETS_PERK_REPLACE_HINT"))

	return "\n".join(lines)




func _o98210de7(index: int) -> String:
	var caps: Array = Utils._o82c9d7d0().get("summonCaps", [])

	for tier in caps.size():

		if int(caps[tier]) > index and tier > Enums.SubscriptionTier.None:
			return "MEMBERSHIP_TIER_%d" % tier

	return "MEMBERSHIP_TIER_%d" % Enums.SubscriptionTier.TierThree


func _o34c53a9e() -> int:
	var highest: int = 0

	for cap in Utils._o82c9d7d0().get("summonCaps", []):
		highest = maxi(highest, int(cap))

	return highest if highest > 0 else SLOTS




func _o6fed7952(index: int) -> int:
	var levels: Array = Utils._o82c9d7d0().get("slotLevels", [])

	return int(levels[index]) if index < levels.size() else 1




func _o42087289(level: int) -> int:
	var count: int = 0

	for index in PetHandler._o5eccee40:

		if level >= _o6fed7952(index):
			count += 1

	return count


func _o6be5edef() -> Dictionary:
	var held: Dictionary = {}


	if card.inventory == null:
		return held

	for slot in card.inventory.grid.get_children():
		var item: SlotElement = slot as SlotElement


		if item == null or item.key.is_empty() or held.has(item.key):
			continue

		held[item.key] = item.index

	return held


func _oe302467e() -> Array[Dictionary]:
	var bag: Array[Dictionary] = []


	if card.inventory == null:
		return bag

	for slot in card.inventory.grid.get_children():
		var item: SlotElement = slot as SlotElement


		if item == null or not Utils._o8b72bffa(item.key):
			continue

		bag.append({"key": item.key, "index": item.index, "stamp": item.pet_stamp})

	return bag


func _od21b43e4() -> Array[Dictionary]:
	var totals: Dictionary = {}
	var foods: Array[Dictionary] = []


	if card.inventory == null:
		return foods

	for slot in card.inventory.grid.get_children():
		var item: SlotElement = slot as SlotElement


		if item == null or item.key.is_empty():
			continue

		var definition: Dictionary = Utils._o18db31c8(item.key)


		if int(definition.get("petFood", 0)) <= 0:
			continue

		totals[item.key] = int(totals.get(item.key, 0)) + maxi(item.count, 1)

	for food in totals:
		var definition: Dictionary = Utils._o18db31c8(food)

		foods.append({
			"key": food, "count": totals[food], "satiety": int(definition.get("petFood", 0)), 
			"well_fed": int(definition.get("wellFed", 0))
		})

	foods.sort_custom( func(a: Dictionary, b: Dictionary) -> bool: return int(a.satiety) < int(b.satiety))

	return foods




func _o3bfecbe9(index: int) -> String:

	if card.inventory == null or index < 0 or index >= card.inventory.grid.get_child_count():
		return ""

	return (card.inventory.grid.get_child(index) as SlotElement).key




func _odaf505d9(entry: Dictionary) -> int:
	var until: int = int(entry.get("well_fed_until", 0))

	return maxi(0, int((until - Time.get_unix_time_from_system() * 1000.0) / 1000.0))






static func _oe4d48b82(den: Dictionary) -> int:
	var out: int = 0

	for entry in den.values():

		if int(entry.get("summon_index", -1)) >= 0:
			out += 1

	return out




static func _o3df3c0e3(item_key: String) -> String:

	if item_key.is_empty():
		return ""

	return str(Utils._o18db31c8(item_key).get("petPerk", ""))




static func _o37a9cde0(definition: Dictionary) -> String:
	var key: String = _oe3b59678.get(int(definition.get("effect", -1)), "")


	if key.is_empty():
		return ""

	var value: int = int(definition.get("value", 0))


	if _o7c544a02(definition):
		return TranslationServer.translate("PETS_EFFECT_NEVER_HUNGRY")

	return TranslationServer.translate(key) % value




static func _o7c544a02(definition: Dictionary) -> bool:
	return int(definition.get("effect", -1)) == Enums.PetPerkEffect.HungerRate and int(definition.get("value", 0)) >= _o95fd0663




static func _o7f43cd95(entry: Dictionary) -> bool:
	for perk in entry.get("perks", []):

		if _o7c544a02(Utils._o1f615253(str(perk))):
			return true

	return false




static func _o2e7530a2(entry: Dictionary) -> bool:
	return _o700b9953(entry) and int(entry.get("satiety", 0)) <= 0 and not _o7f43cd95(entry)





static func _o700b9953(entry: Dictionary) -> bool:
	return bool(entry.get("registered", int(entry.get("level", 1)) > 0))





static func _oe642a13d(entry: Dictionary, view: int) -> bool:

	if entry.is_empty():
		return false

	return _o700b9953(entry) == (view == Enums.PetKeeperView.Adopt)





static func is_built_in(entry: Dictionary, index: int) -> bool:
	return ((int(entry.get("built_in", 0)) >> index) & 1) == 1





static func _o43f787cc(perk: String) -> bool:
	var effect: int = int(Utils._o1f615253(perk).get("effect", -1))

	return _oa982b412.get(effect, PerkTarget.OWNER) != PerkTarget.PET





static func _o04a24780(first: String, second: String) -> bool:
	return _o30b6bf62(first) == _o30b6bf62(second)




static func _o30b6bf62(perk: String) -> String:
	return str(Utils._o1f615253(perk).get("line", perk))




static func _o1cf9f4ac(perk: String) -> int:
	return int(Utils._o1f615253(perk).get("tier", 1))




static func _o2118f45e(entry: Dictionary) -> String:

	if _o7f43cd95(entry):
		return TranslationServer.translate("PETS_NEVER_HUNGRY")


	if _o2e7530a2(entry):
		return TranslationServer.translate("PETS_HUNGRY")

	var percent: int = roundi(100.0 * int(entry.get("satiety", 0)) / maxi(int(entry.get("satiety_max", 0)), 1))

	return TranslationServer.translate("PETS_SATIETY_PERCENT") % percent





static func _o3c9abba9(entry: Dictionary) -> String:

	if _o7f43cd95(entry):
		return ""


	var satiety: int = ceili(int(entry.get("satiety", 0)) / float(_oeb2043b3))
	var satiety_max: int = ceili(int(entry.get("satiety_max", 0)) / float(_oeb2043b3))

	return TranslationServer.translate("PETS_SATIETY_AMOUNT") % [satiety, satiety_max]




static func _o2098451d(entry: Dictionary) -> Color:

	if _o7f43cd95(entry):
		return _o67a00f99


	if _o2e7530a2(entry):
		return _o5260c9a8

	return _o86cff617





static func _o91a22875(bar: StatBarElement) -> void :
	bar.icon.visible = false
	bar.value_label.visible = false
	bar._o3d876907(_od883d270)




func _process(_delta: float) -> void :
	var player: Player = get_player()


	if player == null or _od8749721(player):
		leave_keeper_mode()
