class_name EventGuide

extends Menu















@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"
@onready var _o43414784: Label = $"Frame/Container/Header/Elements/Countdown"


@onready var _o9d4a7028: NinePatchRect = $"Frame/Container/Body/Sections"
@onready var rail: VBoxContainer = $"Frame/Container/Body/Sections/Scroll/Grid"


@onready var _oc7e9fb54: ScrollContainer = $"Frame/Container/Body/Pane/Scroll"
@onready var pages: VBoxContainer = $"Frame/Container/Body/Pane/Scroll/Pages"
@onready var _o05a2da0a: Label = $"Frame/Container/Body/Pane/Inactive"




@onready var _oc0e1176b: TextureRect = $"Frame/Container/Body/Pane/Scroll/Pages/Overview/Hero/Row/Art"
@onready var _o4990f04d: Label = $"Frame/Container/Body/Pane/Scroll/Pages/Overview/Hero/Row/Lines/Name"
@onready var _od3c9c492: Label = $"Frame/Container/Body/Pane/Scroll/Pages/Overview/Hero/Row/Lines/Story"
@onready var _oabfc8c87: Label = $"Frame/Container/Body/Pane/Scroll/Pages/Overview/Hero/Row/Lines/Window"
@onready var _o436b129d: Label = $"Frame/Container/Body/Pane/Scroll/Pages/Overview/Hero/Row/Lines/Countdown"


@onready var _o050bf07a: VBoxContainer = $"Frame/Container/Body/Pane/Scroll/Pages/Overview/Steps Group/List"
@onready var _o0c3f9fcc: EventGuideLine = $"Frame/Container/Body/Pane/Scroll/Pages/Overview/Where Group/Where"




@onready var _o69769b34: TextureRect = $"Frame/Container/Body/Pane/Scroll/Pages/Tree/Status/Row/Art"
@onready var tier_label: Label = $"Frame/Container/Body/Pane/Scroll/Pages/Tree/Status/Row/Lines/Tier"
@onready var tree_progress: TextureProgressBar = $"Frame/Container/Body/Pane/Scroll/Pages/Tree/Status/Row/Lines/Bar/Track/Progress"
@onready var tree_points: Label = $"Frame/Container/Body/Pane/Scroll/Pages/Tree/Status/Row/Lines/Bar/Value"
@onready var _o35bb016e: Label = $"Frame/Container/Body/Pane/Scroll/Pages/Tree/Status/Row/Lines/Next"


@onready var _o454cd5e0: VBoxContainer = $"Frame/Container/Body/Pane/Scroll/Pages/Tree/Tiers Group/List"
@onready var _o85fef8a0: Button = $"Frame/Container/Body/Pane/Scroll/Pages/Tree/Tiers Group/Hang"




@onready var _o1764f804: VBoxContainer = $"Frame/Container/Body/Pane/Scroll/Pages/Ornaments/Ornaments Group/List"
@onready var _od2ebc8f1: VBoxContainer = $"Frame/Container/Body/Pane/Scroll/Pages/Ornaments/Pouch Group"
@onready var _o2277c3d4: EventGuideLine = $"Frame/Container/Body/Pane/Scroll/Pages/Ornaments/Pouch Group/Pouch"
@onready var _o66f54575: Button = $"Frame/Container/Body/Pane/Scroll/Pages/Ornaments/Hang"




@onready var _oe21e23d6: Label = $"Frame/Container/Body/Pane/Scroll/Pages/Sleigh/Status/Lines/State"
@onready var _o68a9e591: TextureProgressBar = $"Frame/Container/Body/Pane/Scroll/Pages/Sleigh/Status/Lines/Gifts/Bar/Track/Progress"
@onready var _o24ee6c1f: Label = $"Frame/Container/Body/Pane/Scroll/Pages/Sleigh/Status/Lines/Gifts/Bar/Value"


@onready var _oe90a3742: VBoxContainer = $"Frame/Container/Body/Pane/Scroll/Pages/Sleigh/How Group/List"
@onready var _oc89a92ab: VBoxContainer = $"Frame/Container/Body/Pane/Scroll/Pages/Sleigh/Tiers Group/List"
@onready var _o3639c82f: VBoxContainer = $"Frame/Container/Body/Pane/Scroll/Pages/Sleigh/Double Group"
@onready var _obec9ed5e: EventGuideLine = $"Frame/Container/Body/Pane/Scroll/Pages/Sleigh/Double Group/Double"




@onready var _o5f232a79: EventGuideLine = $"Frame/Container/Body/Pane/Scroll/Pages/Sack/Intro"
@onready var _of7b085b4: VBoxContainer = $"Frame/Container/Body/Pane/Scroll/Pages/Sack/Openings Group/List"
@onready var _od717294e: VBoxContainer = $"Frame/Container/Body/Pane/Scroll/Pages/Sack/Gate Group/List"
@onready var sack_you: EventGuideLine = $"Frame/Container/Body/Pane/Scroll/Pages/Sack/You Group/You"




@onready var _o5c260ddc: EventGuideLine = $"Frame/Container/Body/Pane/Scroll/Pages/Snowfriend/Intro"
@onready var _o7076a1cc: VBoxContainer = $"Frame/Container/Body/Pane/Scroll/Pages/Snowfriend/Dates Group/List"
@onready var _oac0f22ff: EventGuideLine = $"Frame/Container/Body/Pane/Scroll/Pages/Snowfriend/You Group/Stage"
@onready var _o9b8f3237: EventGuideLine = $"Frame/Container/Body/Pane/Scroll/Pages/Snowfriend/You Group/Paper"
@onready var _odf2488ef: Button = $"Frame/Container/Body/Pane/Scroll/Pages/Snowfriend/You Group/Open"




@onready var _o15a0cea2: EventGuideLine = $"Frame/Container/Body/Pane/Scroll/Pages/Houses/Intro"
@onready var _oa533e162: Label = $"Frame/Container/Body/Pane/Scroll/Pages/Houses/Progress/Lines/Caption"
@onready var _o0457b2e3: TextureProgressBar = $"Frame/Container/Body/Pane/Scroll/Pages/Houses/Progress/Lines/Bar/Track/Progress"
@onready var _ofb0cf331: Label = $"Frame/Container/Body/Pane/Scroll/Pages/Houses/Progress/Lines/Bar/Value"




@onready var _oe6eb6300: EventGuideLine = $"Frame/Container/Body/Pane/Scroll/Pages/Starlight/Intro"
@onready var currency_icons: HFlowContainer = $"Frame/Container/Body/Pane/Scroll/Pages/Starlight/Buys Group/Items/Icons"
@onready var _o1fb72980: EventGuideLine = $"Frame/Container/Body/Pane/Scroll/Pages/Starlight/Fades"






var _oa2895557: PackedScene = preload("res://resources/event_guide/event_guide_line.tscn")
var _o6a269571: PackedScene = preload("res://resources/event_guide/event_guide_tier.tscn")
var _of7ceda7c: PackedScene = preload("res://resources/event_guide/event_guide_icon.tscn")


var _ode63fd32: Texture2D = preload("res://images/sprites/npcs/winterlight_tree.png")
var _o04017d8e: AtlasTexture = AtlasTexture.new()


var _o88f4ef74: Array[Texture2D] = [
	preload("res://images/interface/badges/sleigh_chaser/sleigh_chaser_1.png"), 
	preload("res://images/interface/badges/sleigh_chaser/sleigh_chaser_2.png"), 
	preload("res://images/interface/badges/sleigh_chaser/sleigh_chaser_3.png")
]


var section: int = Section.OVERVIEW


var rail_buttons: Array[Button] = []
var section_pages: Array[Control] = []


var _obdef6771: Array[Dictionary] = []


var clock_time: float = 0.0
var twinkle_time: float = 0.0
var _oae76da20: int = 0



var _o163e9563: int = 0






enum Section{OVERVIEW, TREE, ORNAMENTS, SLEIGH, SACK, SNOWFRIEND, HOUSES, STARLIGHT}


const _o0438a6b4: Vector2 = Vector2(64, 112)
const _ob78b8249: int = 4
const _o07b8d150: float = 0.25



const GOLD: Color = Color(1, 0.85, 0.4, 1)
const GREEN: Color = Color(0.45, 0.95, 0.45, 1)
const RED: Color = Color(1, 0.45, 0.4, 1)
const _o227b3b69: Color = Color(0.8, 0.8, 0.8, 1)



const _o22c672cc: String = "EVENT_GUIDE_TIER_%s_%d"



const _o593e6775: String = "EVENT_GUIDE_NAME_"
const _o4c05cff3: String = "EVENT_GUIDE_STORY_"
const _oee2ba595: String = "EVENT_GUIDE_SPAWN_"
const _o10341723: String = "EVENT_GUIDE_BUFF_"
const _oda835cf1: String = "EVENT_GUIDE_SACK_REASON_"


const _o4fbec8ae: Array[String] = ["EVENT_GUIDE_SLEIGH_BRONZE", "EVENT_GUIDE_SLEIGH_SILVER", "EVENT_GUIDE_SLEIGH_GOLD"]



const _o40d92a75: Array[String] = [
	"GIFT_EXCHANGE_NONE_INTRO", "EVENT_GUIDE_SNOW_STAGE_SIGNUP", "GIFT_EXCHANGE_SIGNED_INTRO", "EVENT_GUIDE_SNOW_STAGE_ELSEWHERE", 
	"EVENT_GUIDE_SNOW_STAGE_LETTER", "GIFT_EXCHANGE_WRAPPED_INTRO", "EVENT_GUIDE_SNOW_STAGE_REVEAL", "GIFT_EXCHANGE_MISSED_INTRO"
]


const _o8674783c: String = "winterlight_wrapping_paper"


const _ob1759596: String = "interface/badges/one-offs/winterlight_2026"
const _o22be2151: String = "interface/badges/one-offs/snowfriend"
const _obd88a392: String = "interface/badges/one-offs/"


const _o03c0ccfd: Dictionary = {
	"make": "ornament_tin_star", "hang": "ornament_bauble_gold", "sack": "present_winterlight_gold", 
	"hit": "present_winterlight_red", "escorts": "frost_reindeerpet", "burst": "present_winterlight_gold", 
	"cap": "present_winterlight_green", "double": "present_winterlight_red", "sack_you": "present_winterlight_gold"
}


const SECONDS_PER_DAY: int = 86400
const SECONDS_PER_HOUR: int = 3600
const SECONDS_PER_MINUTE: int = 60


const _offb87dfa: String = "event_guide:rail"







signal gift_exchange_requested()



signal store_requested()






func _ready() -> void :
	for child in rail.get_children():
		rail_buttons.append(child as Button)

	for child in pages.get_children():
		section_pages.append(child as Control)

	for index in rail_buttons.size():
		rail_buttons[index].pressed.connect(select_section.bind(index))

	_odf2488ef.pressed.connect(gift_exchange_requested.emit)
	_o85fef8a0.pressed.connect(store_requested.emit)
	_o66f54575.pressed.connect(store_requested.emit)


	_o9b8f3237.get_node("Content").size_flags_vertical = Control.SIZE_SHRINK_BEGIN

	_o04017d8e.atlas = _ode63fd32
	_oc0e1176b.texture = _o04017d8e
	_o69769b34.texture = _o04017d8e

	StateHub.event.changed.connect(refresh_from_state)

	LessonTargets.register(_offb87dfa, rail_buttons[Section.TREE])

	select_section(Section.OVERVIEW)
	refresh_from_state()


func open() -> void :
	EventHandler._oca00a51e()

	_o6a65d5af()
	draw()

	super.open()




func _o0a45a7f6(index: int) -> void :
	select_section(index)


	if visible:
		return

	open()



func _o6a65d5af() -> void :
	var state: EventState = StateHub.event


	if not state.active:
		return

	var opened: Variant = Modules.GameSettings.get("event_guides_opened", {})


	if not opened is Dictionary:
		opened = {}


	if opened.has(state._o1cc0b250()):
		return

	opened[state._o1cc0b250()] = true
	Modules.GameSettings.event_guides_opened = opened

	Storage.save(Modules.GameSettings, true)


func _o1028fb94() -> bool:
	var opened: Variant = Modules.GameSettings.get("event_guides_opened", {})

	return opened is Dictionary and opened.has(StateHub.event._o1cc0b250())


func refresh_from_state() -> void :

	if not visible:
		return

	draw()




func select_section(index: int) -> void :
	section = clampi(index, 0, section_pages.size() - 1)


	for i in rail_buttons.size():
		rail_buttons[i].set_pressed_no_signal(i == section)

	for i in section_pages.size():
		section_pages[i].visible = i == section

	_oc7e9fb54.scroll_vertical = 0




func draw() -> void :
	var state: EventState = StateHub.event

	_o05a2da0a.visible = not state.active
	_o9d4a7028.visible = state.active
	pages.visible = state.active

	_obdef6771.clear()


	if not state.active:
		title_label.text = tr("EVENT_GUIDE_TITLE")
		_o43414784.text = ""

		return

	title_label.text = get_event_name()

	_o8bd018d1()
	_o8aecc0d2()
	_o7e2e6f2d()
	_o2ef9085a()
	_o5d52a793()
	_ocb20a207()
	_o5007e8b6()
	_ob4944b90()
	_oad5fce4e()

	_o66e02a5d()
	_o18db48af()


func _o8bd018d1() -> void :
	var shown: Array[bool] = _o7caf33f9()

	for i in rail_buttons.size():
		rail_buttons[i].visible = shown[i]


	rail_buttons[Section.OVERVIEW].get_node("Inner/Name").text = get_event_name()


	if not shown[section]:
		select_section(Section.OVERVIEW)


func _o7caf33f9() -> Array[bool]:
	var state: EventState = StateHub.event

	return [
		true, 
		not state.store.is_empty(), 
		not state.ornaments.is_empty() or not state._ocd1bfac6.is_empty(), 
		not state.sleigh.is_empty(), 
		not state.finale.is_empty(), 
		not state.gift_exchange.is_empty(), 
		not state.houses.is_empty(), 
		not str(state.store.get("currency", "")).is_empty()
	]


func _o8aecc0d2() -> void :
	var state: EventState = StateHub.event
	var shown: Array[bool] = _o7caf33f9()

	_o4990f04d.text = get_event_name()
	_od3c9c492.text = _o3b98d477(_o4c05cff3 + state.key.to_upper())
	_od3c9c492.visible = not _od3c9c492.text.is_empty()
	_oabfc8c87.text = tr("EVENT_GUIDE_WINDOW").replace("{{start}}", _o5283490a(state.start)).replace("{{end}}", _o5283490a(state.end))

	clear_list(_o050bf07a)

	var steps: Array[Array] = []


	if shown[Section.ORNAMENTS]:
		steps.append(["make", "EVENT_GUIDE_STEP_MAKE"])

	if shown[Section.TREE]:
		steps.append(["hang", "EVENT_GUIDE_STEP_HANG"])

	if shown[Section.SLEIGH]:
		steps.append(["sleigh", "EVENT_GUIDE_STEP_SLEIGH"])

	if shown[Section.SACK]:
		steps.append(["sack", "EVENT_GUIDE_STEP_SACK"])

	for i in steps.size():
		var title: String = "%d. %s" % [i + 1, tr(steps[i][1] + "_TITLE")]
		var icon: Texture2D = _o88f4ef74[0] if steps[i][0] == "sleigh" else get_item_icon(_o03c0ccfd[steps[i][0]])
		var line: EventGuideLine = add_line(_o050bf07a, icon, title, tr(steps[i][1]))


		if steps[i][0] != "sleigh":
			line._o9e7a97a0(_o03c0ccfd[steps[i][0]])

	_o050bf07a.get_parent().visible = not steps.is_empty()

	_o0c3f9fcc.get_parent().visible = not state.tree.is_empty()
	_o0c3f9fcc.set_line(Resources._o6ab17fca(_ob1759596), tr("EVENT_GUIDE_WHERE_TITLE"), tr("EVENT_GUIDE_WHERE_TEXT").replace("{{region}}", get_region()))
	_o0c3f9fcc._o628f9d2c(Modules.ItemRarity.Christmas)


func _o7e2e6f2d() -> void :
	var state: EventState = StateHub.event
	var level: int = state.get_level()
	var top: int = state._o55891bd6()
	var next: int = state.get_threshold(level + 1)

	tier_label.text = _of1ee87de(level)
	tree_progress.value = state._o6f9503ab()


	if level < top and next > 0:
		tree_points.text = tr("EVENT_GUIDE_TREE_POINTS").replace("{{points}}", Utils._odaa9ab7d(state.get_points())).replace("{{next}}", Utils._odaa9ab7d(next))
		_o35bb016e.text = tr("EVENT_GUIDE_TREE_NEXT").replace("{{name}}", _of1ee87de(level + 1)).replace("{{points}}", Utils._odaa9ab7d(next))
	else:
		tree_points.text = tr("EVENT_GUIDE_TREE_POINTS_MAX").replace("{{points}}", Utils._odaa9ab7d(state.get_points()))
		_o35bb016e.text = tr("EVENT_GUIDE_TREE_FULL")

	clear_list(_o454cd5e0)

	for tier in range(1, top + 1):
		var element: EventGuideTier = _o6a269571.instantiate() as EventGuideTier
		var tier_state: int = EventGuideTier.State.DONE if tier < level else (EventGuideTier.State.NOW if tier == level else EventGuideTier.State.LOCKED)

		_o454cd5e0.add_child(element)

		element.set_tier(tier, _of1ee87de(tier), tier_state, _off93b07a(tier, tier_state), _o8384cd59(tier), state._oa6f36ee4(tier))





func _off93b07a(tier: int, tier_state: int) -> String:
	match tier_state:
		EventGuideTier.State.DONE:
			return tr("EVENT_GUIDE_TIER_DONE")
		EventGuideTier.State.NOW:
			return tr("EVENT_GUIDE_TIER_NOW")

	return tr("EVENT_GUIDE_POINTS").replace("{{points}}", Utils._odaa9ab7d(maxi(0, StateHub.event.get_threshold(tier))))




func _o8384cd59(tier: int) -> Array[String]:
	var state: EventState = StateHub.event
	var changes: Array[String] = []
	var flavour: String = _o3b98d477(_o22c672cc % [str(state.store.get("key", "")).to_upper(), tier] + "_TEXT")


	if not flavour.is_empty():
		changes.append(flavour)

	for spawn in state.get_spawns(tier):
		var change: String = _o3b98d477(_oee2ba595 + str(spawn).to_upper())

		if change.is_empty():
			change = tr("EVENT_GUIDE_SPAWN_OTHER")


		if not changes.has(change):
			changes.append(change)

	var buffs: Dictionary = state._o5305343b(tier)


	if not buffs.is_empty():
		changes.append(tr("EVENT_GUIDE_BUFFS"))

	for buff in buffs:
		var line: String = _o3b98d477(_o10341723 + str(buff).to_upper())


		if not line.is_empty():
			changes.append(line.replace("{{value}}", _ob5b04671(buffs[buff])))

	return changes




func _ob5b04671(value: Variant) -> String:
	var amount: float = float(value)

	return str(int(amount)) if is_equal_approx(amount, roundf(amount)) else str(snappedf(amount, 0.1))


func _o2ef9085a() -> void :
	var state: EventState = StateHub.event

	clear_list(_o1764f804)

	for ornament in state.ornaments:
		var key: String = str(ornament.get("key", ""))
		var skill: String = tr(str(ornament.get("skill", "")).to_upper() + "_NAME")
		var text: String = tr("EVENT_GUIDE_ORNAMENT_SKILL").replace("{{skill}}", skill).replace("{{level}}", str(int(ornament.get("level", 1))))
		var points: String = tr("EVENT_GUIDE_ORNAMENT_POINTS").replace("{{points}}", str(int(ornament.get("points", 0))))
		var line: EventGuideLine = add_line(_o1764f804, get_item_icon(key), get_item_name(key), text, points)

		line._o9e7a97a0(key)

	_o1764f804.get_parent().visible = not state.ornaments.is_empty()

	var drops: Dictionary = state._ocd1bfac6
	var pouch: String = str(drops.get("item", ""))

	_od2ebc8f1.visible = not pouch.is_empty()


	if pouch.is_empty():
		return

	var text: String = tr("EVENT_GUIDE_POUCH_TEXT").replace("{{level}}", str(int(drops.get("minMobLevel", 1)))).replace("{{kill}}", _oc361a711(float(drops.get("killChance", 0)))).replace("{{gather}}", _oc361a711(float(drops.get("gatherChance", 0))))

	_o2277c3d4.set_line(get_item_icon(pouch), get_item_name(pouch), text)
	_o2277c3d4._o9e7a97a0(pouch)


func _o5d52a793() -> void :
	var sleigh: Dictionary = StateHub.event.sleigh


	if sleigh.is_empty():
		return

	var out: bool = bool(sleigh.get("active", false))

	_oe21e23d6.text = tr("EVENT_GUIDE_SLEIGH_OUT").replace("{{region}}", str(sleigh.get("region", ""))) if out else tr("EVENT_GUIDE_SLEIGH_RESTING")
	_oe21e23d6.add_theme_color_override("font_color", GREEN if out else _o227b3b69)

	var cap: int = int(sleigh.get("dailyGiftCap", 0))
	var today: int = int(sleigh.get("giftsToday", 0))

	_o68a9e591.value = clampf(today / float(cap), 0.0, 1.0) if cap > 0 else 0.0
	_o24ee6c1f.text = _oaec8fd96(today, cap)

	clear_list(_oe90a3742)

	add_item_line(_oe90a3742, _o03c0ccfd.hit, tr("EVENT_GUIDE_SLEIGH_HIT"))
	add_line(_oe90a3742, _o88f4ef74[0], "", tr("EVENT_GUIDE_SLEIGH_RUN"))


	if int(sleigh.get("escortsFrom", 0)) > 0:
		add_item_line(_oe90a3742, _o03c0ccfd.escorts, tr("EVENT_GUIDE_SLEIGH_ESCORTS").replace("{{date}}", _o5283490a(int(sleigh.escortsFrom))))

	add_item_line(_oe90a3742, _o03c0ccfd.burst, tr("EVENT_GUIDE_SLEIGH_BURST"))


	if cap > 0:
		add_item_line(_oe90a3742, _o03c0ccfd.cap, tr("EVENT_GUIDE_SLEIGH_CAP").replace("{{cap}}", str(cap)))

	clear_list(_oc89a92ab)

	var tiers: Array = sleigh.get("hitTiers", [])

	for i in mini(tiers.size(), _o4fbec8ae.size()):
		var line: EventGuideLine = add_line(_oc89a92ab, _o88f4ef74[i], tr(_o4fbec8ae[i]), "", tr("EVENT_GUIDE_HITS").replace("{{hits}}", str(int(tiers[i]))))

		line._o628f9d2c([Modules.ItemRarity.Uncommon, Modules.ItemRarity.Rare, Modules.ItemRarity.Legendary][i])

	_oc89a92ab.get_parent().visible = not tiers.is_empty()

	var window: Dictionary = _odfb6dfbf(sleigh.get("doubleGifts", []))

	_o3639c82f.visible = not window.is_empty()


	if window.is_empty():
		return

	_obec9ed5e.set_line(get_item_icon(_o03c0ccfd.double), "", tr("EVENT_GUIDE_SLEIGH_DOUBLE_TEXT").replace("{{from}}", Utils._o3b94163b(window.from)).replace("{{to}}", Utils._o3b94163b(window.to)))
	_obec9ed5e._o9e7a97a0(_o03c0ccfd.double)




func _odfb6dfbf(windows: Array) -> Dictionary:
	for window in windows:

		if window is Dictionary and int(window.get("from", 0)) > 0 and int(window.get("to", 0)) > 0:
			return {"from": int(window.from), "to": int(window.to)}

	return {}


func _ocb20a207() -> void :
	var state: EventState = StateHub.event
	var finale: Dictionary = state.finale


	if finale.is_empty():
		return

	var openings: Array[int] = state._o0df5047a()

	_o5f232a79.set_line(get_item_icon(_o03c0ccfd.sack), tr("EVENT_GUIDE_SECTION_SACK"), tr("EVENT_GUIDE_SACK_INTRO").replace("{{region}}", get_region()).replace("{{count}}", str(openings.size())))
	_o5f232a79._o9e7a97a0(_o03c0ccfd.sack)

	clear_list(_of7b085b4)

	for i in openings.size():
		var line: EventGuideLine = add_line(_of7b085b4, null, tr("EVENT_GUIDE_SACK_OPENING").replace("{{number}}", str(i + 1)), Utils._o3b94163b(openings[i]))

		_obdef6771.append({"line": line, "target": openings[i], "done": "EVENT_GUIDE_SACK_DONE"})

	_of7b085b4.get_parent().visible = not openings.is_empty()

	clear_list(_od717294e)


	if int(finale.get("playtimeHours", 0)) > 0:
		add_line(_od717294e, null, "", tr("EVENT_GUIDE_SACK_GATE_HOURS").replace("{{hours}}", str(int(finale.playtimeHours))))

	if int(finale.get("createdBefore", 0)) > 0:
		add_line(_od717294e, null, "", tr("EVENT_GUIDE_SACK_GATE_AGE").replace("{{date}}", _o5283490a(int(finale.createdBefore))))

	_od717294e.get_parent().visible = _od717294e.get_child_count() > 0

	_o30936590(finale)




func _o30936590(finale: Dictionary) -> void :
	var title: String = tr("EVENT_GUIDE_SACK_ELIGIBLE_TITLE")
	var text: String = tr("EVENT_GUIDE_SACK_ELIGIBLE")
	var colour: Color = GREEN


	if bool(finale.get("claimed", false)):
		title = tr("EVENT_GUIDE_SACK_CLAIMED_TITLE")
		text = tr("EVENT_GUIDE_SACK_CLAIMED")
		colour = GOLD

	elif not bool(finale.get("eligible", true)):
		var reason: String = _o3b98d477(_oda835cf1 + str(finale.get("reason", "")).to_upper())

		title = tr("EVENT_GUIDE_SACK_NOT_YET_TITLE")
		text = reason.replace("{{hours}}", str(int(finale.get("playtimeHours", 0)))) if not reason.is_empty() else tr("EVENT_GUIDE_SACK_NOT_YET")
		colour = RED

	sack_you.set_line(get_item_icon(_o03c0ccfd.sack_you), title, text)
	sack_you._o9e7a97a0(_o03c0ccfd.sack_you)
	sack_you._o05a2b518(colour)


func _o5007e8b6() -> void :
	var exchange: Dictionary = StateHub.event.gift_exchange


	if exchange.is_empty():
		return

	_o5c260ddc.set_line(Resources._o6ab17fca(_o22be2151), tr("EVENT_GUIDE_SECTION_SNOWFRIEND"), tr("EVENT_GUIDE_SNOW_INTRO"))
	_o5c260ddc._o628f9d2c(Modules.ItemRarity.Christmas)

	clear_list(_o7076a1cc)

	var stage: int = int(exchange.get("stage", Enums.GiftExchangeStage.None))


	var drawn: bool = stage >= Enums.GiftExchangeStage.Letter
	var dates: Array[Array] = [["EVENT_GUIDE_SNOW_SIGNUP", int(exchange.get("draw", 0))], ["EVENT_GUIDE_SNOW_REVEAL", int(exchange.get("reveal", 0))]]

	for date in dates:

		if date[1] <= 0:
			continue

		var line: EventGuideLine = add_line(_o7076a1cc, null, tr(date[0]), Utils._o3b94163b(date[1]))


		if drawn and date[0] == "EVENT_GUIDE_SNOW_SIGNUP":
			line.set_value(tr("EVENT_GUIDE_SNOW_PASSED"))
			line._o8c97aba5(_o227b3b69)
			continue

		_obdef6771.append({"line": line, "target": date[1], "done": "EVENT_GUIDE_SNOW_PASSED"})

	_o7076a1cc.get_parent().visible = _o7076a1cc.get_child_count() > 0

	var stage_key: String = _o40d92a75[stage] if stage >= 0 and stage < _o40d92a75.size() else _o40d92a75[0]

	_oac0f22ff.set_line(null, tr("EVENT_GUIDE_SNOW_STAGE"), tr(stage_key))

	_o9b8f3237.set_line(get_item_icon(_o8674783c), get_item_name(_o8674783c), tr("EVENT_GUIDE_SNOW_PAPER"))
	_o9b8f3237._o9e7a97a0(_o8674783c)


func _ob4944b90() -> void :
	var houses: Dictionary = StateHub.event.houses


	if houses.is_empty():
		return

	var visits: int = int(houses.get("visits", 0))
	var visited: int = int(houses.get("visited", 0))
	var text: String = tr("EVENT_GUIDE_HOUSES_TEXT").replace("{{minimum}}", str(int(houses.get("minimum", 0)))).replace("{{visits}}", str(visits))

	_o15a0cea2.set_line(Resources._o6ab17fca(_obd88a392 + str(houses.get("badge", ""))), tr("EVENT_GUIDE_SECTION_HOUSES"), text)
	_o15a0cea2._o628f9d2c(Modules.ItemRarity.Christmas)

	var done: bool = visits > 0 and visited >= visits

	_oa533e162.text = tr("EVENT_GUIDE_HOUSES_DONE") if done else tr("EVENT_GUIDE_HOUSES_VISITED")
	_oa533e162.add_theme_color_override("font_color", GOLD if done else Color(1, 1, 1, 1))
	_o0457b2e3.value = clampf(visited / float(visits), 0.0, 1.0) if visits > 0 else 0.0
	_ofb0cf331.text = _oaec8fd96(mini(visited, visits), visits)


func _oad5fce4e() -> void :
	var state: EventState = StateHub.event
	var currency: String = str(state.store.get("currency", ""))


	if currency.is_empty():
		return

	rail_buttons[Section.STARLIGHT].get_node("Inner/Name").text = get_item_name(currency)

	_oe6eb6300.set_line(get_item_icon(currency), get_item_name(currency), tr("EVENT_GUIDE_STARLIGHT_TEXT"))
	_oe6eb6300._o9e7a97a0(currency)

	for child in currency_icons.get_children():
		currency_icons.remove_child(child)
		child.queue_free()

	for key in state._oabda8d04():
		add_icon(currency_icons, str(key))

	currency_icons.get_parent().visible = currency_icons.get_child_count() > 0

	_o1fb72980.visible = state._o8afd4a9e()
	_o1fb72980.set_line(null, tr("EVENT_GUIDE_STARLIGHT_FADES_TITLE"), tr("EVENT_GUIDE_STARLIGHT_FADES").replace("{{date}}", _o5283490a(state.end)))
	_o1fb72980._o05a2b518(RED)





func _o18db48af() -> void :
	var state: EventState = StateHub.event


	if not state.active:
		return

	var left: int = state.end - _o47a75c61()
	var ends: String = tr("EVENT_GUIDE_ENDS_IN").replace("{{time}}", _of5b9f610(left)) if left > 0 else tr("EVENT_GUIDE_ENDED")

	_o43414784.text = ends
	_o436b129d.text = ends

	for clock in _obdef6771:

		if not is_instance_valid(clock.line):
			continue

		var line: EventGuideLine = clock.line
		var remaining: int = int(clock.target) - _o47a75c61()

		line.set_value(tr("EVENT_GUIDE_IN").replace("{{time}}", _of5b9f610(remaining)) if remaining > 0 else tr(clock.done))
		line._o8c97aba5(GOLD if remaining > 0 else _o227b3b69)




func _of5b9f610(milliseconds: int) -> String:
	var seconds: int = maxi(0, milliseconds / 1000)
	var days: int = seconds / SECONDS_PER_DAY
	var time: String = "%02d:%02d:%02d" % [(seconds % SECONDS_PER_DAY) / SECONDS_PER_HOUR, (seconds % SECONDS_PER_HOUR) / SECONDS_PER_MINUTE, seconds % SECONDS_PER_MINUTE]


	if days <= 0:
		return time

	return tr("EVENT_GUIDE_CLOCK_DAYS").replace("{{days}}", str(days)).replace("{{time}}", time)


func _o47a75c61() -> int:
	return _o163e9563 if _o163e9563 > 0 else int(Time.get_unix_time_from_system() * 1000.0)


func _o66e02a5d() -> void :
	var row: int = clampi(StateHub.event.get_level() - 1, 0, int(_ode63fd32.get_height() / _o0438a6b4.y) - 1)

	_o04017d8e.region = Rect2(Vector2(_oae76da20 * _o0438a6b4.x, row * _o0438a6b4.y), _o0438a6b4)




func get_event_name() -> String:
	var event_name: String = _o3b98d477(_o593e6775 + StateHub.event.key.to_upper())

	return event_name if not event_name.is_empty() else tr("EVENT_GUIDE_TITLE")




func _of1ee87de(tier: int) -> String:
	var tier_name: String = _o3b98d477(_o22c672cc % [str(StateHub.event.store.get("key", "")).to_upper(), tier])


	if tier_name.is_empty():
		return tr("EVENT_GUIDE_TIER").replace("{{tier}}", str(tier))

	return tr("EVENT_GUIDE_TIER_NAME").replace("{{tier}}", str(tier)).replace("{{name}}", tier_name)


func get_region() -> String:
	return str(StateHub.event.tree.get("region", ""))





func _o3b98d477(key: String) -> String:
	var text: String = tr(key)

	return "" if text == key else text





func _o5283490a(epoch_ms: int) -> String:
	return Utils._o3b94163b(epoch_ms)




func _oc361a711(chance: float) -> String:
	return str(roundi(1.0 / chance)) if chance > 0.0 else "0"





func _oaec8fd96(count: int, total: int) -> String:
	return tr("EVENT_GUIDE_COUNT_OF").replace("{{count}}", str(count)).replace("{{total}}", str(total))




func get_item_name(key: String) -> String:
	return tr(str(Utils._o18db31c8(key).get("name", key)))




func get_item_icon(key: String) -> Texture2D:
	return Resources.get_item_icon(key) as Texture2D




func clear_list(list: Container) -> void :
	for child in list.get_children():
		list.remove_child(child)
		child.queue_free()








func add_line(list: Container, texture: Texture2D, title: String, text: String = "", value: String = "") -> EventGuideLine:
	var line: EventGuideLine = _oa2895557.instantiate() as EventGuideLine

	list.add_child(line)

	line.set_line(texture, title, text, value)

	return line






func add_item_line(list: Container, key: String, text: String) -> EventGuideLine:
	var line: EventGuideLine = add_line(list, get_item_icon(key), "", text)

	line._o9e7a97a0(key)

	return line





func add_icon(row: Container, key: String) -> void :
	var element: Tooltip = _of7ceda7c.instantiate() as Tooltip
	var definition: Dictionary = Utils._o18db31c8(key)

	row.add_child(element)

	element.text = get_item_name(key)
	element.get_node("Slot").texture = Resources._o2f5f2a1b(int(definition.get("rarity", Modules.ItemRarity.Common)), key)
	element.get_node("Slot/Icon").texture = get_item_icon(key)




func _notification(what: int) -> void :
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready() and visible:
		draw.call_deferred()


func _exit_tree() -> void :
	if StateHub.event.changed.is_connected(refresh_from_state):
		StateHub.event.changed.disconnect(refresh_from_state)


func _process(delta: float) -> void :
	clock_time += delta
	twinkle_time += delta


	if twinkle_time >= _o07b8d150:
		twinkle_time = 0.0
		_oae76da20 = (_oae76da20 + 1) % _ob78b8249

		_o66e02a5d()


	if clock_time >= 1.0:
		clock_time = fmod(clock_time, 1.0)

		_o18db48af()
