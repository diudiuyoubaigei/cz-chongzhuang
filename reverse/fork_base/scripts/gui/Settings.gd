class_name Settings

extends Menu








@onready var _o5ea16eb7: Label = $"Frame/Container/Header/Elements/Version"
@onready var _of5a30d57: Label = $"Frame/Container/Header/Elements/World"
@onready var ping_label: Label = $"Frame/Container/Header/Elements/Ping"


@onready var restart_update_button: Button = $"Frame/Container/Header/Elements/Restart Update"


@onready var search: LineEdit = $"Frame/Container/Header/Elements/Search"
@onready var search_empty: Label = $"Frame/Container/Panels/Settings Frame/Search Empty"


@onready var _oa3764f04: Button = $"Frame/Container/Panels/Sections/Scroll/Grid/Keybinds"


@onready var _o3eafc7b7: VBoxContainer = $"Frame/Container/Panels/Sections/Scroll/Grid"


@onready var _oec88e9a9: VBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Audio"
@onready var auto_loot_section: AutoLootSection = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Auto Loot"
@onready var _o86850c22: VBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface"
@onready var _o6334a4cc: VBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics"
@onready var _o03ba7eb3: VBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay"
@onready var _o0ec74c5b: VBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Accessibility"
@onready var _o225cd9b1: VBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls"
@onready var _o55ce3bae: VBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Account"
@onready var _of8ea14f8: VBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Keybinds"


@onready var _o284cdea3: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Audio/Volume Group/Body/List/Master Volume/Slider"
@onready var _o4c6eccf8: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Audio/Volume Group/Body/List/Music Volume/Slider"
@onready var _o00f45da0: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Audio/Volume Group/Body/List/Sound Volume/Slider"
@onready var _od8849344: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Audio/Volume Group/Body/List/Walking Volume/Slider"
@onready var _o498023a8: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Audio/Volume Group/Body/List/Notification Volume/Slider"
@onready var _o08e96709: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Audio/Volume Group/Body/List/Ambience Volume/Slider"
@onready var brightness: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/Window Group/Body/List/Brightness/Slider"
@onready var _obceadec3: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Display Group/Body/List/Interface Fade Duration/Slider"
@onready var _odf4768f4: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Display Group/Body/List/Interface Fade Duration/Value"
@onready var _oade43ee6: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Display Group/Body/List/Tooltip Duration/Slider"
@onready var _o9bee6217: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Display Group/Body/List/Tooltip Duration/Value"
@onready var hide_other_names: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Names Group/Body/List/Hide Other Names/CheckBox"
@onready var hide_own_name: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Names Group/Body/List/Hide Own Name/CheckBox"
@onready var virtual_joystick: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Movement Group/Body/List/Virtual Joystick/CheckBox"
@onready var _o9d31cf28: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/Window Group/Body/List/Max FPS/Dropdown"
@onready var left_click_interact: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Targeting Group/Body/List/Left Click Interact/CheckBox"
@onready var _o23b9ac9e: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Panels Group/Body/List/Autohide Inventory/CheckBox"
@onready var _odd0c0ee5: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Panels Group/Body/List/Autohide Spells/CheckBox"
@onready var _o0b3d2906: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Panels Group/Body/List/Autohide Divinity/CheckBox"
@onready var fullscreen: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/Window Group/Body/List/Fullscreen/CheckBox"
@onready var clouds: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/World Group/Body/List/Clouds/CheckBox"
@onready var _oae85e1ab: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/Window Group/Body/List/Vsync/CheckBox"
@onready var _o9c448619: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Account/Notifications Group/Body/List/Friends Login/CheckBox"
@onready var _o127b1006: VBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Account/Discord Group"
@onready var discord_presence: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Account/Discord Group/Body/List/Discord Presence/CheckBox"
@onready var discord_presence_location: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Account/Discord Group/Body/List/Discord Location/CheckBox"
@onready var discord_presence_party: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Account/Discord Group/Body/List/Discord Party/CheckBox"
@onready var discord_presence_name: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Account/Discord Group/Body/List/Discord Name/CheckBox"
@onready var _o5f0b197c: HBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Movement Group/Body/List/Virtual Joystick"
@onready var fullscreen_option: HBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/Window Group/Body/List/Fullscreen"
@onready var show_fps: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/Window Group/Body/List/Show FPS/CheckBox"
@onready var lights: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/Lighting Group/Body/List/Lights/CheckBox"
@onready var shadows: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/Lighting Group/Body/List/Shadows/CheckBox"
@onready var _o0c202317: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/Lighting Group/Body/List/Bloom/Slider"
@onready var _o96d9da6a: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/World Group/Body/List/Environment Effects/CheckBox"
@onready var hide_chat: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Chat Group/Body/List/Hide Chat/CheckBox"
@onready var _o4672e07f: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Chat Group/Body/List/Chatbox Position/Dropdown"
@onready var guild_invites: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Account/Notifications Group/Body/List/Guild Invites/CheckBox"
@onready var party_invites: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Account/Notifications Group/Body/List/Party Invites/CheckBox"
@onready var friend_requests: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Account/Notifications Group/Body/List/Friend Requests/CheckBox"
@onready var server_messages: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Chat Group/Body/List/Server Messages/CheckBox"
@onready var languages: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Display Group/Body/List/Language/Dropdown"
@onready var trees_sway: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/World Group/Body/List/Trees Sway/CheckBox"
@onready var day_night: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/Lighting Group/Body/List/Day Night/CheckBox"
@onready var name_size: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Names Group/Body/List/Name Size/Dropdown"
@onready var fishing_meter_size: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Names Group/Body/List/Fishing Meter Size/Dropdown"
@onready var slot_locking: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Misc Group/Body/List/Slot Locking/CheckBox"
@onready var particles: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/World Group/Body/List/Particles/CheckBox"


@onready var _ob2e93c3f: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/World Group/Body/List/Ambient Life/Dropdown"
@onready var disable_camera_smoothing: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Accessibility/Visuals Group/Body/List/Disable Camera Smoothing/CheckBox"
@onready var hover_info: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Names Group/Body/List/Hover Info/CheckBox"
@onready var movement_mode_dropdown: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Movement Group/Body/List/Movement Mode/Dropdown"
@onready var hide_equipment: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/World Group/Body/List/Hide Equipment/CheckBox"
@onready var show_action_buttons: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Hud Group/Body/List/Show Action Buttons/CheckBox"
@onready var show_objective_tracker: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Hud Group/Body/List/Show Objective Tracker/CheckBox"
@onready var show_skill_tracker: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Hud Group/Body/List/Show Skill Tracker/CheckBox"


@onready var show_party_tracker: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Hud Group/Body/List/Show Party Tracker/CheckBox"


@onready var show_name_icons: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Names Group/Body/List/Show Name Icons/CheckBox"


@onready var hide_orb_text: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Hud Group/Body/List/Hide Orb Text/CheckBox"


@onready var _oe90b5141: Button = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Hud Group/Body/List/Customize UI/Button"
@onready var hear_other_footsteps: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Audio/Others Group/Body/List/Hear Other Footsteps/CheckBox"
@onready var hear_other_gathering: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Audio/Others Group/Body/List/Hear Other Gathering/CheckBox"
@onready var hear_other_combat: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Audio/Others Group/Body/List/Hear Other Combat/CheckBox"
@onready var hide_others_crafting: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Misc Group/Body/List/Hide Others Crafting/CheckBox"


@onready var boat_adrift_warning: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Misc Group/Body/List/Boat Adrift Warning/CheckBox"


@onready var _o3100addb: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Interaction Group/Body/List/Mob Interaction/CheckBox"


@onready var interact_prompt: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Interaction Group/Body/List/Interact Prompt/CheckBox"


@onready var _od39e79ec: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Interaction Group/Body/List/Interact Key Hint/CheckBox"


@onready var _o3253b158: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Interaction Group/Body/List/Player Interaction/CheckBox"
@onready var _o8eccf33a: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Interaction Group/Body/List/NPC Interaction/CheckBox"
@onready var _of259e609: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Interaction Group/Body/List/Resource Interaction/CheckBox"
@onready var _ob5314816: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Interaction Group/Body/List/Object Interaction/CheckBox"
@onready var _o21da423d: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Interaction Group/Body/List/Door Interaction/CheckBox"
@onready var show_bank_add_tab: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Panels Group/Body/List/Show Bank Add Tab/CheckBox"




@onready var _o0b354d14: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Controller Mode/Dropdown"


@onready var glyph_style: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Glyph Style/Dropdown"


@onready var confirm_layout: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Confirm Layout/Dropdown"


@onready var _o513890e0: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Left Deadzone/Slider"
@onready var _oce7dd399: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Left Deadzone/Value"
@onready var _od3e39a5f: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Right Deadzone/Slider"
@onready var _oc9f2e938: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Right Deadzone/Value"


@onready var _o651ac0ee: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Reticle Sensitivity/Slider"
@onready var _oeacaca8f: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Reticle Sensitivity/Value"


@onready var _of0440284: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Vibration Strength/Slider"
@onready var _o3711a3f5: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Vibration Strength/Value"


@onready var _o311a41c3: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Toggle Modifiers/CheckBox"


@onready var _o67f91dd5: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Controller Group/Body/List/Toggle Ring/CheckBox"


@onready var _o773069f1: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Keybinds/Device Group/Body/List/Keybind Device/Dropdown"
@onready var hover_cursor: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Cursor Group/Body/List/Hover Cursor/CheckBox"


@onready var _ofa29d459: Button = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Account/Data Group/Body/List/Reset Cache/Button"
@onready var colorblind_telegraphs: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Accessibility/Visuals Group/Body/List/Colorblind Telegraphs/CheckBox"
@onready var _o467e1339: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Accessibility/Visuals Group/Body/List/Reduce Effects/CheckBox"
@onready var _oafc26115: Button = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Cursor Group/Body/List/Path Cursor Colour/Pick"
@onready var _o703603f5: ColorRect = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Cursor Group/Body/List/Path Cursor Colour/Pick/Swatch"
@onready var hide_zero_damage: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Combat Group/Body/List/Hide Zero Damage/CheckBox"
@onready var legacy_hitsplats: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Combat Group/Body/List/Legacy Hitsplats/CheckBox"
@onready var _o88a400b6: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Combat Group/Body/List/Hitsplat Duration/Slider"
@onready var _oc2875b47: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Combat Group/Body/List/Hitsplat Duration/Value"
@onready var _o5e4cba7d: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Combat Group/Body/List/Hitsplat Size/Slider"
@onready var _o8c0c53a6: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Gameplay/Combat Group/Body/List/Hitsplat Size/Value"
@onready var _o111448b7: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Targeting Group/Body/List/Targeting Sensitivity/Slider"
@onready var _o181e3960: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Targeting Group/Body/List/Targeting Sensitivity/Value"
@onready var legacy_map: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Graphics/World Group/Body/List/Legacy Map/CheckBox"
@onready var consolidate_duplicate_messages: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Chat Group/Body/List/Consolidate Duplicate Messages/CheckBox"
@onready var command_suggestions: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Chat Group/Body/List/Command Suggestions/CheckBox"
@onready var system_cursor: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Controls/Cursor Group/Body/List/System Cursor/CheckBox"
@onready var low_health_warning: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Accessibility/Low Health Group/Body/List/Low Health Warning/CheckBox"
@onready var low_health_threshold: HSlider = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Accessibility/Low Health Group/Body/List/Low Health Threshold/Slider"
@onready var _ob0488a0e: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Accessibility/Low Health Group/Body/List/Low Health Threshold/Value"
@onready var low_health_warning_repeat: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Accessibility/Low Health Group/Body/List/Low Health Warning Repeat/CheckBox"


@onready var _ofb30d560: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Display Group/Body/List/GUI Scale/Dropdown"


@onready var font_size_dropdown: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Interface/Display Group/Body/List/Font Size/Dropdown"


@onready var delete_account: MenuPopup = $"Delete Account"
@onready var _o4ae2529f: LineEdit = $"Delete Account/Frame/Container/Content/Body/Confirmation"



@onready var delete_account_warning: Label = $"Delete Account/Frame/Container/Content/Body/Warning/Label"


@onready var keybind_error: MenuPopup = $"Keybind Error"


@onready var membership_required: MenuPopup = $"Membership Required"


@onready var auto_loot_rule_popup: AutoLootRulePopup = $"Auto Loot Rule Popup"
@onready var auto_loot_condition_popup: AutoLootConditionPopup = $"Auto Loot Condition Popup"
@onready var auto_loot_presets_popup: AutoLootPresetsPopup = $"Auto Loot Presets Popup"


@onready var _o867fa249: Checkmark = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Keybinds/Other Keys Group/Body/List/Esc Opens Settings/CheckBox"


@onready var path_cursor_picker: MenuPopup = $"Path Cursor Picker"
@onready var _o015e5d63: GridContainer = $"Path Cursor Picker/Frame/Container/Content/Body/Presets"



@onready var _oc2f95c48: VBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Bug Report"
@onready var bug_report_type: OptionButton = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Bug Report/Columns/Report Group/Body/List/Type/Dropdown"
@onready var bug_report_details_row: HBoxContainer = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Bug Report/Columns/Report Group/Body/List/Details Row"
@onready var _o07138a0f: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Bug Report/Columns/Report Group/Body/List/Details Row/Count"
@onready var bug_report_details: TextEdit = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Bug Report/Columns/Report Group/Body/List/Details"
@onready var bug_report_status: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Bug Report/Columns/Report Group/Body/List/Status"
@onready var bug_report_send: Button = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Bug Report/Columns/Report Group/Body/List/Send"


@onready var bug_report_points: Label = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Bug Report/Columns/Points Group/Body/List/Points"


@onready var bug_report_view_reports: Button = $"Frame/Container/Panels/Settings Frame/Scroll/Margin/Bug Report/Columns/Points Group/Body/List/View Reports"


@onready var bug_reports_prompt: MenuPopup = $"Bug Reports Prompt"
@onready var _o6afde235: ScrollContainer = $"Bug Reports Prompt/Frame/Container/Content/Body/Reports/Scroll"


@onready var _o483f6dcd: ScrollContainer = $"Frame/Container/Panels/Settings Frame/Scroll"
@onready var bug_report_reports_list: VBoxContainer = $"Bug Reports Prompt/Frame/Container/Content/Body/Reports/Scroll/List"
@onready var _oee138f72: Control = $"Bug Reports Prompt/Frame/Container/Content/Body/Reports/Empty"


@onready var _o1fb798bb: HBoxContainer = $"Bug Reports Prompt/Frame/Container/Content/Body/Reports/Pager"
@onready var _od61e0c25: Button = $"Bug Reports Prompt/Frame/Container/Content/Body/Reports/Pager/Previous"
@onready var _oddf3450a: Label = $"Bug Reports Prompt/Frame/Container/Content/Body/Reports/Pager/Page/Label"
@onready var _o4ec13911: Button = $"Bug Reports Prompt/Frame/Container/Content/Body/Reports/Pager/Next"


@onready var _o38c52f17: Control = $"Bug Reports Prompt/Frame/Container/Content/Body/Reports"


@onready var _ob948c345: BugReportDetail = $"Bug Reports Prompt/Frame/Container/Content/Body/Bug Report Detail"


@onready var _ob8410dd5: Array = [_oec88e9a9, _o6334a4cc, _o86850c22, _o225cd9b1, 
	_of8ea14f8, _o03ba7eb3, auto_loot_section, _o0ec74c5b, _o55ce3bae, _oc2f95c48]



@onready var _o2d31b2fb: Array[VBoxContainer] = [_oec88e9a9, _o6334a4cc, _o86850c22, 
	_of8ea14f8, _o225cd9b1, _o03ba7eb3, _o0ec74c5b, _o55ce3bae]








var bug_report_element: PackedScene = preload("res://resources/bug_report_element.tscn")

var bug_report_open_id: String = ""


var scroll_disabled_slider: Slider = null



var dragging_slider: Slider = null
var _o1aa960cb: float = 0.0


var selected_keybind: String = ""
var selected_keybind_button: Button = null


var _o2ac0f26c: Array = [KEY_ESCAPE, KEY_W, KEY_A, KEY_S, KEY_D, KEY_UP, KEY_DOWN, KEY_LEFT, KEY_RIGHT, KEY_0, KEY_PLUS, KEY_MINUS, KEY_EQUAL]


var pending_modifier: int = KEY_NONE


var keybind_family: int = Utils.FAMILY_KBM


var _o91449708: int = -1


var regex = RegEx.new()


var _oe9803466: int = 0




var _ocf79e011: bool = false


var _o287960a4: int = 0



var _odbe0bda3: int = 0
var _odc4da81a: int = 0





var search_return: Control = null
var search_return_rail: String = ""



var _o7b92418b: Array[Control] = []



var _oee2ff248: String = ""






const _od1ccf9a9: int = 30000


const _ob360af94: float = 0.5



const _o7bca21a1: float = 0.05
const _o2ddd2e8f: float = 0.6



const _o0cd59301: Array[int] = [JOY_AXIS_LEFT_X, JOY_AXIS_LEFT_Y]


const _oe5ebd9c8: Array[int] = [KEY_SHIFT, KEY_CTRL, KEY_ALT, KEY_META]



const _o6e6788d0: int = -1





const _o52b7388b: Array[int] = [_o6e6788d0, 180, 144, 120, 60, 45, 30]


const _odf7fbf26: int = 60







const _o27a4d98b: int = 4


const _od2b41463: Array[int] = [180, 120, 60, 45, 30]




const _o4b8fd35d: int = 3


const _o71ab967c: int = 2




const _o1f1a9df1: int = 2000


const _o7baa4f4b: int = 500


const _o1c4b28da: Color = Color(0.745098, 0, 0, 1)


const _odcdcacbb: Color = Color(0.4, 0.8, 0.4, 1)


const _o5d8c29c3: Color = Color(1, 0.85, 0.4, 1)


const _oc42c28e7: Color = Color(0.8, 0.8, 0.8, 1)


const _o241d8aab: int = 3000



const _o5a47bc35: int = 20


const _oe5af28d9: int = 315360000000




const _o3e91e541: Array = [
	{
		"words": ["penis", "dick", "cock", "dong", "schlong", "wiener", "weiner", "pp", "peepee", "balls"], 
		"lines": ["SETTINGS_JOKE_ANATOMY_1", "SETTINGS_JOKE_ANATOMY_2", "SETTINGS_JOKE_ANATOMY_3"]
	}, 
	{
		"words": ["fuck", "fck", "motherfuck", "shit", "bullshit", "bitch", "bastard", "ass", "asshole", "crap", "piss", "damn", "wtf", "stfu"], 
		"lines": ["SETTINGS_JOKE_SWEARING_1", "SETTINGS_JOKE_SWEARING_2", "SETTINGS_JOKE_SWEARING_3"]
	}, 
	{
		"words": ["sex", "sexy", "boob", "tits", "titty", "titties", "porn", "nsfw", "nude", "naked", "horny", "hentai", "onlyfans"], 
		"lines": ["SETTINGS_JOKE_LEWD_1", "SETTINGS_JOKE_LEWD_2", "SETTINGS_JOKE_LEWD_3"]
	}
]








signal hide_other_names_toggled(status: bool)
signal hide_own_name_toggled(status: bool)
signal virtual_joystick_toggled(status: bool)


signal show_name_icons_toggled(status: bool)


signal clouds_toggled(status: bool)


signal gui_scale_changed(value: int)


signal font_size_changed(value: int)


signal show_fps_toggled(status: bool)


signal lights_toggled(status: bool)


signal bloom_changed(value: float)


signal shadows_toggled(status: bool)


signal environment_effects_toggled(status: bool)


signal day_night_toggled(status: bool)


signal name_size_toggled(value: int)


signal slot_locking_toggled(status: bool)


signal hide_equipment_toggled(status: bool)




signal hover_info_toggled(status: bool)


signal hide_interfaces(status: bool)


signal disable_camera_smoothing_toggled(status: bool)


signal hide_zero_damage_toggled(status: bool)


signal hide_others_crafting_toggled(status: bool)


signal consolidate_duplicate_messages_toggled(status: bool)


signal chatbox_position_changed(index: int)


signal action_buttons_toggled(status: bool)


signal skill_tracker_toggled(status: bool)


signal party_tracker_toggled(status: bool)


signal orb_text_toggled(status: bool)


signal customize_ui_pressed


signal legacy_map_toggled(status: bool)


signal system_cursor_toggled(status: bool)


signal hover_cursor_toggled(enabled: bool)


signal colorblind_telegraphs_toggled(enabled: bool)


signal path_cursor_color_changed(color: Color)


signal low_health_warning_toggled(status: bool)


signal low_health_threshold_changed(threshold: int)


signal low_health_warning_repeat_toggled(status: bool)


signal show_bank_add_tab_toggled(status: bool)




signal movement_mode_changed(mode: int)



signal targeting_sensitivity_changed(value: float)


signal logout






func _ready() -> void :

	tab_rail = _o3eafc7b7


	register_popups([
		delete_account, keybind_error, membership_required, path_cursor_picker, bug_reports_prompt, 
		auto_loot_rule_popup, auto_loot_condition_popup, auto_loot_presets_popup
	])

	_o3ae10007()



	set_active_section("Audio")

	_o9d53e314()

	_oec88e9a9.show()


	_o5ea16eb7.text = Modules.Network.GAME_VERSION + Modules.Network.MINOR_VERSION
	_of5a30d57.text = tr("GAME_WORLD") % [str(Modules._o883cb6b7)]


	_o284cdea3.value = Modules.GameSettings.master_offset
	_o4c6eccf8.value = Modules.GameSettings.music_offset
	_o00f45da0.value = Modules.GameSettings.sfx_offset
	_od8849344.value = Modules.GameSettings.walking_offset
	_o498023a8.value = Modules.GameSettings.notification_offset
	_o08e96709.value = Modules.GameSettings.ambience_offset
	brightness.value = Modules.GameSettings.brightness
	_obceadec3.value = Modules.GameSettings.fade_duration
	_odf4768f4.text = str(Modules.GameSettings.fade_duration) + "s"
	_oade43ee6.value = Modules.GameSettings.tooltip_duration
	_o9bee6217.text = tr("OFF") if Modules.GameSettings.tooltip_duration > 2.0 else str(Modules.GameSettings.tooltip_duration) + "s"


	hide_other_names.button_pressed = Modules.GameSettings.hide_other_names
	hide_own_name.button_pressed = Modules.GameSettings.hide_own_name
	show_name_icons.button_pressed = Modules.GameSettings.show_name_icons
	virtual_joystick.button_pressed = Modules.GameSettings.virtual_joystick
	_o9d31cf28.selected = _o52b7388b.find(_o9ff84299())
	_oae85e1ab.button_pressed = Modules.GameSettings.vsync_enabled
	left_click_interact.button_pressed = Modules.GameSettings.left_click_interact
	_o23b9ac9e.button_pressed = Modules.GameSettings.auto_hide_inventory
	_odd0c0ee5.button_pressed = Modules.GameSettings.auto_hide_spells
	_o0b3d2906.button_pressed = Modules.GameSettings.auto_hide_divinity
	fullscreen.button_pressed = Modules.GameSettings.fullscreen
	clouds.button_pressed = Modules.GameSettings.clouds
	_o9c448619.button_pressed = Modules.GameSettings.show_friends_notification
	discord_presence.button_pressed = Modules.GameSettings.discord_presence
	discord_presence_location.button_pressed = Modules.GameSettings.discord_presence_location
	discord_presence_party.button_pressed = Modules.GameSettings.discord_presence_party
	discord_presence_name.button_pressed = Modules.GameSettings.discord_presence_name


	_o127b1006.visible = Discord.is_available()
	_ofb30d560.selected = _ofb30d560.get_item_index(Modules.GameSettings.gui_scale)

	_o8ff0caf6()
	show_fps.button_pressed = Modules.GameSettings.show_fps
	lights.button_pressed = Modules.GameSettings.dynamic_lights
	shadows.button_pressed = Modules.GameSettings.shadows_enabled
	_o0c202317.value = Modules.GameSettings.bloom_intensity * 100.0
	_o96d9da6a.button_pressed = Modules.GameSettings.environment_overlays
	hide_chat.button_pressed = Modules.GameSettings.hide_chat
	_o4672e07f.selected = Modules.GameSettings.chatbox_position
	trees_sway.button_pressed = Modules.GameSettings.trees_sway
	day_night.button_pressed = Modules.GameSettings.day_night
	name_size.selected = Modules.GameSettings.name_size
	fishing_meter_size.selected = Modules.GameSettings.fishing_meter_size
	slot_locking.button_pressed = Modules.GameSettings.slot_locking
	particles.button_pressed = Modules.GameSettings.particles
	_ob2e93c3f.selected = Modules.GameSettings.ambient_life
	disable_camera_smoothing.button_pressed = Modules.GameSettings.disable_camera_smoothing
	hover_info.button_pressed = Modules.GameSettings.hover_info
	hide_equipment.button_pressed = Modules.GameSettings.hide_equipment
	show_action_buttons.button_pressed = Modules.GameSettings.show_action_buttons
	show_skill_tracker.button_pressed = Modules.GameSettings.show_skill_tracker
	show_party_tracker.button_pressed = Modules.GameSettings.show_party_tracker
	hide_orb_text.button_pressed = Modules.GameSettings.hide_orb_text
	_o483f6dcd.scroll_started.connect(_o196b14d2)
	_o483f6dcd.scroll_ended.connect(_ob08a5947)

	for slider in _o483f6dcd.find_children("*", "Slider", true, false):



		slider.scrollable = false

		slider.drag_started.connect(_odab61e6d.bind(slider))
		slider.drag_ended.connect(_ofb6625ac)

	hear_other_footsteps.button_pressed = Modules.GameSettings.hear_other_footsteps
	hear_other_gathering.button_pressed = Modules.GameSettings.hear_other_gathering
	hear_other_combat.button_pressed = Modules.GameSettings.hear_other_combat
	hide_others_crafting.button_pressed = Modules.GameSettings.hide_others_crafting
	boat_adrift_warning.button_pressed = Modules.GameSettings.boat_adrift_warning
	_o3100addb.button_pressed = Modules.GameSettings.show_mob_interaction
	interact_prompt.button_pressed = Modules.GameSettings.show_interact_prompts
	_od39e79ec.button_pressed = Modules.GameSettings.show_interact_key_hint
	_o3253b158.button_pressed = Modules.GameSettings.show_player_interaction
	_o8eccf33a.button_pressed = Modules.GameSettings.show_npc_interaction
	_of259e609.button_pressed = Modules.GameSettings.show_resource_interaction
	_ob5314816.button_pressed = Modules.GameSettings.show_object_interaction
	_o21da423d.button_pressed = Modules.GameSettings.show_door_interaction
	show_bank_add_tab.button_pressed = Modules.GameSettings.show_bank_add_tab
	_o99836ce3()

	_o0b354d14.select(int(Modules.GameSettings.disable_controller))
	glyph_style.select(int(Modules.GameSettings.glyph_style))
	confirm_layout.select(int(Modules.GameSettings.confirm_layout))
	_o513890e0.value = Modules.GameSettings.stick_deadzone_left
	_oce7dd399.text = "%.2f" % Modules.GameSettings.stick_deadzone_left
	_od3e39a5f.value = Modules.GameSettings.stick_deadzone_right
	_oc9f2e938.text = "%.2f" % Modules.GameSettings.stick_deadzone_right
	_o651ac0ee.value = Modules.GameSettings.reticle_sensitivity
	_oeacaca8f.text = str(Modules.GameSettings.reticle_sensitivity) + "x"
	_o311a41c3.button_pressed = Modules.GameSettings.controller_toggle_modifiers
	_o67f91dd5.button_pressed = Modules.GameSettings.interface_ring_toggle
	_of0440284.value = Modules.GameSettings.vibration_strength
	_o3711a3f5.text = str(int(Modules.GameSettings.vibration_strength)) + "%"
	hover_cursor.button_pressed = Modules.GameSettings.hover_cursor
	colorblind_telegraphs.button_pressed = Modules.GameSettings.colorblind_telegraphs
	_o467e1339.button_pressed = Modules.GameSettings.reduced_effects
	_o703603f5.color = Color.html(Modules.GameSettings.path_cursor_color)
	legacy_map.button_pressed = Modules.GameSettings.legacy_map
	hide_zero_damage.button_pressed = Modules.GameSettings.hide_zero_damage
	legacy_hitsplats.button_pressed = Modules.GameSettings.legacy_hitsplats
	_o88a400b6.value = Modules.GameSettings.hitsplat_duration
	_oc2875b47.text = str(Modules.GameSettings.hitsplat_duration) + "x"
	_o5e4cba7d.value = Modules.GameSettings.hitsplat_size
	_o8c0c53a6.text = str(Modules.GameSettings.hitsplat_size) + "x"
	_o111448b7.value = Modules.GameSettings.targeting_sensitivity
	_o181e3960.text = str(Modules.GameSettings.targeting_sensitivity) + "x"
	consolidate_duplicate_messages.button_pressed = Modules.GameSettings.consolidate_duplicate_messages
	command_suggestions.button_pressed = Modules.GameSettings.command_suggestions
	system_cursor.button_pressed = Modules.GameSettings.system_cursor
	low_health_warning.button_pressed = Modules.GameSettings.low_health_warning
	low_health_threshold.value = Modules.GameSettings.low_health_threshold
	_ob0488a0e.text = str(Modules.GameSettings.low_health_threshold) + "%"
	low_health_warning_repeat.button_pressed = Modules.GameSettings.low_health_warning_repeat
	_o867fa249.button_pressed = Modules.GameSettings.esc_opens_settings



	_o7679223d()




	_o291efd5b()

	_oc8801298()



	handle_max_fps_selected(_o52b7388b.find(_o9ff84299()))


	handle_vsync_toggled(Modules.GameSettings.vsync_enabled)


	if Modules._o8fc0f70e:
		fullscreen_option.hide()
		_o5f0b197c.show()

		_oa3764f04.hide()


		_o6de06134()

	_o67f5fd3a()


	_o37b4c032()


	_o94594aaf()
	_o0358a003()


	regex.compile("^[a-z0-9]+[\\._]?[a-z0-9]+[@]\\w+[.]\\w{2,3}$")


	_of8cba172()




func toggle() -> void :
	super.toggle()

	release_keybind_button()


func close(_unused = null) -> void :
	super.close()

	release_keybind_button()






func _o3ae10007() -> void :


	delete_account.accepted.connect(_o3099810b)
	keybind_error.accepted.connect(keybind_error.close)
	path_cursor_picker.accepted.connect(path_cursor_picker.close)


	membership_required.accepted.connect(_oc1b00fa0)
	auto_loot_section.membership_requested.connect(_oc1b00fa0)


	auto_loot_section.add_rule_requested.connect(_occ275068)
	auto_loot_section.edit_rule_requested.connect(_o205be977)
	auto_loot_section.presets_requested.connect(_o393e3428)
	auto_loot_rule_popup.accepted.connect(auto_loot_rule_popup._o2b81956a)
	auto_loot_rule_popup.condition_requested.connect(_o521cd005)
	auto_loot_condition_popup.accepted.connect(_oc75fd20e)
	auto_loot_condition_popup.declined.connect(_o8c5e7bfd)



	_o068b0d11[auto_loot_rule_popup] = auto_loot_rule_popup.action_dropdown
	_o068b0d11[auto_loot_presets_popup] = auto_loot_presets_popup._o2616622a()


	UIEvents.boat_adrift_warning_changed.connect(_o7ea538ce)


	for preset in _o015e5d63.get_children():
		var swatch: ColorRect = preset.get_node_or_null("Swatch")

		if swatch:
			preset.pressed.connect(_o03ee3ea3.bind(swatch.color))


	_od61e0c25.pressed.connect(_o4fc18471)
	_o4ec13911.pressed.connect(_o40ba4589)

	_ob948c345.back_pressed.connect(handle_bug_report_detail_back)
	_ob948c345.reply_submitted.connect(_oc610f99b)
	_ob948c345.delete_requested.connect(_o99cb6af5)



func _of8cba172() -> void :
	restart_update_button.pressed.connect(_od16edf5d)
	PatchWatcher.update_ready.connect(_o9dc34db4)

	_o9dc34db4()


func _o9dc34db4() -> void :
	if restart_update_button:
		restart_update_button.visible = PatchWatcher._off149fc0



func _od16edf5d() -> void :
	if Modules._o8fc0f70e:
		get_tree().quit()
		return

	OS.create_process(OS.get_executable_path(), [])
	get_tree().quit()



func _o8ff0caf6() -> void :
	var index: int = font_size_dropdown.get_item_index(Modules.GameSettings.font_size)


	if index == -1:
		index = font_size_dropdown.get_item_index(TextConstants._o07e6816d)

	font_size_dropdown.selected = index



func _o67f5fd3a() -> void :

	for locale in Modules._ofe7274b5:
		languages.add_item(Modules._ofe7274b5[locale])
		languages.set_item_metadata(languages.get_item_count() - 1, locale)

		if locale == Modules.GameSettings.locale:
			languages.select(languages.get_item_count() - 1)






func _odab61e6d(slider: Slider) -> void :
	dragging_slider = slider
	_o1aa960cb = slider.value


func _ofb6625ac(_value_changed: bool) -> void :
	dragging_slider = null











func _o196b14d2() -> void :
	Tooltip._oe2227eca = true

	get_tree().call_group(Tooltip._o0d831259, "dismiss")

	if dragging_slider == null or not is_instance_valid(dragging_slider):
		return

	dragging_slider.value = _o1aa960cb
	dragging_slider.editable = false

	scroll_disabled_slider = dragging_slider
	dragging_slider = null



func _ob08a5947() -> void :
	Tooltip._oe2227eca = false

	if scroll_disabled_slider != null and is_instance_valid(scroll_disabled_slider):
		scroll_disabled_slider.editable = true

	scroll_disabled_slider = null


func release_keybind_button() -> void :
	if selected_keybind_button and is_instance_valid(selected_keybind_button):
		selected_keybind_button.set_pressed_no_signal(false)

	selected_keybind = ""
	selected_keybind_button = null


	pending_modifier = KEY_NONE


func _of75ce4ab() -> Array[Node]:
	var rows: Array[Node] = []

	for button in _of8ea14f8.find_children("Keybinds", "Button", true, false):
		rows.append(button.get_parent())

	return rows


func _o079689f3(keybind: String) -> Button:
	var element: Node = _of8ea14f8.find_child(keybind, true, false)

	if element:
		return element.get_node_or_null("Keybinds")
	else:
		return null


func _o92581623(ping: int) -> void :

	if ping < 0:
		ping_label.text = ""
		return


	Modules._oa9e2aebe = ping

	ping_label.text = tr("LATENCY") % [str(ping)]





func _oc8801298() -> void :
	for child in _of75ce4ab():
		var keybind_button: Button = child.get_node_or_null("Keybinds")

		if keybind_button:
			keybind_button.pressed.connect(_ofc89bf85.bind(keybind_button))

	_o9ffc3210()


func _o70ea19cd(button: Button, key: String) -> void :
	if not button:
		return


	var label: Label = button.get_node_or_null("Name")


	if label:
		label.text = key


func _od1ac4fdb(action_name: String) -> void :
	var button: Button = _o079689f3(action_name.capitalize())

	if button:
		var label: Label = button.get_node_or_null("Name")
		label.text = tr("KEYBIND_NONE")


func _o9d53e314() -> void :
	for element in _ob8410dd5:
		element.hide()



func _o16f0d2ea(value: float, slider: HSlider) -> float:
	return -80.0 if value <= slider.min_value else value


func handle_master_volume_value_changed(value: float) -> void :
	value = _o16f0d2ea(value, _o284cdea3)

	Modules.GameSettings.master_offset = value

	AudioController.audio_volume_changed.emit(Modules.AudioType.Master, value)

	Storage.save(Modules.GameSettings, true)


func handle_music_volume_value_changed(value: float) -> void :
	value = _o16f0d2ea(value, _o4c6eccf8)

	Modules.GameSettings.music_offset = value

	AudioController.audio_volume_changed.emit(Modules.AudioType.Music, value)

	Storage.save(Modules.GameSettings, true)


func handle_sound_volume_value_changed(value: float) -> void :
	value = _o16f0d2ea(value, _o00f45da0)

	Modules.GameSettings.sfx_offset = value

	AudioController.audio_volume_changed.emit(Modules.AudioType.SFX, value)

	Storage.save(Modules.GameSettings, true)


func handle_walking_volume_value_changed(value: float) -> void :
	value = _o16f0d2ea(value, _od8849344)

	Modules.GameSettings.walking_offset = value

	AudioController.audio_volume_changed.emit(Modules.AudioType.Walking, value)

	Storage.save(Modules.GameSettings, true)


func handle_notification_volume_value_changed(value: float) -> void :
	value = _o16f0d2ea(value, _o498023a8)

	Modules.GameSettings.notification_offset = value

	AudioController.audio_volume_changed.emit(Modules.AudioType.Notification, value)

	Storage.save(Modules.GameSettings, true)


func handle_ambience_volume_value_changed(value: float) -> void :
	value = _o16f0d2ea(value, _o08e96709)

	Modules.GameSettings.ambience_offset = value

	AudioController.audio_volume_changed.emit(Modules.AudioType.Ambience, value)

	Storage.save(Modules.GameSettings, true)


func handle_brightness_value_changed(value: float) -> void :
	Modules.GameSettings.brightness = value

	Storage.save(Modules.GameSettings, true)

	World.environment.adjustment_brightness = value / 100


func handle_fade_duration_value_changed(value: float) -> void :
	Modules.GameSettings.fade_duration = snapped(value, 0.05)
	_odf4768f4.text = str(Modules.GameSettings.fade_duration) + "s"

	Storage.save(Modules.GameSettings, true)


func handle_tooltip_duration_value_changed(value: float) -> void :
	Modules.GameSettings.tooltip_duration = snapped(value, 0.05)
	_o9bee6217.text = tr("OFF") if Modules.GameSettings.tooltip_duration > 2.0 else str(Modules.GameSettings.tooltip_duration) + "s"

	Storage.save(Modules.GameSettings, true)


func handle_hide_other_names_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.hide_other_names = toggled_on

	hide_other_names_toggled.emit(toggled_on)

	Storage.save(Modules.GameSettings, true)


func handle_hide_own_name_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.hide_own_name = toggled_on

	hide_own_name_toggled.emit(toggled_on)

	Storage.save(Modules.GameSettings, true)


func handle_show_name_icons_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_name_icons = toggled_on

	show_name_icons_toggled.emit(toggled_on)

	Storage.save(Modules.GameSettings, true)




func _o6de06134() -> void :
	if not Modules._o8fc0f70e:
		return

	var is_locked: bool = Modules.GameSettings.movement_mode == Modules.MovementMode.Free

	virtual_joystick.disabled = is_locked



	if is_locked and not Modules.GameSettings.virtual_joystick:
		Modules.GameSettings.virtual_joystick = true
		virtual_joystick.set_pressed_no_signal(true)
		virtual_joystick_toggled.emit(true)

		Storage.save(Modules.GameSettings, true)


func handle_virtual_joystick_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.virtual_joystick = toggled_on

	virtual_joystick_toggled.emit(toggled_on)

	Storage.save(Modules.GameSettings, true)



func handle_max_fps_selected(index: int) -> void :
	var capped: int = _o52b7388b[index] if index >= 0 and index < _o52b7388b.size() else _odf7fbf26

	Modules.GameSettings.max_fps = capped

	Storage.save(Modules.GameSettings, true)



	if Platform._odd9925e1:
		return

	Engine.max_fps = _oc98d0f81(capped)







func _o9ff84299() -> int:
	var stored: int = int(Modules.GameSettings.max_fps)


	if stored >= 0 and stored <= _o27a4d98b:
		stored = _od2b41463[stored]

	return stored if _o52b7388b.has(stored) else _odf7fbf26





func _oc98d0f81(capped: int) -> int:
	return 0 if capped == _o6e6788d0 else capped


func handle_vsync_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.vsync_enabled = toggled_on

	_oae85e1ab.set_pressed_no_signal(toggled_on)

	Storage.save(Modules.GameSettings, true)


	if Platform._odd9925e1:
		return

	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED if toggled_on else DisplayServer.VSYNC_DISABLED)


func handle_left_click_interact_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.left_click_interact = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_autohide_inventory_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.auto_hide_inventory = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_autohide_spells_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.auto_hide_spells = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_autohide_divinity_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.auto_hide_divinity = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_fullscreen_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.fullscreen = toggled_on

	fullscreen.set_pressed_no_signal(toggled_on)

	Storage.save(Modules.GameSettings, true)




	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)




func handle_cache_pressed() -> void :


	var elapsed: int = Time.get_ticks_msec() - _o91449708

	if _o91449708 != -1 and elapsed < _od1ccf9a9:
		var remaining: int = int(ceil((_od1ccf9a9 - elapsed) / 1000.0))

		show_notification(tr("RESET_CACHE_COOLDOWN_ONE" if remaining == 1 else "RESET_CACHE_COOLDOWN_MANY") % [remaining])
		return

	var game: GameBase = get_tree().current_scene as GameBase



	if game == null or not Network._o202f864b():
		Modules.GameSettings.reset_cache = true
		Storage.save(Modules.GameSettings, true)
		return



	game.map._o9178e737()

	Network.send(Packets.Settings, Opcodes.Settings.ResetRegions, {})

	_o91449708 = Time.get_ticks_msec()


func handle_clouds_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.clouds = toggled_on

	Storage.save(Modules.GameSettings, true)

	clouds_toggled.emit(toggled_on)


func handle_show_friends_notification_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_friends_notification = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_discord_presence_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.discord_presence = toggled_on

	Storage.save(Modules.GameSettings, true)

	Discord._ofa4c5a43()


func handle_discord_presence_location_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.discord_presence_location = toggled_on

	Storage.save(Modules.GameSettings, true)

	Discord._ofa4c5a43()


func handle_discord_presence_party_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.discord_presence_party = toggled_on

	Storage.save(Modules.GameSettings, true)

	Discord._ofa4c5a43()


func handle_discord_presence_name_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.discord_presence_name = toggled_on

	Storage.save(Modules.GameSettings, true)

	Discord._ofa4c5a43()


func handle_gui_scale_selected(index: int) -> void :
	var id: int = _ofb30d560.get_item_id(index)

	Modules.GameSettings.gui_scale = id

	Storage.save(Modules.GameSettings, true)

	gui_scale_changed.emit(id)











func _o7679223d() -> void :
	var index: int = font_size_dropdown.get_item_index(_o4b8fd35d)

	if index != -1:
		font_size_dropdown.set_item_disabled(index, true)

	if Modules.GameSettings.font_size != _o4b8fd35d:
		return

	Modules.GameSettings.font_size = _o71ab967c

	Storage.save(Modules.GameSettings, true)



	Utils.apply_font_size()


func handle_font_size_selected(index: int) -> void :
	var id: int = font_size_dropdown.get_item_id(index)

	Modules.GameSettings.font_size = id

	Storage.save(Modules.GameSettings, true)

	font_size_changed.emit(id)


func handle_show_fps_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_fps = toggled_on

	Storage.save(Modules.GameSettings, true)

	show_fps_toggled.emit(toggled_on)


func handle_lights_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.dynamic_lights = toggled_on

	Storage.save(Modules.GameSettings, true)

	lights_toggled.emit(toggled_on)




func handle_bloom_value_changed(value: float) -> void :
	Modules.GameSettings.bloom_intensity = value / 100.0

	Storage.save(Modules.GameSettings, true)

	bloom_changed.emit(Modules.GameSettings.bloom_intensity)


func handle_shadows_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.shadows_enabled = toggled_on

	Storage.save(Modules.GameSettings, true)

	shadows_toggled.emit(toggled_on)


func handle_environment_effects_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.environment_overlays = toggled_on

	Storage.save(Modules.GameSettings, true)

	environment_effects_toggled.emit(toggled_on)


func handle_hide_chat_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.hide_chat = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_guild_invites_toggled(toggled_on: bool) -> void :

	guild_invites.set_pressed_no_signal( !toggled_on)

	Network.send(Packets.Settings, Opcodes.Settings.GuildInvites)


func handle_party_invites_toggled(toggled_on: bool) -> void :

	party_invites.set_pressed_no_signal( !toggled_on)

	Network.send(Packets.Settings, Opcodes.Settings.PartyInvites)


func handle_friend_requests_toggled(toggled_on: bool) -> void :

	friend_requests.set_pressed_no_signal( !toggled_on)

	Network.send(Packets.Settings, Opcodes.Settings.FriendRequests)


func handle_server_messages_toggled(toggled_on: bool) -> void :

	server_messages.set_pressed_no_signal( !toggled_on)

	Network.send(Packets.Settings, Opcodes.Settings.ServerMessages)


func handle_trees_sway_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.trees_sway = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_day_night_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.day_night = toggled_on

	Storage.save(Modules.GameSettings, true)

	day_night_toggled.emit(toggled_on)


func handle_language_selected(index: int) -> void :
	var locale: String = languages.get_item_metadata(index)



	Modules._o702d64c5(locale)


	Storage.save(Modules.GameSettings, true)



	_o5ea16eb7.text = Modules.Network.GAME_VERSION + Modules.Network.MINOR_VERSION
	_of5a30d57.text = tr("GAME_WORLD") % [str(Modules._o883cb6b7)]
	ping_label.text = tr("LATENCY") % [str(Modules._oa9e2aebe)]
	_o9bee6217.text = tr("OFF") if Modules.GameSettings.tooltip_duration > 2.0 else str(Modules.GameSettings.tooltip_duration) + "s"


func handle_name_size_selected(index: int) -> void :
	Modules.GameSettings.name_size = index

	Storage.save(Modules.GameSettings, true)

	name_size_toggled.emit(index)


func handle_fishing_meter_size_selected(index: int) -> void :
	Modules.GameSettings.fishing_meter_size = index

	Storage.save(Modules.GameSettings, true)


func handle_slot_locking_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.slot_locking = toggled_on

	Storage.save(Modules.GameSettings, true)

	slot_locking_toggled.emit(toggled_on)


func handle_particles_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.particles = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_ambient_life_selected(index: int) -> void :
	Modules.GameSettings.ambient_life = index

	Storage.save(Modules.GameSettings, true)


func handle_disable_camera_smoothing_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.disable_camera_smoothing = toggled_on

	Storage.save(Modules.GameSettings, true)

	disable_camera_smoothing_toggled.emit(toggled_on)


func handle_chatbox_position_selected(index: int) -> void :
	Modules.GameSettings.chatbox_position = index

	Storage.save(Modules.GameSettings, true)

	chatbox_position_changed.emit(index)


func handle_hide_zero_damage(toggled_on: bool) -> void :
	Modules.GameSettings.hide_zero_damage = toggled_on

	Storage.save(Modules.GameSettings, true)

	hide_zero_damage_toggled.emit(toggled_on)


func handle_legacy_hitsplats(toggled_on: bool) -> void :
	Modules.GameSettings.legacy_hitsplats = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_hitsplat_duration_value_changed(value: float) -> void :
	Modules.GameSettings.hitsplat_duration = snapped(value, 0.1)
	_oc2875b47.text = str(Modules.GameSettings.hitsplat_duration) + "x"

	Storage.save(Modules.GameSettings, true)


func handle_hitsplat_size_value_changed(value: float) -> void :
	Modules.GameSettings.hitsplat_size = snapped(value, 0.1)
	_o8c0c53a6.text = str(Modules.GameSettings.hitsplat_size) + "x"

	Storage.save(Modules.GameSettings, true)



func handle_targeting_sensitivity_value_changed(value: float) -> void :
	Modules.GameSettings.targeting_sensitivity = snapped(value, 0.1)
	_o181e3960.text = str(Modules.GameSettings.targeting_sensitivity) + "x"

	targeting_sensitivity_changed.emit(Modules.GameSettings.targeting_sensitivity)

	Storage.save(Modules.GameSettings, true)


func handle_consoidate_duplicate_messages(toggled_on: bool) -> void :
	Modules.GameSettings.consolidate_duplicate_messages = toggled_on

	Storage.save(Modules.GameSettings, true)

	consolidate_duplicate_messages_toggled.emit(toggled_on)



func handle_command_suggestions_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.command_suggestions = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_system_cursor(toggled_on: bool) -> void :
	Modules.GameSettings.system_cursor = toggled_on

	Storage.save(Modules.GameSettings, true)

	system_cursor_toggled.emit(toggled_on)


func handle_hover_info_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.hover_info = toggled_on

	Storage.save(Modules.GameSettings, true)

	hover_info_toggled.emit(toggled_on)





func _o291efd5b() -> void :
	movement_mode_dropdown.selected = 0

	for index in movement_mode_dropdown.item_count:
		if movement_mode_dropdown.get_item_id(index) == Modules.GameSettings.movement_mode:
			movement_mode_dropdown.selected = index
			return


func handle_movement_mode_selected(index: int) -> void :


	apply_movement_mode(movement_mode_dropdown.get_item_id(index))




func apply_movement_mode(mode: int) -> void :
	Modules.GameSettings.movement_mode = mode


	_o6de06134()


	for i in movement_mode_dropdown.item_count:
		if movement_mode_dropdown.get_item_id(i) == mode:
			movement_mode_dropdown.select(i)
			break

	Storage.save(Modules.GameSettings, true)


	Network.send(Packets.Settings, Opcodes.Settings.MovementMode, {
		"mode_byte" = mode
	})

	movement_mode_changed.emit(mode)


func handle_hide_equipment(toggled_on: bool) -> void :
	Modules.GameSettings.hide_equipment = toggled_on

	Storage.save(Modules.GameSettings, true)

	hide_equipment_toggled.emit( not toggled_on)


func handle_hide_others_crafting_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.hide_others_crafting = toggled_on

	Storage.save(Modules.GameSettings, true)

	hide_others_crafting_toggled.emit(toggled_on)



func handle_boat_adrift_warning_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.boat_adrift_warning = toggled_on

	Storage.save(Modules.GameSettings, true)




func _o7ea538ce(enabled: bool) -> void :
	boat_adrift_warning.set_pressed_no_signal(enabled)
	boat_adrift_warning.refresh_texture()


func handle_mob_interaction_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_mob_interaction = toggled_on

	Storage.save(Modules.GameSettings, true)



func handle_interact_prompt_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_interact_prompts = toggled_on

	Storage.save(Modules.GameSettings, true)

	refresh_player_interact_prompt()



func handle_interact_key_hint_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_interact_key_hint = toggled_on

	Storage.save(Modules.GameSettings, true)

	refresh_player_interact_prompt()


func handle_player_interaction_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_player_interaction = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_npc_interaction_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_npc_interaction = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_resource_interaction_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_resource_interaction = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_object_interaction_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_object_interaction = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_door_interaction_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_door_interaction = toggled_on

	Storage.save(Modules.GameSettings, true)



func refresh_player_interact_prompt() -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game and game.player:
		game.player.refresh_interact_prompt()


func handle_show_bank_add_tab_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_bank_add_tab = toggled_on

	Storage.save(Modules.GameSettings, true)

	show_bank_add_tab_toggled.emit(toggled_on)


func handle_controller_mode_selected(index: int) -> void :
	Utils._o488c0653(index)

	Storage.save(Modules.GameSettings, true)

	_o9ffc3210()


func handle_glyph_style_selected(index: int) -> void :
	Modules.GameSettings.glyph_style = index

	Storage.save(Modules.GameSettings, true)


	InputDeviceManager._ocb4e149e.clear()
	InputDeviceManager.pad_family_changed.emit(InputDeviceManager._o716db1a0())

	_o9ffc3210()


func handle_confirm_layout_selected(index: int) -> void :
	Modules.GameSettings.confirm_layout = index

	Storage.save(Modules.GameSettings, true)


	Utils._o13d199ae()

	_o9ffc3210()


func handle_left_deadzone_changed(value: float) -> void :
	Modules.GameSettings.stick_deadzone_left = value
	_oce7dd399.text = "%.2f" % value

	_o99836ce3()

	Storage.save(Modules.GameSettings, true)


func handle_right_deadzone_changed(value: float) -> void :
	Modules.GameSettings.stick_deadzone_right = value
	_oc9f2e938.text = "%.2f" % value

	_o99836ce3()

	Storage.save(Modules.GameSettings, true)


func _o99836ce3() -> void :

	var left: float = clampf(Modules.GameSettings.stick_deadzone_left, _o7bca21a1, _o2ddd2e8f)
	var right: float = clampf(Modules.GameSettings.stick_deadzone_right, _o7bca21a1, _o2ddd2e8f)

	for action in Utils._obb20fd83:
		if InputMap.has_action(action):
			InputMap.action_set_deadzone(action, left)

	for action in Utils._oefc82267:
		if InputMap.has_action(action):
			InputMap.action_set_deadzone(action, right)


func handle_reticle_sensitivity_changed(value: float) -> void :
	Modules.GameSettings.reticle_sensitivity = value
	_oeacaca8f.text = str(value) + "x"

	Storage.save(Modules.GameSettings, true)


func handle_vibration_strength_changed(value: float) -> void :
	Modules.GameSettings.vibration_strength = int(value)
	_o3711a3f5.text = str(int(value)) + "%"

	InputDeviceManager._o5108e181(0.4, 0.6, 0.2)

	Storage.save(Modules.GameSettings, true)


func handle_toggle_modifiers(toggled_on: bool) -> void :
	Modules.GameSettings.controller_toggle_modifiers = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_toggle_ring(toggled_on: bool) -> void :
	Modules.GameSettings.interface_ring_toggle = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_keybind_device_selected(index: int) -> void :
	keybind_family = index

	release_keybind_button()
	_o9ffc3210()


func handle_hover_cursor_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.hover_cursor = toggled_on

	Storage.save(Modules.GameSettings, true)

	hover_cursor_toggled.emit(toggled_on)


func handle_colorblind_telegraphs_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.colorblind_telegraphs = toggled_on

	Storage.save(Modules.GameSettings, true)

	colorblind_telegraphs_toggled.emit(toggled_on)


func handle_reduce_effects_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.reduced_effects = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_path_cursor_pick_pressed() -> void :
	path_cursor_picker.open()


func _o03ee3ea3(color: Color) -> void :
	Modules.GameSettings.path_cursor_color = "#" + color.to_html(false)

	Storage.save(Modules.GameSettings, true)

	_o703603f5.color = color

	path_cursor_color_changed.emit(color)

	path_cursor_picker.close()


func handle_action_buttons_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_action_buttons = toggled_on

	Storage.save(Modules.GameSettings, true)

	action_buttons_toggled.emit(toggled_on)


func handle_objective_tracker_toggled(toggled_on: bool) -> void :

	show_objective_tracker.set_pressed_no_signal( !toggled_on)

	Network.send(Packets.Settings, Opcodes.Settings.ObjectiveTracker)


func handle_skill_tracker_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_skill_tracker = toggled_on

	Storage.save(Modules.GameSettings, true)

	skill_tracker_toggled.emit(toggled_on)



func handle_party_tracker_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.show_party_tracker = toggled_on

	Storage.save(Modules.GameSettings, true)

	party_tracker_toggled.emit(toggled_on)


func handle_orb_text_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.hide_orb_text = toggled_on

	Storage.save(Modules.GameSettings, true)

	orb_text_toggled.emit(toggled_on)


func handle_customize_ui_pressed() -> void :
	close()

	customize_ui_pressed.emit()


func handle_hear_other_footsteps_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.hear_other_footsteps = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_hear_other_gathering_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.hear_other_gathering = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_hear_other_combat_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.hear_other_combat = toggled_on

	Storage.save(Modules.GameSettings, true)


func handle_legacy_map_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.legacy_map = toggled_on

	Storage.save(Modules.GameSettings, true)

	legacy_map_toggled.emit(toggled_on)


func _ofc89bf85(button: Button) -> void :
	var actions = InputMap.get_actions()
	var keybind_name = button.get_parent().name.to_lower().replace(" ", "_")


	release_keybind_button()


	if keybind_name in actions:
		selected_keybind = keybind_name
		selected_keybind_button = button


		button.set_pressed_no_signal(true)
	else:
		Log.debug("Could not find input map for: " + keybind_name, "Settings")
		button.set_pressed_no_signal(false)


func handle_always_on_top_toggled(toggled_on: bool) -> void :
	get_window().always_on_top = toggled_on


func handle_hide_interfaces(toggled_on: bool) -> void :
	hide_interfaces.emit(toggled_on)


func handle_log_out_pressed() -> void :

	if not Network._o202f864b():
		logout.emit()
	else:
		Network.send(Packets.Logout)


func handle_delete_account() -> void :



	delete_account_warning.text = tr("DELETE_ACCOUNT_WARNING") % tr("DELETE_ACCOUNT_CONFIRMATION")

	delete_account.open()



func _o3099810b() -> void :

	if _o4ae2529f.text != tr("DELETE_ACCOUNT_CONFIRMATION"):
		return

	Network.send(Packets.DeleteCharacter)






func handle_search_text_changed(text: String) -> void :
	var terms: PackedStringArray = text.to_lower().split(" ", false)


	if terms.is_empty():
		end_search()
		return


	if not _o54654ff9():
		begin_search()

	_o68da193d(terms)


func handle_search_focus_entered() -> void :
	release_keybind_button()


func begin_search() -> void :

	search_return = _oec88e9a9
	search_return_rail = ""

	for section in _ob8410dd5:
		var page: Control = section as Control


		if page.visible:
			search_return = page

	for child in _o3eafc7b7.get_children():
		var button: Button = child as Button


		if button == null:
			continue


		if button.button_pressed:
			search_return_rail = button.name

		button.set_pressed_no_signal(false)


func end_search() -> void :
	if not _o54654ff9():
		return

	var section: Control = search_return
	var rail: String = search_return_rail

	clear_search()
	_o9d53e314()

	section.show()

	set_active_section(rail)


func clear_search() -> void :
	for node in _o7b92418b:
		node.show()

	_o7b92418b.clear()

	search_return = null
	_oee2ff248 = ""
	search_empty.hide()


	search.text = ""


func _o54654ff9() -> bool:
	return search_return != null







func _o68da193d(terms: PackedStringArray) -> void :

	for node in _o7b92418b:
		node.show()

	_o7b92418b.clear()

	_o9d53e314()

	var found: bool = false

	for section in _o2d31b2fb:
		var section_text: String = _o23c36aa7(section)
		var section_found: bool = false

		for child in section.get_children():
			var group: Control = child as Control
			var list: Node = group.get_node_or_null("Body/List") if group else null


			if list == null or not group.visible:
				continue

			var group_text: String = section_text + "\n" + tr((group.get_node("Header/Label") as Label).text)
			var group_found: bool = false

			for item in list.get_children():
				var row: Control = item as Control


				if row == null or not row.visible:
					continue

				if _o5e98b46b(group_text + "\n" + _o0599fc48(row), terms):
					group_found = true
					continue

				hide_for_search(row)


			if not group_found:
				hide_for_search(group)
				continue

			section_found = true

		if section_found:
			section.show()
			found = true

	search_empty.visible = not found


	if not found:
		search_empty.text = _o3a595d7e(terms)


	_o483f6dcd.scroll_vertical = 0





func _o0599fc48(row: Control) -> String:
	var words: PackedStringArray = PackedStringArray()
	var caption: Label = row.get_node_or_null("Label") as Label


	if caption:
		words.append(tr(caption.text))


	var text: Variant = row.get("text")

	if text is String and not text.is_empty():
		words.append(tr(text))

	return "\n".join(words)





func _o23c36aa7(section: Control) -> String:
	var caption: Label = _o3eafc7b7.get_node_or_null(NodePath(String(section.name) + "/Name")) as Label


	if caption == null:
		return ""

	return tr(caption.text)






func _o5e98b46b(text: String, terms: PackedStringArray) -> bool:
	var lowered: String = text.to_lower()

	for term in terms:

		if not lowered.contains(term):
			return false

	return true




func hide_for_search(node: Control) -> void :
	node.hide()

	_o7b92418b.append(node)





func _o3a595d7e(terms: PackedStringArray) -> String:
	for joke in _o3e91e541:
		var lines: Array = joke.lines

		if not _o7f0c255c(terms, joke.words):
			continue


		if lines.has(_oee2ff248):
			return _oee2ff248

		_oee2ff248 = lines.pick_random()

		return _oee2ff248

	_oee2ff248 = ""

	return "SETTINGS_NO_MATCHES"







func _o7f0c255c(terms: PackedStringArray, words: Array) -> bool:
	for term in terms:
		for word in words:

			if term == word or (word.length() >= 4 and term.begins_with(word)):
				return true

	return false






func set_active_section(section: String) -> void :

	if _o54654ff9():
		clear_search()


	for button in _o3eafc7b7.get_children():
		if button is Button:
			button.set_pressed_no_signal(button.name == section)


func handle_audio_pressed() -> void :
	set_active_section("Audio")

	_o9d53e314()

	_oec88e9a9.show()



func open() -> void :
	end_search()

	if auto_loot_section.visible and not AutoLootSection._o4513696d(auto_loot_section.state):
		handle_audio_pressed()

	super.open()



func handle_auto_loot_section_pressed() -> void :
	if not AutoLootSection._o4513696d(auto_loot_section.state):

		(_o3eafc7b7.get_node("Auto Loot") as Button).set_pressed_no_signal(false)

		membership_required.open()

		return

	set_active_section("Auto Loot")

	_o9d53e314()

	auto_loot_section.show()




func _oc1b00fa0() -> void :
	membership_required.close()

	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	game.interface.toggle("in_app_store")


func _occ275068() -> void :
	auto_loot_rule_popup._o4ce43ec5(auto_loot_section.state, AutoLootRulePopup._o09fa4b1b)




func _o205be977(index: int) -> void :
	auto_loot_rule_popup._o4ce43ec5(auto_loot_section.state, index)


func _o393e3428() -> void :
	auto_loot_presets_popup._o81af541d(auto_loot_section.state)





func _o521cd005(condition: Dictionary) -> void :
	auto_loot_condition_popup._o13f9850c(auto_loot_section.state, condition)

	_o068b0d11[auto_loot_condition_popup] = auto_loot_condition_popup._o2616622a()

	auto_loot_rule_popup.close()


func _oc75fd20e() -> void :

	if not auto_loot_condition_popup.is_ready():
		return

	auto_loot_rule_popup._o71ceaa54(auto_loot_condition_popup.get_condition())
	auto_loot_rule_popup.open()

	auto_loot_condition_popup.close()


func _o8c5e7bfd() -> void :
	auto_loot_rule_popup.open()


func handle_graphics_pressed() -> void :
	set_active_section("Graphics")

	_o9d53e314()

	_o6334a4cc.show()


func handle_interface_pressed() -> void :
	set_active_section("Interface")

	_o9d53e314()

	_o86850c22.show()


func handle_controls_pressed() -> void :
	set_active_section("Controls")

	_o9d53e314()

	_o225cd9b1.show()


func handle_gameplay_pressed() -> void :
	set_active_section("Gameplay")

	_o9d53e314()

	_o03ba7eb3.show()


func handle_accessibility_pressed() -> void :
	set_active_section("Accessibility")

	_o9d53e314()

	_o0ec74c5b.show()


func handle_account_pressed() -> void :
	set_active_section("Account")

	_o9d53e314()

	_o55ce3bae.show()


func handle_keybinds_pressed() -> void :
	set_active_section("Keybinds")

	_o9d53e314()

	_of8ea14f8.show()



func handle_bug_report_section_pressed() -> void :
	set_active_section("Bug Report")

	_o9d53e314()

	_oc2f95c48.show()

	_o94594aaf()
	_o0358a003()
	_o0c3b4d1f()
	_o33a47715()


func handle_esc_opens_settings_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.esc_opens_settings = toggled_on
	Storage.save(Modules.GameSettings, true)





func handle_keybinds_reset() -> void :
	Utils._o4d2fda13()

	Storage.save(Modules.GameSettings, true)

	_o9ffc3210()


	refresh_player_interact_prompt()



func _o9ffc3210() -> void :
	for child in _of75ce4ab():
		var action: String = child.get_name().to_lower().replace(" ", "_")
		var button: Button = child.get_node_or_null("Keybinds")

		if not button or not InputMap.has_action(action):
			continue

		_o70ea19cd(button, _o399cd6be(action))


func _o399cd6be(action: String) -> String:
	var event: InputEvent = Utils._o851bd088(action, keybind_family)

	return Utils._o5bffa03a(event).to_upper() if event else "NONE"


func _o5bffa03a(event: InputEvent) -> String:
	return Utils._o5bffa03a(event)






func _o1c17beff(event: InputEvent) -> void :
	var family: int = Utils._oe0b60fda(event)
	var conflict: String = Utils._o4f071e77(event)



	if conflict != "" and conflict != "close" and conflict != selected_keybind and not conflict.begins_with("ui_"):
		Utils._o34b2a807(conflict, family, [])

		_od1ac4fdb(conflict)



	if selected_keybind in Utils._o90868b28 and InputDeviceManager._obd80120e():
		event = Utils._o98635e27(event)

	Utils._o34b2a807(selected_keybind, family, [event])

	_o70ea19cd(selected_keybind_button, Utils._o5bffa03a(event).to_upper())

	Storage.save(Modules.GameSettings, true)


	if selected_keybind == "interact":
		refresh_player_interact_prompt()

	selected_keybind_button.release_focus()

	release_keybind_button()


func is_rebinding() -> bool:
	return selected_keybind != "" and selected_keybind_button != null









func _o50a32966(event: InputEventKey) -> InputEventKey:
	var bind: InputEventKey = event.duplicate()

	bind.pressed = true
	bind.shift_pressed = false
	bind.ctrl_pressed = false
	bind.alt_pressed = false
	bind.meta_pressed = false

	return bind


func handle_low_health_warning_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.low_health_warning = toggled_on

	Storage.save(Modules.GameSettings, true)

	low_health_warning_toggled.emit(toggled_on)


func handle_low_health_threshold_changed(value: float) -> void :
	var threshold: int = int(value)

	Modules.GameSettings.low_health_threshold = threshold
	_ob0488a0e.text = str(threshold) + "%"

	Storage.save(Modules.GameSettings, true)

	low_health_threshold_changed.emit(threshold)


func handle_low_health_warning_repeat_toggled(toggled_on: bool) -> void :
	Modules.GameSettings.low_health_warning_repeat = toggled_on

	Storage.save(Modules.GameSettings, true)

	low_health_warning_repeat_toggled.emit(toggled_on)




func _o37b4c032() -> void :
	bug_report_type.add_item(tr("BUG_REPORT_CHOOSE"))
	bug_report_type.set_item_disabled(0, true)
	bug_report_type.add_item(tr("BUG_TYPE_MOVEMENT"))
	bug_report_type.add_item(tr("BUG_TYPE_COMBAT"))
	bug_report_type.add_item(tr("BUG_TYPE_INTERFACE"))
	bug_report_type.add_item(tr("BUG_TYPE_GRAPHICS"))
	bug_report_type.add_item(tr("BUG_TYPE_AUDIO"))
	bug_report_type.add_item(tr("BUG_TYPE_PERFORMANCE"))
	bug_report_type.add_item(tr("BUG_TYPE_OTHER"))

	bug_report_type.select(0)
	set_bug_report_form_enabled(false)




func handle_bug_report_type_selected(index: int) -> void :
	set_bug_report_form_enabled(Modules._o7f1a07bb and index > 0)

	if index > 0:
		clear_bug_report_notice()



func set_bug_report_form_enabled(enabled: bool) -> void :
	bug_report_send.disabled = not enabled or _oa3b8fa6b()


func _oa3b8fa6b() -> bool:
	return _oe9803466 > 0 and Time.get_ticks_msec() - _oe9803466 < _o1f1a9df1


func _o9630cddf() -> void :
	handle_bug_report_type_selected(bug_report_type.selected)





func _o33a47715() -> void :
	var now_ms: int = int(Time.get_unix_time_from_system() * 1000.0)
	var banned: bool = Modules._o12b35149 > now_ms
	var is_cheater: bool = Modules.RANK == Modules.Ranks.Cheater
	var intake: BugReportIntake.State = BugReportIntake._o888ad6fd(Modules._o75319dec)
	var can_submit: bool = Modules._o7f1a07bb and not is_cheater and not banned and intake == BugReportIntake.State.OPEN

	bug_report_type.disabled = not can_submit
	bug_report_details.editable = can_submit
	bug_report_view_reports.disabled = not Modules._o7f1a07bb

	_o0a86753b( not can_submit)

	if can_submit:
		if _ocf79e011:
			bug_report_status.hide()
			_ocf79e011 = false

		return


	bug_report_type.select(0)
	set_bug_report_form_enabled(false)

	if not Modules._o7f1a07bb:

		bug_reports_prompt.close()
		show_bug_report_status(tr("BUG_REPORT_VERIFY_REQUIRED"), _o5d8c29c3, true)
	elif is_cheater:
		show_bug_report_status(tr("BUG_REPORT_CHEATER_LOCKED"), _o1c4b28da, true)
	elif Modules._o12b35149 > now_ms + _oe5af28d9:
		show_bug_report_status(tr("BUG_REPORT_BANNED_PERMANENT"), _o1c4b28da, true)
	elif banned:
		var date: String = Time.get_datetime_string_from_unix_time(int(Modules._o12b35149 / 1000), true)
		show_bug_report_status(tr("BUG_REPORT_BANNED_UNTIL") % date, _o1c4b28da, true)
	elif intake == BugReportIntake.State.PAUSED:
		show_bug_report_status(tr("BUG_REPORT_PAUSED"), _o5d8c29c3, true)
	else:
		show_bug_report_status(tr("BUG_REPORT_UPDATE_REQUIRED"), _o1c4b28da, true)




func _o0a86753b(locked: bool) -> void :
	bug_report_details_row.visible = not locked
	bug_report_details.visible = not locked
	bug_report_status.size_flags_vertical = Control.SIZE_EXPAND_FILL if locked else Control.SIZE_FILL




func handle_bug_report_details_changed() -> void :
	if not bug_report_details.text.is_empty():
		clear_bug_report_notice()

	if bug_report_details.text.length() > _o7baa4f4b:
		bug_report_details.text = bug_report_details.text.substr(0, _o7baa4f4b)

		var last_line: int = bug_report_details.get_line_count() - 1

		bug_report_details.set_caret_line(last_line)
		bug_report_details.set_caret_column(bug_report_details.get_line(last_line).length())

	_o0c3b4d1f()


func _o0c3b4d1f() -> void :
	var length: int = bug_report_details.text.length()

	_o07138a0f.text = "%d/%d" % [length, _o7baa4f4b]
	_o07138a0f.add_theme_color_override("font_color", _o5d8c29c3 if length >= _o7baa4f4b else _oc42c28e7)


func handle_bug_report_submit() -> void :


	if bug_report_type.selected <= 0:
		return

	var description: String = bug_report_details.text.strip_edges()


	if description.is_empty():
		show_bug_report_status(tr("BUG_REPORT_EMPTY"), _o1c4b28da)
		return


	if Time.get_ticks_msec() - _oe9803466 < _o1f1a9df1:
		return

	_oe9803466 = Time.get_ticks_msec()

	get_tree().create_timer(_o1f1a9df1 / 1000.0 + 0.05).timeout.connect(_o9630cddf)


	Network.send(Packets.BugReport, Opcodes.BugReport.Submit, {
		"type_byte": bug_report_type.selected - 1, 
		"description_string": description, 
		"clientVersion_string": Modules.Network.GAME_VERSION + Modules.Network.MINOR_VERSION, 
		"platform_string": OS.get_name(), 
		"deviceId_string": OS.get_unique_id(), 
		"metadata_string": collect_bug_report_metadata()
	})


	bug_report_details.text = ""
	bug_report_type.select(0)
	set_bug_report_form_enabled(false)
	_o0c3b4d1f()

	show_bug_report_status(tr("BUG_REPORT_SENT"), _odcdcacbb)


	_o287960a4 = Time.get_ticks_msec()


func collect_bug_report_metadata() -> String:
	return JSON.stringify({
		"screen": "%dx%d" % [DisplayServer.window_get_size().x, DisplayServer.window_get_size().y], 
		"fps": int(Engine.get_frames_per_second()), 
		"gpu": RenderingServer.get_video_adapter_name(), 
		"renderer": str(ProjectSettings.get_setting("rendering/renderer/rendering_method", "")), 
		"engine": Engine.get_version_info().get("string", ""), 
		"os_version": OS.get_version(), 
		"locale": TranslationServer.get_locale(), 
		"debug": OS.is_debug_build()
	})




func show_bug_report_status(message: String, color: Color, locked: bool = false) -> void :
	bug_report_status.text = message
	bug_report_status.add_theme_color_override("font_color", color)
	bug_report_status.show()

	_ocf79e011 = locked



func clear_bug_report_notice() -> void :
	if _ocf79e011:
		return

	bug_report_status.hide()



func handle_bug_report_view_reports_pressed() -> void :

	handle_bug_report_detail_back()

	bug_reports_prompt.open()

	request_bug_reports()







func request_bug_reports(offset: int = 0, paging: bool = false) -> void :
	if not paging and Time.get_ticks_msec() - _o287960a4 < _o241d8aab:
		return

	_o287960a4 = Time.get_ticks_msec()

	Network.send(Packets.BugReport, Opcodes.BugReport.Request, {"offset_int": maxi(offset, 0)})


func _o4fc18471() -> void :
	request_bug_reports(_odbe0bda3 - _o5a47bc35, true)


func _o40ba4589() -> void :
	request_bug_reports(_odbe0bda3 + _o5a47bc35, true)






func _o07eb76cd(reports: Array, balance: int, ban_expiry: int, 
		offset: int, total: int, unread: int) -> void :
	Modules.BUG_POINTS = balance
	Modules._o12b35149 = ban_expiry

	_odbe0bda3 = offset
	_odc4da81a = total

	_o94594aaf()
	_o33a47715()


	var focused: Control = get_viewport().gui_get_focus_owner()
	var refocus: bool = focused == null or not bug_reports_prompt.is_ancestor_of(focused)\
	or bug_report_reports_list.is_ancestor_of(focused)


	for row in bug_report_reports_list.get_children():
		bug_report_reports_list.remove_child(row)
		row.queue_free()

	_oee138f72.visible = reports.is_empty()
	_o6afde235.visible = not reports.is_empty()

	for report in reports:
		create_bug_report_row(report)

	_o66339d8b()

	if refocus and _o38c52f17.visible:
		focus_bug_report_page(_o38c52f17)

	Modules._o10b95f47 = unread
	_o0358a003()



func _o66339d8b() -> void :
	var pages: int = maxi(ceili(float(_odc4da81a) / _o5a47bc35), 1)

	_o1fb798bb.visible = pages > 1

	if not _o1fb798bb.visible:
		return

	var page: int = _odbe0bda3 / _o5a47bc35 + 1

	_oddf3450a.text = tr("BUG_REPORT_PAGE") % [str(page), str(pages)]

	_od61e0c25.disabled = page <= 1
	_o4ec13911.disabled = page >= pages


func create_bug_report_row(report: Dictionary) -> void :
	var element: BugReportElement = bug_report_element.instantiate() as BugReportElement

	bug_report_reports_list.add_child(element)

	element.selected.connect(_ocdef6800)
	element.setup(report)


func _o94594aaf() -> void :
	bug_report_points.text = Utils._obad342f3(Modules.BUG_POINTS)



func _o0358a003() -> void :
	if Modules._o10b95f47 <= 0:
		bug_report_view_reports.text = tr("BUG_REPORT_YOUR_REPORTS")
		return

	bug_report_view_reports.text = tr("BUG_REPORT_YOUR_REPORTS_UNREAD") % [str(Modules._o10b95f47)]



func _ocdef6800(id: String) -> void :
	bug_report_open_id = id

	_o38c52f17.hide()
	_ob948c345.show()


	focus_bug_report_page(_ob948c345)

	Network.send(Packets.BugReport, Opcodes.BugReport.DetailRequest, {"id_string": id})


func handle_bug_report_detail(detail: Dictionary) -> void :
	if detail.id != bug_report_open_id:
		return

	_o38c52f17.hide()
	_ob948c345.setup(detail)
	_ob948c345.show()


func handle_bug_report_detail_back() -> void :
	var opened: Control = null

	for row in bug_report_reports_list.get_children():
		if row is BugReportElement and (row as BugReportElement).report_id == bug_report_open_id:
			opened = row

	bug_report_open_id = ""

	_ob948c345.hide()
	_o38c52f17.show()

	focus_bug_report_page(_o38c52f17, opened)







func focus_bug_report_page(page: Control, target: Control = null) -> void :
	if not InputDeviceManager._ode4fd6e0() or not bug_reports_prompt.is_visible_in_tree():
		return

	if not UIManager._o505c358b(target):
		target = UIManager._o1b24f247(page)

	if target != null:
		target.grab_focus.call_deferred()


func _oc610f99b(body: String) -> void :
	if bug_report_open_id == "":
		return

	Network.send(Packets.BugReport, Opcodes.BugReport.Message, {
		"id_string": bug_report_open_id, 
		"body_string": body
	})



func _o99cb6af5() -> void :
	if bug_report_open_id == "":
		return

	Network.send(Packets.BugReport, Opcodes.BugReport.Delete, {"id_string": bug_report_open_id})

	handle_bug_report_detail_back()




func _exit_tree() -> void :
	if UIEvents.boat_adrift_warning_changed.is_connected(_o7ea538ce):
		UIEvents.boat_adrift_warning_changed.disconnect(_o7ea538ce)


func _input(event: InputEvent) -> void :

	if not is_rebinding():
		return


	if event is InputEventKey:
		if event.keycode in _oe5ebd9c8:

			if event.pressed:
				if not event.echo: pending_modifier = event.keycode

				return


			if pending_modifier != event.keycode: return

			pending_modifier = KEY_NONE
			event = _o50a32966(event)
		elif event.pressed:

			pending_modifier = KEY_NONE


		if _o2ac0f26c.has(event.keycode):
			keybind_error.open()
			get_viewport().set_input_as_handled()
			return


		if event.as_text().split("+").size() > 4:
			keybind_error.open()
			get_viewport().set_input_as_handled()
			return

	elif event is InputEventMouseButton:

		if not event.pressed or event.button_index in [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT, MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
			return

	elif event is InputEventJoypadButton:

		if not event.pressed or event.button_index == JOY_BUTTON_GUIDE:
			return

	elif event is InputEventJoypadMotion:

		if absf(event.axis_value) < _ob360af94 or event.axis in _o0cd59301:
			return


		event = event.duplicate()
		event.axis_value = signf(event.axis_value)
	else:
		return


	get_viewport().set_input_as_handled()

	_o1c17beff(event)
