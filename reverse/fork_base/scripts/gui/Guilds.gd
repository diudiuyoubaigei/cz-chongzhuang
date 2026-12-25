class_name Guilds

extends ListInterface















@onready var frame: NinePatchRect = $"Frame"


@onready var banner: TextureRect = $"Frame/Container/Content/Flag Panel/Flag Content/Banner Stack/Banner"
@onready var banner_outline: TextureRect = $"Frame/Container/Content/Flag Panel/Flag Content/Banner Stack/Outline"
@onready var banner_decoration: TextureRect = $"Frame/Container/Content/Flag Panel/Flag Content/Banner Stack/Decoration"



@onready var create_button: Button = $"Frame/Container/Content/Flag Panel/Flag Content/Create"


@onready var overview: Control = $"Frame/Container/Content/View/Overview"
@onready var _o3af003d6: VBoxContainer = $"Frame/Container/Content/View/Overview/Frame/Elements/Scroll/List"
@onready var _o76b2108e: Label = $"Frame/Container/Content/View/Overview/Frame/No Guilds"


@onready var _o75fc49d0: VBoxContainer = $"Frame/Container/Content/View/Overview/Frame/Elements/Promoted/Slots"


@onready var create_guild: Control = $"Frame/Container/Content/View/Create"
@onready var create_guild_input: LineEdit = $"Frame/Container/Content/View/Create/Right/Container/Input"


@onready var _oa79f8952: VBoxContainer = $"Frame/Container/Content/View/Create/Left/Banner Selection/Join Policy"
@onready var _od8448436: DropdownElement = $"Frame/Container/Content/View/Create/Left/Banner Selection/Join Policy/Dropdown"

@onready var _o4b730af7: GridContainer = $"Frame/Container/Content/View/Create/Right/Container/Colours"
@onready var create_error_message: Label = $"Frame/Container/Content/View/Create/Right/Container/Error Message"
@onready var _o1721459a: TextureButton = $"Frame/Container/Content/View/Create/Left/Banner Selection/Banner Colour"
@onready var _o46c47cbf: TextureRect = $"Frame/Container/Content/View/Create/Left/Banner Selection/Banner Colour/Icon"
@onready var _ofbfb31f2: TextureButton = $"Frame/Container/Content/View/Create/Left/Banner Selection/Toggles/Outline"
@onready var _o59bcedc7: TextureRect = $"Frame/Container/Content/View/Create/Left/Banner Selection/Toggles/Outline/Icon"
@onready var _o60c3ee75: TextureButton = $"Frame/Container/Content/View/Create/Left/Banner Selection/Decoration Toggles/Decoration"
@onready var banner_crest_icon: TextureRect = $"Frame/Container/Content/View/Create/Left/Banner Selection/Decoration Toggles/Decoration/Icon"
@onready var _oa55041a7: TextureButton = $"Frame/Container/Content/View/Create/Left/Banner Selection/Toggles/Left"
@onready var _o3a1cd858: TextureButton = $"Frame/Container/Content/View/Create/Left/Banner Selection/Toggles/Right"
@onready var create_confirm_button: Button = $"Frame/Container/Content/View/Create/Left/Banner Selection/Create"



@onready var _oae5f723f: HBoxContainer = $"Frame/Container/Content/View/Create/Right/Container/Type"
@onready var _o82843ed3: Button = $"Frame/Container/Content/View/Create/Right/Container/Type/Social"
@onready var _o1117a76f: Button = $"Frame/Container/Content/View/Create/Right/Container/Type/Competitive"
@onready var _o543334ef: VBoxContainer = $"Frame/Container/Content/View/Create/Right/Container/Details"
@onready var create_price_label: Label = $"Frame/Container/Content/View/Create/Right/Container/Details/Price"
@onready var _o2add2a64: Label = $"Frame/Container/Content/View/Create/Right/Container/Details/Cap"
@onready var _o7c467cd8: VBoxContainer = $"Frame/Container/Content/View/Create/Right/Container/Features"


@onready var guild_info: Control = $"Frame/Container/Content/View/Guild View"
@onready var _o349b4fff: Button = $"Frame/Container/Header/Elements/Leave"
@onready var guild_info_member_list: VBoxContainer = $"Frame/Container/Content/View/Guild View/Roster/Body/Scroll/List"
@onready var _o06a5ea77: Label = $"Frame/Container/Header/Elements/Title"
@onready var _o9700a0ff: Label = $"Frame/Container/Header/Elements/Level"



@onready var _o1307c6c0: VBoxContainer = $"Frame/Container/Content/Flag Panel/Flag Content/Banner Stack/Progress"

@onready var guild_info_progress_value: Label = $"Frame/Container/Content/Flag Panel/Flag Content/Banner Stack/Progress/Value"

@onready var guild_info_progress_fill: TextureProgressBar = $"Frame/Container/Content/Flag Panel/Flag Content/Banner Stack/Progress/Bar/Fill"
@onready var guild_info_member_count: Label = $"Frame/Container/Header/Elements/Member Count"


@onready var guild_info_chat_log: GuildChatLog = $"Frame/Container/Content/View/Guild View/Chat/Log"
@onready var _o4fba9346: GuildChatLog = $"Frame/Container/Content/View/Guild View/Chat/Officer Log"
@onready var guild_info_chat_input: LineEdit = $"Frame/Container/Content/View/Guild View/Chat/Input"


@onready var _o040d5e95: HBoxContainer = $"Frame/Container/Content/View/Guild View/Chat/Channels"
@onready var _of364daf4: Button = $"Frame/Container/Content/View/Guild View/Chat/Channels/Guild"
@onready var _o1567b58d: Button = $"Frame/Container/Content/View/Guild View/Chat/Channels/Officer"


@onready var _o65cc06aa: DropdownElement = $"Frame/Container/Content/View/Guild View/Settings/Sections/Left/General Group/Body/List/Join Policy/Dropdown"

@onready var _odbabe38a: Button = $"Frame/Container/Content/View/Guild View/Settings/Sections/Left/General Group/Body/List/Buttons/Edit Banner"
@onready var _oaed0adda: Button = $"Frame/Container/Content/View/Guild View/Settings/Sections/Left/General Group/Body/List/Buttons/Convert"
@onready var _o1a0113eb: Label = $"Frame/Container/Content/View/Guild View/Settings/Sections/Left/General Group/Body/List/Convert Reason"


@onready var _o0ff5de10: Button = $"Frame/Container/Content/View/Guild View/Settings/Sections/Left/General Group/Body/List/Buttons/Advertise"
@onready var _ob8ad6f71: Label = $"Frame/Container/Content/View/Guild View/Settings/Sections/Left/General Group/Body/List/Advertise Reason"
@onready var _o03cf1c27: Label = $"Frame/Container/Content/View/Guild View/Settings/Sections/Left/General Group/Body/List/Advertise Status"





@onready var _o2efb44b4: VBoxContainer = $"Frame/Container/Content/View/Guild View/Settings/Sections/Left/Layout Group"
@onready var layout_rows: VBoxContainer = $"Frame/Container/Content/View/Guild View/Settings/Sections/Left/Layout Group/Body/List/Rows"
@onready var _o022d42f0: Button = $"Frame/Container/Content/View/Guild View/Settings/Sections/Left/Layout Group/Body/List/Save"

@onready var _odcd8d1f5: VBoxContainer = $"Frame/Container/Content/View/Guild View/Settings/Sections/Ranks Group"
@onready var ranks_list: VBoxContainer = $"Frame/Container/Content/View/Guild View/Settings/Sections/Ranks Group/Body/List/Rows"


@onready var ranks_save: Button = $"Frame/Container/Content/View/Guild View/Settings/Sections/Ranks Group/Body/List/Save"



@onready var guild_info_sidebar: VBoxContainer = $"Frame/Container/Content/View/Guild View/Buttons"
@onready var guild_info_sidebar_info: TextureButton = $"Frame/Container/Content/View/Guild View/Buttons/Info"
@onready var guild_info_sidebar_members: TextureButton = $"Frame/Container/Content/View/Guild View/Buttons/Members"
@onready var guild_info_sidebar_chat: TextureButton = $"Frame/Container/Content/View/Guild View/Buttons/Chat"
@onready var guild_info_sidebar_settings: TextureButton = $"Frame/Container/Content/View/Guild View/Buttons/Settings"
@onready var guild_info_sidebar_tasks: TextureButton = $"Frame/Container/Content/View/Guild View/Buttons/Tasks"
@onready var guild_info_sidebar_calendar: TextureButton = $"Frame/Container/Content/View/Guild View/Buttons/Calendar"
@onready var guild_info_sidebar_housing: TextureButton = $"Frame/Container/Content/View/Guild View/Buttons/Housing"


@onready var guild_info_info: ScrollContainer = $"Frame/Container/Content/View/Guild View/Info"



@onready var guild_info_housing: ScrollContainer = $"Frame/Container/Content/View/Guild View/Housing"
@onready var guild_info_roster: VBoxContainer = $"Frame/Container/Content/View/Guild View/Roster"
@onready var guild_info_chat: VBoxContainer = $"Frame/Container/Content/View/Guild View/Chat"
@onready var guild_info_settings: ScrollContainer = $"Frame/Container/Content/View/Guild View/Settings"
@onready var guild_info_tasks: HBoxContainer = $"Frame/Container/Content/View/Guild View/Tasks"
@onready var guild_info_calendar: VBoxContainer = $"Frame/Container/Content/View/Guild View/Calendar"





@onready var _ob96f86d5: Dictionary = {
	Modules.GuildInfoSection.Motd: $"Frame/Container/Content/View/Guild View/Info/Sections/Motd", 
	Modules.GuildInfoSection.About: $"Frame/Container/Content/View/Guild View/Info/Sections/About", 
	Modules.GuildInfoSection.Chronicle: $"Frame/Container/Content/View/Guild View/Info/Sections/Chronicle"
}



@onready var _o8ad52096: PanelContainer = $"Frame/Container/Content/View/Guild View/Info/Sections/Disband Warning"
@onready var disband_warning_text: Label = $"Frame/Container/Content/View/Guild View/Info/Sections/Disband Warning/Text"

@onready var _oda597678: Label = $"Frame/Container/Content/View/Guild View/Info/Sections/Motd/Body/Text"
@onready var _o23397703: Button = $"Frame/Container/Content/View/Guild View/Info/Sections/Motd/Header/Elements/Edit"
@onready var _o9e5f8fba: Label = $"Frame/Container/Content/View/Guild View/Info/Sections/About/Body/Text"
@onready var _oaec07113: Button = $"Frame/Container/Content/View/Guild View/Info/Sections/About/Header/Elements/Edit"


@onready var chronicle_list: VBoxContainer = $"Frame/Container/Content/View/Guild View/Info/Sections/Chronicle/Body/List"
@onready var _oc758ee0d: Label = $"Frame/Container/Content/View/Guild View/Info/Sections/Chronicle/Body/Empty"
@onready var _of316a206: Label = $"Frame/Container/Content/View/Guild View/Info/Sections/Chronicle/Navigation/Page"
@onready var _o12aee56d: TextureButton = $"Frame/Container/Content/View/Guild View/Info/Sections/Chronicle/Navigation/Left"
@onready var _oa9a504a6: TextureButton = $"Frame/Container/Content/View/Guild View/Info/Sections/Chronicle/Navigation/Right"


@onready var calendar_list: VBoxContainer = $"Frame/Container/Content/View/Guild View/Calendar/Body/Scroll/List"
@onready var _o6ddc3c7e: Label = $"Frame/Container/Content/View/Guild View/Calendar/Body/Empty"
@onready var _od364849c: Button = $"Frame/Container/Content/View/Guild View/Calendar/Header/Elements/Schedule"


@onready var task_offers_list: VBoxContainer = $"Frame/Container/Content/View/Guild View/Tasks/Offers/Body/Scroll/List"
@onready var _oc1744cbd: Label = $"Frame/Container/Content/View/Guild View/Tasks/Offers/Body/Empty"
@onready var task_slots_list: VBoxContainer = $"Frame/Container/Content/View/Guild View/Tasks/Active/Body/Scroll/List"
@onready var _oc676b6e7: Label = $"Frame/Container/Content/View/Guild View/Tasks/Active/Body/Empty"



@onready var task_refresh_label: Label = $"Frame/Container/Content/View/Guild View/Tasks/Offers/Header/Elements/Refresh"

@onready var _o721630f8: Label = $"Frame/Container/Content/View/Guild View/Tasks/Active/Header/Elements/Slots"


@onready var _o9d0b3719: Tooltip = $"Frame/Container/Content/View/Guild View/Tasks/Active/Header/Elements/Slots/Tooltip"

@onready var task_slot_buy_button: Button = $"Frame/Container/Content/View/Guild View/Tasks/Active/Header/Elements/Buy Slot"


@onready var _o1135777f: Tooltip = $"Frame/Container/Content/View/Guild View/Tasks/Active/Header/Elements/Buy Slot/Tooltip"


@onready var task_purchase_button: Button = $"Frame/Container/Content/View/Guild View/Tasks/Offers/Purchase Bar/Elements/Purchase"


@onready var task_purchase_tooltip: Tooltip = $"Frame/Container/Content/View/Guild View/Tasks/Offers/Purchase Bar/Elements/Purchase/Tooltip"


@onready var task_purchase_size_label: Label = $"Frame/Container/Content/View/Guild View/Tasks/Offers/Purchase Bar/Elements/Size"
@onready var _ob9aa34d9: Tooltip = $"Frame/Container/Content/View/Guild View/Tasks/Offers/Purchase Bar/Elements/Size/Tooltip"


@onready var task_purchase_confirm: MenuPopup = $"Task Purchase Confirm"
@onready var _oe38e9ee5: Label = $"Task Purchase Confirm/Frame/Container/Content/Body/Info/Label"


@onready var task_info_button: TextureButton = $"Frame/Container/Header/Elements/Info Button"


@onready var task_info_popup: MenuPopup = $"Task Info Popup"




@onready var task_slot_confirm: MenuPopup = $"Task Slot Confirm"

@onready var _o31ab52d4: Label = $"Task Slot Confirm/Frame/Container/Content/Body/Info/Label"

@onready var task_accept_confirm: MenuPopup = $"Task Accept Confirm"
@onready var _o65fcbd18: Label = $"Task Accept Confirm/Frame/Container/Content/Body/Info/Label"


@onready var guild_info_invite: MenuPopup = $"Invite Input Prompt"
@onready var _o5bbb79ad: LineEdit = $"Invite Input Prompt/Frame/Container/Content/Body/Field"


@onready var apply_prompt: MenuPopup = $"Apply Prompt"
@onready var _o603a5e3e: LineEdit = $"Apply Prompt/Frame/Container/Content/Body/Field"



@onready var _o0dc916f0: Button = $"Frame/Container/Content/View/Overview/Tabs/Browse"
@onready var _oc7dd49be: Button = $"Frame/Container/Content/View/Overview/Tabs/Invitations"
@onready var _o0af9f607: NinePatchRect = $"Frame/Container/Content/View/Overview/Frame"
@onready var _o634eb9f7: NinePatchRect = $"Frame/Container/Content/View/Overview/Invites"
@onready var _o00f319fd: VBoxContainer = $"Frame/Container/Content/View/Overview/Invites/Scroll/Sections/Invitations Group/Body/Content/List"
@onready var _o286b397a: Label = $"Frame/Container/Content/View/Overview/Invites/Scroll/Sections/Invitations Group/Body/Content/Empty"


@onready var _o0bece759: VBoxContainer = $"Frame/Container/Content/View/Overview/Invites/Scroll/Sections/Requests Group/Body/Content/List"
@onready var _od6c5fef6: Label = $"Frame/Container/Content/View/Overview/Invites/Scroll/Sections/Requests Group/Body/Content/Empty"


@onready var guild_info_invites: VBoxContainer = $"Frame/Container/Content/View/Guild View/Invites Pane"
@onready var guild_info_sidebar_invites: TextureButton = $"Frame/Container/Content/View/Guild View/Buttons/Invites"


@onready var _o0647d294: Label = $"Frame/Container/Content/View/Guild View/Buttons/Invites/Count"


@onready var _obe7f6af4: VBoxContainer = $"Frame/Container/Content/View/Guild View/Invites Pane/Outgoing Group"
@onready var _o4d6a59a9: VBoxContainer = $"Frame/Container/Content/View/Guild View/Invites Pane/Outgoing Group/Body/Content/Scroll/List"
@onready var _o85f34206: Label = $"Frame/Container/Content/View/Guild View/Invites Pane/Outgoing Group/Body/Content/Empty"
@onready var _o53688f67: Button = $"Frame/Container/Content/View/Guild View/Invites Pane/Invite"



@onready var _o3b62d6a8: VBoxContainer = $"Frame/Container/Content/View/Guild View/Invites Pane/Requests Group"
@onready var _oec47dbfd: VBoxContainer = $"Frame/Container/Content/View/Guild View/Invites Pane/Requests Group/Body/Content/Scroll/List"
@onready var _o9ed89f7a: Label = $"Frame/Container/Content/View/Guild View/Invites Pane/Requests Group/Body/Content/Empty"
@onready var _oe96077a1: Label = $"Frame/Container/Content/View/Guild View/Invites Pane/Requests Group/Body/Content/Closed"

@onready var _ofe62277c: Label = $"Frame/Container/Content/View/Overview/Navigation/Page"
@onready var page_left: TextureButton = $"Frame/Container/Content/View/Overview/Navigation/Left"
@onready var _o51f53d9c: TextureButton = $"Frame/Container/Content/View/Overview/Navigation/Right"


@onready var guild_info_member_actions: MenuPopup = $"Member Options Popup"
@onready var _o79207aaf: Label = $"Member Options Popup/Frame/Container/Header/Elements/Title"
@onready var _oe23d3780: TextureRect = $"Member Options Popup/Frame/Container/Header/Elements/Badge"


@onready var _o45797ca4: ListStaticValueElement = $"Member Options Popup/Frame/Container/Content/Body/Rank"
@onready var member_status_row: ListStaticValueElement = $"Member Options Popup/Frame/Container/Content/Body/Status"
@onready var _o5871faab: ListStaticValueElement = $"Member Options Popup/Frame/Container/Content/Body/Joined"
@onready var member_activity_row: ListStaticValueElement = $"Member Options Popup/Frame/Container/Content/Body/Activity"
@onready var member_former_names: PopupRow = $"Member Options Popup/Frame/Container/Content/Body/Former Names"



@onready var _o5c196ead: Button = $"Member Options Popup/Frame/Container/Content/Body/Profile Row/Profile"


@onready var _o894b12bd: HBoxContainer = $"Member Options Popup/Frame/Container/Content/Body/Buttons"
@onready var _o2c58044c: Button = $"Member Options Popup/Frame/Container/Content/Body/Buttons/Promote"
@onready var _oaca10eec: Button = $"Member Options Popup/Frame/Container/Content/Body/Buttons/Demote"
@onready var _ob94f2aa6: Button = $"Member Options Popup/Frame/Container/Content/Body/Buttons/Kick"


@onready var permissions_popup: MenuPopup = $"Permissions Popup"
@onready var _ofe74b113: Label = $"Permissions Popup/Frame/Container/Header/Elements/Title"
@onready var permissions_list: VBoxContainer = $"Permissions Popup/Frame/Container/Content/Body/Scroll/List"


@onready var _oaa69108f: Button = $"Frame/Container/Content/View/Guild View/Settings/Sections/Left/General Group/Body/List/Buttons/Roster"
@onready var _o4f29f996: MenuPopup = $"Purchase Seat Popup"
@onready var _oa592263c: ListStaticValueElement = $"Purchase Seat Popup/Frame/Container/Content/Body/Roster"
@onready var _o904ef0a2: ListStaticValueElement = $"Purchase Seat Popup/Frame/Container/Content/Body/Next"
@onready var seat_reason: PopupRow = $"Purchase Seat Popup/Frame/Container/Content/Body/Reason"
@onready var _ob63374a1: PopupButtons = $"Purchase Seat Popup/Frame/Container/Content/Body/Buttons"


@onready var convert_confirm: MenuPopup = $"Convert Confirm"
@onready var convert_confirm_info: Label = $"Convert Confirm/Frame/Container/Content/Body/Scroll/List/Info/Label"
@onready var _o574ca593: PopupRow = $"Convert Confirm/Frame/Container/Content/Body/Scroll/List/Note"
@onready var _oaeced90c: VBoxContainer = $"Convert Confirm/Frame/Container/Content/Body/Scroll/List/Features"


@onready var advertise_confirm: MenuPopup = $"Advertise Confirm"
@onready var _o519d5085: Label = $"Advertise Confirm/Frame/Container/Content/Body/Info/Label"






@onready var custom_colour_popup: ColourPickerPopup = $"Colour Picker Popup"


@onready var _oe754e8f9: TextureRect = $"Colour Picker Popup/Frame/Container/Content/Body/Preview/Stage/Swatch"


@onready var motd_prompt: MenuPopup = $"Motd Prompt"
@onready var _oa92b9a48: Label = $"Motd Prompt/Frame/Container/Header/Elements/Title"
@onready var _o0c855372: LineEdit = $"Motd Prompt/Frame/Container/Content/Body/Field"
@onready var motd_prompt_error: Label = $"Motd Prompt/Frame/Container/Content/Body/Error/Label"


@onready var event_prompt: MenuPopup = $"Event Create Prompt"
@onready var _oa673a702: Button = $"Event Create Prompt/Frame/Container/Content/Body/Types/Event"
@onready var _o01aa85cd: Button = $"Event Create Prompt/Frame/Container/Content/Body/Types/Announcement"
@onready var event_prompt_title: LineEdit = $"Event Create Prompt/Frame/Container/Content/Body/Title Field"
@onready var _o4dfd5d57: LineEdit = $"Event Create Prompt/Frame/Container/Content/Body/Detail Field"
@onready var _oe0515d9f: LineEdit = $"Event Create Prompt/Frame/Container/Content/Body/Starts Field"
@onready var event_prompt_error: Label = $"Event Create Prompt/Frame/Container/Content/Body/Error/Label"






var _o4241f0e4: bool = false


var key: String = ""
var banner_colour: Color = Modules._oe86a8e83
var outline_type: int = Modules.GuildOutline.StyleFive
var outline_colour: Color = Modules._oe4a1bf7f
var banner_crest: int = Modules.BannerCrests.None




var crest_colour: Color = Modules._oe86a8e83



var custom_colour: Color = Modules._oe86a8e83



var _obc675997: Color = Modules._oe86a8e83



var _o95f7935f: GuildColourButton


var outlines: Array = Modules.BannerOutline.keys()
var colour_type: String = "banner"
var _oa6df0e85: int = outlines.size()
var crests: Array = Modules.BannerCrests.keys()
var _o3738150e: int = crests.size()
var selected_username: String = ""
var _o3244f09d: String = ""


var editing_rank: int = 0


var selected_type: Modules.GuildType = Modules.GuildType.Social


var editing_banner: bool = false







var _o77da2cee: Dictionary = {}


var guild_invite_element: PackedScene = preload("res://resources/guilds/guild_invite_element.tscn")


var guild_application_element: PackedScene = preload("res://resources/guilds/guild_application_element.tscn")


var guild_promoted_element: PackedScene = preload("res://resources/guilds/guild_promoted_element.tscn")


var _o7d5088fc: bool = false


var showing_invitations: bool = false



var awaiting_invites: Dictionary = {}


var awaiting_applications: Dictionary = {}


var pending_apply_identifier: String = ""


var sidebar_elements: Dictionary = {}
var sidebar_buttons: Dictionary = {}


var page: int = 0
var max_page: int = 0


var sidebar: Modules.SidebarMenu = Modules.SidebarMenu.Members


var timer: Timer = Timer.new()


var guild_element: PackedScene = preload("res://resources/guilds/guild_element.tscn")


var guild_member_element: PackedScene = preload("res://resources/guilds/guild_member_element.tscn")


var guild_colour_button: PackedScene = preload("res://resources/guilds/guild_colour_button.tscn")


var guild_rank_element: PackedScene = preload("res://resources/guilds/guild_rank_element.tscn")


var guild_section_element: PackedScene = preload("res://resources/guilds/guild_section_element.tscn")


var _o7bf0e41d: PackedScene = preload("res://resources/lists/list_static_checkbox_element.tscn")


var guild_task_element: PackedScene = preload("res://resources/guilds/guild_task_element.tscn")


var guild_event_element: PackedScene = preload("res://resources/guilds/guild_event_element.tscn")


var guild_chronicle_element: PackedScene = preload("res://resources/guilds/guild_chronicle_element.tscn")


var pending_task_key: String = ""


var pending_cancel_slot: int = -1
var _of4fef594: String = ""


var task_purchase_sent_at: int = 0



var _ocbe85509: int = 0



var _o695acec2: bool = false


var chat_channel: int = Modules.GuildChatChannel.Guild



var chronicle_page: int = 0
var _o55af07a1: bool = false


var chronicle_guild: String = ""


var rank_name_drafts: Dictionary = {}


var rank_save_key: String = ""
var rank_save_replies: int = 0


var pending_text_field: int = Modules.GuildTextField.Motd


var pending_event_type: int = Modules.GuildEventType.Event



var pending_refresh: bool = false




var layout_draft: Array = []



var built: bool = false






const _o1987ed58: int = 150


const _o5c7c985a: String = "GUILDS"



const _o11aac697: int = 20



const _o762bf034: int = 200
const _o53abfb58: int = 500



const _o8fb6d954: int = 250000



const _o055aa312: int = 300000
const _o95d82742: int = 5000000



const _od1e8f369: int = 100000
const _oc135c01b: int = 48
const _of6613941: int = 3




const _o2783074b: int = 3
const _o6d31eae3: int = 45




const _o85b80318: int = 15
const _of145e56c: int = 60




const _of48e90e6: int = 322
const _o863f0c59: int = 240
const _oc9b58c34: int = 34


const _o01db9ee9: float = 1.0



const _o3636d12b: int = 15000



const _oc0027735: float = 1.0



const _ofed60565: Dictionary = {
	"Roster": false, 
	"Bank": true, 
	"War": true, 
	"Tasks": true, 
	"Level": true
}




const _ocb53524d: int = 25



const _o78929184: int = 100000







signal profile_requested(target: String)






func _ready() -> void :


	focus_entry = guild_info_sidebar_info


	tab_rail = guild_info_sidebar


	list_container = _o3af003d6
	empty_state = _o76b2108e
	row_scene = guild_element

	super._ready()

	add_child(timer)

	timer.timeout.connect(_o4c649a24)


	register_popups([
		guild_info_member_actions, guild_info_invite, convert_confirm, _o4f29f996, 
		permissions_popup, task_accept_confirm, task_slot_confirm, motd_prompt, event_prompt, 
		advertise_confirm, custom_colour_popup, apply_prompt, task_purchase_confirm, task_info_popup
	])

	_o3ae10007()


	guild_info.visibility_changed.connect(_oddad40ca)
	_oddad40ca()



	guild_info_tasks.visibility_changed.connect(_odd267df9)



	overview.visibility_changed.connect(_od3bc7807)
	_od3bc7807()


	sidebar_elements = {
		"info": guild_info_info, 
		"members": guild_info_roster, 
		"chat": guild_info_chat, 
		"tasks": guild_info_tasks, 
		"calendar": guild_info_calendar, 
		"settings": guild_info_settings, 
		"invites": guild_info_invites, 
		"housing": guild_info_housing
	}

	sidebar_buttons = {
		"info": guild_info_sidebar_info, 
		"members": guild_info_sidebar_members, 
		"chat": guild_info_sidebar_chat, 
		"tasks": guild_info_sidebar_tasks, 
		"calendar": guild_info_sidebar_calendar, 
		"settings": guild_info_sidebar_settings, 
		"invites": guild_info_sidebar_invites, 
		"housing": guild_info_sidebar_housing
	}



	for type in sidebar_buttons:
		sidebar_buttons[type].pressed.connect(_o505c149d.bind(type))


	task_slot_buy_button.pressed.connect(_o086c3bce)
	task_purchase_button.pressed.connect(_of5b56c6b)
	task_info_button.pressed.connect(_o78555b08)
	_o022d42f0.pressed.connect(_o453d2390)
	ranks_save.pressed.connect(_od2a41a30)


	var countdown: Timer = Timer.new()

	countdown.wait_time = _o01db9ee9
	countdown.timeout.connect(_od17c547f)

	add_child(countdown)
	countdown.start()

	_o0dc916f0.pressed.connect(_o318e6751.bind(false))
	_oc7dd49be.pressed.connect(_o318e6751.bind(true))
	_o53688f67.pressed.connect(_oe0af73c8)
	_o65cc06aa.item_selected.connect(_od31f3ab8)

	_o318e6751(false)


	visibility_changed.connect(_of23fc89c)


	var invite_countdown: Timer = Timer.new()

	invite_countdown.wait_time = _oc0027735
	invite_countdown.timeout.connect(_o74fd39f2)

	add_child(invite_countdown)
	invite_countdown.start()

	_o23397703.pressed.connect(_od5577eb7.bind(Modules.GuildTextField.Motd))
	_oaec07113.pressed.connect(_od5577eb7.bind(Modules.GuildTextField.Info))
	_o12aee56d.pressed.connect(_o881eab94.bind(-1))
	_oa9a504a6.pressed.connect(_o881eab94.bind(1))
	_od364849c.pressed.connect(_o085829d5)
	_of364daf4.pressed.connect(handle_channel_pressed.bind(Modules.GuildChatChannel.Guild))
	_o1567b58d.pressed.connect(handle_channel_pressed.bind(Modules.GuildChatChannel.Officer))
	_oa673a702.pressed.connect(_o361cf1bd.bind(Modules.GuildEventType.Event))
	_o01aa85cd.pressed.connect(_o361cf1bd.bind(Modules.GuildEventType.Announcement))


	_o56fc8f7f()



	StateHub.guild.changed.connect(refresh_from_state)
	refresh_from_state()








func _o3ae10007() -> void :

	guild_info_member_actions.declined.connect(handle_member_action_close)
	guild_info_invite.accepted.connect(_oc19ff999)
	guild_info_invite.declined.connect(_ob41961e9)
	_o4f29f996.accepted.connect(_o41f151e1)
	_o4f29f996.declined.connect(_o4f29f996.close)
	convert_confirm.accepted.connect(_o51270941)
	convert_confirm.declined.connect(_oead39411)
	permissions_popup.accepted.connect(_ofd4f7eb4)
	permissions_popup.declined.connect(_o8e472cfe)
	task_accept_confirm.accepted.connect(_o0442cf9e)
	task_accept_confirm.declined.connect(_o24aa4cac)
	task_slot_confirm.accepted.connect(_o4f27b2fe)
	task_slot_confirm.declined.connect(_oc801920c)
	task_purchase_confirm.accepted.connect(_o6cd03845)
	task_purchase_confirm.declined.connect(_o4af5f0c3)
	task_info_popup.accepted.connect(_oc2e9f99e)
	motd_prompt.accepted.connect(_of8b77e8f)
	motd_prompt.declined.connect(_o66d3978b)
	event_prompt.accepted.connect(_o99092c80)
	event_prompt.declined.connect(_oda42c40a)
	advertise_confirm.accepted.connect(_o03f3e1df)
	advertise_confirm.declined.connect(_o877cd37b)
	custom_colour_popup.accepted.connect(_o30c68984)
	custom_colour_popup.declined.connect(_o237b510e)
	apply_prompt.accepted.connect(_o27b3071c)
	apply_prompt.declined.connect(_o6c8ab506)


	_o5c196ead.pressed.connect(_oa4db586c)
	_o2c58044c.pressed.connect(_o2fccdf21)
	_oaca10eec.pressed.connect(_o4cfd9043)
	_ob94f2aa6.pressed.connect(_o8d300ab1)


	_o5bbb79ad.text_submitted.connect(_oc19ff999)
	_o603a5e3e.text_submitted.connect(_o27b3071c)
	_o603a5e3e.focus_entered.connect(_o1af1df42)
	_o0c855372.text_submitted.connect(_of8b77e8f)
	_o0c855372.focus_entered.connect(_o75c52ba7)
	_oe0515d9f.text_submitted.connect(_o99092c80)


	event_prompt_title.focus_entered.connect(_oc92e654c)
	_o4dfd5d57.focus_entered.connect(_odb036237)
	_oe0515d9f.focus_entered.connect(_o2dfa7e43)




	custom_colour_popup.channels._o286b5a06(true, 1)


	custom_colour_popup.previewed.connect(_oa9dfbee8)
	custom_colour_popup.membership_requested.connect(_oc1b00fa0)




func refresh_from_state() -> void :




	if not visible:
		pending_refresh = true

		return

	pending_refresh = false

	var state: GuildState = StateHub.guild

	render_invites()
	_oe9f7ad7b()

	var items: Array = []

	for guild in state.guild_list:
		items.append({
			"key": guild.identifier, 
			"name": guild.name, 
			"members": guild.members, 
			"decoration": guild.decoration, 
			"policy": guild.get("policy", Modules.GuildJoinPolicy.Everyone), 
			"max_size": guild.get("max_size", 0)
		})

	set_items(items)


	page = state._o1ba19189
	max_page = state._o3a700482

	_ofe62277c.text = str(page + 1)
	page_left.disabled = page == 0
	_o51f53d9c.disabled = page == max_page

	_o3244f09d = state.owner



	select_join_policy(_o65cc06aa, state.join_policy)




	_o06a5ea77.text = state.name if state.in_guild else tr(_o5c7c985a)



	_o43e083bf()
	_o437eaefc()


	_o55e7c25c()

	if not state.in_guild:
		return

	_o349b4fff.text = "DISBAND" if state.owner == Modules.USERNAME else "LEAVE"
	key = state.name
	_o9700a0ff.text = tr("GUILD_LEVEL") % state.level

	_o2a4525bc(state)

	_o48098647()

	_oc2249720(state.decoration)
	render_members(state.members.values())


	if _o4f29f996.visible:
		refresh_seat_popup()

	_o338bc3cf()
	render_text()
	render_disband_warning()
	_o423bfbb4()
	_ob1f5ea1d()
	_oc09a36da()





func _o437eaefc() -> void :
	var state: GuildState = StateHub.guild

	_o65cc06aa.disabled = not state._oddb622ac(Modules.GuildPermission.EditSettings)
	_odbabe38a.visible = state._oddb622ac(Modules.GuildPermission.EditBanner)
	_oaed0adda.visible = state._oddb622ac(Modules.GuildPermission.ConvertType) and state.type == Modules.GuildType.Social
	_o0ff5de10.visible = state._oddb622ac(Modules.GuildPermission.Advertise)
	_odcd8d1f5.visible = state._oddb622ac(Modules.GuildPermission.EditRanks)




	guild_info_sidebar_tasks.visible = state.type == Modules.GuildType.Competitive


	_o23397703.visible = state._oddb622ac(Modules.GuildPermission.SetMotd)
	_oaec07113.visible = state._oddb622ac(Modules.GuildPermission.EditSettings)
	_od364849c.visible = state._oddb622ac(Modules.GuildPermission.ScheduleEvents)



	_o040d5e95.visible = state._oddb622ac(Modules.GuildPermission.OfficerListen)


	if not _o040d5e95.visible and chat_channel == Modules.GuildChatChannel.Officer:
		handle_channel_pressed(Modules.GuildChatChannel.Guild)
	else:
		refresh_chat_input()


	guild_info_sidebar_settings.visible = _odbabe38a.visible\
	or _oaed0adda.visible or _o0ff5de10.visible or _odcd8d1f5.visible\
	or _oaa69108f.visible\
	or state._oddb622ac(Modules.GuildPermission.EditSettings)



	var may_invite: bool = state._oddb622ac(Modules.GuildPermission.Invite)
	var may_approve: bool = state._oddb622ac(Modules.GuildPermission.ApproveRequests)

	guild_info_sidebar_invites.visible = may_invite or may_approve
	_obe7f6af4.visible = may_invite
	_o53688f67.visible = may_invite
	_o3b62d6a8.visible = may_approve

	_o2fb5e53a()


	_oaa69108f.visible = state._oddb622ac(Modules.GuildPermission.PurchaseSeat)

	var roster: int = state.members.size()
	var fee: int = int(state.pricing.get("convert_cost", _o95d82742))
	var seats: int = _of32b0203(roster)


	_oaed0adda.disabled = false
	_o1a0113eb.visible = false


	_o574ca593.visible = seats > 0

	if seats > 0:
		convert_confirm_info.text = tr("GUILD_CONVERT_CONFIRM_SEATS") % [
			Utils._odaa9ab7d(fee + seats), 
			Utils._odaa9ab7d(fee), 
			Utils._odaa9ab7d(seats), 
			roster - _ocb53524d, 
			_ocb53524d
		]

		_o574ca593.text = tr("GUILD_CONVERT_SEATS_NOTE") % [
			Utils._odaa9ab7d(_of32b0203(roster) - _of32b0203(roster - 1)), 
			_ocb53524d
		]
	else:
		convert_confirm_info.text = tr("GUILD_CONVERT_CONFIRM") % [
			Utils._odaa9ab7d(fee), _ocb53524d
		]

	_o8e73155f(_oaeced90c, true)

	refresh_advertise_controls()




func refresh_advertise_controls() -> void :
	var state: GuildState = StateHub.guild
	var remaining: int = state.advertise_until - int(Time.get_unix_time_from_system() * 1000.0)
	var live: bool = remaining > 0
	var reason: String = ""



	if _o7d5088fc and not live:
		request_advertise_standing()

	_o7d5088fc = live

	var invite_only: bool = state.join_policy == Modules.GuildJoinPolicy.InviteOnly


	if invite_only:
		reason = tr("GUILD_ADVERTISE_BLOCKED_INVITE_ONLY")


	elif state._oba8dcc1c == 0:
		reason = tr("GUILD_ADVERTISE_BLOCKED_FULL")


	_o0ff5de10.text = "GUILD_ADVERTISED" if live else "GUILD_ADVERTISE"
	_o0ff5de10.disabled = live or not reason.is_empty()



	var slot_hidden: bool = live and invite_only

	_ob8ad6f71.visible = _o0ff5de10.visible and (slot_hidden or ( not live and not reason.is_empty()))
	_ob8ad6f71.text = tr("GUILD_ADVERTISE_HIDDEN_INVITE_ONLY") if slot_hidden else reason
	_o03cf1c27.visible = _o0ff5de10.visible and live
	_o03cf1c27.text = tr("GUILD_ADVERTISE_ACTIVE") % Utils._of3bb28bf(remaining)

	_o519d5085.text = tr("GUILD_ADVERTISE_CONFIRM") % [
		Utils._odaa9ab7d(state.pricing.get("advertise_cost", _od1e8f369)), 
		state.pricing.get("advertise_hours", _oc135c01b)
	]




func _od1d31e58(section: int) -> String:
	match section:
		Modules.GuildInfoSection.Motd:
			return tr("GUILD_MOTD")

		Modules.GuildInfoSection.Chronicle:
			return tr("GUILD_CHRONICLE")

	return tr("GUILD_INFO")



func _o45153a30() -> void :
	layout_draft = []

	for entry in StateHub.guild.info_sections:
		layout_draft.append({
			"section": int(entry.get("section", 0)), 
			"enabled": bool(entry.get("enabled", true))
		})



	if layout_draft.is_empty():
		for section in [Modules.GuildInfoSection.Motd, Modules.GuildInfoSection.About, 
				Modules.GuildInfoSection.Chronicle]:
			layout_draft.append({"section": section, "enabled": true})

	_o1539f855()


func _o1539f855() -> void :
	if not _o2efb44b4.visible:
		return

	var editable: bool = StateHub.guild._oddb622ac(Modules.GuildPermission.EditSettings)
	var last_index: int = layout_draft.size() - 1
	var shown: int = 0

	for entry in layout_draft:
		if entry.enabled:
			shown += 1

	for child in layout_rows.get_children():
		layout_rows.remove_child(child)
		child.queue_free()

	for index in range(layout_draft.size()):
		var entry: Dictionary = layout_draft[index]
		var row: GuildSectionElement = guild_section_element.instantiate() as GuildSectionElement

		layout_rows.add_child(row)

		row.update(entry.section, _od1d31e58(entry.section), entry.enabled, editable, shown <= 1, 
			index == 0, index == last_index)

		row.moved.connect(_of99bd853)
		row.toggled.connect(_o61a179a0)

	_o022d42f0.disabled = not editable


	UIManager._ocede837d(self)






func _of99bd853(section: int, offset: int) -> void :
	var from: int = _o84556467(section)
	var to: int = from + offset

	if from < 0 or to < 0 or to >= layout_draft.size():
		return



	var focused: Control = get_viewport().gui_get_focus_owner()
	var following: bool = focused != null and layout_rows.is_ancestor_of(focused)

	layout_draft.insert(to, layout_draft.pop_at(from))

	_o1539f855()

	if following:
		(layout_rows.get_child(to) as GuildSectionElement)._o2b75f2ec(offset)




func _o84556467(section: int) -> int:
	for index in range(layout_draft.size()):
		if layout_draft[index].section == section:
			return index

	return -1








func _o61a179a0(section: int, enabled: bool) -> void :
	for entry in layout_draft:
		if entry.section == section:
			entry.enabled = enabled
			break

	_o1539f855()


func _o453d2390() -> void :
	var payload: Dictionary = {"count_byte": layout_draft.size()}



	for index in range(layout_draft.size()):
		payload["section" + str(index) + "_byte"] = layout_draft[index].section
		payload["enabled" + str(index) + "_boolean"] = layout_draft[index].enabled

	Network.send(Packets.Guild, Opcodes.Guild.InfoSections, payload)







func _o2fb5e53a() -> void :
	if not _odcd8d1f5.visible:
		return

	var state: GuildState = StateHub.guild
	var is_owner: bool = state.owner == Modules.USERNAME

	prune_rank_name_drafts()

	_o2ac6e0b9()



	for child in ranks_list.get_children():
		if (child as GuildRankElement).name_input.has_focus():
			return

	for child in ranks_list.get_children():
		ranks_list.remove_child(child)
		child.queue_free()

	for rank in range(Modules.GuildRank.size()):
		var row: GuildRankElement = guild_rank_element.instantiate() as GuildRankElement

		ranks_list.add_child(row)

		var rank_name: String = state.rank_names[rank] if rank < state.rank_names.size() else ""
		var configurable: bool = rank != Modules._o37c9d382


		var renameable: bool = state._occ270b7d(rank) if configurable else is_owner

		row.update(rank, rank_name_drafts.get(rank, rank_name), state._o1b3573b4(rank), renameable, 
			configurable and state._occ270b7d(rank))

		row.name_edited.connect(_o0da8b0a1)
		row.name_submitted.connect(_od2a41a30)
		row.permissions_pressed.connect(_o51db4b99)









func _o52069479() -> void :
	var state: GuildState = StateHub.guild
	var is_owner: bool = state.owner == Modules.USERNAME
	var competitive: bool = state.type == Modules.GuildType.Competitive

	var mask: int = state.rank_permissions[editing_rank] if editing_rank < state.rank_permissions.size() else 0

	for child in permissions_list.get_children():
		permissions_list.remove_child(child)
		child.queue_free()

	for flag in range(Modules.GuildPermission.size()):
		var row: ListStaticCheckboxElement = _o7bf0e41d.instantiate() as ListStaticCheckboxElement

		permissions_list.add_child(row)

		var restricted: bool = Modules._od5da519b & (1 << flag) != 0
		var editable: bool = is_owner or ( not restricted and state._oddb622ac(flag))

		row.visible = competitive or Modules._o77f4ced7 & (1 << flag) == 0

		row.update(flag, tr(_o5bf69229(flag)))
		row._ob046165a(mask & (1 << flag) != 0)
		row.set_editable(editable)



func _o338bc3cf() -> void :
	if not guild_info_tasks.visible:
		return

	var state: GuildState = StateHub.guild
	var actionable: bool = state._oddb622ac(Modules.GuildPermission.AcceptGuildTasks)

	for child in task_offers_list.get_children():
		task_offers_list.remove_child(child)
		child.queue_free()

	for child in task_slots_list.get_children():
		task_slots_list.remove_child(child)
		child.queue_free()

	for offer in state.task_offers:
		var row: GuildTaskElement = guild_task_element.instantiate() as GuildTaskElement

		task_offers_list.add_child(row)

		row.update(offer, -1, actionable)
		row.accept_pressed.connect(_o76af5aa4)

	for slot in state.task_slots:
		var row: GuildTaskElement = guild_task_element.instantiate() as GuildTaskElement

		task_slots_list.add_child(row)

		if slot.get("occupied", false):
			row.update(slot, slot.index, actionable)
			row.cancel_pressed.connect(_o81fed2f6)
		else:

			row._o4682e421(slot.index, slot.get("cooldown_until", 0) > Time.get_unix_time_from_system() * 1000, 
				int(slot.get("cooldown_until", 0)))

	_oc1744cbd.visible = state.task_offers.is_empty()
	_oc676b6e7.visible = state.task_slots.is_empty()


	if _o9958aa63(pending_cancel_slot) != _of4fef594:
		retract_confirmation(_ode573bf1)


	task_purchase_sent_at = 0

	_o64114c0f()
	refresh_task_purchase_controls()


	UIManager._ocede837d(self)



func request_task_board() -> void :
	if not StateHub.guild.in_guild:
		return

	Network.send(Packets.Guild, Opcodes.Guild.TaskBoard)





func _o64114c0f() -> void :
	var state: GuildState = StateHub.guild
	var entitlement: int = maxi(state.task_slot_entitlement, 1)
	var ceiling: int = maxi(state.task_slot_max, entitlement)

	_o721630f8.text = tr("GUILD_TASK_SLOTS") % [entitlement, ceiling]
	_o9d0b3719.set_text(tr("GUILD_TASK_SLOTS_TOOLTIP") % ceiling)


	task_slot_buy_button.visible = state._oddb622ac(Modules.GuildPermission.PurchaseTaskSlot)

	if entitlement >= ceiling:
		task_slot_buy_button.text = tr("GUILD_TASK_SLOT_FULL")
		task_slot_buy_button.disabled = true
		_o1135777f.set_text(tr("GUILD_TASK_SLOT_FULL_TOOLTIP"))

		return

	task_slot_buy_button.disabled = false
	task_slot_buy_button.text = tr("GUILD_TASK_SLOT_BUY") % _oe11229b0(entitlement)
	_o1135777f.set_text(tr("GUILD_TASK_SLOT_BUY_TOOLTIP") % [_oe11229b0(entitlement), _o6d31eae3])





func refresh_task_purchase_controls() -> void :
	var state: GuildState = StateHub.guild
	var in_flight: bool = task_purchase_sent_at > 0 and Time.get_unix_time_from_system() * 1000.0 - task_purchase_sent_at < _o3636d12b


	if not in_flight:
		task_purchase_sent_at = 0

	_o695acec2 = _o008bb120()


	if state.task_purchase_size > 0:
		task_purchase_size_label.text = tr("GUILD_TASK_PURCHASE_SIZE") % state.task_purchase_size
	else:
		task_purchase_size_label.text = tr("GUILD_TASK_PURCHASE_NONE")

	task_purchase_button.text = tr("GUILD_TASK_PURCHASE") % state.task_purchase_price


	if not state._oddb622ac(Modules.GuildPermission.AcceptGuildTasks):
		task_purchase_button.disabled = true

		_o499ed060(tr("GUILD_TASK_PURCHASE_RIGHT_TOOLTIP"))

		return


	if state.task_purchase_size <= 0:
		task_purchase_button.disabled = true

		_o499ed060(tr("GUILD_TASK_PURCHASE_NONE_TOOLTIP"))

		return



	task_purchase_button.disabled = in_flight or _o695acec2

	_o499ed060(tr("GUILD_TASK_PURCHASE_TOOLTIP") % [
		state.task_purchase_size, state.task_purchase_price, _o85b80318, 
		_of145e56c
	])


func _o499ed060(text: String) -> void :
	task_purchase_tooltip.set_text(text)
	_ob9aa34d9.set_text(text)



func _o008bb120() -> bool:
	var due: int = StateHub.guild.task_refresh_due

	return due > 0 and due <= int(Time.get_unix_time_from_system() * 1000.0)



func _of5b56c6b() -> void :
	var state: GuildState = StateHub.guild
	var remaining: int = maxi(state.task_refresh_due - int(Time.get_unix_time_from_system() * 1000.0), 0)

	_ocbe85509 = state.task_purchase_price

	_oe38e9ee5.text = tr("GUILD_TASK_PURCHASE_CONFIRM") % [
		state.task_purchase_size, _ocbe85509, Utils._of3bb28bf(remaining)
	]

	task_purchase_confirm.open()



func _o6cd03845() -> void :
	task_purchase_confirm.close()

	Network.send(Packets.Guild, Opcodes.Guild.TaskPurchase, {
		"price_int" = _ocbe85509
	})

	task_purchase_sent_at = int(Time.get_unix_time_from_system() * 1000.0)

	refresh_task_purchase_controls()


func _o4af5f0c3() -> void :
	task_purchase_confirm.close()


func _o78555b08() -> void :
	task_info_popup.open()
	focus_overlay(task_info_popup)


func _oc2e9f99e() -> void :
	task_info_popup.close()



func _odd267df9() -> void :
	task_info_button.visible = guild_info.visible and guild_info_tasks.visible





func _oe11229b0(entitlement: int) -> int:
	return (entitlement - _o2783074b + 1) * _o6d31eae3



func _od17c547f() -> void :
	var state: GuildState = StateHub.guild



	if task_purchase_sent_at > 0 or _o695acec2 != _o008bb120():
		refresh_task_purchase_controls()

	if not guild_info_tasks.visible or state.task_refresh_due <= 0:
		task_refresh_label.visible = false

		return

	task_refresh_label.visible = true

	var remaining: int = state.task_refresh_due - int(Time.get_unix_time_from_system() * 1000.0)



	if remaining <= 0:
		task_refresh_label.text = tr("GUILD_TASK_REFRESH_SOON")

		return

	task_refresh_label.text = tr("GUILD_TASK_REFRESH") % Utils._of3bb28bf(remaining)





func _o086c3bce() -> void :
	var state: GuildState = StateHub.guild
	var entitlement: int = maxi(state.task_slot_entitlement, _o2783074b)

	_o31ab52d4.text = tr("GUILD_TASK_SLOT_CONFIRM") % [
		_oe11229b0(entitlement), entitlement + 1
	]

	task_slot_confirm.open()



func _o4f27b2fe() -> void :
	task_slot_confirm.close()

	Network.send(Packets.Guild, Opcodes.Guild.TaskSlot)


func _oc801920c() -> void :
	task_slot_confirm.close()


func _o76af5aa4(task_key: String) -> void :
	pending_task_key = task_key

	_o65fcbd18.text = tr("GUILD_TASK_ACCEPT_CONFIRM")
	task_accept_confirm.open()



func _o0442cf9e() -> void :
	task_accept_confirm.close()

	if pending_task_key == "":
		return

	Network.send(Packets.Guild, Opcodes.Guild.TaskAccept, {
		"task_key_string" = pending_task_key
	})

	pending_task_key = ""


func _o24aa4cac() -> void :
	pending_task_key = ""

	task_accept_confirm.close()



func _o81fed2f6(slot: int) -> void :
	pending_cancel_slot = slot
	_of4fef594 = _o9958aa63(slot)

	ask_confirmation(tr("GUILD_TASK_CANCEL_CONFIRM"), _ode573bf1, "GUILD_TASK_CANCEL")


func _ode573bf1() -> void :

	if _of4fef594 == "" or _o9958aa63(pending_cancel_slot) != _of4fef594:
		return

	Network.send(Packets.Guild, Opcodes.Guild.TaskCancel, {
		"slot_byte" = pending_cancel_slot
	})

	_of4fef594 = ""





func _o9958aa63(slot: int) -> String:
	for entry in StateHub.guild.task_slots:
		if entry.get("index", -1) == slot and entry.get("occupied", false):
			return entry.get("task_key", "")

	return ""



func request_rank_ladder() -> void :
	if not StateHub.guild.in_guild:
		return

	Network.send(Packets.Guild, Opcodes.Guild.Permissions)



func request_advertise_standing() -> void :

	if not StateHub.guild.in_guild:
		return

	Network.send(Packets.Guild, Opcodes.Guild.Advertise, {
		"action_byte" = 0
	})





func _o0da8b0a1(rank: int, rank_name: String) -> void :

	if rank_name == _o26168bb6(rank):
		rank_name_drafts.erase(rank)
	else:
		rank_name_drafts[rank] = rank_name

	_o2ac6e0b9()







func _od2a41a30(_rank: int = -1) -> void :

	if ranks_save.disabled:
		return

	var data: Dictionary = {"count_u8" = rank_name_drafts.size()}
	var index: int = 0


	for rank in rank_name_drafts:
		data["rank_%d_byte" % index] = rank
		data["name_%d_string" % index] = rank_name_drafts[rank]
		index += 1

	_o244902f2("GUILD_RANK_NAMES_SAVED", 1)

	Network.send(Packets.Guild, Opcodes.Guild.RankNames, data)




func _o26168bb6(rank: int) -> String:
	var names: Array = StateHub.guild.rank_names

	return names[rank] if rank < names.size() else ""


func prune_rank_name_drafts() -> void :
	for rank in rank_name_drafts.keys():

		if rank_name_drafts[rank] == _o26168bb6(rank):
			rank_name_drafts.erase(rank)


func _o2ac6e0b9() -> void :
	ranks_save.disabled = rank_name_drafts.is_empty() or rank_save_replies > 0





func _o244902f2(confirmation_key: String, replies: int) -> void :
	rank_save_key = confirmation_key
	rank_save_replies = replies

	_o2ac6e0b9()



func _o2a80be20() -> void :
	prune_rank_name_drafts()


	if rank_save_replies <= 0:
		return _o2ac6e0b9()

	rank_save_replies -= 1


	if rank_save_replies > 0:
		return

	var confirmation_key: String = rank_save_key

	rank_save_key = ""

	_o2ac6e0b9()

	show_notification(tr(confirmation_key))





func show_notification(message: String, colour: String = "") -> void :

	if rank_save_replies > 0:
		rank_save_replies = 0
		rank_save_key = ""

		_o2ac6e0b9()

	super (message, colour)



func _o51db4b99(rank: int) -> void :
	editing_rank = rank

	_ofe74b113.text = tr("GUILD_PERMISSIONS_RANK") % StateHub.guild._o4a230be5(rank)

	_o52069479()

	permissions_popup.open()

	focus_overlay(permissions_popup)








func _o5bf69229(flag: int) -> String:
	return "GUILD_PERMISSION_" + String(Modules.GuildPermission.keys()[flag]).to_snake_case().to_upper()



func _ofd4f7eb4() -> void :
	var mask: int = 0

	for child in permissions_list.get_children():
		var row: ListStaticCheckboxElement = child as ListStaticCheckboxElement

		if row._o976519b6():
			mask |= 1 << int(row.key)

	_o244902f2("GUILD_PERMISSIONS_SAVED", 1)

	Network.send(Packets.Guild, Opcodes.Guild.Permissions, {
		"rank_byte" = editing_rank, 
		"mask_long" = mask
	})

	permissions_popup.close()


func _o8e472cfe() -> void :
	permissions_popup.close()





func _od17511e2() -> int:
	var state: GuildState = StateHub.guild

	if state.type == Modules.GuildType.Competitive:
		return maxi(int(state.pricing.get("max_competitive_size", _ocb53524d)), state.member_cap)

	return state.pricing.get("max_social_size", 69)


func _o2fb03648() -> void :

	if guild_info.visible and StateHub.guild.identifier == chronicle_guild:
		return refresh_from_state()

	overview.hide()
	create_guild.hide()
	guild_info.show()

	guild_info_chat_log._oc03e62c3()
	_o4fba9346._oc03e62c3()

	_o4241f0e4 = false


	if StateHub.guild.identifier != chronicle_guild:
		chronicle_guild = StateHub.guild.identifier
		chronicle_page = 0


		rank_name_drafts.clear()
		rank_save_key = ""
		rank_save_replies = 0




	_o505c149d("info")

	refresh_from_state()








func render_members(members: Array) -> void :

	guild_info_member_count.text = str(members.size()) + "/" + str(_od17511e2())


	if not guild_info_roster.visible:
		pending_refresh = true

		return

	for child in guild_info_member_list.get_children():
		guild_info_member_list.remove_child(child)
		child.queue_free()

	CrashReporter._o7c0a0cef("guild_members", members.size())

	for member in members:
		var element: GuildMemberElement = guild_member_element.instantiate() as GuildMemberElement

		guild_info_member_list.add_child(element)

		element.update(member.username, member.get("server_id", -1), member.get("rank", -1), member.get("last_online", -1), member.get("join_date", -1), member.get("past_names", []), member.get("display_name", ""))



		element.pressed.connect(_o900561ee.bind(member.username))

	_o55a90afe()



	if selected_username != "" and _o52722c65(selected_username) == null:
		selected_username = ""
		guild_info_member_actions.close()




func _oc2249720(decoration: Dictionary) -> void :
	if not ("banner" in decoration and "outline" in decoration and "outline_colour" in decoration):
		return

	banner.texture = Resources._oe4aaab5f
	Utils._o163fc5af(banner, decoration.banner)

	var outline: int = int(decoration.outline)

	if Resources._o02eef470.has(outline):
		banner_outline.texture = Resources._o02eef470[outline]
		Utils._o163fc5af(banner_outline, decoration.outline_colour)



	var crest: int = int(decoration.get("crest", Modules.BannerCrests.None))

	banner_decoration.visible = Resources._oe2a22489.has(crest)

	if banner_decoration.visible:
		banner_decoration.texture = Resources._oe2a22489[crest]

		Utils._o163fc5af(banner_decoration, 
			decoration.get("crest_colour", Modules._oe86a8e83))



func _o55a90afe() -> void :
	var children: Array[Node] = guild_info_member_list.get_children()

	children.sort_custom( func(a: GuildMemberElement, b: GuildMemberElement):
		var a_off = a.server_id <= 0
		var b_off = b.server_id <= 0


		if a_off != b_off:
			return not a_off and b_off


		if a.rank != b.rank:
			return a.rank > b.rank


		if not a_off:
			if a.server_id != b.server_id:
				return a.server_id < b.server_id


		return a.join_date > b.join_date
	)


	for index in range(children.size()):
		guild_info_member_list.move_child(children[index], index)


func open() -> void :
	if not built:
		built = true

		_o2786e2f1()

	super.open()



func toggle() -> void :
	super.toggle()

	if visible:

		if pending_refresh:
			refresh_from_state()


		Network.send(Packets.Guild, Opcodes.Guild.Pricing)

		request_rank_ladder()

		timer.start(13)

		_o4c649a24()
	else:
		timer.stop()


func _o505c149d(type: String) -> void :

	for element in sidebar_elements:
		sidebar_elements[element].visible = element == type


	for button in sidebar_buttons:
		sidebar_buttons[button].set_pressed_no_signal(button == type)


	if type == "settings":
		request_rank_ladder()
		request_advertise_standing()
		_o45153a30()
	elif type == "tasks":
		request_task_board()
	elif type == "invites":
		request_outgoing_invites()
		request_guild_applications()

		render_invites()
		_o55e7c25c()
	elif type == "chat":


		if StateHub.guild.chat_history.is_empty():
			request_chat_history()

		_o4c4ef19e()
	elif type == "calendar":
		request_events()
		_ob1f5ea1d()
	elif type == "info":


		if pending_refresh:
			refresh_from_state()

		_of09ac981()
	elif type == "members":

		if pending_refresh:
			refresh_from_state()



func render_text() -> void :
	var state: GuildState = StateHub.guild

	_oda597678.text = state.motd if state.motd != "" else tr("GUILD_MOTD_EMPTY")
	_o9e5f8fba.text = state._oe743eadc if state._oe743eadc != "" else tr("GUILD_INFO_EMPTY")

	_o0dbd23fe(state)








func _o0dbd23fe(state: GuildState) -> void :
	if state.info_sections.is_empty():
		return


	var index: int = _o8ad52096.get_index() + 1

	for entry in state.info_sections:
		var block: Control = _ob96f86d5.get(int(entry.get("section", -1)))

		if block == null:
			continue

		block.visible = entry.get("enabled", true)


		block.get_parent().move_child(block, index)

		index += 1



func render_disband_warning() -> void :
	var disband_at: int = StateHub.guild.disband_at

	_o8ad52096.visible = disband_at > 0


	if disband_at <= 0:
		return


	if disband_at <= int(Time.get_unix_time_from_system() * 1000.0):
		disband_warning_text.text = tr("GUILD_DISBAND_WARNING_OVERDUE")
		return


	disband_warning_text.text = tr("GUILD_DISBAND_WARNING") % Utils._o3b94163b(disband_at).get_slice(" ", 0)



func _o423bfbb4() -> void :
	if not guild_info_info.visible:
		return

	for child in chronicle_list.get_children():
		chronicle_list.remove_child(child)
		child.queue_free()

	var rows: Array = StateHub.guild._od04645cb.get("rows", [])

	for row in rows:
		var element: GuildChronicleElement = guild_chronicle_element.instantiate() as GuildChronicleElement

		chronicle_list.add_child(element)

		element.update(row)

	_oc758ee0d.visible = rows.is_empty()


	_o55af07a1 = rows.size() >= _o11aac697

	_of316a206.text = str(chronicle_page + 1)
	_o12aee56d.disabled = chronicle_page == 0
	_oa9a504a6.disabled = not _o55af07a1


	UIManager._ocede837d(self)



func _ob1f5ea1d() -> void :
	if not guild_info_calendar.visible:
		return

	for child in calendar_list.get_children():
		calendar_list.remove_child(child)
		child.queue_free()

	var state: GuildState = StateHub.guild
	var settings: bool = state._oddb622ac(Modules.GuildPermission.EditSettings)

	for event in state.events:
		var element: GuildEventElement = guild_event_element.instantiate() as GuildEventElement

		calendar_list.add_child(element)


		element.update(event, settings or event.get("own", false))

		element.answer_pressed.connect(_o105ab942)
		element.remove_pressed.connect(_ob8641790)

	_o6ddc3c7e.visible = state.events.is_empty()

	UIManager._ocede837d(self)



func _of23fc89c() -> void :
	if not visible:
		return

	_o028a5e29()


	if StateHub.guild.in_guild:
		request_guild_applications()
	else:
		request_my_applications()




func _o318e6751(invitations: bool) -> void :
	showing_invitations = invitations

	_o0dc916f0.set_pressed_no_signal( not invitations)
	_oc7dd49be.set_pressed_no_signal(invitations)

	_o0af9f607.visible = not invitations
	_o634eb9f7.visible = invitations


	_o2fa7d465( not invitations)


	if invitations:
		request_my_applications()

	render_invites()
	_o55e7c25c()

	UIManager._ocede837d(self)




func _o2fa7d465(shown: bool) -> void :
	page_left.get_parent().visible = shown






func render_invites() -> void :
	var state: GuildState = StateHub.guild
	var incoming: Array = state._o4fcd34bd(false)
	var waiting: int = incoming.size() + state._o509566de(false).size()


	for row_key in awaiting_invites.keys():
		if not state._oe877c19f.has(row_key) and not state.outgoing_invites.has(row_key):
			awaiting_invites.erase(row_key)


	_oc7dd49be.text = tr("G_I_TAB_INVITATIONS") if waiting == 0\
	else tr("G_I_TAB_INVITATIONS_COUNT") % waiting

	if _o634eb9f7.visible:
		build_invite_rows(_o00f319fd, incoming, _o286b397a, false)

	if guild_info_invites.visible:
		build_invite_rows(_o4d6a59a9, state._o4fcd34bd(true), _o85f34206, true)







func build_invite_rows(list: VBoxContainer, rows: Array, empty: Label, outgoing: bool) -> void :
	for child in list.get_children():
		list.remove_child(child)
		child.queue_free()

	for row in rows:
		var element: GuildInviteElement = guild_invite_element.instantiate() as GuildInviteElement

		list.add_child(element)

		var data: Dictionary = row.duplicate()

		data["outgoing"] = outgoing

		element.populate(data)
		element.resolved.connect(_oeea57d95)
		element.answer_expired.connect(_o26e260d1)
		element.profile_requested.connect(profile_requested.emit)


		if awaiting_invites.has(element.key):
			element.mark_awaiting()

	empty.visible = rows.is_empty()



	_o9c60a47c(list).visible = not rows.is_empty()

	UIManager._ocede837d(self)





func _o9c60a47c(list: VBoxContainer) -> Control:
	var parent: Node = list.get_parent()


	if parent is ScrollContainer:
		return parent as Control

	return list


func _o55e7c25c() -> void :
	var state: GuildState = StateHub.guild
	var waiting: Array = state._o509566de(true)


	for row_key in awaiting_applications.keys():
		if not state._o24f696d5.has(row_key) and not state.applications_guild.has(row_key):
			awaiting_applications.erase(row_key)

	_o6f48bfe6()

	if _o634eb9f7.visible:
		build_application_rows(_o0bece759, state._o509566de(false), _od6c5fef6, false)


	if not guild_info_invites.visible or not _o3b62d6a8.visible:
		return

	build_application_rows(_oec47dbfd, waiting, _o9ed89f7a, true)


	var approving: bool = state.join_policy == Modules.GuildJoinPolicy.Approval

	_o9ed89f7a.visible = waiting.is_empty() and approving
	_oe96077a1.visible = waiting.is_empty() and not approving







func build_application_rows(list: VBoxContainer, rows: Array, empty: Label, guild_side: bool) -> void :
	for child in list.get_children():
		list.remove_child(child)
		child.queue_free()

	for row in rows:
		var element: GuildApplicationElement = guild_application_element.instantiate() as GuildApplicationElement

		list.add_child(element)

		var data: Dictionary = row.duplicate()

		data["guild_side"] = guild_side

		element.populate(data)
		element.approve_pressed.connect(_od0e79086.bind(Modules.ApplicationAction.Approve))
		element.decline_pressed.connect(_od0e79086.bind(Modules.ApplicationAction.Decline))
		element.withdraw_pressed.connect(_od0e79086.bind(Modules.ApplicationAction.Withdraw))
		element.answer_expired.connect(_o893d3d7a)
		element.profile_requested.connect(profile_requested.emit)


		if awaiting_applications.has(element.key):
			element.mark_awaiting()

	empty.visible = rows.is_empty()
	_o9c60a47c(list).visible = not rows.is_empty()

	UIManager._ocede837d(self)


func _o6f48bfe6() -> void :
	var waiting: int = StateHub.guild._o0ae24979()

	_o0647d294.visible = waiting > 0
	_o0647d294.text = str(waiting)



func _oe9f7ad7b() -> void :
	var state: GuildState = StateHub.guild
	var count: int = state.pricing.get("advertise_slots", _of6613941)
	var cost: int = state.pricing.get("advertise_cost", _od1e8f369)
	var hours: int = state.pricing.get("advertise_hours", _oc135c01b)


	while _o75fc49d0.get_child_count() < count:
		var element: GuildPromotedElement = guild_promoted_element.instantiate() as GuildPromotedElement

		_o75fc49d0.add_child(element)

		element.pressed.connect(handle_guild_pressed)
		element.lapsed.connect(_oaab996b0)

	while _o75fc49d0.get_child_count() > count:
		var extra: Node = _o75fc49d0.get_child(_o75fc49d0.get_child_count() - 1)

		_o75fc49d0.remove_child(extra)
		extra.queue_free()

	for i in range(count):
		var slot: GuildPromotedElement = _o75fc49d0.get_child(i) as GuildPromotedElement


		if i < state._ofe7c2853.size():
			slot.populate(state._ofe7c2853[i])
		else:
			slot.clear(cost, hours)

	UIManager._ocede837d(self)



func _o74fd39f2() -> void :
	if not visible:
		return

	var lapsed: bool = false


	for list in [_o00f319fd, _o4d6a59a9, _o0bece759, _oec47dbfd]:
		if not list.is_visible_in_tree():
			continue

		for element in list.get_children():
			element._o822e5df5()

			if not StateHub.guild._o94049f47({"expires_at": element.expires_at}):
				lapsed = true


	if lapsed:
		render_invites()
		_o55e7c25c()


	if _o75fc49d0.is_visible_in_tree():
		for slot in _o75fc49d0.get_children():
			slot._o822e5df5()


	if _o03cf1c27.is_visible_in_tree():
		refresh_advertise_controls()


	if _o8ad52096.is_visible_in_tree():
		render_disband_warning()





func _oeea57d95(row_key: String, action: int) -> void :
	awaiting_invites[row_key] = true

	Network.send(Packets.Guild, Opcodes.Guild.InviteResolve, {
		"action_byte" = action, 
		"key_string" = row_key
	})




func _o26e260d1(row_key: String) -> void :
	awaiting_invites.erase(row_key)


func _o028a5e29() -> void :
	Network.send(Packets.Guild, Opcodes.Guild.Invites, {
		"direction_byte" = Modules.InviteDirection.Incoming
	})


func request_outgoing_invites() -> void :
	if not StateHub.guild.in_guild:
		return

	Network.send(Packets.Guild, Opcodes.Guild.Invites, {
		"direction_byte" = Modules.InviteDirection.Outgoing
	})





func _od0e79086(row_key: String, action: int) -> void :
	awaiting_applications[row_key] = true

	Network.send(Packets.Guild, Opcodes.Guild.ApplicationResolve, {
		"action_byte" = action, 
		"key_string" = row_key
	})




func _o893d3d7a(row_key: String) -> void :
	awaiting_applications.erase(row_key)


func request_my_applications() -> void :
	Network.send(Packets.Guild, Opcodes.Guild.Applications, {
		"direction_byte" = Modules.ApplicationDirection.Mine
	})


func request_guild_applications() -> void :
	var state: GuildState = StateHub.guild

	if not state.in_guild or not state._oddb622ac(Modules.GuildPermission.ApproveRequests):
		return

	Network.send(Packets.Guild, Opcodes.Guild.Applications, {
		"direction_byte" = Modules.ApplicationDirection.Guild
	})


func request_events() -> void :
	if not StateHub.guild.in_guild:
		return

	Network.send(Packets.Guild, Opcodes.Guild.Events)


func _of09ac981() -> void :
	if not StateHub.guild.in_guild:
		return

	Network.send(Packets.Guild, Opcodes.Guild.Chronicle, {
		"page_short" = chronicle_page
	})





func _o881eab94(direction: int) -> void :
	var target: int = chronicle_page + direction

	if target < 0 or (direction > 0 and not _o55af07a1):
		return

	chronicle_page = target

	_of09ac981()




func _od5577eb7(field: int) -> void :
	pending_text_field = field

	var state: GuildState = StateHub.guild

	_oa92b9a48.text = "EDIT"
	_o0c855372.text = state.motd if field == Modules.GuildTextField.Motd else state._oe743eadc
	_o0c855372.max_length = _o762bf034 if field == Modules.GuildTextField.Motd else _o53abfb58
	motd_prompt_error.hide()

	motd_prompt.open()
	focus_overlay(motd_prompt)

	TextEntry.request(_o0c855372, "EDIT")



func _of8b77e8f(_value: String = "") -> void :
	var text: String = _o0c855372.text.strip_edges()
	var cap: int = _o762bf034 if pending_text_field == Modules.GuildTextField.Motd else _o53abfb58

	if text.length() > cap:
		motd_prompt_error.show()

		return

	Network.send(Packets.Guild, Opcodes.Guild.Motd, {
		"field_byte" = pending_text_field, 
		"text_string" = text
	})

	motd_prompt.close()


func _o66d3978b() -> void :
	motd_prompt.close()


func _o75c52ba7() -> void :
	TextEntry.request(_o0c855372, "EDIT")


func _o085829d5() -> void :
	event_prompt_title.text = ""
	_o4dfd5d57.text = ""
	_oe0515d9f.text = ""
	event_prompt_error.hide()

	_o361cf1bd(Modules.GuildEventType.Event)

	event_prompt.open()
	focus_overlay(event_prompt)

	TextEntry.request(event_prompt_title, "GUILD_EVENT_TITLE")




func _o361cf1bd(type: int) -> void :
	pending_event_type = type

	_oa673a702.set_pressed_no_signal(type == Modules.GuildEventType.Event)
	_o01aa85cd.set_pressed_no_signal(type == Modules.GuildEventType.Announcement)



func _o99092c80(_value: String = "") -> void :
	var title: String = event_prompt_title.text.strip_edges()
	var starts_at: int = Utils._o45cdeadf(_oe0515d9f.text)

	if title.is_empty() or starts_at <= 0 or starts_at <= int(Time.get_unix_time_from_system() * 1000.0):
		event_prompt_error.show()

		return

	Network.send(Packets.Guild, Opcodes.Guild.Events, {
		"action_byte" = Modules.GuildEventAction.Create, 
		"type_byte" = pending_event_type, 
		"title_string" = title, 
		"detail_string" = _o4dfd5d57.text.strip_edges(), 
		"startsAt_long" = starts_at
	})

	event_prompt.close()


func _oda42c40a() -> void :
	event_prompt.close()


func _oc92e654c() -> void :
	TextEntry.request(event_prompt_title, "GUILD_EVENT_TITLE")


func _odb036237() -> void :
	TextEntry.request(_o4dfd5d57, "GUILD_EVENT_DETAIL")


func _o2dfa7e43() -> void :
	TextEntry.request(_oe0515d9f, "GUILD_EVENT_STARTS_HINT")





func _o105ab942(event_id: int, status: int) -> void :
	Network.send(Packets.Guild, Opcodes.Guild.Events, {
		"action_byte" = Modules.GuildEventAction.Rsvp, 
		"eventId_long" = event_id, 
		"status_byte" = status
	})




func _ob8641790(event_id: int) -> void :
	Network.send(Packets.Guild, Opcodes.Guild.Events, {
		"action_byte" = Modules.GuildEventAction.Delete, 
		"eventId_long" = event_id
	})








func handle_channel_pressed(channel: int) -> void :
	chat_channel = channel

	var officer: bool = channel == Modules.GuildChatChannel.Officer

	_of364daf4.set_pressed_no_signal( not officer)
	_o1567b58d.set_pressed_no_signal(officer)

	guild_info_chat_log.visible = not officer
	_o4fba9346.visible = officer

	refresh_chat_input()









func refresh_chat_input() -> void :
	var officer: bool = chat_channel == Modules.GuildChatChannel.Officer
	var may_speak: bool = not officer\
	or StateHub.guild._oddb622ac(Modules.GuildPermission.OfficerSpeak)

	guild_info_chat_input.editable = may_speak

	if not may_speak:
		guild_info_chat_input.placeholder_text = "GUILD_OFFICER_CHAT_LOCKED"
		return

	guild_info_chat_input.placeholder_text = "GUILD_OFFICER_CHAT_HINT" if officer else "GUILD_CHAT_HINT"




func _oddad40ca() -> void :
	guild_info_sidebar.visible = guild_info.visible



	for element in [guild_info_member_count, _o349b4fff]:
		element.visible = guild_info.visible

	_o48098647()
	_odd267df9()










func _o2a4525bc(state: GuildState) -> void :
	guild_info_progress_fill.value = clampf(state.percentage * 100.0, 0.0, 100.0)


	if state.level_requirement <= 0:
		guild_info_progress_value.text = tr("GUILD_LEVEL_MAX")
	else:
		guild_info_progress_value.text = "%s / %s" % [
			Utils._o3d1535ca(state.level_experience), 
			Utils._o3d1535ca(state.level_requirement)
		]


	_o1307c6c0._oc2ca97f6("%.2f%%" % (state.percentage * 100.0))

func _o48098647() -> void :
	var competitive: bool = StateHub.guild.type == Modules.GuildType.Competitive

	_o9700a0ff.visible = guild_info.visible and competitive
	_o1307c6c0.visible = guild_info.visible and competitive




func _od3bc7807() -> void :
	create_button.visible = overview.visible


func _o56fc8f7f() -> void :

	guild_info.hide()
	create_guild.hide()

	overview.show()


	_o505c149d("info")



	banner_colour = Modules._oe86a8e83
	outline_type = Modules.GuildOutline.StyleFive
	outline_colour = Modules._oe4a1bf7f
	banner_crest = Modules.BannerCrests.None
	crest_colour = Modules._oe86a8e83


	_o2c84322b()

	await get_tree().process_frame




	_o4c649a24()


func _o5f2c8408() -> void :
	create_guild.show()

	create_guild_input.text = ""


	select_join_policy(_od8448436, Modules.GuildJoinPolicy.Everyone)

	editing_banner = false

	_occ27d7e0()
	handle_type_social()
	set_error_message()


func handle_type_social() -> void :
	set_selected_type(Modules.GuildType.Social)


func handle_type_competitive() -> void :
	set_selected_type(Modules.GuildType.Competitive)



func set_selected_type(type: Modules.GuildType) -> void :
	selected_type = type

	_o82843ed3.set_pressed_no_signal(type == Modules.GuildType.Social)
	_o1117a76f.set_pressed_no_signal(type == Modules.GuildType.Competitive)

	_o43e083bf()







func _o43e083bf() -> void :
	var pricing: Dictionary = StateHub.guild.pricing

	if editing_banner:
		create_price_label.text = tr("GUILD_CREATE_PRICE") % Utils._odaa9ab7d(pricing.get("redecorate_cost", _o8fb6d954))
		_o7c467cd8.visible = false
		return

	_o7c467cd8.visible = true

	var competitive: bool = selected_type == Modules.GuildType.Competitive

	var cap: int = pricing.get("max_competitive_size", 25) if competitive else pricing.get("max_social_size", 69)

	var cost: int = pricing.get("competitive_create_cost", _o95d82742) if competitive\
	else pricing.get("create_cost", _o055aa312)

	create_price_label.text = tr("GUILD_CREATE_PRICE") % Utils._odaa9ab7d(cost)
	_o2add2a64.text = tr("GUILD_CAP_HINT") % cap



	_o8e73155f(_o7c467cd8, competitive)






func _o8e73155f(list: VBoxContainer, competitive: bool) -> void :
	for row in list.get_children():
		if not _ofed60565.has(row.name):
			continue

		var competitive_has: bool = _ofed60565[row.name]
		var has: bool = competitive_has if competitive else not competitive_has



		var mark: TextureRect = row.find_child("Mark", true, false) as TextureRect


		if mark == null:
			Log.error("Feature row %s carries no mark." % row.name, "Guilds")

			continue

		mark.texture = Resources._o27af2ef2 if has else Resources._o5fc7a1f6



func handle_edit_banner() -> void :
	editing_banner = true

	guild_info.hide()
	create_guild.show()

	set_error_message()
	_occ27d7e0()


	var decoration: Dictionary = StateHub.guild.decoration

	banner_colour = decoration.get("banner", banner_colour)
	outline_type = decoration.get("outline", outline_type)
	outline_colour = decoration.get("outline_colour", outline_colour)
	banner_crest = decoration.get("crest", banner_crest)
	crest_colour = decoration.get("crest_colour", crest_colour)



	_o77da2cee = _od60b1d79()

	_o2c84322b()
	handle_banner_create()







func _o4ddb254d() -> void :
	editing_banner = false

	create_guild.hide()
	guild_info.show()

	_occ27d7e0()
	_oc2249720(StateHub.guild.decoration)


func _occ27d7e0() -> void :
	create_guild_input.visible = not editing_banner
	_oae5f723f.visible = not editing_banner
	_oa79f8952.visible = not editing_banner



	_o543334ef.show()
	_o2add2a64.visible = not editing_banner

	create_confirm_button.text = "GUILD_BANNER_SAVE" if editing_banner else "CREATE"



	_ob081b543()

	_o43e083bf()



func _o2786e2f1() -> void :
	for preset in Modules._o09c07747:
		var colour_button: GuildColourButton = guild_colour_button.instantiate() as GuildColourButton

		_o4b730af7.add_child(colour_button)




		var full_intensity: Color = Color(preset, 1.0)


		colour_button.set_colour(full_intensity)


		colour_button.pressed.connect(_o61f1d1e6.bind(full_intensity))

	_o95f7935f = guild_colour_button.instantiate() as GuildColourButton

	_o4b730af7.add_child(_o95f7935f)

	_o95f7935f.set_custom(true)
	_o95f7935f.set_colour(_o74a2a5a4())
	_o95f7935f.pressed.connect(_o734f3e6c)


func _o3c6b2a4a() -> Player:
	var game: Game = get_tree().current_scene as Game

	return game.player if game else null




func _oad5c3b57() -> bool:
	var player: Player = _o3c6b2a4a()

	return player != null and player._o7cca90d3()



func _o734f3e6c() -> void :
	var unlocked: bool = _oad5c3b57()



	custom_colour_popup._od582a82b(unlocked)


	custom_colour_popup.preview.visible = unlocked




	custom_colour = _o74a2a5a4()
	_obc675997 = custom_colour



	Utils._o163fc5af(_oe754e8f9, custom_colour)

	custom_colour_popup._oe7e49a83(custom_colour)
	focus_overlay(custom_colour_popup)




func _oa9dfbee8(colour: Color) -> void :
	custom_colour = colour

	Utils._o163fc5af(_oe754e8f9, colour)
	_o61f1d1e6(colour)


func _o30c68984() -> void :
	custom_colour_popup.close()

	_o61f1d1e6(custom_colour)





func _oc1b00fa0() -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	game.interface.toggle("in_app_store")



func _o237b510e() -> void :
	custom_colour_popup.close()

	_o61f1d1e6(_obc675997)


func set_error_message(message: String = "") -> void :
	create_error_message.text = message


func _o40f2c40b() -> void :

	banner_crest_icon.visible = Resources._of6c1980c.has(banner_crest)

	if not banner_crest_icon.visible:
		return

	banner_crest_icon.texture = Resources._of6c1980c[banner_crest]



	Utils._o163fc5af(banner_crest_icon, crest_colour)


func _o49394fcc() -> void :
	if not Resources._o4c1805c1.has(outline_type):
		return

	_o59bcedc7.texture = Resources._o4c1805c1[outline_type]



	Utils._o163fc5af(_o59bcedc7, outline_colour)




func populate_row(row: Node, data: Dictionary) -> void :
	(row as GuildElement).update(data.name, data.members, data.decoration, int(data.policy), int(data.max_size))


func _o4ad0108a(row_key: String) -> void :
	handle_guild_pressed(row_key)





func handle_guild_pressed(guild_identifier: String) -> void :
	var guild: Dictionary = _o45a30a6f(guild_identifier)


	if int(guild.get("policy", Modules.GuildJoinPolicy.Everyone)) == Modules.GuildJoinPolicy.Approval:
		open_apply_prompt(guild_identifier, str(guild.get("name", guild_identifier)))
		return

	_o5c54bf79(guild_identifier)




func _o45a30a6f(guild_identifier: String) -> Dictionary:
	var state: GuildState = StateHub.guild

	for entry in state.guild_list + state._ofe7c2853:
		if entry.get("identifier", "") == guild_identifier:
			return entry

	return {}





func open_apply_prompt(guild_identifier: String, guild_name: String) -> void :
	pending_apply_identifier = guild_identifier

	apply_prompt.set_title(tr("GUILD_APPLICATION_APPLY_TITLE") % guild_name)
	_o603a5e3e.text = ""

	apply_prompt.open()
	focus_overlay(apply_prompt)

	TextEntry.request(_o603a5e3e, "GUILD_APPLICATION_APPLY_NOTE_HINT")



func _o27b3071c(_value: String = "") -> void :

	if pending_apply_identifier.is_empty():
		apply_prompt.close()
		return

	Network.send(Packets.Guild, Opcodes.Guild.Apply, {
		"identifier_string" = pending_apply_identifier, 
		"note_string" = _o603a5e3e.text.strip_edges()
	})

	pending_apply_identifier = ""

	apply_prompt.close()
	_o318e6751(true)


func _o6c8ab506() -> void :
	pending_apply_identifier = ""

	apply_prompt.close()


func _o1af1df42() -> void :
	TextEntry.request(_o603a5e3e, "GUILD_APPLICATION_APPLY_NOTE_HINT")





func select_join_policy(dropdown: DropdownElement, policy: int) -> void :
	var index: int = dropdown.get_item_index(policy)


	if index >= 0 and dropdown.selected != index:
		dropdown.select(index)




func _od31f3ab8(index: int) -> void :
	var policy: int = _o65cc06aa.get_item_id(index)


	if policy == StateHub.guild.join_policy:
		return

	Network.send(Packets.Guild, Opcodes.Guild.JoinPolicy, {
		"policy_byte" = policy
	})


func handle_error(info: Dictionary) -> void :

	select_join_policy(_o65cc06aa, StateHub.guild.join_policy)


	if task_purchase_sent_at > 0:
		task_purchase_sent_at = 0

		refresh_task_purchase_controls()


	if not "message" in info:
		return

	var message: String = Utils._o21becd7d(info.message)




	if create_guild.visible:
		return set_error_message(message)

	show_notification(message)



func _o469bd163(info: Dictionary) -> void :


	var channel: int = int(info.get("channel", Modules.GuildChatChannel.Guild))
	var prefix: String = _od09ba9e9(info.source)

	var colour: String = info.colour if Utils._oc3bfad7f(info.colour) else "green"
	var message: String = Utils._o67e8cf1d(Utils._o17a407cb(Utils._o21becd7d(info.message)))

	_o7d20aa19(channel)._ocd48ef25("[color=" + colour + "]" + prefix + message + "[/color]" + "\n", 
		_o1987ed58, Utils._o51c6e871(info.get("name_icons", [])))






func _oc09a36da() -> void :
	var history: Array = StateHub.guild.chat_history



	if _o4241f0e4 or history.is_empty():
		return _o4c4ef19e()

	_o4241f0e4 = true


	guild_info_chat_log._oc03e62c3()
	_o4fba9346._oc03e62c3()

	for line in history:
		append_chat_line(line.get("username", ""), line.get("message", ""), int(line.get("channel", 0)))





func _o7d20aa19(channel: int) -> GuildChatLog:
	if channel == Modules.GuildChatChannel.Officer:
		return _o4fba9346

	return guild_info_chat_log






func append_chat_line(source: String, body: String, channel: int) -> void :
	var officer: bool = channel == Modules.GuildChatChannel.Officer
	var colour: String = Modules._od49123a8 if officer else "green"
	var safe: String = Utils._o67e8cf1d(Utils._o17a407cb(Utils._o21becd7d(body)))

	_o7d20aa19(channel)._ocd48ef25("[color=" + colour + "]" + _od09ba9e9(source)
		+ safe + "[/color]" + "\n", _o1987ed58)












func _od09ba9e9(source: String) -> String:
	if source.is_empty() or source == Modules._o05a76c2f:
		return Utils._o17a407cb(tr("GUILD_CHAT_SERVER")) + " "

	return Utils._o17a407cb(source) + ": "



func request_chat_history() -> void :
	if not StateHub.guild.in_guild:
		return

	Network.send(Packets.Guild, Opcodes.Guild.ChatHistory)




func _o4c4ef19e() -> void :
	guild_info_chat_log._oddf0759b()
	_o4fba9346._oddf0759b()



func _o4c649a24() -> void :

	if not visible or not _o5d4bf811():
		return

	_oaab996b0()


func handle_page_left() -> void :
	if page == 0:
		return

	page -= 1
	_oaab996b0()


func handle_page_right() -> void :
	if page == max_page:
		return

	page += 1
	_oaab996b0()


func _oaab996b0() -> void :
	Network.send(Packets.Guild, Opcodes.Guild.List, {
		"page_byte" = page
	})


func handle_create() -> void :
	overview.hide()
	_o5f2c8408()



func handle_create_confirm() -> void :
	set_error_message()



	if editing_banner:
		return _o71bddc78()


	var guild_name: String = create_guild_input.text.strip_edges()

	var pricing: Dictionary = StateHub.guild.pricing
	var min_length: int = pricing.get("name_min_length", 3)
	var max_length: int = pricing.get("name_max_length", 16)

	if guild_name.length() < min_length or guild_name.length() > max_length:
		return set_error_message(Utils._o21becd7d("guilds:NAME_LENGTH;min=" + str(min_length) + ";max=" + str(max_length)))

	Network.send(Packets.Guild, Opcodes.Guild.Create, {
		"name_string" = guild_name, 
		"colour_int" = Utils._o7b2b31b3(banner_colour), 
		"outline_byte" = outline_type, 
		"outlineColour_int" = Utils._o7b2b31b3(outline_colour), 
		"crest_byte" = banner_crest, 
		"crestColour_int" = Utils._o7b2b31b3(crest_colour), 
		"policy_byte" = _od8448436.get_selected_id(), 
		"type_byte" = selected_type
	})






func _od60b1d79() -> Dictionary:
	return {
		"colour": Utils._o7b2b31b3(banner_colour), 
		"outline": outline_type, 
		"outline_colour": Utils._o7b2b31b3(outline_colour), 
		"crest": banner_crest, 
		"crest_colour": Utils._o7b2b31b3(crest_colour)
	}


func _of4a095ff() -> bool:
	return _od60b1d79() != _o77da2cee






func _ob081b543() -> void :
	create_confirm_button.disabled = editing_banner and not _of4a095ff()


func _o71bddc78() -> void :

	if not _of4a095ff():
		return _o4ddb254d()

	Network.send(Packets.Guild, Opcodes.Guild.Banner, {
		"colour_int" = Utils._o7b2b31b3(banner_colour), 
		"outline_byte" = outline_type, 
		"outlineColour_int" = Utils._o7b2b31b3(outline_colour), 
		"crest_byte" = banner_crest, 
		"crestColour_int" = Utils._o7b2b31b3(crest_colour)
	})

	_o4ddb254d()


func handle_create_back() -> void :

	if editing_banner:
		return _o4ddb254d()

	_o56fc8f7f()


func handle_banner_create() -> void :
	select_colour_target("banner")


func handle_outline_create() -> void :
	select_colour_target("outline")


func handle_crest_create() -> void :
	select_colour_target("crest")





func select_colour_target(target: String) -> void :
	colour_type = target

	_o1721459a.set_pressed_no_signal(target == "banner")
	_ofbfb31f2.set_pressed_no_signal(target == "outline")
	_o60c3ee75.set_pressed_no_signal(target == "crest")

	_o1a5af976()


func _o74a2a5a4() -> Color:
	match colour_type:
		"outline":
			return outline_colour

		"crest":
			return crest_colour

	return banner_colour



func handle_crest_left() -> void :
	handle_crest_create()

	banner_crest = _o3738150e - 1 if banner_crest == 0 else banner_crest - 1

	_o2c84322b()


func handle_crest_right() -> void :
	handle_crest_create()

	banner_crest = 0 if banner_crest == _o3738150e - 1 else banner_crest + 1

	_o2c84322b()


func handle_left_create() -> void :

	handle_outline_create()


	if outline_type == 0:
		outline_type = _oa6df0e85 - 1 as Modules.BannerOutline
	else:
		outline_type -= 1


	_o2c84322b()


func handle_right_create() -> void :

	handle_outline_create()


	if outline_type == _oa6df0e85 - 1:
		outline_type = 0 as Modules.BannerOutline
	else:
		outline_type += 1


	_o2c84322b()




func _o61f1d1e6(chosen: Color) -> void :

	match colour_type:
		"banner":
			banner_colour = chosen

		"outline":
			outline_colour = chosen

		"crest":
			crest_colour = chosen

	_o2c84322b()








func _o2c84322b() -> void :
	banner.texture = Resources._oe4aaab5f
	Utils._o163fc5af(banner, banner_colour)

	if Resources._o02eef470.has(outline_type):
		banner_outline.texture = Resources._o02eef470[outline_type]
		Utils._o163fc5af(banner_outline, outline_colour)


	banner_decoration.visible = Resources._oe2a22489.has(banner_crest)

	if banner_decoration.visible:
		banner_decoration.texture = Resources._oe2a22489[banner_crest]
		Utils._o163fc5af(banner_decoration, crest_colour)

	_o49394fcc()
	_o40f2c40b()




	_o46c47cbf.texture = Resources._o9bb94a34

	Utils._o163fc5af(_o46c47cbf, banner_colour)

	_o1a5af976()
	_ob081b543()





func _o1a5af976() -> void :
	if _o95f7935f == null:
		return

	_o95f7935f.set_colour(_o74a2a5a4())



func _o5c54bf79(guild_identifier: String) -> void :
	Network.send(Packets.Guild, Opcodes.Guild.Join, {
		"identifier_string" = guild_identifier
	})


func _o0c2e79c0() -> void :
	Network.send(Packets.Guild, Opcodes.Guild.Leave)


func handle_text_submitted(new_text: String) -> void :

	if len(new_text) == 0:
		return


	Network.send(Packets.Guild, Opcodes.Guild.Chat, {
		"message_string" = new_text, 
		"channel_byte" = chat_channel
	})


	guild_info_chat_input.text = ""


func _oe0af73c8() -> void :
	guild_info_invite.open()
	focus_overlay(guild_info_invite)

	TextEntry.request(_o5bbb79ad, "GUILD_INVITE_HINT")


func _oc19ff999(_value: String = "") -> void :

	if len(_o5bbb79ad.text) == 0:
		return

	Network.send(Packets.Guild, Opcodes.Guild.Invite, {
		"username_string" = _o5bbb79ad.text
	})


	guild_info_invite.close()


func _ob41961e9() -> void :
	guild_info_invite.close()







func _o900561ee(username: String) -> void :
	selected_username = username

	var member: GuildMemberElement = _o52722c65(username)

	_o79207aaf.text = member._o9a0d7d08() if member\
	else Utils._o8a5fe642(username)

	_o0ce79258(member, username)
	_of6fdeb87(member, username)
	_o6e0834a6()

	guild_info_member_actions.open()







func _o6e0834a6() -> void :
	var height: int = _o863f0c59


	if member_former_names.visible:
		height += _oc9b58c34 * 2

	guild_info_member_actions.frame_size = Vector2(_of48e90e6, height)
	guild_info_member_actions.apply_frame_size()





func _o0ce79258(member: GuildMemberElement, username: String) -> void :
	var state: GuildState = StateHub.guild
	var rank: int = member.rank if member else Modules.GuildRank.Fledgling

	_oe23d3780.texture = Resources._of1e534e9(rank)
	_o45797ca4.set_value(state._o4a230be5(rank))


	if member and member._o37bfe348():
		member_status_row.set_value(tr("WORLD") % member.server_id)
		member_status_row._o46d83e04(GuildMemberElement._o7a1ad110\
		if member.server_id == Modules._o883cb6b7 else GuildMemberElement._ofb37561c)
	else:
		member_status_row.set_value(tr("OFFLINE"))
		member_status_row._o46d83e04(GuildMemberElement._oa2ae8886)

	_o5871faab.set_value(Utils._o2007cefe(member._oef48318b()) if member else "")


	if member and member._o37bfe348():
		member_activity_row.set_value(tr("GUILD_MEMBER_ONLINE_NOW"))
	else:
		member_activity_row.set_value(Utils._o2007cefe(member._o732f95ec()) if member else "")

	_o5feafecf(member, username)





func _o5feafecf(member: GuildMemberElement, username: String) -> void :
	var shown: String = member._o9a0d7d08() if member else Utils._o8a5fe642(username)
	var former: PackedStringArray = _o784a9b68(member.past_names if member else [], shown)


	member_former_names.visible = not former.is_empty()

	if member_former_names.visible:
		member_former_names.text = tr("PREVIOUS_NAME") % ", ".join(former)








func _o784a9b68(past_names: Array, shown: String) -> PackedStringArray:
	var names: PackedStringArray = PackedStringArray()

	for entry in past_names:
		var formatted: String = Utils._o8a5fe642(str(entry))

		if formatted.to_lower() != shown.to_lower():
			names.append(formatted)

	return names










func _of6fdeb87(member: GuildMemberElement, username: String) -> void :
	var state: GuildState = StateHub.guild
	var rank: int = member.rank if member else Modules.GuildRank.Fledgling


	var reachable: bool = username != Modules.USERNAME and state._occ270b7d(rank)

	_o2c58044c.visible = reachable and state._oddb622ac(Modules.GuildPermission.Promote)
	_ob94f2aa6.visible = reachable and state._oddb622ac(Modules.GuildPermission.Kick)


	_oaca10eec.visible = reachable and rank > 0\
	and state._oddb622ac(Modules.GuildPermission.Demote)


	_o894b12bd.visible = _o2c58044c.visible or _oaca10eec.visible\
	or _ob94f2aa6.visible



func _oa4db586c() -> void :
	var username: String = selected_username

	guild_info_member_actions.close()

	profile_requested.emit(username)


func _o2fccdf21() -> void :

	var member: GuildMemberElement = _o52722c65(selected_username)

	if member == null:
		handle_member_action_close()
		return


	if member.rank == Modules._o52290692:
		display_promotion_warning()
		return

	_o517e83e7()


func _o517e83e7() -> void :
	Network.send(Packets.Guild, Opcodes.Guild.Promote, {
		"username_string" = selected_username
	})


	guild_info_member_actions.close()


func _o4cfd9043() -> void :
	Network.send(Packets.Guild, Opcodes.Guild.Demote, {
		"username_string" = selected_username
	})


	guild_info_member_actions.close()


func _o8d300ab1() -> void :
	Network.send(Packets.Guild, Opcodes.Guild.Kick, {
		"username_string" = selected_username
	})


	guild_info_member_actions.close()


func handle_member_action_close() -> void :

	guild_info_member_actions.close()



func handle_guild_leave_pressed() -> void :

	if _o3244f09d == Modules.USERNAME:
		ask_confirmation(tr("GUILD_DISBAND_CONFIRM"), _o0c2e79c0, "DISBAND")

		return

	ask_confirmation(tr("GUILD_LEAVE_CONFIRM"), _o0c2e79c0, "LEAVE")





func _odc4fa0ec() -> int:
	return maxi(_ocb53524d, StateHub.guild.member_cap)





func seat_cost() -> int:
	var step: int = int(StateHub.guild.pricing.get("seat_cost_step", _o78929184))

	return (_odc4fa0ec() - _ocb53524d + 1) * step




func _of32b0203(roster: int) -> int:
	if roster <= _ocb53524d:
		return 0

	var step: int = int(StateHub.guild.pricing.get("seat_cost_step", _o78929184))
	var seats: int = roster - _ocb53524d


	return seats * (seats + 1) / 2 * step


func handle_seats_pressed() -> void :
	refresh_seat_popup()

	_o4f29f996.open()
	focus_overlay(_o4f29f996)





func refresh_seat_popup() -> void :
	var state: GuildState = StateHub.guild
	var social: bool = state.type != Modules.GuildType.Competitive

	_oa592263c.set_value("%d / %d" % [state.members.size(), _od17511e2()])
	_o904ef0a2.set_value(Utils._odaa9ab7d(seat_cost()))


	var reason: String = ""

	if social:
		reason = tr("GUILD_SEAT_SOCIAL") % state.pricing.get("max_social_size", 69)
	elif not state._oddb622ac(Modules.GuildPermission.PurchaseSeat):
		reason = tr("GUILD_SEAT_NO_PERMISSION")

	seat_reason.visible = reason != ""

	if seat_reason.visible:
		seat_reason.text = reason


	_ob63374a1._o0df99a29( not seat_reason.visible)





func _o41f151e1() -> void :
	Network.send(Packets.Guild, Opcodes.Guild.Seat)



func handle_convert_pressed() -> void :
	convert_confirm.open()



func _o51270941() -> void :
	convert_confirm.close()

	Network.send(Packets.Guild, Opcodes.Guild.Convert)


func _oead39411() -> void :
	convert_confirm.close()



func handle_advertise_pressed() -> void :
	advertise_confirm.open()



func _o03f3e1df() -> void :
	advertise_confirm.close()

	Network.send(Packets.Guild, Opcodes.Guild.Advertise, {
		"action_byte" = 1
	})


func _o877cd37b() -> void :
	advertise_confirm.close()


func _o52722c65(username: String) -> GuildMemberElement:
	for child in guild_info_member_list.get_children():
		if child.username == username:
			return child

	return null





func display_promotion_warning() -> void :
	var member: GuildMemberElement = _o52722c65(selected_username)
	var member_name: String = member._o9a0d7d08() if member else Utils._o8a5fe642(selected_username)

	guild_info_member_actions.close()

	ask_confirmation("%s\n%s" % [member_name, tr("GUILD_ASSIGN_LEADER_CONFIRM")], _o517e83e7, "PROMOTE")


func _o5d4bf811() -> bool:
	return overview.visible



func _od893445b() -> bool:
	var focused: Control = get_viewport().gui_get_focus_owner()


	return (focused is LineEdit or focused is TextEdit) and is_ancestor_of(focused)
