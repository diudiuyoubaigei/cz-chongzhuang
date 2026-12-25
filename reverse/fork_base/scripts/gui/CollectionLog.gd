class_name CollectionLog

extends ListInterface



























@onready var _o6da73897: Label = $"Frame/Container/Header/Elements/Title"


@onready var counter: Label = $"Frame/Container/Header/Elements/Counter"


@onready var _o03b957f1: Label = $"Frame/Container/Header/Elements/Standing"





@onready var _oe205746f: TextureButton = $"Frame/Container/Header/Elements/Left"
@onready var _ofb678a60: TextureButton = $"Frame/Container/Header/Elements/Right"


@onready var _o641e35b5: HBoxContainer = $"Frame/Container/Content/Panels/Collection"


@onready var _o728077cd: Leaderboards = $"Frame/Container/Content/Panels/Leaderboards"




@onready var _o9aba3050: Button = $"Frame/Container/Content/Panels/Collection/Sections/Scroll/Grid/Overview"
@onready var _od51f29ce: Button = $"Frame/Container/Content/Panels/Collection/Sections/Scroll/Grid/Bestiary"
@onready var _o79152d54: Button = $"Frame/Container/Content/Panels/Collection/Sections/Scroll/Grid/Statistics"
@onready var _o92db5d5c: Button = $"Frame/Container/Content/Panels/Collection/Sections/Scroll/Grid/Gathering"
@onready var _o52580145: Button = $"Frame/Container/Content/Panels/Collection/Sections/Scroll/Grid/Crafting"
@onready var _o462a30b9: Button = $"Frame/Container/Content/Panels/Collection/Sections/Scroll/Grid/Items"
@onready var _o0f883f69: Button = $"Frame/Container/Content/Panels/Collection/Sections/Scroll/Grid/Enchantments"
@onready var _ofcce49d3: Button = $"Frame/Container/Content/Panels/Collection/Sections/Scroll/Grid/Effects"
@onready var _o43c5297a: Button = $"Frame/Container/Content/Panels/Collection/Sections/Scroll/Grid/Sets"
@onready var _o3dd482f3: Button = $"Frame/Container/Content/Panels/Collection/Sections/Scroll/Grid/Fishing"
@onready var _o7b955a43: Button = $"Frame/Container/Content/Panels/Collection/Sections/Scroll/Grid/Colosseum"




@onready var _oc8274e11: HBoxContainer = $"Frame/Container/Content/Panels/Collection/Overview Section"
@onready var _o7726dda8: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Overview Section/Main/Scroll/Margin/Blocks"
@onready var _o48083192: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Overview Section/Side/Recent/Inner/Scroll/List"
@onready var _oc1dd045b: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Overview Section/Side/Goals/Inner/List"




@onready var _o366c0ccb: HBoxContainer = $"Frame/Container/Content/Panels/Collection/Bestiary Section"
@onready var search: LineEdit = $"Frame/Container/Content/Panels/Collection/Bestiary Section/List Pane/Inner/Search"
@onready var family_filter: OptionButton = $"Frame/Container/Content/Panels/Collection/Bestiary Section/List Pane/Inner/Filters/Family"
@onready var state_filter: OptionButton = $"Frame/Container/Content/Panels/Collection/Bestiary Section/List Pane/Inner/Filters/State"
@onready var _o8a77a551: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Bestiary Section/List Pane/Inner/Scroll/List"
@onready var _ode6f5624: Label = $"Frame/Container/Content/Panels/Collection/Bestiary Section/List Pane/Empty"


@onready var portrait: TextureRect = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Identity/Portrait Bed/Portrait"
@onready var detail_name: Label = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Identity/Id/Name"
@onready var _o7ea50dd1: Label = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Identity/Id/Tags"
@onready var _oe5e8a1db: Label = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Identity/Id/Progress"


@onready var _o2f2a5f4b: Button = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Tabs/Record"
@onready var _oc0ccb145: Button = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Tabs/Stats"
@onready var _oef662d50: Button = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Tabs/Drops"
@onready var _o229f2a1d: ScrollContainer = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Record Scroll"
@onready var _o1d0a7ddc: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Record Scroll/List"
@onready var _o3a5b9cd7: ScrollContainer = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Stats Scroll"
@onready var _o61b89052: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Stats Scroll/List"
@onready var _o3040c54c: ScrollContainer = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Drops Scroll"
@onready var _o0dce91e3: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Bestiary Section/Detail/Inner/Drops Scroll/Blocks"




@onready var _o60a213e5: NinePatchRect = $"Frame/Container/Content/Panels/Collection/Statistics Section"
@onready var _o61f09bd4: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Statistics Section/Scroll/Margin/Blocks"




@onready var _of2fc9b53: NinePatchRect = $"Frame/Container/Content/Panels/Collection/Gathering Section"
@onready var _od11011da: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Gathering Section/Scroll/Margin/Blocks"




@onready var _o2a2ed834: NinePatchRect = $"Frame/Container/Content/Panels/Collection/Crafting Section"
@onready var _of32935bb: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Crafting Section/Scroll/Margin/Blocks"




@onready var _oa6d1c762: NinePatchRect = $"Frame/Container/Content/Panels/Collection/Items Section"
@onready var _ocfc0bf5e: LineEdit = $"Frame/Container/Content/Panels/Collection/Items Section/Inner/Controls/Search"
@onready var item_state_filter: OptionButton = $"Frame/Container/Content/Panels/Collection/Items Section/Inner/Controls/State"
@onready var items_tally: Label = $"Frame/Container/Content/Panels/Collection/Items Section/Inner/Tally"
@onready var _oe88a610b: HFlowContainer = $"Frame/Container/Content/Panels/Collection/Items Section/Inner/Scroll/Grid"


@onready var items_detail: Label = $"Frame/Container/Content/Panels/Collection/Items Section/Inner/Detail"


@onready var _odce00a74: Label = $"Frame/Container/Content/Panels/Collection/Items Section/Empty"




@onready var _ocdb7d34c: NinePatchRect = $"Frame/Container/Content/Panels/Collection/Enchantments Section"
@onready var _o1d3dd143: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Enchantments Section/Scroll/Margin/Blocks"




@onready var _oe51060cc: NinePatchRect = $"Frame/Container/Content/Panels/Collection/Effects Section"
@onready var _o7f717dc3: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Effects Section/Scroll/Margin/Blocks"




@onready var _o9f2d700f: NinePatchRect = $"Frame/Container/Content/Panels/Collection/Sets Section"
@onready var _oae0b7e2e: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Sets Section/Scroll/Margin/Blocks"




@onready var _o4dc07720: NinePatchRect = $"Frame/Container/Content/Panels/Collection/Colosseum Section"
@onready var _oe65beb7f: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Colosseum Section/Scroll/Margin/Blocks"




@onready var _ob5c366dc: NinePatchRect = $"Frame/Container/Content/Panels/Collection/Fishing Section"
@onready var _of9a4e3ad: OptionButton = $"Frame/Container/Content/Panels/Collection/Fishing Section/Inner/Controls/State"
@onready var _o4f12970d: Label = $"Frame/Container/Content/Panels/Collection/Fishing Section/Inner/Controls/Tally"
@onready var _o475fec13: VBoxContainer = $"Frame/Container/Content/Panels/Collection/Fishing Section/Inner/Scroll/Margin/Blocks"






var _oaa3078c0: PackedScene = preload("res://resources/collection_log/stat_row.tscn")
var _oe1b7b8db: PackedScene = preload("res://resources/collection_log/drop_slot.tscn")
var _o6c7cf143: PackedScene = preload("res://resources/collection_log/drop_row.tscn")
var _o6ff08836: PackedScene = preload("res://resources/collection_log/fam_row.tscn")
var _of0f5a1dd: PackedScene = preload("res://resources/collection_log/recent_row.tscn")
var _oeb71e6d1: PackedScene = preload("res://resources/collection_log/goal_row.tscn")
var _o6bc4a565: PackedScene = preload("res://resources/collection_log/heading_label.tscn")
var _o28b2c240: PackedScene = preload("res://resources/collection_log/group_block.tscn")
var _o8fc8d867: PackedScene = preload("res://resources/collection_log/enchant_row.tscn")
var _o643b5863: PackedScene = preload("res://resources/collection_log/effect_row.tscn")
var _o39aa2902: PackedScene = preload("res://resources/collection_log/set_row.tscn")
var _o0ded032c: PackedScene = preload("res://resources/collection_log/fish_row.tscn")
var _ofbaec94f: PackedScene = preload("res://resources/collection_log/class_grid_row.tscn")



var fill_generation: int = 0


var item_search_timer: Timer


var progress: Dictionary = {}


var statistics: Dictionary = {}


var colosseum_stats: Dictionary = {}


var rarity: Dictionary = {}


var selected_key: String = ""


var _oe52c5c88: String = "overview"


var selected_tab: String = "record"


var filter_families: Array = []


var section_panes: Array[Control] = []


var selected_section: int = Section.COLLECTION






enum Section{COLLECTION, LEADERBOARDS}


const _oe14aae55: Array[String] = ["COLLECTION_LOG", "LEADERBOARDS"]



const _o97e910b1: Array = [
	["COLOSSEUM_LOG_RUNS", [
		"colosseum_runs_started", "colosseum_completions", "colosseum_runs_banked", "colosseum_runs_defeated", 
		"colosseum_runs_left", 
		"colosseum_deaths", "colosseum_deathless_clears", "colosseum_duo_clears", "colosseum_basic_clears", 
		"colosseum_waves_completed", "colosseum_potions_used", "colosseum_abilities_cast", "colosseum_pity_drops"
	]], 
	["COLOSSEUM_LOG_COMBAT", [
		"colosseum_damage_dealt", "colosseum_damage_taken", "colosseum_total_kills", "colosseum_boss_kills", 
		"colosseum_flawless_waves", "colosseum_pity_boss_kills"
	]], 
	["COLOSSEUM_TOKENS", ["colosseum_tokens_earned", "colosseum_tokens_spent"]], 
	["COLOSSEUM_RECORDS", [
		"colosseum_best_wave", "colosseum_best_laurels", "colosseum_best_party_laurels", "colosseum_best_peril", 
		"colosseum_fastest_clear"
	]]
]


const _o851f0e84: String = "colosseum_best_peril"
const _o645b43b7: String = "colosseum_fastest_clear"


const _ob7c33f13: String = "colosseum_"
const _o29a34046: String = "COLOSSEUM_STAT_"



const _o5c8d72ae: String = "COLOSSEUM_LOG_CLASSES"
const _ocaf5a39b: Array[String] = ["warrior", "mage", "ranger"]
const _of8e4d4a3: String = "COLOSSEUM_CLASS_"


const _o3d57712b: Array = [
	["COLOSSEUM_STAT_GRID_RUNS", ["colosseum_runs_%s"]], 
	["COLOSSEUM_STAT_GRID_KILLS", ["colosseum_kills_%s"]], 
	["COLOSSEUM_STAT_GRID_DAMAGE", ["colosseum_damage_%s"]], 
	["COLOSSEUM_STAT_GRID_CLEARS", ["colosseum_clears_%s", "colosseum_%s_completions"]], 
	["COLOSSEUM_STAT_GRID_CLEARS_NORMAL", ["colosseum_clears_%s_normal"]], 
	["COLOSSEUM_STAT_GRID_CLEARS_VETERAN", ["colosseum_clears_%s_veteran"]], 
	["COLOSSEUM_STAT_GRID_CLEARS_CHAMPION", ["colosseum_clears_%s_champion"]]
]


const _o774e4188: String = "-"


const _o830d0cdd: String = "+%d%%"
const _o89de4bf2: String = "%d:%02d"
const _o10ba0df3: String = "%d:%02d:%02d"


const SECONDS_PER_MINUTE: int = 60
const SECONDS_PER_HOUR: int = 3600


const _o96f2e42c: int = 0
const _o3b61b8a2: int = 1
const _o00daba64: int = 2
const _oe4f89a75: int = 3
const _o86d664f4: int = 4


const _oa5c31da4: Dictionary = {
	"beginner": 0, 
	"intermediate": 1, 
	"advanced": 2, 
	"elite": 3, 
	"master": 4
}


const _o4d28d0a0: float = 1000.0


const _o4f93c1db: Dictionary = {
	"tree": "lumberjacking", 
	"rock": "mining", 
	"fishspot": "fishing", 
	"bush": "foraging"
}


const _of02f6fd6: int = 400









const _oc6b87afe: Array[int] = [
	Modules.ItemRarity.Antique, Modules.ItemRarity.AntiquePet, 
	Modules.ItemRarity.Quest, Modules.ItemRarity.QuestPet
]






const _o6a9eb824: Array = [
	["EFFECT_GROUP_AILMENTS", [
		Enums.Effects.Burning, Enums.Effects.Freezing, Enums.Effects.Bleed, 
		Enums.Effects.Radioactive, Enums.Effects.Drowning, Enums.Effects.Stun, 
		Enums.Effects.Terror, Enums.Effects.Drunk, Enums.Effects.Immobilize, 
		Enums.Effects.Knockup, Enums.Effects.HuntersMark, Enums.Effects.CrippleSlow, 
		Enums.Effects.PredatorsMark, Enums.Effects.ArmourShred, Enums.Effects.Rooted, 
		Enums.Effects.Crush, Enums.Effects.Hex
	]], 
	["EFFECT_GROUP_RECOVERY", [
		Enums.Effects.Healing, Enums.Effects.HealthPassive, Enums.Effects.ManaPassive, 
		Enums.Effects.DivinityPassive, Enums.Effects.Invincible, Enums.Effects.WellRested
	]], 
	["EFFECT_GROUP_COMBAT", [
		Enums.Effects.AccuracyBuff, Enums.Effects.AccuracySuperBuff, 
		Enums.Effects.StrengthBuff, Enums.Effects.StrengthSuperBuff, 
		Enums.Effects.DefenseBuff, Enums.Effects.DefenseSuperBuff, 
		Enums.Effects.ArcheryBuff, Enums.Effects.ArcherySuperBuff, 
		Enums.Effects.MagicBuff, Enums.Effects.MagicSuperBuff
	]], 
	["EFFECT_GROUP_BREWS", [
		Enums.Effects.IronhideBrew, Enums.Effects.WarBrew, Enums.Effects.ViperBrew, 
		Enums.Effects.WindshotBrew, Enums.Effects.StormBrew, Enums.Effects.SoulBrew
	]], 
	["EFFECT_GROUP_TONICS", [
		Enums.Effects.SpeedPotion, Enums.Effects.AntiPoisonPotion, Enums.Effects.CouragePotion, 
		Enums.Effects.StealthPotion, Enums.Effects.FirePotion, Enums.Effects.SnowPotion, 
		Enums.Effects.HotSauce
	]], 
	["EFFECT_GROUP_ABILITIES", [
		Enums.Effects.WarCry, Enums.Effects.TurtleMode, Enums.Effects.DefensiveStance, 
		Enums.Effects.Berserk, Enums.Effects.BreakthroughCharge, Enums.Effects.AdrenalineSurge, 
		Enums.Effects.FullSprint, Enums.Effects.EternalVigil, Enums.Effects.ArmourFrost, 
		Enums.Effects.ArmourStone, Enums.Effects.ArmourWind, Enums.Effects.ArmourFlame
	]]
]





const _obd8ec2fb: Array = [
	["SET_GROUP_PLATE", [
		"copper", "bronze", "iron", "nisoc", "cinnabar", "pythar", "ibo"
	]], 
	["SET_GROUP_HIDE", [
		"leather", "snekskin", "orchide", "lavasnekskin", "verdant", 
		"cerulean", "crimson", "obsidian", "frostveil", "lunar"
	]], 
	["SET_GROUP_GEM", [
		"ruby", "emerald", "amethyst"
	]], 
	["SET_GROUP_CORRUPTED", [
		"corruptedruby", "corruptedemerald", "corruptedamethyst"
	]], 
	["SET_GROUP_RELIC", [
		"frostbite", "frostphantom", "sentinel", "hellkeeper", "scarab", "arjunablessed", 
		"samurai", "ronin", "colossal", "foxgargoyle", "ethereal", "meteorite", "midas"
	]]
]



const _o577ff248: Array[String] = [
	"hpboost", "rangebonus", "divinitydrain", "movespeedmodifier"
]


const _o313dcc48: Array[String] = ["helmet", "chestplate", "legplates", "boots"]



const _o1604bbc1: Array[String] = ["fresh", "ocean", "octopussy"]


const _o98e83c59: Dictionary = {
	"docile": "FISH_BEHAVIOUR_DOCILE", 
	"steady": "FISH_BEHAVIOUR_STEADY", 
	"bursty": "FISH_BEHAVIOUR_BURSTY", 
	"frenzied": "FISH_BEHAVIOUR_FRENZIED"
}


const _o86bfd4dd: float = 1000.0



const _of8e9eb91: int = 4






const _o507285ae: Array = [
	[1.0, "#ffd76a"], 
	[0.75, "#c9a0ff"], 
	[0.5, "#7fd1ff"], 
	[0.25, "#8bd9a0"]
]


const _o72eec757: String = "#d8d8d8"


const _o33f0d705: int = 5


const _o7950cb71: int = 4


const _o7aaa8e89: int = 48


const _o397513a2: float = 0.2






func _ready() -> void :
	list_container = _o8a77a551
	row_scene = preload("res://resources/collection_log/bestiary_row.tscn")
	empty_state = _ode6f5624

	super._ready()

	_o9aba3050.pressed.connect(select_rail_section.bind("overview"))
	_od51f29ce.pressed.connect(select_rail_section.bind("bestiary"))
	_o79152d54.pressed.connect(select_rail_section.bind("statistics"))
	_o92db5d5c.pressed.connect(select_rail_section.bind("gathering"))
	_o52580145.pressed.connect(select_rail_section.bind("crafting"))
	_o462a30b9.pressed.connect(select_rail_section.bind("items"))
	_o0f883f69.pressed.connect(select_rail_section.bind("enchantments"))
	_ofcce49d3.pressed.connect(select_rail_section.bind("effects"))
	_o43c5297a.pressed.connect(select_rail_section.bind("sets"))
	_o3dd482f3.pressed.connect(select_rail_section.bind("fishing"))
	_o7b955a43.pressed.connect(select_rail_section.bind("colosseum"))

	item_state_filter.clear()
	_of9a4e3ad.clear()


	for key in ["ALL", "ITEMS_DISCOVERED_STATE", "ITEMS_UNDISCOVERED_STATE"]:
		item_state_filter.add_item(tr(key))
		_of9a4e3ad.add_item(tr(key))

	item_state_filter.item_selected.connect(_odfa7c552)
	_of9a4e3ad.item_selected.connect(_obf060f49.unbind(1))

	item_search_timer = Timer.new()
	item_search_timer.one_shot = true
	item_search_timer.timeout.connect(build_items_section)

	add_child(item_search_timer)

	_o2f2a5f4b.pressed.connect(select_tab.bind("record"))
	_oc0ccb145.pressed.connect(select_tab.bind("stats"))
	_oef662d50.pressed.connect(select_tab.bind("drops"))

	family_filter.item_selected.connect(_o47a44914)
	state_filter.item_selected.connect(_o47a44914)

	section_panes = [_o641e35b5, _o728077cd]


	_o728077cd._o0770482e(_o03b957f1)


	focus_entry = _o9aba3050

	_o7c434baa()
	_o1924c480()
	select_rail_section("overview")
	select_section(Section.COLLECTION)






func select_section(index: int) -> void :
	selected_section = index

	for pane_index in section_panes.size():
		section_panes[pane_index].visible = pane_index == index

	_o6da73897.text = _oe14aae55[index]


	counter.visible = index == Section.COLLECTION
	_o03b957f1.visible = index == Section.LEADERBOARDS







func select_rail_section(section: String) -> void :

	begin_fill()

	_o9aba3050.set_pressed_no_signal(section == "overview")
	_od51f29ce.set_pressed_no_signal(section == "bestiary")
	_o79152d54.set_pressed_no_signal(section == "statistics")
	_o92db5d5c.set_pressed_no_signal(section == "gathering")
	_o52580145.set_pressed_no_signal(section == "crafting")
	_o462a30b9.set_pressed_no_signal(section == "items")
	_o0f883f69.set_pressed_no_signal(section == "enchantments")
	_ofcce49d3.set_pressed_no_signal(section == "effects")
	_o43c5297a.set_pressed_no_signal(section == "sets")
	_o3dd482f3.set_pressed_no_signal(section == "fishing")
	_o7b955a43.set_pressed_no_signal(section == "colosseum")

	_oc8274e11.visible = section == "overview"
	_o366c0ccb.visible = section == "bestiary"
	_o60a213e5.visible = section == "statistics"
	_of2fc9b53.visible = section == "gathering"
	_o2a2ed834.visible = section == "crafting"
	_oa6d1c762.visible = section == "items"
	_ocdb7d34c.visible = section == "enchantments"
	_oe51060cc.visible = section == "effects"
	_o9f2d700f.visible = section == "sets"
	_ob5c366dc.visible = section == "fishing"
	_o4dc07720.visible = section == "colosseum"

	_oe52c5c88 = section

	_o19103d83(section)





func _o19103d83(section: String) -> void :
	match section:
		"overview":
			build_overview()

		"statistics":
			build_statistics()

		"gathering":
			build_gathering_section()

		"crafting":
			build_crafting_section()

		"items":
			build_items_section()

		"enchantments":
			build_enchantments_section()

		"effects":
			build_effects_section()

		"sets":
			build_sets_section()

		"fishing":
			build_fishing_section()

		"colosseum":
			build_colosseum_section()

		"bestiary":
			if selected_key.is_empty() and get_row_count() > 0:
				select_mob((_o8a77a551.get_child(0) as BestiaryRow).key)




func _o5ecb3c7b(family: String) -> void :
	var index: int = filter_families.find(family)

	family_filter.select(maxi(index, 0))
	apply_filters()
	select_rail_section("bestiary")




func _o7c434baa() -> void :
	var families: Dictionary = {}

	for mob_key in Utils.mob_definitions:
		var definition: Dictionary = Utils.mob_definitions[mob_key]

		if "hideCollection" in definition:
			continue

		families[definition.get("category", "")] = true

	filter_families = [""]
	family_filter.clear()
	family_filter.add_item(tr("BESTIARY_ALL_FAMILIES"))

	var sorted_families: Array = families.keys()

	sorted_families.sort()

	for family in sorted_families:
		filter_families.append(family)
		family_filter.add_item(String(family).capitalize())

	state_filter.clear()

	for key in ["ALL", "BESTIARY_INCOMPLETE", "BESTIARY_COMPLETED"]:
		state_filter.add_item(tr(key))



func _o1924c480() -> void :
	var items: Array = []

	for mob_key in Utils.mob_definitions:
		var definition: Dictionary = Utils.mob_definitions[mob_key]

		if "hideCollection" in definition:
			continue

		items.append(_o3e916722(mob_key, definition))

	set_items(items)
	sort( func(a: BestiaryRow, b: BestiaryRow) -> bool: return _od3b1ad6b(a, b))

	apply_filters()
	_o663b67b6()


func _od3b1ad6b(a: BestiaryRow, b: BestiaryRow) -> bool:
	var weight_a: int = _oa5c31da4.get(a.difficulty, 0)
	var weight_b: int = _oa5c31da4.get(b.difficulty, 0)

	if weight_a != weight_b:
		return weight_a < weight_b

	return a._od9b3e060.naturalcasecmp_to(b._od9b3e060) < 0






func _o3e916722(mob_key: String, definition: Dictionary) -> Dictionary:
	var record: Dictionary = progress.get(mob_key, {})

	return {
		"key": mob_key, 
		"name": definition.get("name", mob_key), 
		"category": definition.get("category", ""), 
		"difficulty": definition.get("difficulty", ""), 
		"kills": record.get("kills", 0), 
		"stage": record.get("stage", _o96f2e42c), 
		"completed": record.get("completed", false)
	}




func refresh_row(mob_key: String) -> void :
	var row: BestiaryRow = _o7e45072e(mob_key) as BestiaryRow

	if not row:
		return

	populate_row(row, _o3e916722(mob_key, Utils._o70ed786d(mob_key)))



func _o663b67b6() -> void :
	var completed: int = 0

	for mob_key in progress:
		if has_key(mob_key) and progress[mob_key].get("completed", false):
			completed += 1

	counter.text = "%s/%s" % [completed, get_row_count()]


func apply_filters() -> void :
	var term: String = search.text.strip_edges().to_lower()
	var family: String = filter_families[family_filter.selected] if family_filter.selected >= 0 else ""
	var state: int = state_filter.selected
	var matches: int = 0

	for row in _o8a77a551.get_children():
		var bestiary_row: BestiaryRow = row as BestiaryRow

		if bestiary_row == null:
			continue

		var visible_row: bool = true


		if not term.is_empty():
			visible_row = bestiary_row.stage > _o96f2e42c and bestiary_row._od9b3e060.contains(term)

		if visible_row and not family.is_empty():
			visible_row = bestiary_row.category == family

		if visible_row and state == 1:
			visible_row = not bestiary_row.completed

		if visible_row and state == 2:
			visible_row = bestiary_row.completed

		bestiary_row.visible = visible_row

		if visible_row:
			matches += 1

	_ode6f5624.visible = matches == 0


func _o47a44914(_index: int) -> void :
	apply_filters()


func handle_search_changed(_new_text: String) -> void :
	apply_filters()






func _o4ad0108a(row_key: String) -> void :
	var previous: BestiaryRow = _o7e45072e(selected_key) as BestiaryRow

	if previous and previous.key != row_key:
		previous.set_pressed_no_signal(false)

	select_mob(row_key)




func select_mob(mob_key: String) -> void :
	selected_key = mob_key

	var definition: Dictionary = Utils._o70ed786d(mob_key)
	var record: Dictionary = progress.get(mob_key, {})
	var stage: int = record.get("stage", _o96f2e42c)

	var row: BestiaryRow = _o7e45072e(mob_key) as BestiaryRow

	if row:
		row.set_pressed_no_signal(true)

	_oaf7eca61(definition, record, stage)
	select_tab(selected_tab)


func _oaf7eca61(definition: Dictionary, record: Dictionary, stage: int) -> void :
	portrait.texture = Resources._of790dd8f(selected_key)
	portrait.modulate = Color.WHITE if stage > _o96f2e42c else BestiaryRow._o6132d16e

	detail_name.text = definition.get("name", "") if stage > _o96f2e42c else "???"

	var parts: Array = []


	if "category" in definition:
		parts.append(String(definition.category).capitalize())

	if stage > _o96f2e42c and "difficulty" in definition:
		parts.append(String(definition.difficulty).capitalize())

	if stage > _o96f2e42c and (definition.get("boss", false) or definition.get("miniboss", false)):
		parts.append(tr("BESTIARY_BOSS"))

	_o7ea50dd1.text = ", ".join(parts)
	_oe5e8a1db.text = _oce4aecea(record, stage)


func _oce4aecea(record: Dictionary, stage: int) -> String:
	if stage == _o96f2e42c:
		return tr("BESTIARY_LOCKED_UNDISCOVERED")

	if record.get("completed", false):
		return tr("BESTIARY_COMPLETED_LINE")

	if stage >= _o86d664f4:
		return tr("BESTIARY_FULLY_REVEALED")

	var requirements: Array = record.get("requirements", [])

	if requirements.is_empty():
		return ""

	return tr("BESTIARY_LOCKED") % [str(_ob9dc0970(requirements)), str(required_tasks(record))]


func _ob9dc0970(requirements: Array) -> int:
	var met: int = 0

	for requirement in requirements:
		if requirement.get("met", false):
			met += 1

	return met


func required_tasks(record: Dictionary) -> int:
	var requirements: Array = record.get("requirements", [])

	return mini(record.get("required_tasks", requirements.size()), requirements.size())









func build_requirement_rows(container: VBoxContainer, record: Dictionary) -> void :
	var requirements: Array = record.get("requirements", [])

	if requirements.is_empty():
		return

	var required: int = required_tasks(record)
	var group: VBoxContainer = _od77a5f11(container, tr("BESTIARY_RESEARCH"))

	for requirement in requirements:
		add_stat(group, _o1833eeef(requirement), _o8385c78c(requirement))

	if required < requirements.size():
		add_note(group, tr("BESTIARY_RESEARCH_HINT") % [str(required), str(requirements.size())])


func _o1833eeef(requirement: Dictionary) -> String:
	var target: String = str(requirement.get("target", 0))

	match requirement.get("task", Modules.BestiaryTask.Kills):
		Modules.BestiaryTask.DamageTaken:
			return tr("BESTIARY_TASK_DAMAGE_TAKEN") % [target]

		Modules.BestiaryTask.Styles:
			return tr("BESTIARY_TASK_STYLES") % [target]

		Modules.BestiaryTask.DropsFound:
			return tr("BESTIARY_TASK_DROPS_FOUND") % [target]

		Modules.BestiaryTask.Streak:
			return tr("BESTIARY_TASK_STREAK") % [target]

		Modules.BestiaryTask.SwiftKill:
			return tr("BESTIARY_TASK_SWIFT_KILL") % [target]

	return tr("BESTIARY_TASK_KILLS") % [target]



func _o8385c78c(requirement: Dictionary) -> String:
	if requirement.get("met", false):
		return tr("BESTIARY_TASK_DONE")

	if requirement.get("task", Modules.BestiaryTask.Kills) == Modules.BestiaryTask.SwiftKill:
		var best: int = requirement.get("current", 0)

		return "%ds" % best if best > 0 else "-"

	return "%d/%d" % [requirement.get("current", 0), requirement.get("target", 0)]




func select_tab(tab: String) -> void :
	selected_tab = tab

	_o2f2a5f4b.set_pressed_no_signal(tab == "record")
	_oc0ccb145.set_pressed_no_signal(tab == "stats")
	_oef662d50.set_pressed_no_signal(tab == "drops")

	_o229f2a1d.visible = tab == "record"
	_o3a5b9cd7.visible = tab == "stats"
	_o3040c54c.visible = tab == "drops"

	var definition: Dictionary = Utils._o70ed786d(selected_key)
	var record: Dictionary = progress.get(selected_key, {})
	var stage: int = record.get("stage", _o96f2e42c)

	match tab:
		"record":
			build_record_tab(definition, record, stage)

		"stats":
			build_stats_tab(definition, record, stage)

		"drops":
			build_drops_tab(definition, record, stage)


func build_record_tab(_definition: Dictionary, record: Dictionary, stage: int) -> void :
	clear_children(_o1d0a7ddc)

	if stage == _o96f2e42c:
		add_empty_note(_o1d0a7ddc, tr("BESTIARY_LOCKED_UNDISCOVERED"))
		return

	var fastest: int = record.get("fastest_kill_ms", 0)



	var group: VBoxContainer = _od77a5f11(_o1d0a7ddc, tr("BES_YOUR_RECORD"))

	add_stat(group, tr("BESTIARY_KILLS"), str(record.get("kills", 0)))
	add_stat(group, tr("BESTIARY_FIRST_KILLED"), _o62585026(record.get("first_kill", 0)))
	add_stat(group, tr("BESTIARY_LAST_ACTIVITY"), _o62585026(record.get("last_update", 0)))
	add_stat(group, tr("BESTIARY_DEATHS_TO"), str(record.get("deaths", 0)))
	add_stat(group, tr("BESTIARY_BEST_STREAK"), str(record.get("best_streak", 0)))
	add_stat(group, tr("BESTIARY_DAMAGE_DEALT"), format_number(record.get("damage_dealt", 0)))
	add_stat(group, tr("BESTIARY_DAMAGE_TAKEN"), format_number(record.get("damage_taken", 0)))


	add_stat(group, tr("BESTIARY_FASTEST_KILL"), "%.1fs" % (fastest / _o4d28d0a0) if fastest > 0 else "-")



func build_stats_tab(definition: Dictionary, record: Dictionary, stage: int) -> void :
	clear_children(_o61b89052)

	if stage < _o3b61b8a2:
		add_empty_note(_o61b89052, tr("BESTIARY_LOCKED_UNDISCOVERED"))
		return

	if stage < _o00daba64:
		build_band_rows(definition)
		build_requirement_rows(_o61b89052, record)
		return

	var skills: Dictionary = definition.get("skills", {})
	var attack: Dictionary = definition.get("attackStats", {})
	var defense: Dictionary = definition.get("defenseStats", {})
	var bonuses: Dictionary = definition.get("bonuses", {})

	var combat: VBoxContainer = _od77a5f11(_o61b89052, tr("BES_COMBAT_STATS"))

	for skill in ["health", "accuracy", "strength", "defense", "archery", "magic", "divinity"]:
		add_stat(combat, String(skill).capitalize(), str(skills.get(skill, 0)))

	var offence: VBoxContainer = _od77a5f11(_o61b89052, tr("ATTACK_STATS"))

	for stat in ["crush", "slash", "stab", "archery", "magic"]:
		add_stat(offence, String(stat).capitalize(), str(attack.get(stat, 0)))

	var defence: VBoxContainer = _od77a5f11(_o61b89052, tr("BESTIARY_DEFENSE_STATS"))

	for stat in ["crush", "slash", "stab", "archery", "magic"]:
		add_stat(defence, String(stat).capitalize(), str(defense.get(stat, 0)))

	var bonus_group: VBoxContainer = _od77a5f11(_o61b89052, tr("BONUSES"))

	for bonus in ["accuracy", "strength", "archery", "magic"]:
		add_stat(bonus_group, String(bonus).capitalize(), str(bonuses.get(bonus, 0)))

	var behaviour: VBoxContainer = _od77a5f11(_o61b89052, tr("BESTIARY_BEHAVIOUR"))

	add_stat(behaviour, tr("BESTIARY_ATTACK_STYLE"), String(definition.get("attackStyle", "")).capitalize())
	add_stat(behaviour, tr("BESTIARY_ATTACK_RATE"), "%.1fs" % (definition.get("attackRate", 10) * 0.1))
	add_stat(behaviour, tr("ATTACK_RANGE"), str(definition.get("attackRange", 1)))
	add_stat(behaviour, tr("BESTIARY_AGGRO_RANGE"), str(definition.get("aggroRange", 0)))

	_o888fc717(definition)


func _o888fc717(definition: Dictionary) -> void :
	var elements: Dictionary = definition.get("elementalModifiers", {})
	var immunities: Array = definition.get("immunities", [])
	var on_hit: Dictionary = definition.get("onHit", {})

	if elements.is_empty() and immunities.is_empty() and on_hit.is_empty():
		return

	var group: VBoxContainer = _od77a5f11(_o61b89052, tr("BESTIARY_ATTRIBUTES"))

	for element in elements:
		add_stat(group, String(element).capitalize(), "x%.2f" % float(elements[element]))

	if not immunities.is_empty():
		var names: Array = []

		for immunity in immunities:
			names.append(String(immunity).capitalize())

		add_stat(group, tr("BESTIARY_IMMUNE_TO"), ", ".join(names))

	for effect in on_hit:
		add_stat(group, tr("BESTIARY_INFLICTS") % String(effect).capitalize(), "%d%%" % int(on_hit[effect]))


func build_band_rows(definition: Dictionary) -> void :
	var defense: Dictionary = definition.get("defenseStats", {})

	if defense.is_empty():
		return

	var weakest: String = ""
	var sturdiest: String = ""

	for stat in defense:
		if weakest.is_empty() or defense[stat] < defense[weakest]:
			weakest = stat

		if sturdiest.is_empty() or defense[stat] > defense[sturdiest]:
			sturdiest = stat

	var group: VBoxContainer = _od77a5f11(_o61b89052, tr("BESTIARY_FIELD_NOTES"))

	add_stat(group, tr("BESTIARY_WEAK_VS"), String(weakest).capitalize())
	add_stat(group, tr("BESTIARY_STURDY_VS"), String(sturdiest).capitalize())



func build_drops_tab(definition: Dictionary, record: Dictionary, stage: int) -> void :
	clear_children(_o0dce91e3)

	if stage < _oe4f89a75:
		if stage == _o96f2e42c:
			add_empty_note(_o0dce91e3, tr("BESTIARY_LOCKED_UNDISCOVERED"))
		else:
			build_requirement_rows(_o0dce91e3, record)

		return

	var own: Array = definition.get("drops", [])
	var obtained: Dictionary = record.get("drops", {})

	var group: VBoxContainer = _od77a5f11(_o0dce91e3, 
		tr("BES_DROPS") + " (%d/%d)" % [_oc1e3fe22(own, obtained), own.size()])

	if own.is_empty():
		add_note(group, tr("BESTIARY_NO_DROPS"))
	else:
		build_drop_list(group, own, obtained, stage)


	if stage < _o86d664f4:
		build_requirement_rows(_o0dce91e3, record)


	if stage < _o86d664f4 or not "dropTables" in definition:
		return

	var table_obtained: Dictionary = record.get("table_drops", {})

	for table_key in definition.dropTables:
		var table_drops: Array = Utils.table_definitions.get(table_key, [])

		if table_drops.is_empty():
			continue


		build_drop_list(_od77a5f11(_o0dce91e3, String(table_key).capitalize()), table_drops, 
			table_obtained, stage)














func build_drop_list(container: VBoxContainer, drops: Array, obtained: Dictionary, stage: int) -> void :
	for drop in drops:
		var row: DropRow = _o6c7cf143.instantiate() as DropRow

		container.add_child(row)

		row.populate({
			"key": drop.key, 
			"count": obtained.get(drop.key, 0), 
			"odds": build_odds(drop) if stage >= _o86d664f4 else "", 
			"comp": build_comp(drop.key, true) if stage >= _o86d664f4 else ""
		})


func build_odds(drop: Dictionary) -> String:
	var odds: String = Utils._of1002650(drop.get("chance", 0))
	var base: int = drop.get("count", 1)
	var maximum: int = drop.get("countMax", -1)

	if maximum > base:
		return "%s x%s-%s" % [odds, base, maximum]

	return odds if base <= 1 else "%s x%s" % [odds, base]










func build_comp(item_key: String, short: bool = false) -> String:
	if not item_key in rarity:
		return ""

	return tr("BESTIARY_COMP_SHORT" if short else "BESTIARY_COMP") % [String.num(rarity[item_key], 1)]


func _oc1e3fe22(drops: Array, obtained: Dictionary) -> int:
	var count: int = 0

	for drop in drops:
		if obtained.get(drop.key, 0) > 0:
			count += 1

	return count




func build_overview() -> void :
	clear_children(_o7726dda8)
	clear_children(_o48083192)
	clear_children(_oc1dd045b)

	_o06f87f8e()
	_o60857789()
	_o36c5fdd2()
	_o8ca76fa3()


func _o06f87f8e() -> void :
	var total: int = get_row_count()
	var discovered: int = 0
	var completed: int = 0

	for mob_key in progress:
		if not has_key(mob_key):
			continue

		discovered += 1

		if progress[mob_key].get("completed", false):
			completed += 1

	var bestiary: VBoxContainer = _od77a5f11(_o7726dda8, tr("BESTIARY"))

	bestiary.add_child(_o7372641a(tr("OVERVIEW_DISCOVERED"), discovered, total))
	bestiary.add_child(_o7372641a(tr("OVERVIEW_COMPLETED"), completed, total))
	bestiary.add_child(_o7372641a(tr("STAT_ENTITIES_EXAMINED"), statistics.get("examines", []).size(), 0))

	var collections: VBoxContainer = _od77a5f11(_o7726dda8, tr("OVERVIEW_COLLECTIONS"))

	collections.add_child(_o7372641a(tr("GATHERING"), _ob0644f06(), _o4e539735()))
	collections.add_child(_o7372641a(tr("CRAFTING"), _o373407f1(), _od925f8fd()))


	var items_found: Vector2i = _odd83eb8a()

	collections.add_child(_o7372641a(tr("ITEMS_SECTION"), items_found.x, items_found.y))

	var enchantments_found: Array = _o7867f500()

	collections.add_child(_o7372641a(tr("ENCHANTMENTS"), enchantments_found[0], enchantments_found[1]))

	var fish_landed: Vector2i = count_fish()

	collections.add_child(_o7372641a(tr("WILD_FISHING_SECTION"), fish_landed.x, fish_landed.y))



func _o7867f500() -> Array:
	var discovered: Dictionary = statistics.get("enchantments", {})
	var seen: Dictionary = {}
	var found: int = 0

	for category in EnchantData._o1fa4d813():
		for ordinal in EnchantData._od2ad77c3(category):

			if ordinal in seen:
				continue

			seen[ordinal] = true


			if ordinal in discovered:
				found += 1

	return [found, seen.size()]


func _ob0644f06() -> int:
	var harvests: Dictionary = _odd8f448c(statistics.get("resources", {}))
	var count: int = 0

	for resource_key in harvests:
		var definition: Dictionary = Utils.resource_definitions.get(resource_key, {})


		if definition.is_empty() or "hideCollection" in definition:
			continue

		if harvests[resource_key] > 0:
			count += 1

	return count


func _o4e539735() -> int:
	var count: int = 0

	for resource_key in Utils.resource_definitions:
		var definition: Dictionary = Utils.resource_definitions[resource_key]



		if "hideCollection" in definition or _o53797518(resource_key) != resource_key:
			continue

		if definition.get("type", "") in _o4f93c1db and "item" in definition:
			count += 1

	return count


func _o373407f1() -> int:
	var crafts: Dictionary = statistics.get("crafts", {})
	var count: int = 0

	for recipe_key in crafts:
		if crafts[recipe_key] > 0:
			count += 1

	return count


func _od925f8fd() -> int:
	var count: int = 0

	for skill in Utils._o7344b4e1:
		count += Utils._o7344b4e1[skill].size()

	return count


func _o60857789() -> void :
	var families: Dictionary = {}

	for mob_key in Utils.mob_definitions:
		var definition: Dictionary = Utils.mob_definitions[mob_key]

		if "hideCollection" in definition:
			continue

		var family: String = definition.get("category", "")
		var entry: Dictionary = families.get(family, {"total": 0, "discovered": 0, "completed": 0})

		entry.total += 1

		var record: Dictionary = progress.get(mob_key, {})

		if record.get("stage", 0) > _o96f2e42c:
			entry.discovered += 1

		if record.get("completed", false):
			entry.completed += 1

		families[family] = entry

	var group: VBoxContainer = _od77a5f11(_o7726dda8, tr("OVERVIEW_FAMILIES"))

	var sorted_families: Array = families.keys()

	sorted_families.sort()

	for family in sorted_families:
		var entry: Dictionary = families[family]
		var row: FamRow = _o6ff08836.instantiate() as FamRow

		group.add_child(row)

		row.populate({
			"family": family, 
			"name": String(family).capitalize(), 
			"discovered": entry.discovered, 
			"total": entry.total, 
			"completed": entry.completed == entry.total and entry.total > 0
		})

		row.pressed.connect(_o5ecb3c7b.bind(family))


func _o36c5fdd2() -> void :
	var keys: Array = []

	for mob_key in progress:
		if has_key(mob_key) and progress[mob_key].get("last_update", 0) > 0:
			keys.append(mob_key)

	keys.sort_custom( func(a: String, b: String) -> bool:
		return progress[a].get("last_update", 0) > progress[b].get("last_update", 0))

	if keys.is_empty():
		add_empty_note(_o48083192, tr("BESTIARY_EMPTY"))
		return

	for index in range(mini(_o33f0d705, keys.size())):
		var mob_key: String = keys[index]
		var row: RecentRow = _of0f5a1dd.instantiate() as RecentRow

		_o48083192.add_child(row)

		row.populate({
			"key": mob_key, 
			"name": Utils._o70ed786d(mob_key).get("name", mob_key), 
			"when": format_relative(progress[mob_key].get("last_update", 0))
		})


func _o8ca76fa3() -> void :
	var candidates: Array = []

	for mob_key in progress:
		var record: Dictionary = progress[mob_key]

		if not has_key(mob_key) or record.get("stage", 0) == _o96f2e42c:
			continue

		if required_tasks(record) <= 0 or record.get("stage", 0) >= _o86d664f4:
			continue

		candidates.append(mob_key)

	candidates.sort_custom( func(a: String, b: String) -> bool:
		return _ocef94562(progress[a]) < _ocef94562(progress[b]))

	if candidates.is_empty():
		add_empty_note(_oc1dd045b, tr("OVERVIEW_NO_GOALS"))
		return

	for index in range(mini(_o7950cb71, candidates.size())):
		var mob_key: String = candidates[index]
		var record: Dictionary = progress[mob_key]
		var row: GoalRow = _oeb71e6d1.instantiate() as GoalRow

		_oc1dd045b.add_child(row)

		var required: int = required_tasks(record)
		var met: int = _ob9dc0970(record.get("requirements", []))

		row.populate({
			"key": mob_key, 
			"name": Utils._o70ed786d(mob_key).get("name", mob_key), 
			"hint": "%d/%d" % [met, required], 
			"ratio": float(met) / float(maxi(required, 1))
		})

		row.pressed.connect(_o414da244.bind(mob_key))


func _ocef94562(record: Dictionary) -> int:
	return maxi(required_tasks(record) - _ob9dc0970(record.get("requirements", [])), 0)




func _o414da244(mob_key: String) -> void :
	select_rail_section("bestiary")
	select_mob(mob_key)


func _o7372641a(label: String, value: int, total: int) -> GoalRow:
	var row: GoalRow = _oeb71e6d1.instantiate() as GoalRow


	row.ready.connect( func() -> void : row.populate({
		"name": label, 
		"hint": "%d/%d" % [value, total] if total > 0 else str(value), 
		"ratio": float(value) / float(total) if total > 0 else 0.0
	}))

	return row




func build_statistics() -> void :
	clear_children(_o61f09bd4)

	if statistics.is_empty():
		add_empty_note(_o61f09bd4, tr("BESTIARY_EMPTY"))
		return

	var general: VBoxContainer = _od77a5f11(_o61f09bd4, tr("STAT_GENERAL"))

	add_stat(general, tr("STAT_TIME_PLAYED"), Utils._of3bb28bf(statistics.get("time_played", 0) * 1000))
	add_stat(general, tr("STAT_STEPS_TAKEN"), format_number(statistics.get("steps_taken", 0)))
	add_stat(general, tr("STAT_ACCOUNT_CREATED"), _o62585026(statistics.get("created_at", 0) * 1000))
	add_stat(general, tr("STAT_DEATHS"), str(statistics.get("deaths", 0)))
	add_stat(general, tr("STAT_PVP_KILLS"), str(statistics.get("pvp_kills", 0)))
	add_stat(general, tr("STAT_PVP_DEATHS"), str(statistics.get("pvp_deaths", 0)))

	var bestiary: VBoxContainer = _od77a5f11(_o61f09bd4, tr("BESTIARY"))

	add_stat(bestiary, tr("STAT_MOBS_DISCOVERED"), str(progress.size()))
	add_stat(bestiary, tr("STAT_ENTITIES_EXAMINED"), str(statistics.get("examines", []).size()))

	_o68858ca2()


func _o68858ca2() -> void :
	var skills: Dictionary = statistics.get("skills", {})


	var resources: Dictionary = _odd8f448c(statistics.get("resources", {}))

	if skills.is_empty() and resources.is_empty():
		return

	var totals: VBoxContainer = _od77a5f11(_o61f09bd4, tr("GATHERING"))

	var skill_keys: Array = skills.keys()

	skill_keys.sort()

	for skill in skill_keys:
		add_stat(totals, String(skill).capitalize(), format_number(skills[skill]))

	if resources.is_empty():
		return

	var per_resource: VBoxContainer = _od77a5f11(_o61f09bd4, tr("STAT_PER_RESOURCE"))


	var resource_keys: Array = resources.keys()

	resource_keys.sort_custom( func(a: String, b: String) -> bool: return resources[a] > resources[b])

	for resource in resource_keys:
		add_stat(per_resource, _o1f55672b(resource), format_number(resources[resource]))


func _o1f55672b(resource_key: String) -> String:
	var definition: Dictionary = Utils.resource_definitions.get(resource_key, {})

	return definition.get("name", String(resource_key).capitalize())







func build_gathering_section() -> void :
	clear_children(_od11011da)

	var harvests: Dictionary = _odd8f448c(statistics.get("resources", {}))
	var groups: Dictionary = {}

	for resource_key in Utils.resource_definitions:
		var definition: Dictionary = Utils.resource_definitions[resource_key]
		var skill: String = _o4f93c1db.get(definition.get("type", ""), "")


		if skill.is_empty() or not "item" in definition or "hideCollection" in definition:
			continue


		if _o53797518(resource_key) != resource_key:
			continue

		groups.get_or_add(skill, []).append(resource_key)

	var skills: Array = groups.keys()

	skills.sort()

	for skill in skills:
		var resource_keys: Array = groups[skill]

		resource_keys.sort_custom( func(a: String, b: String) -> bool:
			return int(Utils.resource_definitions[a].get("level", 1)) < int(Utils.resource_definitions[b].get("level", 1)))

		var harvested: int = 0

		for resource_key in resource_keys:
			if harvests.get(resource_key, 0) > 0:
				harvested += 1

		_o457aeed0(_od77a5f11(_od11011da, 
			"%s (%d/%d)" % [String(skill).capitalize(), harvested, resource_keys.size()]), 
			resource_keys, harvests)








func _o457aeed0(container: VBoxContainer, resource_keys: Array, harvests: Dictionary) -> void :
	var grid: HFlowContainer = _oeb50eee8()
	var page: Array[Dictionary] = []

	container.add_child(grid)

	for resource_key in resource_keys:
		var definition: Dictionary = Utils.resource_definitions[resource_key]
		var count: int = harvests.get(resource_key, 0)


		page.append({
			"key": definition.get("collectionItem", definition.item), 
			"count": count, 
			"odds": build_gathering_hint(definition, count), 
			"tooltip": definition.get("name", String(resource_key).capitalize())
		})

	_o9786bb59(grid, page, fill_generation)


func build_gathering_hint(definition: Dictionary, count: int) -> String:
	if count > 0:
		return String(definition.get("name", ""))

	return tr("GATHERING_LEVEL_HINT") % [int(definition.get("level", 1))]






func _o53797518(resource_key: String) -> String:
	var shared: String = String(Utils.resource_definitions.get(resource_key, {}).get("collectionResource", ""))

	return shared if shared in Utils.resource_definitions else resource_key






func _odd8f448c(harvests: Dictionary) -> Dictionary:
	var folded: Dictionary = {}

	for resource_key in harvests:
		var slot: String = _o53797518(resource_key)

		folded[slot] = folded.get(slot, 0) + harvests[resource_key]

	return folded





func build_crafting_section() -> void :
	clear_children(_of32935bb)

	var crafts: Dictionary = statistics.get("crafts", {})
	var skills: Array = Utils._o7344b4e1.keys()

	skills.sort()

	for skill in skills:
		var recipes: Dictionary = Utils._o7344b4e1[skill]
		var recipe_keys: Array = recipes.keys()

		recipe_keys.sort_custom( func(a: String, b: String) -> bool:
			return int(recipes[a].get("level", 1)) < int(recipes[b].get("level", 1)))

		var crafted: int = 0

		for recipe_key in recipe_keys:
			if crafts.get(recipe_key, 0) > 0:
				crafted += 1

		var group: VBoxContainer = _od77a5f11(_of32935bb, 
			"%s (%d/%d)" % [String(skill).capitalize(), crafted, recipe_keys.size()])

		var grid: HFlowContainer = _oeb50eee8()
		var page: Array[Dictionary] = []

		group.add_child(grid)

		for recipe_key in recipe_keys:
			var count: int = crafts.get(recipe_key, 0)

			page.append({
				"key": recipe_key, 
				"count": count, 
				"odds": tr("CRAFTING_LEVEL_HINT") % [int(recipes[recipe_key].get("level", 1))] if count == 0 else ""
			})

		_o9786bb59(grid, page, fill_generation)





func build_items_section() -> void :
	clear_children(_oe88a610b)

	var discoveries: Dictionary = statistics.get("discoveries", {})
	var query: String = _ocfc0bf5e.text.strip_edges().to_lower()
	var state: int = item_state_filter.selected
	var total: int = 0
	var discovered: int = 0
	var shown: int = 0
	var matched: int = 0
	var page: Array[Dictionary] = []

	for item_key in Utils.item_definitions:
		if _oe7f3482d(item_key):
			continue

		var definition: Dictionary = Utils.item_definitions[item_key]
		var found: bool = item_key in discoveries

		total += 1

		if found:
			discovered += 1


		if not query.is_empty() and ( not found or not query in String(definition.get("name", item_key)).to_lower()):
			continue

		if state == 1 and not found:
			continue

		if state == 2 and found:
			continue

		matched += 1

		if shown >= _of02f6fd6:
			continue

		shown += 1






		page.append({
			"key": item_key, 
			"count": 0, 
			"odds": format_relative(discoveries[item_key]) if found else "", 
			"dim": not found, 
			"tooltip": "" if found else tr("ITEMS_UNKNOWN")
		})

	items_tally.text = tr("ITEMS_TALLY") % [discovered, total]

	if matched > shown:
		items_tally.text += " " + tr("ITEMS_TALLY_CAPPED") % [shown, matched]



	var filtering: bool = not query.is_empty() or state != 0

	_odce00a74.text = tr("BESTIARY_NO_MATCHES") if filtering else tr("BESTIARY_EMPTY")
	_odce00a74.visible = matched == 0


	items_detail.text = ""

	_o9786bb59(_oe88a610b, page, begin_fill(), _o715b2dc6)







func _o715b2dc6(item_key: String) -> void :
	var discoveries: Dictionary = statistics.get("discoveries", {})

	if not item_key in discoveries:
		items_detail.text = tr("ITEMS_UNKNOWN")

		return

	var definition: Dictionary = Utils._o18db31c8(item_key)
	var found: int = int(discoveries[item_key])

	items_detail.text = tr("ITEMS_DETAIL") % [
		definition.get("name", item_key), 
		tr(Modules._o37a56d1b.get(int(definition.get("rarity", 0)), "")), 
		_o62585026(found), 
		format_relative(found)
	]

	var comp: String = build_comp(item_key)

	if not comp.is_empty():
		items_detail.text += " " + comp




func handle_item_search_changed(_text: String) -> void :
	item_search_timer.start(_o397513a2)




func _odfa7c552(_index: int) -> void :
	build_items_section()






func build_enchantments_section() -> void :
	clear_children(_o1d3dd143)

	var discovered: Dictionary = statistics.get("enchantments", {})

	add_note(_o1d3dd143, tr("ENCHANT_LEVEL_NOTE"))

	for category in EnchantData._o1fa4d813():
		var ordinals: Array[int] = EnchantData._od2ad77c3(category)


		if ordinals.is_empty():
			continue

		var found: int = 0

		for ordinal in ordinals:

			if ordinal in discovered:
				found += 1

		var block: VBoxContainer = _od77a5f11(_o1d3dd143, 
			"%s (%d/%d)" % [EnchantData._o36322f67(category), found, ordinals.size()])

		for ordinal in ordinals:
			var row: EnchantRow = _o8fc8d867.instantiate() as EnchantRow

			block.add_child(row)

			row.populate({
				"ordinal": ordinal, 
				"discovered": ordinal in discovered, 
				"best": discovered.get(ordinal, 0)
			})







func build_effects_section() -> void :
	clear_children(_o7f717dc3)

	add_note(_o7f717dc3, tr("EFFECT_SECTION_NOTE"))

	for group in _o6a9eb824:
		var ordinals: Array = group[1]
		var block: VBoxContainer = _od77a5f11(_o7f717dc3, 
			"%s (%d)" % [tr(group[0]), ordinals.size()])

		for ordinal in ordinals:
			var row: EffectRow = _o643b5863.instantiate() as EffectRow

			block.add_child(row)

			row.populate(ordinal)









func build_sets_section() -> void :
	clear_children(_oae0b7e2e)

	var worn: Dictionary = statistics.get("sets", {})

	add_note(_oae0b7e2e, tr("SET_SECTION_NOTE"))

	for group in _obd8ec2fb:
		build_set_group(tr(group[0]), group[1], worn)



	var ungrouped: Array = []

	for key in Utils.set_definitions:
		if not _obd8ec2fb.any( func(group: Array) -> bool: return key in group[1]):
			ungrouped.append(key)

	if not ungrouped.is_empty():
		build_set_group(tr("SET_GROUP_OTHER"), ungrouped, worn)






func build_set_group(caption: String, keys: Array, worn: Dictionary) -> void :
	var found: int = 0

	for key in keys:
		if key in worn:
			found += 1

	var block: VBoxContainer = _od77a5f11(_oae0b7e2e, "%s (%d/%d)" % [caption, found, keys.size()])

	for key in keys:
		var definition: Dictionary = Utils._o7ac35a1f(key)
		var row: SetRow = _o39aa2902.instantiate() as SetRow

		block.add_child(row)

		row.populate({
			"key": key, 
			"name": definition.get("name", key), 
			"icon": get_set_icon_item(definition), 
			"count": definition.get("requires", {}).size(), 
			"pieces": get_set_pieces(definition), 
			"unlocked": key in worn, 
			"effects": definition.get("effects", []).map(_odcfbb6f7)
		})






func get_set_icon_item(definition: Dictionary) -> String:
	var requires: Dictionary = definition.get("requires", {})

	for slot in _o313dcc48:
		var items: Array = requires.get(slot, [])

		if not items.is_empty():
			return items[0]

	return ""





func get_set_pieces(definition: Dictionary) -> String:
	var names: Array[String] = []

	for slot in definition.get("requires", {}):
		for item_key in definition.requires[slot]:
			names.append(Utils._o18db31c8(item_key).get("name", item_key))

	return ", ".join(names)





func _odcfbb6f7(effect: Dictionary) -> Dictionary:
	return {
		"type": effect.get("type", ""), 
		"value": format_set_effect_value(effect), 
		"footnote": format_set_effect_footnote(effect)
	}








func format_set_effect_value(effect: Dictionary) -> String:
	var type: String = effect.get("type", "")

	if not effect.has("magnitude"):
		return tr("SET_EFFECT_IMMUNE") if type.begins_with("anti") else ""

	var magnitude: float = float(effect.magnitude)
	var figure: String = _o137ad257(magnitude, type in _o577ff248)

	if type == "rangebonus":
		return tr("SET_EFFECT_TILES") % figure

	return figure if effect.get("unit", "percent") == "flat" else figure + "%"







func _o137ad257(magnitude: float, signed: bool) -> String:
	var body: String = str(int(magnitude)) if is_equal_approx(magnitude, roundf(magnitude)) else String.num(magnitude, 2)

	return "+" + body if signed and magnitude > 0 else body






func format_set_effect_footnote(effect: Dictionary) -> String:
	var conditions: Dictionary = effect.get("conditions", {})

	if conditions.has("spellLevelBelow"):
		return tr("SET_EFFECT_BELOW_LEVEL") % int(conditions.spellLevelBelow)

	var pool: Array = effect.get("statusPool", [])

	if pool.is_empty():
		return ""

	var names: Array[String] = []

	for status in pool:
		names.append(tr("EFFECT_NAME_" + String(status).to_upper()))

	return tr("SET_EFFECT_POOL") % ", ".join(names)




func build_colosseum_section() -> void :
	clear_children(_oe65beb7f)

	var drawn: int = 0

	for group in _o97e910b1:
		var rows: Array = []

		for stat in group[1]:

			if colosseum_stats.has(stat):
				rows.append(stat)


		if rows.is_empty():
			continue

		var list: VBoxContainer = _od77a5f11(_oe65beb7f, tr(group[0]))

		drawn += 1

		for stat in rows:
			add_stat(list, tr(_o4ea5f729(stat)), _o77490456(stat, colosseum_stats[stat]))

	if _od2c3f209():
		drawn += 1



	if drawn == 0:
		add_empty_note(_oe65beb7f, tr("BESTIARY_EMPTY"))




func _od2c3f209() -> bool:
	var cells: Array = []

	for row in _o3d57712b:
		var values: Array[String] = []
		var present: bool = false

		for class_name_key in _ocaf5a39b:
			var stat: String = _ob38256da(row[1], class_name_key)


			if stat.is_empty():
				values.append(_o774e4188)
				continue

			present = true
			values.append(format_number(colosseum_stats[stat]))


		if present:
			cells.append([tr(row[0]), values])

	if cells.is_empty():
		return false

	var list: VBoxContainer = _od77a5f11(_oe65beb7f, tr(_o5c8d72ae))
	var headings: Array[String] = []

	for class_name_key in _ocaf5a39b:
		headings.append(tr(_of8e4d4a3 + class_name_key.to_upper()))

	add_class_grid_row(list, "", headings)

	for cell in cells:
		add_class_grid_row(list, cell[0], cell[1])

	return true






func _ob38256da(patterns: Array, class_key: String) -> String:
	for pattern in patterns:
		var stat: String = pattern % class_key


		if colosseum_stats.has(stat):
			return stat

	return ""






func add_class_grid_row(container: VBoxContainer, label: String, values: Array) -> void :
	var row: HBoxContainer = _ofbaec94f.instantiate() as HBoxContainer

	container.add_child(row)

	(row.get_node("Name") as Label).text = label

	for i in range(_ocaf5a39b.size()):
		(row.get_node(_ocaf5a39b[i].capitalize()) as Label).text = values[i]





func _o4ea5f729(stat: String) -> String:
	return _o29a34046 + stat.trim_prefix(_ob7c33f13).to_upper()






func _o77490456(stat: String, value: int) -> String:

	if stat == _o851f0e84:
		return _o830d0cdd % value


	if stat == _o645b43b7:
		return _od8a08c89(value)

	return format_number(value)




func _od8a08c89(seconds: int) -> String:

	if seconds <= 0:
		return _o774e4188


	if seconds >= SECONDS_PER_HOUR:
		return _o10ba0df3 % [seconds / SECONDS_PER_HOUR, (seconds % SECONDS_PER_HOUR) / SECONDS_PER_MINUTE, seconds % SECONDS_PER_MINUTE]

	return _o89de4bf2 % [seconds / SECONDS_PER_MINUTE, seconds % SECONDS_PER_MINUTE]











func build_fishing_section() -> void :
	clear_children(_o475fec13)

	var records: Dictionary = statistics.get("fish", {})
	var state: int = _of9a4e3ad.selected
	var groups: Dictionary = {}
	var landed: int = 0
	var total: int = 0
	var shown: int = 0

	for item_key in Utils.item_definitions:
		var definition: Dictionary = Utils.item_definitions[item_key]

		if not Utils._o91e35d40(definition):
			continue

		var found: bool = _o76232eb7(records, item_key)


		if not found and definition.fish.get("secret", false):
			continue

		total += 1

		if found:
			landed += 1

		if state == 1 and not found:
			continue

		if state == 2 and found:
			continue

		shown += 1

		var water: String = _oe71ffae1(definition)

		if not groups.has(water):
			groups[water] = []

		groups[water].append(item_key)

	_o4f12970d.text = tr("FISH_TALLY") % [landed, total]


	if shown == 0:
		add_empty_note(_o475fec13, tr("BESTIARY_NO_MATCHES") if state != 0 else tr("BESTIARY_EMPTY"))

		return

	add_note(_o475fec13, tr("F_SECTION_NOTE"))


	var waters: Array = _o1604bbc1.duplicate()

	for water in groups:
		if not water in waters:
			waters.append(water)

	for water in waters:
		if groups.has(water):
			build_fish_group(water, groups[water], records)






func build_fish_group(water: String, keys: Array, records: Dictionary) -> void :
	keys.sort_custom(_o8306a8c0)

	var found: int = 0

	for key in keys:
		if _o76232eb7(records, key):
			found += 1

	var block: VBoxContainer = _od77a5f11(_o475fec13, "%s (%d/%d)" % [name_fish_water(water), found, keys.size()])

	for key in keys:
		var row: FishRow = _o0ded032c.instantiate() as FishRow

		block.add_child(row)

		row.populate(_oe5c87920(key, water, records.get(key, {})))


func _o8306a8c0(a: String, b: String) -> bool:
	var level_a: int = int(Utils._o18db31c8(a).get("requirements", {}).get("level", 0))
	var level_b: int = int(Utils._o18db31c8(b).get("requirements", {}).get("level", 0))

	if level_a != level_b:
		return level_a < level_b

	return String(Utils._o18db31c8(a).get("name", a)) < String(Utils._o18db31c8(b).get("name", b))







func _oe5c87920(key: String, water: String, record: Dictionary) -> Dictionary:
	var definition: Dictionary = Utils._o18db31c8(key)
	var fish: Dictionary = definition.get("fish", {})
	var stage: int = int(record.get("stage", FishRow._o96f2e42c))
	var catches: int = int(record.get("catches", 0))
	var target: int = int(record.get("target", 0))
	var item_rarity: int = int(definition.get("rarity", -1))

	var payload: Dictionary = {
		"key": key, 
		"name": definition.get("name", key), 
		"stage": stage, 
		"catches": catches, 
		"water": name_fish_water(water), 
		"water_colour": WaterBadge._o5e467dc7.get(water, WaterBadge._oebba47b4), 
		"rarity": tr(Modules._o37a56d1b[item_rarity]) if item_rarity in Modules._o37a56d1b else "", 
		"description": "", 
		"record": "", 
		"hint": ""
	}

	if stage == FishRow._o96f2e42c:
		return payload

	payload.record = "%s. %s." % [tr("FISH_HEAVIEST") % _o36f59a86(int(record.get("heaviest", 0))), 
		tr("FISH_FIRST_CAUGHT") % _o62585026(int(record.get("first", 0)))]


	if stage >= FishRow._oba80eddd:
		payload.description = _o71c2263c(fish, stage)

	if stage >= FishRow._oc38672da:
		payload.hint = tr("BESTIARY_FULLY_REVEALED")
	elif target > catches:
		payload.hint = tr("FISH_REVEAL_HINT") % (target - catches)

	return payload







func _o71c2263c(fish: Dictionary, stage: int) -> String:
	var grams: Dictionary = fish.get("weightGrams", {})
	var lines: Array[String] = []

	lines.append(tr("FISH_WEIGHT_RANGE") % [_o36f59a86(int(grams.get("min", 0))), _o36f59a86(int(grams.get("max", 0)))])

	var behaviour: String = String(fish.get("behavior", ""))

	if behaviour in _o98e83c59:
		lines.append(tr(_o98e83c59[behaviour]))

	if stage >= FishRow._oc38672da:
		lines.append(tr("FISH_TOKEN_VALUE") % int(fish.get("tokenBase", 0)))

		var baits: Array[String] = []

		for bait_key in fish.get("baits", {}):
			baits.append(String(Utils._o18db31c8(bait_key).get("name", bait_key)))

		if not baits.is_empty():
			lines.append(tr("FISH_BAITS") % ", ".join(baits))

	return ". ".join(lines) + "."




func _ofb0bf12b(entry: Dictionary) -> void :
	var records: Dictionary = statistics.get("fish", {})

	records[entry.key] = entry
	statistics["fish"] = records

	if _ob5c366dc.visible:
		build_fishing_section()


func _obf060f49() -> void :
	build_fishing_section()





func _o76232eb7(records: Dictionary, key: String) -> bool:
	return int(records.get(key, {}).get("stage", FishRow._o96f2e42c)) > FishRow._o96f2e42c




func _oe71ffae1(definition: Dictionary) -> String:
	var waters: Array = definition.get("fish", {}).get("waters", [])

	return String(waters[0]) if not waters.is_empty() else ""




func name_fish_water(water: String) -> String:
	var key: String = "misc:WATER_" + water.to_upper()
	var label: String = tr(key)

	return water.capitalize() if label == key else label







func count_fish() -> Vector2i:
	var records: Dictionary = statistics.get("fish", {})
	var landed: int = 0
	var total: int = 0

	for item_key in Utils.item_definitions:
		var definition: Dictionary = Utils.item_definitions[item_key]

		if not Utils._o91e35d40(definition):
			continue

		var found: bool = _o76232eb7(records, item_key)

		if not found and definition.fish.get("secret", false):
			continue

		total += 1

		if found:
			landed += 1

	return Vector2i(landed, total)














func _oeb50eee8() -> HFlowContainer:
	var flow: HFlowContainer = HFlowContainer.new()


	flow.alignment = FlowContainer.ALIGNMENT_CENTER

	flow.add_theme_constant_override("h_separation", 4)
	flow.add_theme_constant_override("v_separation", 4)

	return flow




func begin_fill() -> int:
	fill_generation += 1

	return fill_generation













func _o9786bb59(flow: HFlowContainer, page: Array, generation: int, on_pressed: Callable = Callable()) -> void :
	for index in page.size():

		if generation != fill_generation or not is_instance_valid(flow):
			return

		var entry: Dictionary = page[index]
		var slot: DropSlot = _oe1b7b8db.instantiate() as DropSlot

		flow.add_child(slot)

		slot.populate(entry)

		if not String(entry.get("tooltip", "")).is_empty():
			slot._ob203b144(entry.tooltip)

		if entry.has("dim"):
			slot.icon.modulate = DropSlot._oc2afe0f4 if entry.dim else Color.WHITE

		if on_pressed.is_valid():
			slot.pressed.connect(on_pressed)

		if index % _o7aaa8e89 == _o7aaa8e89 - 1:
			await get_tree().process_frame









func _od77a5f11(container: VBoxContainer, caption: String) -> VBoxContainer:
	var group: GroupBlock = _o28b2c240.instantiate() as GroupBlock

	container.add_child(group)

	group._o3b6bae43(caption)

	return group.list


func add_stat(container: VBoxContainer, label: String, value: String) -> void :
	var row: StatRow = _oaa3078c0.instantiate() as StatRow

	container.add_child(row)

	row.populate({"name": label, "value": value})








func add_empty_note(container: VBoxContainer, text: String) -> void :
	var note: Label = _o6bc4a565.instantiate() as Label

	note.text = text
	note.add_theme_color_override("font_color", Color(0.8, 0.8, 0.8, 1))
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	note.size_flags_horizontal = SIZE_EXPAND_FILL
	note.size_flags_vertical = SIZE_EXPAND_FILL

	container.add_child(note)


func add_note(container: VBoxContainer, text: String) -> void :
	var note: Label = _o6bc4a565.instantiate() as Label

	note.text = text
	note.add_theme_color_override("font_color", Color(0.8, 0.8, 0.8, 1))
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	container.add_child(note)


func clear_children(container: Container) -> void :
	for child in container.get_children():
		child.queue_free()




func _o62585026(epoch_ms: int) -> String:
	if epoch_ms <= 0:
		return "-"

	var stamp: Dictionary = Time.get_datetime_dict_from_unix_time(int(epoch_ms / 1000.0))

	return "%04d-%02d-%02d" % [stamp.year, stamp.month, stamp.day]


func format_relative(epoch_ms: int) -> String:
	var seconds: int = maxi(int(Time.get_unix_time_from_system()) - int(epoch_ms / 1000.0), 0)

	if seconds < 3600:
		return "%dm" % maxi(int(seconds / 60.0), 1)

	if seconds < 86400:
		return "%dh" % int(seconds / 3600.0)

	return "%dd" % int(seconds / 86400.0)


func format_number(value: int) -> String:
	return Utils._obad342f3(value)


func _o36f59a86(grams: int) -> String:
	if grams < _o86bfd4dd:
		return tr("F_RECORDS_GRAMS") % Utils._obad342f3(grams)

	return tr("F_RECORDS_KILOGRAMS") % ("%.1f" % (grams / _o86bfd4dd))






func handle_list(entries: Array) -> void :
	progress.clear()

	for record in entries:
		progress[record.key] = record

	_o1924c480()

	if _oc8274e11.visible:
		build_overview()

	if not selected_key.is_empty():
		select_mob(selected_key)





func _od2ed71ab(record: Dictionary) -> void :
	var previous: Dictionary = progress.get(record.key, {})

	progress[record.key] = record

	_o75e35b23(previous, record)

	refresh_row(record.key)
	_o663b67b6()

	if _oc8274e11.visible:
		build_overview()

	if selected_key == record.key:
		select_mob(record.key)







func _o3dce6ff2(info: Dictionary) -> void :
	statistics = info


	if info.has("colosseum"):
		colosseum_stats = info.colosseum


	begin_fill()
	_o19103d83(_oe52c5c88)




func _o04c696e9(stats: Dictionary) -> void :
	colosseum_stats = stats


	if _oe52c5c88 == "colosseum":
		begin_fill()
		build_colosseum_section()








func _offaca9fd(info: Dictionary) -> void :

	if info.kind == Modules.CollectionUnlock.Fish:
		announce_unlock(info.kind, info.key)

		return

	var bucket: String = "sets" if info.kind == Modules.CollectionUnlock.Set else "discoveries"
	var unlocked: Dictionary = statistics.get(bucket, {})


	if info.key in unlocked:
		return

	unlocked[info.key] = info.at
	statistics[bucket] = unlocked


	if info.kind == Modules.CollectionUnlock.Item and _oe7f3482d(info.key):
		return

	announce_unlock(info.kind, info.key)

	if _o9f2d700f.visible and info.kind == Modules.CollectionUnlock.Set:
		build_sets_section()

	if _oa6d1c762.visible and info.kind == Modules.CollectionUnlock.Item:
		build_items_section()











func _o7a0f3999(info: Dictionary) -> void :
	if int(info.get("found", 0)) <= 0:
		return

	raise_banner(tr("UNLOCK_CATCHUP"), tr("ITEMS_SECTION"), _odd83eb8a())










func announce_unlock(kind: int, key: String) -> void :
	var banner: Dictionary = _o0ce7a392(kind, key)

	raise_banner(banner.headline, banner.category, banner.progress)







func raise_banner(headline: String, category: String, unlock_counts: Vector2i) -> void :
	var text: String = _o15c7083d(headline, category, unlock_counts)
	var colour: String = _o58689dbc(unlock_counts)
	var game: GameBase = get_tree().current_scene as GameBase

	if game != null:
		game.interface.handle_volatile_banner(text, colour, _of8e9eb91)



	announce(text.replace("\n", ". "), colour)







func _o15c7083d(headline: String, category: String, unlock_counts: Vector2i) -> String:
	return "%s\n%s" % [headline, tr("UNLOCK_PROGRESS") % [category, unlock_counts.x, unlock_counts.y]]









func _o0ce7a392(kind: int, key: String) -> Dictionary:

	if kind == Modules.CollectionUnlock.Fish:
		return {
			"headline": tr("UNLOCK_FISH") % Utils._o18db31c8(key).get("name", key), 
			"category": tr("WILD_FISHING_SECTION"), 
			"progress": count_fish()
		}

	var is_set: bool = kind == Modules.CollectionUnlock.Set
	var subject: String = Utils._o7ac35a1f(key).get("name", key) if is_set\
	else Utils._o18db31c8(key).get("name", key)

	return {
		"headline": tr("UNLOCK_SET" if is_set else "UNLOCK_ITEM") % subject, 
		"category": tr("SET_EFFECTS" if is_set else "ITEMS_SECTION"), 
		"progress": count_sets() if is_set else _odd83eb8a()
	}





func _o58689dbc(unlock_counts: Vector2i) -> String:
	if unlock_counts.y <= 0:
		return _o72eec757

	var share: float = float(unlock_counts.x) / float(unlock_counts.y)

	for milestone in _o507285ae:
		if share >= milestone[0]:
			return milestone[1]

	return _o72eec757




func _o4b39e833() -> Vector2i:
	var completed: int = 0

	for mob_key in progress:
		if has_key(mob_key) and progress[mob_key].get("completed", false):
			completed += 1

	return Vector2i(completed, get_row_count())




func count_sets() -> Vector2i:
	return Vector2i(statistics.get("sets", {}).size(), Utils.set_definitions.size())







func _odd83eb8a() -> Vector2i:
	var discovered: Dictionary = statistics.get("discoveries", {})
	var found: int = 0
	var total: int = 0

	for item_key in Utils.item_definitions:
		if _oe7f3482d(item_key):
			continue

		total += 1

		if item_key in discovered:
			found += 1

	return Vector2i(found, total)





func _oe7f3482d(item_key: String) -> bool:

	if not item_key in Utils.item_definitions:
		return true

	return int(Utils.item_definitions[item_key].get("rarity", 0)) in _oc6b87afe




func _oc57b4b72(info: Dictionary) -> void :
	rarity = info.get("rarity", {})


func _o75e35b23(previous: Dictionary, record: Dictionary) -> void :
	var definition: Dictionary = Utils._o70ed786d(record.key)


	if "hideCollection" in definition:
		return

	var mob_name: String = definition.get("name", record.key)


	var old_drops: Dictionary = previous.get("drops", {})

	for item_key in record.get("drops", {}):
		if old_drops.get(item_key, 0) > 0:
			continue

		announce(tr("COLLECTION_NEW_ENTRY") % [Utils._o18db31c8(item_key).get("name", item_key)], "yellow")


	if record.get("stage", 0) > previous.get("stage", 0) and previous.get("stage", -1) >= 0 and not previous.is_empty():
		announce(tr("COLLECTION_STAGE_REVEALED") % [mob_name], "yellow")

	if record.get("completed", false) and not previous.get("completed", false):
		raise_banner(tr("COLLECTION_COMPLETE") % [mob_name], tr("BESTIARY"), _o4b39e833())

		if is_visible_in_tree():
			show_notification(tr("COLLECTION_COMPLETE") % [mob_name], "green")


func announce(message: String, colour: String) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	game.interface.chatbox._o469bd163({
		"source": "SERVER", 
		"message": message, 
		"colour": colour, 
		"chat_type": Modules.ChatType.Game
	})




func handle_section_left() -> void :
	select_section((selected_section - 1 + section_panes.size()) % section_panes.size())


func handle_section_right() -> void :
	select_section((selected_section + 1) % section_panes.size())



func handle_visibility_changed() -> void :
	if visible and selected_section == Section.COLLECTION and search:
		TextEntry._o759175ee(search, "SEARCH")
