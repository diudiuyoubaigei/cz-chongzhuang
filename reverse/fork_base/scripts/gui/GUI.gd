class_name GUI

extends CanvasLayer






@onready var control: Control = $"Control"
@onready var _oda94e27d: Control = $"Size"


@onready var health_gradient: TextureRect = $"Health Gradient"


@onready var _obedba92e: Label = $"Control/Messages/Loading Message"
@onready var _oa83e2b69: DisconnectedMessage = $"Control/Messages/Disconnected Message"





@onready var darken_overlay: DarkenOverlay = $"Control/Darken Overlay"


@onready var top_buttons: HBoxContainer = $"Control/Top Buttons"


@onready var sidebar: Sidebar = $"Control/Sidebar"
@onready var buttons: VBoxContainer = $"Control/Sidebar/Container/Buttons"
@onready var action_buttons: ActionButtons = $"Control/Action Buttons"


@onready var zoom_in: TextureButton = $"Control/Top Buttons/Zoom In"
@onready var zoom_out: TextureButton = $"Control/Top Buttons/Zoom Out"


@onready var inventory_space: Label = $"Control/Sidebar/Container/Buttons/Inventory/Space"


@onready var profile_unread: TextureRect = $"Control/Sidebar/Container/Buttons/Profile/Unread"


@onready var banner_container: VBoxContainer = $"Control/Banner"


@onready var _of4ffdb07: TextureButton = $"Control/Sidebar/Container/Buttons/Inventory"
@onready var _o5de85f44: TextureButton = $"Control/Sidebar/Container/Buttons/World Map"
@onready var _o1a238f37: TextureButton = $"Control/Sidebar/Container/Buttons/Divinity"
@onready var _od700a7b8: TextureButton = $"Control/Sidebar/Container/Buttons/Profile"
@onready var _o39f15491: TextureButton = $"Control/Sidebar/Container/Buttons/Chat"
@onready var settings_button: TextureButton = $"Control/Top Buttons/Settings"
@onready var _oa0144de8: TextureButton = $"Control/Top Buttons/In App Store"
@onready var _o0ee21cc6: TextureButton = $"Control/Top Buttons/Social"
@onready var _o8756b7ba: TextureButton = $"Control/Top Buttons/Quests"
@onready var _oa2fcb400: TextureButton = $"Control/Top Buttons/Collection Log"
@onready var _oc1ef85cb: TextureButton = $"Control/Top Buttons/Guilds"
@onready var pickup_pet_button: TextureButton = $"Control/Top Buttons/Pickup Pet"
@onready var _o45f6b8d5: TextureButton = $"Control/Sidebar/Container/Buttons/Skills"
@onready var _o56398109: TextureButton = $"Control/Sidebar/Container/Buttons/Abilities"


@onready var housing_button: TextureButton = $"Control/Top Buttons/Housing Button"


@onready var event_button: TextureButton = $"Control/Top Buttons/Event"


@onready var hud_customizer: HudCustomizer = $"Control/HUD Customizer"


@onready var chatbox: Chatbox = $"Control/Chatbox"
@onready var hud: HUD = $"Control/HUD"



@onready var bars: HUD = hud
@onready var _o26f48c57: Control = $"Control/Joystick Boundary"
@onready var joystick: Node2D = $"Control/Joystick Boundary/Joystick"
@onready var settings: Settings = $"Control/Settings Menu"
@onready var fps_counter: FpsCounter = $"Control/FPS"
@onready var debugging: Debugging = $"Control/Debugging"
@onready var death: Death = $"Control/Death"
@onready var inventory: Inventory = $"Control/Inventory"
@onready var divinity: Divinity = $"Control/Divinity"
@onready var bank: Bank = $"Control/Bank"
@onready var cosmetic_bank: CosmeticBank = $"Control/Cosmetic Bank"
@onready var profile: Profile = $"Control/Profile"
@onready var in_app_store: InAppStore = $"Control/In App Store"
@onready var quests: Quests = $"Control/Quests"



@onready var achievements: Achievements = $"Control/Quests/Frame/Container/Content/Panels/Achievements"
@onready var social: Social = $"Control/Social"
@onready var store: Store = $"Control/Store"
@onready var guilds: Guilds = $"Control/Guilds"
@onready var guild_bank: GuildBank = $"Control/Guild Bank"
@onready var guild_housing: GuildHousing = $"Control/Guild Housing"
@onready var guild_war: GuildWar = $"Control/Guild War"
@onready var guild_war_portal: GuildWarPortal = $"Control/Guild War Portal"
@onready var house_portal: HousePortal = $"Control/House Portal"
@onready var option_menu: OptionMenu = $"Option Menu"
@onready var prompt: Prompt = $"Control/Prompt"
@onready var divinity_altar: DivinityAltar = $"Control/Divinity Altar"
@onready var enchanter: Enchanter = $"Control/Enchanter"
@onready var trade: Trade = $"Control/Trade"
@onready var duel: Duel = $"Control/Duel"
@onready var collection_log: CollectionLog = $"Control/Collection Log"
@onready var boat_catalogue: BoatCatalogue = $"Control/Boat Catalogue"
@onready var crafting: Crafting = $"Control/Crafting"
@onready var exchange: Exchange = $"Control/Exchange"
@onready var abilities: Abilities = $"Control/Abilities"
@onready var ability_workbench: AbilityWorkbench = $"Control/Ability Workbench"
@onready var loot_bag: LootBag = $"Control/Loot Bag"
@onready var world_map: WorldMap = $"Control/World Map"
@onready var athletics: HUD = hud
@onready var hover_info: HoverInfo = $"Control/Hover Info"
@onready var npc_dialogue: NPCChatDialogue = $"Control/NPC Chat Dialogue"
@onready var character_customization: CharacterCustomization = $"Control/Character Customization"
@onready var tasks: Tasks = $"Control/Tasks"
@onready var hotbar: Hotbar = $"Control/HUD/Panel/Frame/Body/Slots Row/Hotbar"
@onready var billboard: Billboard = $"Control/Billboard"
@onready var experience_lamp: ExperienceLamp = $"Control/Experience Lamp"
@onready var account_type_selection: AccountTypeSelection = $"Control/Account Type Selection"
@onready var movement_mode_selection: MovementModeSelection = $"Control/Movement Mode Selection"


@onready var interface_ring: InterfaceRing = $"Control/Interface Ring"


@onready var on_screen_keyboard: OnScreenKeyboard = $"Control/On Screen Keyboard"
@onready var colosseum: Colosseum = $"Control/Colosseum"
@onready var colosseum_hud: ColosseumHud = $"Control/Colosseum HUD"
@onready var colosseum_draft: ColosseumDraft = $"Control/Colosseum Draft"
@onready var colosseum_hub: ColosseumHub = $"Control/Colosseum Hub"
@onready var colosseum_repair: ColosseumRepair = $"Control/Colosseum Repair"
@onready var gift_exchange: GiftExchange = $"Control/GiftExchange"
@onready var event_guide: EventGuide = $"Control/Event Guide"
@onready var skill_guide: SkillGuide = $"Control/Skill Guide"
@onready var dice: Menu = $"Control/Dice"
@onready var skills: Skills = $"Control/Skills"
@onready var quest_tracker: QuestTracker = $"Control/Quest Tracker"
@onready var skill_tracker: SkillTracker = $"Control/Skill Tracker"
@onready var guild_war_hud: GuildWarHud = $"Control/Guild War HUD"
@onready var party_tracker: PartyTracker = $"Control/Party Tracker"
@onready var party_invite: PartyInvite = $"Control/Party Invite"
@onready var request_prompt: RequestPrompt = $"Control/Request Prompt"
@onready var atm: ATM = $"Control/ATM"
@onready var display_name_prompt: DisplayNamePrompt = $"Control/Display Name Prompt"
@onready var disclaimer_prompt: DisclaimerPrompt = $"Control/Disclaimer Prompt"
@onready var housing: Housing = $"Control/Housing"
@onready var housing_hud: HousingHUD = $"Control/Housing HUD"
@onready var dialogue_choice: DialogueChoice = $"Control/Dialogue Choice"
@onready var adventuring: Adventuring = $"Control/Adventuring"
@onready var adventuring_store: TokenStore = $"Control/Adventuring Store"
@onready var token_store: TokenStore = $"Control/Token Store"
@onready var wishing_well: WishingWell = $"Control/Wishing Well"
@onready var decoration_storage: DecorationStorage = $"Control/Decoration Storage"
@onready var boat_hold: BoatHold = $"Control/Boat Hold"
@onready var pet_pack: PetPack = $"Control/Pet Pack"
@onready var boat_settings: BoatSettings = $"Control/Boat Settings"
@onready var fishing_records: FishingRecords = $"Control/Fishing Records"
@onready var trophy_store: TrophyStore = $"Control/Trophy Store"
@onready var hook_bait: HookBait = $"Control/Hook Bait"
@onready var boat_boarding: BoatBoarding = $"Control/Boat Boarding"


@onready var interfaces: Dictionary = {
	"chatbox" = chatbox, 
	"settings" = settings, 
	"debugging" = debugging, 
	"death" = death, 
	"inventory" = inventory, 
	"divinity" = divinity, 
	"bank" = bank, 
	"cosmetic_bank" = cosmetic_bank, 
	"profile" = profile, 
	"quests" = quests, 
	"social" = social, 
	"store" = store, 
	"guilds" = guilds, 
	"guild_bank" = guild_bank, 
	"guild_housing" = guild_housing, 
	"guild_war" = guild_war, 
	"guild_war_portal" = guild_war_portal, 
	"house_portal" = house_portal, 
	"option_menu" = option_menu, 
	"prompt" = prompt, 
	"divinity_altar" = divinity_altar, 
	"enchanter" = enchanter, 
	"trade" = trade, 
	"duel" = duel, 
	"collection_log" = collection_log, 
	"boat_catalogue" = boat_catalogue, 
	"crafting" = crafting, 
	"exchange" = exchange, 
	"loot_bag" = loot_bag, 
	"world_map" = world_map, 
	"in_app_store" = in_app_store, 
	"npc_dialogue" = npc_dialogue, 
	"character_customization" = character_customization, 
	"tasks" = tasks, 
	"billboard" = billboard, 
	"abilities" = abilities, 
	"ability_workbench" = ability_workbench, 
	"hover_info" = hover_info, 
	"skill_guide" = skill_guide, 
	"skills" = skills, 
	"account_type_selection" = account_type_selection, 
	"movement_mode_selection" = movement_mode_selection, 
	"colosseum" = colosseum, 
	"colosseum_hud" = colosseum_hud, 
	"colosseum_draft" = colosseum_draft, 
	"colosseum_hub" = colosseum_hub, 
	"colosseum_repair" = colosseum_repair, 
	"gift_exchange" = gift_exchange, 
	"event_guide" = event_guide, 
	"atm" = atm, 
	"display_name_prompt" = display_name_prompt, 
	"disclaimer_prompt" = disclaimer_prompt, 
	"housing" = housing, 
	"housing_hud" = housing_hud, 
	"adventuring" = adventuring, 
	"adventuring_store" = adventuring_store, 
	"token_store" = token_store, 
	"dialogue_choice" = dialogue_choice, 
	"wishing_well" = wishing_well, 
	"decoration" = decoration_storage, 
	"boat_hold" = boat_hold, 
	"pet_pack" = pet_pack, 
	"boat_settings" = boat_settings, 
	"fishing_records" = fishing_records, 
	"trophy_store" = trophy_store, 
	"hook_bait" = hook_bait, 
	"boat_boarding" = boat_boarding, 
	"quest_tracker" = quest_tracker, 
	"skill_tracker" = skill_tracker, 
	"guild_war_hud" = guild_war_hud, 
	"party_tracker" = party_tracker, 
	"party_invite" = party_invite, 
	"request_prompt" = request_prompt, 
	"interface_ring" = interface_ring, 
	"on_screen_keyboard" = on_screen_keyboard
}


@onready var _o75e4bf5f: Dictionary = {
	"chatbox" = _o39f15491, 
	"settings" = settings_button, 
	"inventory" = _of4ffdb07, 
	"divinity" = _o1a238f37, 
	"profile" = _od700a7b8, 
	"skills" = _o45f6b8d5, 
	"world_map" = _o5de85f44, 
	"abilities" = _o56398109
}






var _o97837248: PackedScene = preload("res://resources/teaching/grant_flight.tscn")


var lesson_runner: LessonRunner


var _o24d08144: Button


var hotbar_chords: HotbarChords = HotbarChords.new()


var banner_element: PackedScene = preload("res://resources/banner_element.tscn")


var active_banner: BannerElement = null



var _o43edbfec: Array = []


var _occ0b3900: bool = false


var _of499a5fe: SceneTreeTimer = null


var banner_queue: Array = []



var pending_quest_lines: PackedStringArray = []


var _o299c4af6: bool = false


var volatile_banner: BannerElement = null



var _ob81d90ab: float = 0.0
var _o53fa3890: float = 0.0






var _ofc641871: Array[String] = [
	"social", "bank", "profile", "settings", 
	"guilds", "store", "collection_log", "housing", 
	"trade", "exchange", "enchanter", "duel", 
	"atm", "cosmetic_bank", "guild_bank", "guild_housing", "guild_war", "guild_war_portal", "house_portal", 
	"divinity_altar", "decoration", "adventuring", "adventuring_store", 
	"token_store", "boat_hold", "boat_settings", "boat_catalogue", 
	"crafting", "colosseum", "colosseum_hub", "colosseum_repair", "in_app_store", "character_customization", 
	"ability_workbench", "wishing_well", "skill_guide", "quests", 
	"display_name_prompt", "account_type_selection", "movement_mode_selection", 
	"fishing_records", "trophy_store", "hook_bait", "boat_boarding", "gift_exchange", "event_guide"
]


var _o517d93ef: Array[String] = [
	"bank", "store", "enchanter", "divinity_altar", "trade", 
	"loot_bag", "atm", "cosmetic_bank", "duel", "exchange", 
	"decoration", "profile", "boat_hold", "hook_bait", "token_store", "pet_pack", "gift_exchange"
]


var open_interfaces: Array[String] = []



var open_over_panels: Dictionary = {}



var held_prompt: Dictionary = {}



var profile_request: Dictionary = {}



var _o380da4d6: Node = null
var _o2ed7ab54: int = 0




var black_backdrop: bool = false




var inventory_space_known: bool = false
var login_complete: bool = false


var zoom_scaling: float = 1.0


var joystick_warning_reported: bool = false



var _o134c327c: Control



var _o12371586: float = 0.0



var _od291326c: float = 0.0


var pair_fitted: Menu = null




var sidebar_frame_offsets: Dictionary = {}



var _o7350cbdd: float = 0.0




var _o342f5cc5: float = 0.0
var _oa12f85f1: float = 0.0


var _o8b6c3548: float = 0.0



var joystick_hidden_by_interface: bool = false




var health_gradient_tween: Tween


var _o95dfb074: Vector2 = Vector2.ZERO


var gui_scale_value: int = 0



var _o29eb2d14: bool = false


var gui_scale_queued: bool = false



var _o16a3647d: bool = false


var was_below_threshold: bool = false


var ias_animating: bool = false
var _oc021c6ff: int = 0
var ias_tick: float = 0.0
var _o340706cc: int = 28
var _oef8fa7c7: int = 8
var _ocba17140: float = 0.12
var _o04832ecb: float = 90.0
var ias_timer: float = 0.0


var event_pulse: Tween












const _o4f54eb94: Array[String] = [
	"Control/Inventory/Frame", 
	"Control/Inventory/Action Menu", 
	"Control/Divinity/Frame", 
	"Control/Divinity/Quick Divinity Hint", 
	"Control/Abilities/Frame", 
	"Control/Skills/Frame", 
	"Control/Skills/Skill Info"
]



const _o53a7f8ae: Dictionary[String, String] = {
	"Control/Skills/Skill Info": "Control/Skills/Frame"
}




const _oc5f1f207: Array[String] = [
	"Control/Inventory/Frame", 
	"Control/Inventory/Action Menu"
]




const SIDEBAR_BASELINE_FRAME: String = "Control/Inventory/Frame"


const _o6f2172df: float = 2.0



const _oe76ddd73: float = 0.6


const _o00f84524: int = 9



const _oed3d65ce: float = 0.4



const _o7a2e7a42: String = "equip:"



const _oef9ac2fc: Dictionary = {
	"sprint": "run", 
	"magic": "abilities"
}


const _o9ff5538a: Array[String] = [LessonTriggers._o95dc7101, LessonTriggers._obfb4813c]


const _odff87db4: PackedScene = preload("res://resources/teaching/guide_button.tscn")
const _o6e712ad0: float = 4.0


const _o5f212444: Array[String] = ["in_app_store"]


const _o5aab12e5: Array[String] = ["in_app_store", "colosseum_repair"]



const _o0a8a2f69: Array[String] = ["hover_info", "interface_ring", "on_screen_keyboard"]




const _o60d47807: Array[String] = [
	"chatbox", "debugging", "billboard", "hover_info", "option_menu", 
	"quest_tracker", "skill_tracker", "guild_war_hud", "party_tracker", "npc_dialogue", "housing_hud", 
	"colosseum_hud"
]


const _o5f6e5454: int = 5





const _o8b9ca8e1: Array[String] = [
	"chatbox", 
	"inventory", 
	"hover_info", 
	"debugging", 
	"option_menu", 
	"housing_hud", 
	"quest_tracker", 
	"skill_tracker", 
	"guild_war_hud", 
	"party_tracker", 
	"party_invite", 
	"request_prompt", 
	"colosseum_hud", 
	"colosseum_draft", 
	"pet_pack", 
	"interface_ring", 
]


const _oe754d296: float = 156.0


const _o988f997d: float = 4.0


const _o068afbda: float = 0.1


const _ob62fbd22: Dictionary = {
	"chatbox": "misc/chat", 
	"inventory": "misc/inventory", 
	"world_map": "misc/map", 
	"skills": "misc/skills", 
	"abilities": "misc/spellbook", 
	"profile": "misc/equipment", 
	"divinity": "misc/divinity", 
}


const _o94ea08fd: Dictionary = {
	Enums.ProfileRefusal.NotFound: "PROFILE_REFUSED_NOT_FOUND", 
	Enums.ProfileRefusal.Private: "PROFILE_REFUSED_PRIVATE", 
	Enums.ProfileRefusal.Blocked: "PROFILE_REFUSED_BLOCKED"
}


const PROFILE_REFUSAL_CHAT_COLOUR: String = "FFFFFF"


const _o362cea8e: String = "#33cc33"
const _o239bd3af: int = 5


const _o420ec6ef: float = 8.0


const _o3dcb5fd1: String = "event:button"


const _obac7f1f5: Color = Color(1.6, 1.45, 1.1, 1)
const _ofe86a8c2: float = 0.6


const _o41c98a17: int = 8






signal offset_camera(offset: Vector2)




signal house_entered(is_owner: bool)




signal equip_requested(items: Array)






func _ready() -> void :

	add_child(TouchTapRouter.new(self))



	if darken_overlay != null:
		darken_overlay.gui_input.connect(_o934694ba)

		_o380da4d6 = control.get_child(darken_overlay.get_index() + 1)
		_o2ed7ab54 = darken_overlay.z_index


	bank._oce8466ad(inventory)


	cosmetic_bank._oce8466ad(inventory)


	profile._oce8466ad(inventory)


	decoration_storage._oce8466ad(inventory)


	boat_hold._oce8466ad(inventory)


	pet_pack._oce8466ad(inventory)


	decoration_storage._o761915c6(housing)
	decoration_storage._od260b8bc(social)

	store._oce8466ad(inventory)
	in_app_store._oce8466ad(inventory)


	token_store._oce8466ad(inventory)


	adventuring_store.tokens_changed.connect(adventuring._oc7ee3718)

	divinity_altar._oce8466ad(inventory)

	enchanter._oce8466ad(inventory)


	trade._oce8466ad(inventory)


	duel._oce8466ad(inventory)


	loot_bag._oce8466ad(inventory)

	exchange._oce8466ad(inventory)


	option_menu._od260b8bc(social)


	option_menu._o761915c6(housing)


	chatbox._o97f45d54(option_menu)


	abilities._oce8466ad(inventory)

	atm._oce8466ad(inventory)
	hook_bait._oce8466ad(inventory)
	gift_exchange._oce8466ad(inventory)


	for key in interfaces:
		var holder: Menu = interfaces[key] as Menu

		if holder != null and holder.holds_prompts:
			holder.visibility_changed.connect(_o38e88403.bind(holder))


	quest_tracker._ob8e06547(achievements)
	quest_tracker._o432a0940(quests)
	quest_tracker.quest_pressed.connect(_o8b7e2f54)


	sidebar.button_pressed.connect(_o1c0ce6a6)


	skills.experience_update.connect(_oe4af4ba5)
	skills.level_update.connect(_o39429125)
	skills.skill_info.info_pressed.connect(handle_skill_info)


	inventory.updated.connect(_o561beeec)


	trade.chatbox_request.connect(_ode8cd756)


	duel.chatbox_request.connect(_ode8cd756)
	duel.result_announced.connect(handle_banner)


	world_map.quest_pressed.connect(_o8b7e2f54)


	quests.request_requirement_update.connect(_o86bd4b83)
	quests.quest_progressed.connect(_o7d380668)
	quests.show_on_map_requested.connect(_o6552f260)
	skills.skill_pin_toggled.connect(_o4f4120e5)
	skills.skill_info_opened.connect(_oa1b6cb81)




	_o8756b7ba.pressed.connect(_o2a7ed36a.bind(Quests.Section.QUESTS))
	_oa2fcb400.pressed.connect(open_collection_log.bind(CollectionLog.Section.COLLECTION))
	_oc1ef85cb.pressed.connect(toggle.bind("guilds"))



	pickup_pet_button.pressed.connect(profile._obc39b15a)


	social.friend_pressed.connect(handle_friend_pressed)


	bars.health_updated.connect(_o84430cb7)


	bars.quick_divinity_pressed.connect(divinity._of8d9f4a4)


	divinity.quick_divinity_changed.connect( func(key: String) -> void :
		bars._o9ce0968a(key != "")
	)



	settings.orb_text_toggled.connect(hud._o14f2d35f)

	_o43ec4a0f()



	sidebar.placement_changed.connect(_o726562a5)



	_o726562a5.call_deferred()

	_o34d06807()

	settings.virtual_joystick_toggled.connect(_o37be365b)


	settings.chatbox_position_changed.connect(_ob788d159)


	settings.gui_scale_changed.connect(handle_gui_scale)


	settings.font_size_changed.connect(_ofb07f39c)


	settings.hide_interfaces.connect(_o88621df5)


	settings.party_tracker_toggled.connect(party_tracker._o4bb1408c)


	party_tracker.whisper_requested.connect(_o23762677)


	social.whisper_requested.connect(_o23762677)



	social.profile_requested.connect(view_profile.bind("social"))
	guilds.profile_requested.connect(view_profile.bind("guilds"))
	collection_log._o728077cd.profile_requested.connect(view_profile.bind("collection_log"))
	trade.profile_requested.connect(view_profile.bind("trade"))
	duel.profile_requested.connect(view_profile.bind("duel"))
	chatbox.profile_requested.connect(view_profile.bind("chatbox"))
	party_tracker.profile_requested.connect(view_profile.bind("party_tracker"))
	housing.profile_requested.connect(view_profile.bind("housing"))
	wishing_well.profile_requested.connect(view_profile.bind("wishing_well"))
	colosseum.profile_requested.connect(view_profile.bind("colosseum"))
	fishing_records.profile_requested.connect(view_profile.bind("fishing_records"))



	party_invite.profile_requested.connect(view_profile.bind("party_invite"))
	request_prompt.profile_requested.connect(view_profile.bind("request_prompt"))



	colosseum.free_movement_requested.connect(settings.apply_movement_mode.bind(Modules.MovementMode.Free))


	profile.other_card_shown.connect(_of2d4a2f2)


	profile.loading_abandoned.connect(_o94f13de1)


	profile.loadout_submitted.connect(StateHub.profile._o33dd510f)


	StateHub.profile.changed.connect(_o370ddc33)
	_o370ddc33()

	settings.slot_locking_toggled.connect(inventory._o83bca781)

	settings.show_bank_add_tab_toggled.connect(bank._odb964385)

	settings.legacy_map_toggled.connect(world_map.reload_chunks.unbind(1))


	settings.low_health_threshold_changed.connect(_o84430cb7.unbind(1))
	settings.low_health_warning_toggled.connect(_o84430cb7.unbind(1))
	settings.low_health_warning_repeat_toggled.connect(_o84430cb7.unbind(1))

	bank.store_button_pressed.connect(toggle.bind("in_app_store"))


	chatbox.store_requested.connect(toggle.bind("in_app_store"))







	hud_customizer.register("top_buttons", top_buttons)



	if action_buttons._od8273a58():
		hud_customizer.register("action_buttons", action_buttons.touch, true, action_buttons._o963235c3)
	else:
		hud_customizer.register("action_buttons", action_buttons.desktop)

	hud_customizer.register("attack_styles", action_buttons.styles)
	hud_customizer.register("hotbar", hud.panel)



	hud_customizer.register("sidebar", sidebar.container, true, sidebar.buttons)




	if Modules._o8fc0f70e:
		hud_customizer.register("joystick", _o26f48c57, false, null, true)

	hud_customizer.register("chatbox", chatbox.frame)


	hud_customizer._o4d1dadd9("housing_hud", housing_hud.frame)

	hud_customizer.mode_changed.connect(_oceb0049d)

	hud_customizer.layout_reset.connect(_o1bb40a55)

	_o6cbac384()

	settings.customize_ui_pressed.connect(_oad1eb9f6)

	housing_button.pressed.connect(toggle.bind("housing"))
	housing_button.hide()

	_o260ff10d()


	housing.house_exited.connect(_o13c8079d)
	housing.build_mode_changed.connect(_o7cf7d511)
	housing.house_status_changed.connect(housing_hud._of23db14d)



	_o134c327c = inventory.get_node("Frame")



	for key in _o517d93ef:
		interfaces[key].visibility_changed.connect(_obf82ddf4.bind(key))

		if interfaces[key] is Menu:
			interfaces[key]._oa735fdcd = _o134c327c
			interfaces[key]._oc92617fd = true


			interfaces[key].docking_changed.connect(_obf82ddf4.bind(key))



	trade.confirmation.visibility_changed.connect(_o1ea6f377.bind(trade, trade.confirmation))
	duel.confirmation.visibility_changed.connect(_o1ea6f377.bind(duel, duel.confirmation))


	housing.visibility_changed.connect( func(): housing_hud._o394c4d07(housing.visible))


	housing_hud.build_mode_toggled.connect(housing._o5236a734)
	housing_hud.lock_reason_displayed.connect(_offb3ced9)
	housing.catalog_requested.connect(housing_hud._o3871d94e)
	housing.nightcaps_requested.connect(cosmetic_bank._o0950df56.bind(CosmeticBank._o61ee59d9))


	_ob81d90ab = banner_container.offset_right - banner_container.offset_left
	_o53fa3890 = banner_container.offset_top
	housing_hud.visibility_changed.connect(_obcd39c68)
	housing.visibility_changed.connect(_obcd39c68)
	banner_container.child_entered_tree.connect(_o437bfdcc)


	call_deferred("handle_gui_scale", Modules.GameSettings.gui_scale)


	_ofb07f39c(Modules.GameSettings.font_size)



	_o95dfb074 = DisplayServer.window_get_size()

	get_tree().root.size_changed.connect(_o6d717382)


	UIEvents.relayout_requested.connect(update_zoom_scaling)







	control.resized.connect(_oaa5645e1)



	control.resized.connect(_oa6369965)
	_oa6369965.call_deferred()



	top_buttons.sort_children.connect(_oa6369965)
	action_buttons.styles.minimum_size_changed.connect(_oa6369965)


	for key in interfaces:
		if key == "chatbox":
			interfaces[key].background.visibility_changed.connect(_ode908bde.bind(key))
		else:
			interfaces[key].visibility_changed.connect(_ode908bde.bind(key))


		if interfaces[key] is Menu:
			interfaces[key].visibility_changed.connect(interfaces[key]._o1a5b85ac)


	interface_ring.slice_selected.connect(toggle)

	InputDeviceManager.pad_connected.connect(_oc1ed09ea)

	_o14343040()


	Utils._o1690df70(self)


	if Modules._o8fc0f70e:

		zoom_in.show()
		zoom_out.show()


		action_buttons.show()


		_o342f5cc5 = _o26f48c57.offset_top
		_oa12f85f1 = _o26f48c57.offset_bottom
		_ob788d159(Modules.GameSettings.chatbox_position)


		hud.panel.item_rect_changed.connect(_o17571a9c, CONNECT_DEFERRED)
		control.resized.connect(_o17571a9c, CONNECT_DEFERRED)


		_o26f48c57.add_to_group(DraggableTracker._oa5cd505d)


		update_joystick_visibility()




	if Modules._o239d60dc:
		sidebar.position.x -= Modules._o9e538697.UI_TOUCH_OFFSET

		top_buttons.position.x -= Modules._o9e538697.UI_TOUCH_OFFSET
		inventory.position.x -= Modules._o9e538697.UI_TOUCH_OFFSET
		abilities.position.x -= Modules._o9e538697.UI_TOUCH_OFFSET
		divinity.position.x -= Modules._o9e538697.UI_TOUCH_OFFSET
		action_buttons.position.x -= Modules._o9e538697.UI_TOUCH_OFFSET
		skills.position.x -= Modules._o9e538697.UI_TOUCH_OFFSET





func _o14343040() -> void :
	UIManager._oda698b77(control)



	UIManager._o140c8b0b(hotbar)

	_o3f8fb631()

	for key in interfaces:
		var screen: Node = interfaces[key]



		if not screen is Menu:
			continue

		screen.focusable = screen.focusable and not key in _o60d47807

		UIManager.register(key, screen)









func _o3f8fb631() -> void :
	for cluster in [sidebar, top_buttons, action_buttons]:
		if not is_instance_valid(cluster):
			continue

		for node in cluster.find_children("*", "Control", true, false):
			var candidate: Control = node as Control

			candidate.focus_mode = Control.FOCUS_NONE
			candidate.add_to_group(UIManager._o3d81a6a8)


func _oaf513951() -> bool:
	return InputDeviceManager._ode4fd6e0() and not Modules.GameSettings.interface_ring_toggle




func _oc1ed09ea(_device_index: int, _pad_name: String) -> void :
	if Modules.GameSettings.pad_prompted_movement_mode:
		return

	if Modules.GameSettings.movement_mode != Modules.MovementMode.Hybrid:
		return

	Modules.GameSettings.pad_prompted_movement_mode = true



	settings.apply_movement_mode(Modules.MovementMode.Free)

	handle_volatile_banner(tr("CONTROLLER_MOVEMENT_SWITCHED"), "#8bd9a0", 8)


func _o6d717382() -> void :
	if _o16a3647d:
		return

	_o16a3647d = true

	await get_tree().create_timer(_o068afbda).timeout

	_o16a3647d = false

	var current_size: Vector2 = DisplayServer.window_get_size()

	if current_size == _o95dfb074:
		return

	_o95dfb074 = current_size


	handle_gui_scale(Modules.GameSettings.gui_scale)


func update_ias_animation(delta: float) -> void :
	if ias_animating:
		ias_tick += delta

		if ias_tick < _ocba17140:
			return

		ias_tick = 0.0
		_oc021c6ff += 1


		if _oc021c6ff >= _oef8fa7c7:
			ias_animating = false
			_oc021c6ff = 0
			ias_timer = 0.0
			_od10f1594(0)
			return

		_od10f1594(_oc021c6ff)
	else:
		ias_timer += delta

		if ias_timer >= _o04832ecb:
			ias_animating = true
			ias_tick = 0.0
			_oc021c6ff = 0


func _od10f1594(frame: int) -> void :
	var x: float = frame * _o340706cc

	_oa0144de8.texture_normal.region.position.x = x
	_oa0144de8.texture_hover.region.position.x = x
	_oa0144de8.texture_pressed.region.position.x = x
	_oa0144de8.texture_disabled.region.position.x = x







func _o1c0ce6a6(key: String) -> void :




	if key == "chatbox":
		chatbox._obca88280(chatbox.background.visible and not chatbox.is_closing)

	toggle(key)



func toggle(key: String) -> void :

	if Modules.DEAD or display_name_prompt.visible:
		update_button(key)
		return



	if key in _o5f212444 and not _o596c5a94():
		handle_banner(tr("TUTORIAL_LOCKED_STORE"), "gold", _o5f6e5454)

		update_button(key)

		return


	if key in _o5aab12e5 and StateHub.colosseum._o86cb2269():
		handle_banner(tr("misc:COLOSSEUM_STORE_CLOSED"), "gold", _o5f6e5454)

		update_button(key)

		return



	if key != "chatbox" and not _o6a810036(key):

		var components: Array[String] = [key, "chatbox"]



		if interfaces[key] is Menu and interfaces[key]._o67871f8a():
			components.append("inventory")


		hide_all(components, true)


	var was_open: bool = interfaces[key].visible


	interfaces[key].toggle()


	if key in _ob62fbd22:
		var suffix: String = "_close" if was_open else "_open"
		AudioController.play_sfx_requested.emit(_ob62fbd22[key] + suffix, Vector2.ZERO)

	update_button(key)


	Cursor.update()






func _o34d06807() -> void :
	for key in _o75e4bf5f:
		if key in interfaces:
			interfaces[key].visibility_changed.connect(update_button.bind(key))


func update_button(key: String) -> void :

	if not key in _o75e4bf5f:
		return


	_o75e4bf5f[key].set_pressed_no_signal(is_open(key))



func _o672a5163(equipments: Array[Dictionary], appearance: Dictionary) -> void :
	inventory._o66bfd648(equipments)





	profile.refresh_from_state()
	action_buttons._o7114e30b(equipments)
	abilities.update(equipments)
	PaperDoll.build(npc_dialogue.player_sprite, equipments, appearance)
	dialogue_choice._odd85af79(equipments, appearance)
	in_app_store._o49a8d4fc(appearance)


func update_zoom_scaling() -> void :


	control.anchor_right = 0.0
	control.anchor_bottom = 0.0
	control.scale = Vector2(zoom_scaling, zoom_scaling)
	control.size = _oda94e27d.size / zoom_scaling
	control.position = Vector2.ZERO

	option_menu.anchor_right = 0.0
	option_menu.anchor_bottom = 0.0
	option_menu.scale = Vector2(zoom_scaling, zoom_scaling)
	option_menu.size = _oda94e27d.size / zoom_scaling
	option_menu.position = Vector2.ZERO



func _o24d39a55() -> void :
	for key in interfaces:

		if not interfaces[key] is Menu:
			continue

		var element: Menu = interfaces[key] as Menu



		if element.container_synchronize and element.visible:
			element._ocdcd0984()



func _obf82ddf4(key: String) -> void :
	var interface: Node = interfaces[key]



	if interface.visible and interface._o67871f8a():

		inventory.fade_in()


		if not inventory.slot_selected.is_connected(interface._ob80d8660):
			inventory.slot_selected.connect(interface._ob80d8660)

		if interface._o30384def and not inventory.deposit_all_requested.is_connected(interface._o5cacb5b5):
			inventory.deposit_all_requested.connect(interface._o5cacb5b5)

		inventory._o7b65b3ba(interface)


		align_inventory_to(_ob8bcde69(interface))
	else:

		if inventory.slot_selected.is_connected(interface._ob80d8660):
			inventory.slot_selected.disconnect(interface._ob80d8660)


		if inventory.deposit_all_requested.is_connected(interface._o5cacb5b5):
			inventory.deposit_all_requested.disconnect(interface._o5cacb5b5)


		var open_interface: Node = null

		for k in interfaces:
			if interfaces[k] is Menu and interfaces[k].visible and interfaces[k]._o67871f8a():
				open_interface = interfaces[k]
				break

		if open_interface == null:
			inventory.clear_context()


			inventory.fade_out()

		else:
			inventory._o7b65b3ba(open_interface)


		align_inventory_to(_ob8bcde69(open_interface))


	refresh_darken_overlay()









func _o1ea6f377(panel: Menu, confirmation: MenuPopup) -> void :

	if confirmation.visible:
		inventory.fade_out()

		return


	if not panel.visible or panel.fading_out:
		return


	inventory.fade_in()






func _ob8bcde69(interface: Node) -> Node:

	if interface == pet_pack and profile.visible:
		return profile

	return interface








func align_inventory_to(interface: Node) -> void :

	inventory.position.y -= _o12371586
	_o12371586 = 0.0
	inventory.position.x -= _od291326c
	_od291326c = 0.0



	inventory._o637bd815 = interface as Menu



	_o2610e3cb(interface)



	inventory.apply_large_scale_override()



	_od291326c = _o31e88d41()
	inventory.position.x += _od291326c

	if interface == null:
		return

	var target_frame: Control = _o9e98b970(interface)

	if target_frame == null:
		return



	if interface is Menu:
		interface.apply_large_scale_override()
		interface._o1a5b85ac()





	var inventory_scale: float = inventory._oba231ad7()
	var target_scale: float = interface._oba231ad7() if interface is Menu else Utils._odd8e7250()

	var inventory_bottom: float = _o134c327c.global_position.y + _o134c327c.size.y * inventory_scale
	var target_bottom: float = target_frame.global_position.y + target_frame.size.y * target_scale


	_o12371586 = (target_bottom - inventory_bottom) / Utils._odd8e7250()

	inventory.position.y += _o12371586







func _o2610e3cb(interface: Node) -> void :
	var fit: float = _o62274437(interface)

	if pair_fitted != null and pair_fitted != interface:
		pair_fitted._o5aa1c99a = 1.0
		pair_fitted.apply_large_scale_override()
		pair_fitted._o1a5b85ac()

	pair_fitted = interface as Menu
	inventory._o5aa1c99a = fit

	if pair_fitted != null:
		pair_fitted._o5aa1c99a = fit



		inventory._o5aa1c99a = minf(fit, pair_fitted._occe7e0a3())
















func _o62274437(interface: Node) -> float:
	if not interface is Menu:
		return 1.0

	var frame: Control = _o9e98b970(interface)

	if frame == null:
		return 1.0





	var reach: float = (interface as Menu).get_footprint().size.x + _o134c327c.size.x
	var drawn: float = inventory.get_base_scale()

	if reach <= 0.0 or drawn <= 0.0:
		return 1.0



	var room: float = _oda94e27d.size.x - Menu._of5c2aa3d - _o868261db() * Utils._odd8e7250()

	return clampf(room / (reach * drawn), _oe76ddd73, 1.0)





func _o868261db() -> float:
	return - (_o134c327c.offset_right + inventory._o32237af8().z)









func _o31e88d41() -> float:
	var scaling: float = Utils._odd8e7250()
	var drawn: float = inventory._oba231ad7()

	if is_equal_approx(drawn, scaling):
		return 0.0

	return - _o868261db() * (scaling - drawn) / scaling









func _o9e98b970(interface: Node) -> Control:
	if interface is Menu:
		return (interface as Menu).get_frame()

	return interface.get_node_or_null("Frame") as Control


func _ode908bde(key: String) -> void :

	if not Modules._o5e6ea8bc:
		Cursor._od2ff3339()


	if not key in interfaces:
		return


	var interface: Control = interfaces[key].background if key == "chatbox" else interfaces[key]



	if interface.visible and not open_interfaces.has(key):
		open_interfaces.append(key)
	elif not interface.visible:
		open_interfaces.erase(key)


	if not interface.visible and open_over_panels.has(key):
		return_focus_to_summoner(key)





	refresh_darken_overlay()



	_o816e5ccd()



	_oaa191273()




	get_tree().call_group(Tooltip._o0d831259, "dismiss")


	if key == "inventory" and Modules.GameSettings.shift_camera_inventory:
		if interface.visible:
			offset_camera.emit(Vector2(60, 0))
		else:
			offset_camera.emit(Vector2(0, 0))



	if key in _o0a8a2f69:
		return

	var opcode = Opcodes.Interface.Open if interface.visible else Opcodes.Interface.Close


	Network.send(Packets.Interface, opcode, {
		"key_string" = key
	})






func refresh_darken_overlay() -> void :
	if darken_overlay == null:
		return

	darken_overlay.visible = _o155f524d()
	darken_overlay.set_strength(_o9b88f149())

	_o748fd18e()




func _o46f5fd55(held: bool) -> void :
	black_backdrop = held

	refresh_darken_overlay()





func _o748fd18e() -> void :
	var cover: Menu = _ob1983e7f()
	var above: Node = _o380da4d6
	var overlay_layer: int = _o2ed7ab54


	if cover != null:
		above = cover
		overlay_layer = cover.z_index

	darken_overlay.z_index = overlay_layer


	var index: int = above.get_index() - (1 if darken_overlay.get_index() < above.get_index() else 0)



	if darken_overlay.get_index() == index:
		return

	control.move_child(darken_overlay, index)




func _ob1983e7f() -> Menu:
	for key in open_over_panels:

		if is_open(key) and is_open(str(open_over_panels[key].get("summoner", ""))):
			return interfaces[key] as Menu

	return null











func _o934694ba(event: InputEvent) -> void :


	if hud_customizer != null and hud_customizer.visible:
		return

	if not event is InputEventMouseButton:
		return

	var click: InputEventMouseButton = event as InputEventMouseButton

	if not click.pressed or click.button_index != MOUSE_BUTTON_LEFT:
		return


	if _ob1983e7f() != null:
		close_open_over_panels()

		return

	for key in interfaces:
		if key in _o8b9ca8e1:
			continue

		var iface: Node = interfaces[key]

		if not (iface is Menu) or not (iface as Menu).darken_background or not iface.visible:
			continue


		if not (iface as Menu).closes_on_dim_click:
			continue

		hide_interface(key)






func _o155f524d() -> bool:



	if hud_customizer != null and hud_customizer.visible:
		return true


	if black_backdrop:
		return true

	for k in interfaces:
		if _o20ed7a80(k):
			return true

	return false



func _o9b88f149() -> float:

	if black_backdrop:
		return 1.0

	var strength: float = DarkenOverlay._o10857d65

	for k in interfaces:
		if _o20ed7a80(k):
			strength = maxf(strength, (interfaces[k] as Menu).dim_strength)

	return strength




func _o20ed7a80(key: String) -> bool:
	if key in _o8b9ca8e1:
		return false

	var iface: Menu = interfaces[key] as Menu

	return iface != null and iface.darken_background and iface.visible





func _o816e5ccd() -> void :
	joystick_hidden_by_interface = _ocb305bef()
	update_joystick_visibility()







func _ocb305bef() -> bool:
	for k in interfaces:
		var iface: Node = interfaces[k]

		if not (iface is Menu):
			continue

		var menu: Menu = iface as Menu

		if menu.visible and menu.hide_joystick:
			return true

	return false










func is_lesson_covered(target: Control, world: bool) -> bool:
	var own: String = _o91e8ab6a(target)

	for key in open_interfaces:

		if not _o622a7934(key) or key == own or _o1645302d(key, own):
			continue


		if world or _o20ed7a80(key) or (interfaces[key] as Menu).hide_joystick:
			return true

	return false



func is_play_covered() -> bool:
	return is_lesson_covered(null, false)




func _o622a7934(key: String) -> bool:
	return interfaces.has(key) and interfaces[key] is Menu and not key in _o60d47807 and not key in _o0a8a2f69





func _o1645302d(key: String, other: String) -> bool:
	return (key == "inventory" and other in _o517d93ef) or (other == "inventory" and key in _o517d93ef)




func _o91e8ab6a(control: Control) -> String:

	if control == null:
		return ""

	for key in interfaces:
		var panel: Node = interfaces[key]


		if panel == control or (panel as Node).is_ancestor_of(control):
			return key

	return ""











func _oaa191273() -> void :
	action_buttons._o05d0466e(_ocb305bef() or _o155f524d())



func hide_interface(key: String) -> void :
	if not _o9ecae00f(key):
		return

	if key == "chatbox":
		if chatbox.chat_log.visible or chatbox._o93ec8a81.visible:
			chatbox.hide_with_timer()
	else:
		interfaces[key].close()

	update_button(key)



func _o9ecae00f(key: String) -> bool:
	if key == "chatbox":
		return interfaces[key]._o13062d8d()

	return interfaces[key].visible


func hide_interfaces() -> bool:
	var closed = false

	for key in interfaces:
		if interfaces[key]._oddf89fbf():
			continue

		if _o9ecae00f(key):
			hide_interface(key)
			closed = true

	return closed



func hide_all(ignores: Array = ["chatbox", "debugging", "hover_info"], force: bool = false) -> void :

	if Modules.DEAD:
		return


	if not force:
		if not Modules.GameSettings.auto_hide_inventory:
			ignores.append("inventory")

		if not Modules.GameSettings.auto_hide_spells:
			ignores.append("abilities")

		if not Modules.GameSettings.auto_hide_divinity:
			ignores.append("divinity")

	for key in interfaces:

		if interfaces[key]._oddf89fbf():
			continue


		if ignores.has(key):
			continue

		hide_interface(key)


func is_open(key: String) -> bool:
	if key == "chatbox":
		return chatbox.background.visible
	else:
		if not key in interfaces:
			return false

		return interfaces[key].visible


func _occcf7c12() -> bool:
	for key in interfaces:
		var menu: Menu = interfaces[key] as Menu

		if menu != null and menu._occcf7c12():
			return true

	return false




func _obf97d10e(info: Dictionary) -> void :
	held_prompt = info





func _o38e88403(holder: Menu) -> void :
	if not holder.visible:
		if not held_prompt.is_empty():
			release_held_prompt_later()

		return

	if prompt.visible and not prompt.shown.is_empty():
		held_prompt = prompt.shown

		prompt.hide()


func release_held_prompt_later() -> void :
	await get_tree().create_timer(_oed3d65ce).timeout

	_o81fec636()


func _o81fec636() -> void :
	if held_prompt.is_empty() or _occcf7c12() or not is_inside_tree():
		return

	var info: Dictionary = held_prompt

	held_prompt = {}

	StateHub._o9c88c5d7(info)



func _o8521b0e5() -> bool:

	if chatbox._o6b4946ea():
		return true


	if InputDeviceManager._o3b483040():
		return true


	if open_interfaces.size() == 0:
		return false


	for key in open_interfaces:
		if interfaces[key]._of9676708():
			return true

	return false



func _ob6d9c446() -> bool:
	for key in open_interfaces:

		if key == "chatbox":
			continue


		if interfaces[key]._of9676708():
			return true

	return false


func _ofaa6a5a4() -> bool:

	if open_interfaces.size() == 0:
		return false


	for key in open_interfaces:
		if interfaces[key]._odf32f58d():
			return true

	return false



func _o9ca3c693() -> bool:

	if not InputDeviceManager._ode4fd6e0() and ControlPicker._o09834644(get_viewport().gui_get_hovered_control()):
		return true


	if open_interfaces.size() == 0:
		return false




	for key in open_interfaces:
		if interfaces[key]._oaf76981e():
			return true

	return false


func _of7242090() -> bool:

	if open_interfaces.size() == 0:
		return false


	for key in open_interfaces:
		if interfaces[key]._o3bad6ae1():
			return true

	return false




func _oc7ea6d94() -> bool:



	if get_viewport().gui_get_focus_owner() is LineEdit:
		return true

	for key in _ofc641871:
		if key in interfaces and interfaces[key].visible:
			return true


	return inventory._o401624f0() or inventory.input_menu.visible



func _o523024be() -> void :
	if open_interfaces.size() == 0:
		return


	for key in open_interfaces:
		if interfaces[key]._oc07dff3b():
			interfaces[key].close()



func _odeb06c4e() -> void :
	if Modules.GameSettings.auto_hide_inventory and _o9ecae00f("inventory"):
		interfaces["inventory"].close()

	if Modules.GameSettings.auto_hide_spells and _o9ecae00f("abilities"):
		interfaces["abilities"].close()

	if Modules.GameSettings.auto_hide_divinity and _o9ecae00f("divinity"):
		interfaces["divinity"].close()



func _od50a7dd2(container_type: Modules.ContainerType) -> ContainerNode:
	if container_type == Modules.ContainerType.Bank:
		return bank

	if container_type == Modules.ContainerType.Decoration:
		return decoration_storage

	if container_type == Modules.ContainerType.BoatHold:
		return boat_hold

	if container_type == Modules.ContainerType.PetPack:
		return pet_pack

	return inventory



func _o15869abc(skill: Modules.Skills) -> int:
	if skill == Modules.Skills.Magic and Utils._o821b3e4e():
		return _ofc06c341(Modules.Skills.Crafting)

	return _ofc06c341(skill)


func _ofc06c341(skill: Modules.Skills) -> int:

	if skill == Modules.Skills.Chiseling:
		skill = Modules.Skills.Crafting
	elif skill == Modules.Skills.Smelting:
		skill = Modules.Skills.Smithing
	elif skill == Modules.Skills.Milling:
		skill = Modules.Skills.Fletching

	var skill_child: SkillElement = skills.container.get_node(Modules._occbfc01c[skill]) as SkillElement


	if not skill_child:
		return 1

	return skill_child.level


func _o1083f69a(key: String) -> bool:
	return key in interfaces




func _o9ae183e4() -> bool:

	if Input.is_action_just_pressed("fullscreen"):
		settings.handle_fullscreen_toggled( not Modules.GameSettings.fullscreen)
		return true


	if _o17c9c55d():
		return true



	if Input.is_action_just_pressed("close") and not settings.is_rebinding() and not hotbar_chords.is_active():






		if DropdownElement._ob6e169ca() or MenuPopup._ob6e169ca() or chatbox._o6b4946ea():
			return true


		if housing_hud._o940e832c():
			return true

		if inventory.action_menu.visible:
			inventory._o936512f9()
			return true



		if InputDeviceManager._ode4fd6e0() and option_menu.visible:
			option_menu.close()
			return true


		if ItemCarry.is_active():
			ItemCarry.cancel()
			return true





		if Modules._o5e6ea8bc and housing_hud._o78472bcf():
			return true



		if InputDeviceManager._ode4fd6e0() and not Cursor.armed_ability.is_empty():
			Cursor._oea6bfba3()
			return true

		if UIManager._o7e35155a():
			var panel: Menu = UIManager._ocbc7a7da(UIManager.focus_session_key)

			if not is_instance_valid(panel):
				return true


			if panel._o18ba81da():
				return true

			panel.close()
			return true




		if npc_dialogue.visible:
			npc_dialogue.close()
			return true


		if dialogue_choice.visible:
			dialogue_choice.close()
			return true


		if close_open_over_panels():
			return true

		if hide_interfaces():
			return true
		elif Modules.GameSettings.esc_opens_settings:
			toggle("settings")
			return true







	if (npc_dialogue.visible or dialogue_choice.visible) and not UIManager._o7e35155a():
		if Input.is_action_just_pressed("ui_accept"):
			if npc_dialogue.is_settled():
				npc_dialogue.handle_dialogue_click()
			elif dialogue_choice.is_settled():
				dialogue_choice.handle_continue_pressed()
			return true


	if Input.is_action_just_pressed("chat") and not _oc7ea6d94() and not UIManager._o7e35155a():
		toggle("chatbox")
		return true



	if Input.is_action_just_pressed("reset_ui"):
		for key in interfaces:
			if interfaces[key] is DraggableTracker:
				interfaces[key]._o5870c17d()

		return true





	if Input.is_action_just_pressed("interface_ring") and not on_screen_keyboard.visible:


		if interface_ring.visible and not _oaf513951():
			interface_ring.commit()
		else:
			interface_ring.open()

		return true

	if _oaf513951() and Input.is_action_just_released("interface_ring") and interface_ring.visible:
		interface_ring.commit()
		return true


	if UIManager._o7e35155a():
		return false



	if InputDeviceManager._o3b483040():
		return false



	if Modules._o5e6ea8bc and Input.is_key_pressed(KEY_CTRL):
		return false


	if Input.is_action_just_pressed("guilds"):

		if guilds.visible and not guilds._od893445b():
			toggle("guilds")
			return true

		elif not _o8521b0e5():
			toggle("guilds")
			return true

	if not _o8521b0e5():


		if lesson_runner._o444254dc(Input.is_action_just_pressed("map")):
			toggle("world_map")
			return true


		if Input.is_action_just_pressed("inventory"):
			toggle("inventory")
			return true


		if Input.is_action_just_pressed("profile"):
			toggle("profile")
			return true


		if Input.is_action_just_pressed("quests"):
			toggle("quests")
			return true


		if Input.is_action_just_pressed("divinity"):
			toggle("divinity")
			return true


		if Input.is_action_just_pressed("sprint"):
			athletics.handle_bar_pressed()
			return true


		if Input.is_action_just_pressed("quick_divinity"):
			divinity._of8d9f4a4()
			return true


		if Input.is_action_just_pressed("skills"):
			toggle("skills")
			return true



		if Input.is_action_just_pressed("equipment_screen"):
			open_profile(Enums.ProfilePage.Equipment)
			return true


		if Input.is_action_just_pressed("pets") and not Modules._o5e6ea8bc:
			open_profile(Enums.ProfilePage.Pets)
			return true


		if Input.is_action_just_pressed("friends"):
			open_social(Social.Section.FRIENDS)
			return true


		if Input.is_action_just_pressed("party"):
			open_social(Social.Section.PARTY)
			return true


		if Input.is_action_just_pressed("magic"):
			toggle("abilities")
			return true


		if Input.is_action_just_pressed("leaderboards"):
			open_collection_log(CollectionLog.Section.LEADERBOARDS)
			return true


		if Input.is_action_just_pressed("settings"):
			toggle("settings")
			return true


		if Input.is_action_just_pressed("collection_log"):
			open_collection_log(CollectionLog.Section.COLLECTION)
			return true


		if Input.is_action_just_pressed("deselect_spell"):
			abilities.handle_selected_spell_pressed()
			return true


	if Input.is_action_just_pressed("heal") and not _ofaa6a5a4():
		inventory._o764174c4()


		if not inventory.visible:
			inventory.close()

		return true


	if not _o8521b0e5() and not _ofaa6a5a4():
		if Input.is_action_just_pressed("attack_last"):
			handle_attack_last_pressed()
			return true

		if Input.is_action_just_pressed("mount"):
			handle_mount_pressed()
			return true

	if Input.is_key_pressed(KEY_ALT) and Modules.ADMIN:
		return false

	if _of7242090() or _ofaa6a5a4():
		return false


	for index in _o00f84524:
		if Input.is_action_just_pressed(str(index + 1)):
			hotbar._off4c60ea(index)
			return true

	return false








func _o17c9c55d() -> bool:
	var chorded: bool = false

	if UIManager._o7e35155a() or _of7242090() or _ofaa6a5a4():
		hotbar_chords.reset()
	else:
		chorded = hotbar_chords.process(hotbar)

	hotbar._o19f6756c(hotbar_chords._o64193bf0())
	hotbar._oefddebfe(hotbar_chords._o9045160e())

	return chorded


func handle_skill_info(type: Modules.Skills) -> void :
	skill_guide.display(type)

	skills.close()



func handle_friend_pressed(username: String) -> void :
	var element: FriendElement = social._o49a2be7f(username)

	_o23762677(element._o9a0d7d08() if element else Utils._o8a5fe642(username))






func _o23762677(display_name: String) -> void :
	chatbox.display()

	chatbox.input.text = "/pm *" + display_name + "* "


	chatbox.input.caret_column = chatbox.input.text.length()



func _o84430cb7() -> void :

	if health_gradient_tween != null:
		health_gradient_tween.kill()


	_o4c926ac9()

	var threshold: float = Modules.GameSettings.low_health_threshold / 100.0


	if bars._odd73d2c1 > threshold:

		if health_gradient.visible:
			health_gradient_tween = create_tween()
			health_gradient_tween.tween_property(health_gradient, "modulate", Color(1, 1, 1, 0), 0.5)
			health_gradient_tween.tween_callback(_oe5ebc2e6)

		return


	var opacity: float = 1.0 - (bars._odd73d2c1 / threshold) if threshold > 0 else 1.0


	if not health_gradient.visible:
		health_gradient.show()
		health_gradient.modulate = Color(1, 1, 1, 0)

	health_gradient_tween = create_tween()
	health_gradient_tween.tween_property(health_gradient, "modulate", Color(1, 1, 1, opacity), 0.5)
	health_gradient_tween.tween_callback(_oe5ebc2e6)



func _oe5ebc2e6() -> void :

	if bars._odd73d2c1 > Modules.GameSettings.low_health_threshold / 100.0:
		health_gradient.hide()


	health_gradient_tween.kill()


func _o4c926ac9() -> void :

	if not Modules.GameSettings.low_health_warning:
		was_below_threshold = false
		get_parent().audio._o7d34cd38()
		return


	var threshold: float = Modules.GameSettings.low_health_threshold / 100.0

	var is_below_threshold: bool = bars._odd73d2c1 <= threshold and bars._odd73d2c1 > 0


	if is_below_threshold:
		if Modules.GameSettings.low_health_warning_repeat:

			get_parent().audio._oecfd9860()
		else:

			get_parent().audio._o7d34cd38()


			if not was_below_threshold:
				get_parent().audio._of9cc5707()
	else:

		get_parent().audio._o7d34cd38()


	if is_below_threshold and not was_below_threshold:
		InputDeviceManager._o5108e181(0.8, 0.3, 0.6)


	was_below_threshold = is_below_threshold





func update_joystick_visibility() -> void :
	if not Modules._o8fc0f70e:
		return

	_o26f48c57.visible = Modules.GameSettings.virtual_joystick and not joystick_hidden_by_interface




func _o37be365b(_status: bool) -> void :
	update_joystick_visibility()





func _o1bb40a55() -> void :
	apply_chatbox_position(Modules.GameSettings.chatbox_position)

	_o726562a5()
	_oaa5645e1()
	_oa6369965()
	_o17571a9c()








func apply_chatbox_position(index: int) -> void :
	if hud_customizer._ob81f3e7c("chatbox"):
		return

	chatbox.apply_chatbox_position(index)





func _ob788d159(index: int) -> void :
	if not Modules._o8fc0f70e:
		return

	_o8b6c3548 = _oe754d296 if index == 1 else 0.0

	_o17571a9c()




func _o17571a9c() -> void :
	if not Modules._o8fc0f70e:
		return


	if hud_customizer._ob81f3e7c("joystick"):

		if not hud_customizer.visible:
			hud_customizer._o67ccc065()

		return

	var lift: float = _o8b6c3548
	var height: float = _oa12f85f1 - _o342f5cc5
	var stick: Rect2 = Rect2(_o26f48c57.offset_left, control.size.y + _o342f5cc5 - lift, 
		_o26f48c57.offset_right - _o26f48c57.offset_left, height)
	var to_control: Transform2D = control.get_global_transform().affine_inverse()
	var frame: Rect2 = to_control * hud.frame.get_global_rect()


	frame.position -= to_control.basis_xform(hud.get_global_transform().basis_xform(hud.get_hud_slide()))


	if hud.frame.is_visible_in_tree() and frame.intersects(stick):
		lift += stick.end.y - frame.position.y + _o988f997d



	_o26f48c57.position.y = control.size.y + _o342f5cc5 - lift








func _o43ec4a0f() -> void :
	var baseline: Control = get_node_or_null(SIDEBAR_BASELINE_FRAME)

	if not baseline:
		return

	_o7350cbdd = - baseline.offset_bottom

	for path in _o4f54eb94:
		var frame: Control = get_node_or_null(path)

		if frame:
			sidebar_frame_offsets[path] = {
				"vertical": Vector2(frame.offset_top, frame.offset_bottom), 
				"horizontal": Vector2(frame.offset_left, frame.offset_right)
			}










func _ob7e89464() -> float:
	var span: Vector2 = hud._oe813d402(hud._oca6aab00())
	var centre: float = control.size.x * 0.5
	var half: float = hud._o6215ef76() * 0.5
	var buttons_edge: float = control.size.x - action_buttons._o783aa5fc(span)

	var overlap: float = centre + half + _o6f2172df - buttons_edge

	return clampf(overlap, 0.0, maxf(centre - half - _o6f2172df, 0.0))


func _oaa5645e1() -> void :

	if hud_customizer._ob81f3e7c("hotbar"):
		return

	hud._of3be4088(_ob7e89464())






func _oa6369965() -> void :

	if not action_buttons._od8273a58():
		return


	if hud_customizer._ob81f3e7c("attack_styles"):
		return

	action_buttons._ob84980bc(top_buttons, control.get_global_rect())
















func _o726562a5() -> void :


	var lift: float = roundf(sidebar._o758d8dfb())
	var spread: float = roundf(sidebar._od0a59ca5() + sidebar._oe8b7b0dc())
	var drop: float = roundf(sidebar._o2eb14cfc(_o7350cbdd))




	var span: Vector2 = sidebar._o27192f6b()
	var mirrored: bool = control.size.x + (span.x + span.y) * 0.5 < control.size.x * 0.5



	var column_drawn_left: bool = mirrored != control.is_layout_rtl()
	var right_edge_shift: float = _o139d5b8a(spread, column_drawn_left)

	for path in sidebar_frame_offsets:
		var frame: Control = get_node_or_null(path)

		if not frame:
			continue

		var authored: Dictionary = sidebar_frame_offsets[path]


		if path in _oc5f1f207:
			var right_edge_lift: float = 0.0 if column_drawn_left else lift

			frame.offset_top = authored.vertical.x - right_edge_lift + drop
			frame.offset_bottom = authored.vertical.y - right_edge_lift + drop
			frame.offset_left = authored.horizontal.x + right_edge_shift
			frame.offset_right = authored.horizontal.y + right_edge_shift

			continue

		frame.offset_top = authored.vertical.x - lift + drop
		frame.offset_bottom = authored.vertical.y - lift + drop

		if not mirrored:
			frame.offset_left = authored.horizontal.x - spread
			frame.offset_right = authored.horizontal.y - spread

			continue

		var width: float = authored.horizontal.y - authored.horizontal.x

		frame.offset_left = _o197658e1(path, span)
		frame.offset_right = frame.offset_left + width



	if _o134c327c != null and inventory.active_context != null:
		align_inventory_to(_ob8bcde69(inventory.active_context))














func _o139d5b8a(spread: float, column_drawn_left: bool) -> float:
	var authored_right: float = sidebar_frame_offsets[SIDEBAR_BASELINE_FRAME].horizontal.y

	if column_drawn_left:
		return roundf(sidebar._of8dc0781()) - authored_right

	if not control.is_layout_rtl():
		return - spread


	var to_layer: Transform2D = control.get_global_transform_with_canvas().affine_inverse()
	var drawn_left: float = (to_layer * sidebar.container.get_global_transform_with_canvas()).origin.x
	var resting_left: float = drawn_left - sidebar.get_hud_slide().x - control.size.x


	var scene_gap: float = authored_right - (sidebar._of8dc0781() - sidebar._o15053817())

	return roundf(resting_left) + scene_gap - authored_right






func _o197658e1(path: String, span: Vector2) -> float:
	var authored: Vector2 = sidebar_frame_offsets[path].horizontal


	if path in _o53a7f8ae and _o53a7f8ae[path] in sidebar_frame_offsets:
		var panel: String = _o53a7f8ae[path]
		var panel_right: float = sidebar_frame_offsets[panel].horizontal.y
		var left: float = _o197658e1(panel, span) + panel_right - authored.y


		return clampf(left, - control.size.x, authored.x - authored.y)



	return span.y + sidebar._o15053817() + authored.y




func _o9777318d() -> bool:
	if is_instance_valid(joystick) and joystick.has_method("get_analog_value"):
		return true

	if not joystick_warning_reported:
		joystick_warning_reported = true
		push_warning("Virtual joystick node or script missing; analog joystick input is disabled.")

	return false




func _o3160c16a() -> Vector2:
	if not _o9777318d():
		return Vector2.ZERO

	return joystick.call("get_analog_value")



func _obf1dc0e8() -> bool:
	return _o9777318d() and joystick.call("is_active")



func _o4bb0d4b6() -> int:
	if not _o9777318d():
		return -1

	return joystick.call("get_active_touch_index")






func _oa1cf4922(position: Vector2) -> bool:
	if not _o9777318d():
		return false

	return joystick.call("is_in_deadzone", position)






func _of093bd8a(key: String) -> void :
	if key.begins_with(_o7a2e7a42):
		equip_requested.emit(Array(key.substr(_o7a2e7a42.length()).split(",", false)))

		return


	if not LessonTargets.targets.has(key):
		return Log.error("No flashable control named \"%s\"." % key, "GUI")

	var flashable: Control = LessonTargets._o2b136e48(key)

	if flashable == null:
		return Log.error("Flashable control \"%s\" is not on screen." % key, "GUI")

	ControlFlash.apply(flashable)







func _o4036abd1(key: String, slot: int) -> void :

	if slot < 0 or slot >= hotbar.grid.get_child_count():
		ability_workbench._o2042e67b(key)

		return

	var element: Control = hotbar.grid.get_child(slot) as Control


	if not element.is_visible_in_tree():
		hotbar._ob74eacbd(slot)

		return

	var flight: GrantFlight = _o97837248.instantiate() as GrantFlight
	var player: Node2D = get_parent().player as Node2D

	add_child(flight)

	flight.landed.connect(hotbar._ob74eacbd.bind(slot))
	flight._ofd1f7387(Resources._o4dc705bd(key) as Texture2D, _o4498f5f2(player), element)



func _o6cbac384() -> void :
	lesson_runner = LessonRunner.new()

	control.add_child(lesson_runner)

	lesson_runner.initialize(self, StateHub.lessons)


	LessonTargets.register("joystick", _o26f48c57)
	LessonTargets.register("boat:sail" + LessonRunner._o0d6c9b87, _o26f48c57)


	LessonTargets._o7ff80223(_o26f48c57)


	LessonTargets._o7ff80223(top_buttons)

	housing_hud.guide_button.pressed.connect(lesson_runner.replay.bind([LessonTriggers._o39f6fba7]))

	_o24d08144 = _odff87db4.instantiate() as Button
	_o24d08144.visible = false

	control.add_child(_o24d08144)

	_o24d08144.pressed.connect(lesson_runner.replay.bind(_o9ff5538a))

	StateHub.vehicle.changed.connect(_o56255a34)


	StateHub.lessons.changed.connect(_o56255a34)
	hud_customizer.mode_changed.connect(_o56255a34.unbind(1))
	control.resized.connect(_o56255a34)






func _o56255a34() -> void :
	var taught: bool = StateHub.lessons.listed and StateHub.lessons._obc2be6f8(LessonTriggers._o95dc7101)

	_o24d08144.visible = StateHub.vehicle.boarded != "" and not taught


	if not _o24d08144.visible:
		return

	var cluster: Control = action_buttons._o963235c3 if InputGlyphs._oe3f89ae6() else action_buttons.desktop
	var rect: Rect2 = control.get_global_transform().affine_inverse() * cluster.get_global_rect()
	var corner: Vector2 = Vector2(rect.end.x - _o24d08144.size.x, rect.position.y - _o24d08144.size.y - _o6e712ad0)


	_o24d08144.position = corner.clamp(Vector2.ZERO, control.size - _o24d08144.size)




func _o4498f5f2(node: Node2D) -> Vector2:
	return get_final_transform().affine_inverse() * node.get_global_transform_with_canvas().origin





func _oedd4ba6a(key: String) -> Control:
	var slot: int = InputGlyphs._of5273fdc(key)


	if slot >= 0:
		return LessonTargets._o2b136e48("hotbar:%d" % (slot + 1))


	if key == InputGlyphs._ofedab5c3:
		return _o26f48c57 if InputGlyphs._oe3f89ae6() else null

	return LessonTargets._o2b136e48(_oef9ac2fc.get(key, key))





func _o596c5a94() -> bool:
	var tutorial: QuestElement = quests._o7e45072e(QuestTracker._ofbd13ea4)

	return tutorial != null and tutorial.is_finished()






func handle_gui_scale(value: int) -> void :
	gui_scale_value = value

	if _o29eb2d14:
		gui_scale_queued = true

		return

	_o29eb2d14 = true

	_o7b597173()


func _o7b597173() -> void :
	zoom_scaling = Utils._odd8e7250(gui_scale_value)




	get_tree().process_frame.connect(_oa25b1a24, CONNECT_ONE_SHOT)


func _oa25b1a24() -> void :
	update_zoom_scaling()


	_o726562a5()
	_oaa5645e1()
	_oa6369965()




	inventory._o637bd815 = inventory.active_context as Menu

	for key in interfaces:
		if interfaces[key] is Menu:
			interfaces[key].apply_large_scale_override()


	for key in interfaces:
		if interfaces[key] is Menu:
			interfaces[key]._oac2689fe()



	align_inventory_to(inventory.active_context)



	hud_customizer._oa59e7bc6()


	_obcd39c68()


	if gui_scale_queued:
		gui_scale_queued = false

		_o7b597173()

		return

	_o29eb2d14 = false





func _ofb07f39c(value: int) -> void :
	Utils.apply_font_size(value)

	inventory._o51ebb4f5()
	bank._o51ebb4f5()


func _o88621df5(status: bool) -> void :
	hud.visible = not status
	sidebar.visible = not status
	action_buttons.visible = not status
	_o0ee21cc6.visible = not status


func _oe4af4ba5(type: Modules.Skills, level: int) -> void :

	if type == Modules.Skills.Magic:
		abilities._o212e217b(level)


func _o561beeec(_type: Modules.ContainerType, _key: String) -> void :
	if abilities.visible:
		abilities.update_spells_state()

	housing_hud._ob3522d49(inventory)




func _od6b454d1(filled_slots: int) -> void :
	inventory_space_known = true

	inventory_space.text = str(filled_slots)

	var total_slots: int = Modules._o9e538697.INVENTORY_SIZE

	if filled_slots == total_slots:
		inventory_space.add_theme_color_override("font_color", Color.RED)
	elif filled_slots > floor(total_slots / 2):
		inventory_space.add_theme_color_override("font_color", Color.YELLOW)
	else:
		inventory_space.add_theme_color_override("font_color", Color.WHITE)

	_oe9387003()


func _of709ac1c() -> void :
	login_complete = true

	_oe9387003()




func _oe9387003() -> void :
	inventory_space.visible = inventory_space_known and login_complete


func _ode8cd756() -> void :
	if chatbox.background.visible:
		chatbox.hide_with_timer()
	else:
		toggle("chatbox")



func _o4f4120e5(type: int) -> void :
	if skill_tracker._of8f2dc99(type):
		skill_tracker.unpin_skill(type)
		skills._o0a2412f8(false)

		return

	if not skill_tracker._od1b1184f(type):



		skills.show_notification(tr("SKILL_TRACKER_FULL"), "crimson")

		return

	skills._o0a2412f8(true)


func _oa1b6cb81(type: int) -> void :
	skills._o0a2412f8(skill_tracker._of8f2dc99(type))



func _o6552f260(key: String) -> void :
	hide_all([])

	world_map.open()
	world_map.focus_marker(Quests.get_quest_marker_key(key, 0))





func show_map_marker(key: String) -> void :
	hide_all([])

	world_map.open()
	world_map._ob4b4c17a(key)


func _o8b7e2f54(key: String) -> void :
	hide_all([])

	quests._o23f6bf13(key)






func _o2a7ed36a(section: int) -> void :

	if quests.visible and quests.selected_section != section:
		quests.select_section(section)

		return

	quests.select_section(section)

	toggle("quests")




func open_social(section: int) -> void :
	if social.visible and social.selected_section != section:
		social.select_section(section)

		return

	social.select_section(section)

	toggle("social")





func open_profile(page: int) -> void :

	if profile.visible and profile._o9370fe2b != page:
		profile.select_page(page)

		return

	profile.select_page(page)

	toggle("profile")






func open_pets(id: int = PetHandler._o45c397c3) -> void :
	profile._o6724214b(id)

	_o2858c3c9("profile", "")





func _o96b5375f(view: int) -> void :
	open_pets()

	profile.pets_page._oc33320fb(view)












func view_profile(target: String, summoner: String = "", page: int = Profile._o7df43ec2) -> void :

	if target.is_empty():
		return

	var asker: Control = _o28c84548(summoner)



	if _oef7c1f77(target):
		profile.show_own_card()


		if page != Profile._o7df43ec2:
			profile.select_page(page)

		_o2858c3c9("profile", summoner, asker)

		return

	_o7545a011(target, summoner, asker)


	profile._o8c2aadb2 = page if page != Profile._o7df43ec2 else Enums.ProfilePage.Overview

	profile._o492fae69(target)








func _o7545a011(target: String, summoner: String = "", asker: Control = null) -> void :
	profile_request = {"summoner": summoner, "return_focus": asker}


	if Modules.DEAD or display_name_prompt.visible:
		return


	profile.show_loading("" if Utils._oc51bb254(target) else target)

	_o2858c3c9("profile", summoner, asker)



func _o94f13de1() -> void :

	if profile_request.is_empty():
		return

	profile_request = {"abandoned": true}




func _oef7c1f77(target: String) -> bool:

	return target == Modules.USERNAME\
	or ( not Modules.DISPLAY_NAME.is_empty() and target.to_lower() == Modules.DISPLAY_NAME.to_lower())






func _o28c84548(summoner: String) -> Control:
	var focus_owner: Control = get_viewport().gui_get_focus_owner()


	if focus_owner == null or not summoner in interfaces or not interfaces[summoner].is_ancestor_of(focus_owner):
		return null

	return focus_owner














func _o2858c3c9(key: String, summoner: String, return_focus: Control = null) -> void :

	if Modules.DEAD or display_name_prompt.visible:
		return

	var interface: Menu = interfaces[key] as Menu
	var was_open: bool = interface.visible and not interface.fading_out
	var covers: bool = summoner != key and summoner in interfaces and is_open(summoner)


	if was_open and not open_over_panels.has(key):
		covers = false


	if covers:
		open_over_panels[key] = {
			"summoner": summoner, 
			"return_focus": return_focus if return_focus != null else _o28c84548(summoner)
		}
	else:
		open_over_panels.erase(key)


	interface._ofd51a3c2 = covers

	interface.open()


	refresh_darken_overlay()


	if key in _ob62fbd22 and not was_open:
		AudioController.play_sfx_requested.emit(_ob62fbd22[key] + "_open", Vector2.ZERO)

	update_button(key)

	Cursor.update()




func _o6a810036(key: String) -> bool:
	return open_over_panels.has(key) and is_open(key)



func _of2d4a2f2() -> void :
	var request: Dictionary = profile_request
	var asker: Variant = request.get("return_focus")

	profile_request = {}


	_o2858c3c9("profile", str(request.get("summoner", "")), asker if is_instance_valid(asker) else null)






func _o24b6273e(info: Dictionary) -> void :
	var reason: int = int(info.get("reason", Enums.ProfileRefusal.None))


	if reason == Enums.ProfileRefusal.None and info.get("own", false) and profile._o55885839(info):
		return


	if profile_request.get("abandoned", false):
		profile_request = {}

		return


	if reason != Enums.ProfileRefusal.None:
		handle_profile_refused(reason)

		return


	if info.get("own", false):

		if profile_request.is_empty():
			return

		profile._od94d9015(info)

		_of2d4a2f2()

		return


	profile._occac88a3(info)






func handle_profile_refused(reason: int) -> void :
	var summoner: String = str(profile_request.get("summoner", ""))
	var host: Menu = interfaces.get(summoner) as Menu
	var message: String = tr(_o94ea08fd.get(reason, _o94ea08fd[Enums.ProfileRefusal.NotFound]))

	profile_request = {}


	if profile._od440e6e4:
		profile._ofceaf949(message)

		return


	if host != null and is_open(summoner) and host.notification_popup != null:
		host.show_notification(message)

		return

	chatbox._o469bd163({
		"source": "SERVER", 
		"message": message, 
		"colour": PROFILE_REFUSAL_CHAT_COLOUR, 
		"chat_type": Modules.ChatType.Game, 
		"target": ""
	})






func _od532e393(info: Dictionary) -> void :
	handle_banner(profile._occfabd7e(info), _o362cea8e, _o239bd3af)

	profile._offaca9fd(info)


func _o370ddc33() -> void :
	profile_unread.visible = StateHub.profile._od1cac6e7





func return_focus_to_summoner(key: String) -> void :
	var entry: Dictionary = open_over_panels.get(key, {})
	var summoner: String = str(entry.get("summoner", ""))
	var asker: Variant = entry.get("return_focus")

	open_over_panels.erase(key)

	(interfaces[key] as Menu)._ofd51a3c2 = false



	if not InputDeviceManager._ode4fd6e0() or not is_open(summoner) or not is_instance_valid(asker):
		return

	var covered: Control = interfaces[summoner]


	if covered is Menu and covered.focusable:
		covered._o6ab7cacd = asker

		return



	_o0a1e95e9.call_deferred(asker)




func _o0a1e95e9(returned_control: Variant) -> void :

	if not is_instance_valid(returned_control) or not UIManager._o505c358b(returned_control):
		return

	returned_control.grab_focus()




func close_open_over_panels() -> bool:
	var closed: bool = false


	for key in open_over_panels.keys():

		if not _o9ecae00f(key):
			continue

		hide_interface(key)

		closed = true

	return closed






func open_collection_log(section: int) -> void :

	if collection_log.visible and collection_log.selected_section != section:
		collection_log.select_section(section)

		return

	collection_log.select_section(section)

	toggle("collection_log")


func _o39429125() -> void :
	handle_housing_skill_level_update()
	_o86bd4b83()


	InputDeviceManager._o5108e181(0.5, 0.7, 0.25)


func handle_housing_skill_level_update() -> void :
	var architecture_level: int = _ofc06c341(Modules.Skills.Architecture)


	if housing_hud.architecture_level != architecture_level:
		housing_hud._o39429125(architecture_level)




func _o86bd4b83() -> void :
	var skill_levels: Dictionary = {}


	for element in skills.container.get_children():
		skill_levels[element.name.to_lower()] = element.level

	quests._oca15dd08(skill_levels)



func _o7d380668(quest_name: String, description: String, complete: bool) -> void :


	var localised_name: String = tr(quest_name)

	if complete:
		pending_quest_lines.append(tr("QUEST_COMPLETE_BANNER") % [localised_name])
		_o299c4af6 = true
	else:
		pending_quest_lines.append(tr("QUEST_PROGRESS_BANNER") % [localised_name] + "\n" + description)



	if pending_quest_lines.size() == 1:
		flush_quest_banner.call_deferred()


func flush_quest_banner() -> void :
	if pending_quest_lines.is_empty():
		return

	var message: String = "\n".join(pending_quest_lines)
	var colour: String = "#00a800" if _o299c4af6 else "#e0e000"

	pending_quest_lines.clear()
	_o299c4af6 = false



	handle_banner(message, colour, 7, true)


func handle_banner(message: String, colour: String, duration: int = 7, priority: bool = false) -> void :

	dismiss_volatile_banner()


	if message.is_empty():
		banner_queue.clear()
		active_banner = null
		_of499a5fe = null

		for child in banner_container.get_children():
			child.queue_free()

		banner_container.hide()
		return

	var parsed_colour: Color = Color.from_string(colour, Color.WHITE)


	if duration == 0:
		for child in banner_container.get_children():
			if child.has_meta("persistent"):
				child.update(message, parsed_colour)
				return

		var element: BannerElement = banner_element.instantiate()

		element.update(message, parsed_colour)
		element.set_meta("persistent", true)

		banner_container.add_child(element)
		banner_container.show()
		_obcd39c68()
		return


	if is_instance_valid(active_banner) and not priority:

		if banner_queue.size() < 5:
			banner_queue.append([message, parsed_colour, duration])

		return




	if is_instance_valid(active_banner):
		if not _occ0b3900 and _oe7f83dfe(_o43edbfec):
			banner_queue.push_front(_o43edbfec)

		active_banner.queue_free()

		active_banner = null
		_of499a5fe = null


	_oe616d302(message, parsed_colour, duration, priority)






func _oe7f83dfe(entry: Array) -> bool:
	return not entry.is_empty() and "\n" in str(entry[0])




func _oe616d302(message: String, colour: Color, duration: int, priority: bool = false) -> void :
	var element: BannerElement = banner_element.instantiate()

	element.update(message, colour)

	active_banner = element
	_o43edbfec = [message, colour, duration]
	_occ0b3900 = priority

	banner_container.add_child(element)
	banner_container.show()
	_obcd39c68()




	_of499a5fe = get_tree().create_timer(duration)

	var timer: SceneTreeTimer = _of499a5fe

	_of499a5fe.timeout.connect( func() -> void :
		if _of499a5fe == timer:
			dismiss_banner()
	)




func _obcd39c68() -> void :
	var hud: Rect2 = _o48a75c98(housing_hud.frame) if housing_hud.visible else Rect2()
	var panel: Rect2 = _o48a75c98(housing.frame) if housing.visible else Rect2()
	var chat: Rect2 = _o48a75c98(chatbox.frame) if is_open("chatbox") else Rect2()
	var room: Rect2 = Rect2(Vector2.ZERO, control.size)




	var mirrored: bool = control.is_layout_rtl()

	if mirrored:
		hud = _oac2ccd70(hud, room.size.x)
		panel = _oac2ccd70(panel, room.size.x)
		chat = _oac2ccd70(chat, room.size.x)

	var spot: Rect2 = _o3f245ab4(room, Rect2(0.0, _o53fa3890, _ob81d90ab, 0.0), hud, panel, chat, _o410f4579)

	if mirrored:
		spot = _oac2ccd70(spot, room.size.x)


	banner_container.size = Vector2(spot.size.x, 0.0)
	banner_container.position = spot.position






static func _oac2ccd70(rect: Rect2, width: float) -> Rect2:
	if not rect.has_area():
		return rect

	return Rect2(width - rect.end.x, rect.position.y, rect.size.x, rect.size.y)





func _o437bfdcc(node: Node) -> void :
	(node as Control).resized.connect(_obcd39c68)














static func _o3f245ab4(room: Rect2, home: Rect2, hud: Rect2, panel: Rect2, chat: Rect2, height_at: Callable) -> Rect2:
	var left: float = _o420ec6ef
	var right: float = room.size.x - _o420ec6ef
	var top: float = home.position.y


	if hud.has_area():
		right = minf(right, hud.position.x - _o420ec6ef)


	if chat.has_area() and chat.position.y < top + height_at.call(minf(home.size.x, right - left)) and chat.end.y > top:

		if right - chat.end.x - _o420ec6ef < home.size.x / 2.0:
			top = chat.end.y + _o420ec6ef
		else:
			left = chat.end.x + _o420ec6ef

	var width: float = minf(home.size.x, right - left)
	var height: float = height_at.call(width)


	if panel.has_area() and top + height > panel.position.y - _o420ec6ef:
		width = right - left
		height = height_at.call(width)
		top = maxf(_o420ec6ef, panel.position.y - _o420ec6ef - height)

	var centre: float = clampf(room.size.x / 2.0, left + width / 2.0, right - width / 2.0)

	return Rect2(centre - width / 2.0, top, width, height)





func _o410f4579(width: float) -> float:
	var height: float = 0.0

	for element in banner_container.get_children():
		var banner: BannerElement = element as BannerElement


		if banner == null or banner.is_queued_for_deletion():
			continue

		var font: Font = banner.get_theme_font("normal_font")
		var size: int = banner.get_theme_font_size("normal_font_size")

		height += font.get_multiline_string_size(banner.get_parsed_text(), HORIZONTAL_ALIGNMENT_CENTER, width, size).y
		height += banner_container.get_theme_constant("separation")

	return height




func _o48a75c98(node: Control) -> Rect2:
	return control.get_global_transform().affine_inverse() * node.get_global_rect()


func dismiss_banner() -> void :
	if is_instance_valid(active_banner):
		active_banner.queue_free()

	active_banner = null
	_of499a5fe = null


	if banner_queue.size() > 0:
		var next: Array = banner_queue.pop_front()
		_oe616d302(next[0], next[1], next[2])
		return


	if banner_container.get_child_count() == 0:
		banner_container.hide()


func _offb3ced9(message: String) -> void :
	if is_instance_valid(active_banner):
		active_banner.queue_free()
		active_banner = null

	_of499a5fe = null
	_oe616d302(message, Color.from_string("#FF6666", Color.WHITE), 3)


func handle_volatile_banner(message: String, colour: String, duration: int) -> void :
	dismiss_volatile_banner()

	var parsed_colour: Color = Color.from_string(colour, Color.WHITE)
	var element: BannerElement = banner_element.instantiate()

	element._o3b465644(message, parsed_colour)
	element.set_meta("volatile", true)

	volatile_banner = element

	banner_container.add_child(element)
	banner_container.show()
	_obcd39c68()


	get_tree().create_timer(duration).timeout.connect(dismiss_volatile_banner)


func dismiss_volatile_banner() -> void :
	if is_instance_valid(volatile_banner):
		volatile_banner.queue_free()

	volatile_banner = null

	if banner_container.get_child_count() == 0:
		banner_container.hide()


func handle_attack_last_pressed() -> void :
	action_buttons.handle_attack_last_pressed()



func _o1abd56e3(owner_display_name: String, is_owner: bool, is_roommate: bool) -> void :
	housing_button.show()
	housing_hud._o1abd56e3(owner_display_name, is_owner, is_roommate)

	house_entered.emit(is_owner)


func _o13c8079d() -> void :
	housing_button.hide()
	housing_hud._o13c8079d()
	housing.hide()


	if lesson_runner.lesson_id.begins_with(LessonTriggers._o39f6fba7):
		lesson_runner._od3424b7f()


func _o7cf7d511(enabled: bool) -> void :
	housing_hud.set_build_mode(enabled)





func _oad1eb9f6() -> void :

	hide_all(["chatbox", "debugging", "hover_info", "housing_hud"])

	hud_customizer.enter()





func _oceb0049d(active: bool) -> void :
	refresh_darken_overlay()




	_oaa191273()


	joystick.set_process_input( not active)

	if not active:
		hud_customizer._oa59e7bc6()


		_oa6369965()





func _ob37cbd93(summoned: bool) -> void :
	pickup_pet_button.visible = summoned


func handle_mount_pressed() -> void :
	action_buttons.handle_mount_pressed()


func _o9e6a2726(equipped: bool) -> void :
	action_buttons._o365b98ee(equipped)



func _o260ff10d() -> void :
	event_button.pressed.connect(toggle.bind("event_guide"))
	event_guide.visibility_changed.connect(_o2ec486f7)
	event_guide.gift_exchange_requested.connect(_o36f6ceb3)
	event_guide.store_requested.connect(_oc4fc2f52)
	gift_exchange.guide_requested.connect(_o32beb907)

	StateHub.event.changed.connect(_o2ec486f7)

	LessonTargets.register(_o3dcb5fd1, event_button)

	_o2ec486f7()


func _o2ec486f7() -> void :
	var state: EventState = StateHub.event
	var pulsing: bool = state.active and not event_guide._o1028fb94() and not event_guide.visible

	event_button.visible = state.active


	if pulsing == (event_pulse != null):
		return


	if not pulsing:
		event_pulse.kill()
		event_pulse = null
		event_button.self_modulate = Color(1, 1, 1, 1)

		return


	event_pulse = create_tween().set_loops()
	event_pulse.tween_property(event_button, "self_modulate", _obac7f1f5, _ofe86a8c2)
	event_pulse.tween_property(event_button, "self_modulate", Color(1, 1, 1, 1), _ofe86a8c2)



func _o67c9ed32() -> void :

	if event_guide.visible:
		event_guide.select_section(EventGuide.Section.OVERVIEW)

		return

	event_guide.select_section(EventGuide.Section.OVERVIEW)

	toggle("event_guide")



func _o36f6ceb3() -> void :

	if not _oa54a3ab7():
		show_event_tree_far("EVENT_GUIDE_SNOW_FAR")

		return

	Network.send(Packets.GiftExchange, Opcodes.GiftExchange.Open)

	toggle("gift_exchange")



func _oc4fc2f52() -> void :

	if not _oa54a3ab7():
		show_event_tree_far("EVENT_GUIDE_TREE_FAR")

		return

	Network.send(Packets.Event, Opcodes.Event.Store)



func _oa54a3ab7() -> bool:

	var player: Node2D = get_parent().get("player") as Node2D

	return player != null and StateHub.event._ob3adc246(player.grid_position, _o41c98a17)




func show_event_tree_far(key: String) -> void :
	event_guide.show_notification(tr(key).replace("{{region}}", str(StateHub.event.tree.get("region", ""))))



func _o32beb907() -> void :
	hide_interface("gift_exchange")

	event_guide.select_section(EventGuide.Section.SNOWFRIEND)


	if not event_guide.visible:
		toggle("event_guide")



func _notification(what: int) -> void :
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		handle_gui_scale.call_deferred(Modules.GameSettings.gui_scale)


func _exit_tree() -> void :
	if UIEvents.relayout_requested.is_connected(update_zoom_scaling):
		UIEvents.relayout_requested.disconnect(update_zoom_scaling)

	if StateHub.profile.changed.is_connected(_o370ddc33):
		StateHub.profile.changed.disconnect(_o370ddc33)

	if StateHub.event.changed.is_connected(_o2ec486f7):
		StateHub.event.changed.disconnect(_o2ec486f7)


func _process(delta: float) -> void :
	if _oa0144de8.is_visible_in_tree():
		update_ias_animation(delta)
