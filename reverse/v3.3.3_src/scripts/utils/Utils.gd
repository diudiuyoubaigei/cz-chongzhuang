extends Node2D











var hitsplat_scene: PackedScene = null

var animations = _oa943747c()
var item_definitions = parse_file("res://data/items.json")
var set_definitions: Dictionary = _o80e538a0()
var mob_definitions = parse_file("res://data/mobs.json")
var table_definitions = parse_file("res://data/tables.json")
var npc_definitions = parse_file("res://data/npcs.json")
var resource_definitions = parse_file("res://data/resources.json")
var _o7344b4e1 = parse_file("res://data/crafting.json")
var _o60fa4005 = parse_file("res://data/boats.json")



var _o5011fbfe: Dictionary = parse_file("res://data/boat_paints.json")
var _o0ed23fa6: Dictionary = parse_file("res://data/worldmap.json")
var quest_definitions = parse_file("res://data/quests.json")
var achievement_definitions = parse_file("res://data/achievements.json")
var profile_definitions = parse_file("res://data/profile.json")
var divinity_definitions = parse_file("res://data/divinity.json")
var spells_definitions = parse_file("res://data/spells.json")
var ability_definitions = parse_file("res://data/abilities.json")




var pet_definitions: Dictionary = parse_file("res://data/pets.json")




var _o778be3cb: int = 0


var _o2aabec13: Array = []


var _o736d3dce: Array = []


var suffixes: Array[String] = []



var ability_index: Dictionary = {}



var divinity_index: Dictionary = {}
var spell_index: Dictionary = {}



var sets_by_item: Dictionary = {}
var _o848e5d07: int = -1



var equipment_type_by_name: Dictionary = {}



var shader_parameter_snapshots: Dictionary = {}

var guides_definitions = parse_file("res://data/guides.json")
var effect_entity_definitions = parse_file("res://data/effectentities.json")
var _o78099ae8 = parse_file("res://data/decorations.json")



var enchantment_definitions: Dictionary = parse_file("res://data/enchantments.json")
var piece_definitions = _oecd34163()



var _ob58b19fc = parse_file("res://data/autotile.json")

var catalog_definitions: Dictionary = {
	"cosmetic_bank": parse_file("res://data/cosmetic_sets.json")
}





var _o35d44486: Dictionary = _o98bcd633()



var keybind_overrides: Dictionary = {}


var uncontested_movement_events: Dictionary = {}








const _o4fe01d02: Dictionary = {
	Enums.Effects.Rally: "warcry", 
	Enums.Effects.StunWard: "ironhidebrew", 
	Enums.Effects.Rooted: "immobilize", 
	Enums.Effects.Crush: "armourshred", 
	Enums.Effects.Hex: "terror"
}


const _o2aaff186: String = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"


const _o586802f6: int = 33


const _o2a2b26ca: Color = Color(69, 69, 69, 0)


const _o046ceb00: String = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_"



const _o45925730: String = "item:"



const _o9d7ec1ef: String = "]-"



const SECONDS_PER_MINUTE: int = 60
const SECONDS_PER_HOUR: int = 3600
const SECONDS_PER_DAY: int = 86400
const SECONDS_PER_WEEK: int = 604800
const _o390ae862: int = 2628000
const _o6a4f9d9d: int = 31536000



const _o9399ed2b: Dictionary = {
	Enums.Ranks.Moderator: "RANK_MODERATOR", 
	Enums.Ranks.Admin: "RANK_ADMIN", 
	Enums.Ranks.Veteran: "RANK_VETERAN", 
	Enums.Ranks.Patron: "RANK_PATRON", 
	Enums.Ranks.Artist: "RANK_ARTIST", 
	Enums.Ranks.TierOne: "RANK_TIER_ONE", 
	Enums.Ranks.TierTwo: "RANK_TIER_TWO", 
	Enums.Ranks.TierThree: "RANK_TIER_THREE", 
	Enums.Ranks.TierFour: "RANK_TIER_FOUR", 
	Enums.Ranks.TierFive: "RANK_TIER_FIVE", 
	Enums.Ranks.TierSix: "RANK_TIER_SIX", 
	Enums.Ranks.TierSeven: "RANK_TIER_SEVEN", 
	Enums.Ranks.Booster: "RANK_BOOSTER", 
	Enums.Ranks.Streamer: "RANK_STREAMER"
}


const _ode9a5c9c: Dictionary = {
	Enums.Ranks.TierOne: 1, 
	Enums.Ranks.TierTwo: 2, 
	Enums.Ranks.TierThree: 3
}





const _o83830bc0: Dictionary = {
	"total_level": "count", 
	"total_level_percent": "percent", 
	"total_time_played": "seconds", 
	"character_age_days": "days", 
	"lifetime_spend_usd": "dollars", 
	"wild_fish_caught": "count", 
	"wild_fish_rarity_points": "count", 
	"wild_fish_divine_caught": "count", 
	"wild_fish_weight_grams": "grams", 
	"bug_points_earned": "count", 
	"website_spend_usd": "dollars", 
	"tokens_spent": "count", 
	"store_gold_earned": "count", 
	"stand_still_best": "duration", 
	"wiki_edits_published": "edits", 
	"wishing_well_tokens_donated": "count", 
	"skills_at_level_69": "skills", 
	"skills_at_level_99": "skills", 
	"skills_at_level_120": "skills", 
	"skills_at_max_experience": "skills", 
	"store_gold_spent": "count", 
	"stonk_slots_bought": "count", 
	"online_session_best": "duration", 
	"bestiary_percent": "percent", 
	"quests_percent": "percent", 
	"achievements_percent": "percent", 
	"completion_percent": "percent"
}



const _o882abe80: int = 30
const _o417e583b: int = 365



const _o06dcc7fa: Array = [
	{"seconds": SECONDS_PER_WEEK, "one": "PROFILE_UNIT_WEEK", "many": "PROFILE_UNIT_WEEKS"}, 
	{"seconds": SECONDS_PER_DAY, "one": "PROFILE_UNIT_DAY", "many": "PROFILE_UNIT_DAYS"}, 
	{"seconds": SECONDS_PER_HOUR, "one": "PROFILE_UNIT_HOUR", "many": "PROFILE_UNIT_HOURS"}, 
	{"seconds": SECONDS_PER_MINUTE, "one": "PROFILE_UNIT_MINUTE", "many": "PROFILE_UNIT_MINUTES"}
]


const _o2ba66ebf: Array[int] = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1]
const _o56fe094a: Array[String] = ["M", "CM", "D", "CD", "C", "XC", "L", "XL", "X", "IX", "V", "IV", "I"]



const _o3ccd8fd9: float = 2.0


const _o5a1fe059: String = "#8bd9a0"




const _o44d5684e: Dictionary = {
	5: "#376129", 
	4: "#5e8f2f", 
	3: "#87ad2f", 
	2: "#bdd43f", 
	1: "#eef078", 
	0: "#f5d536", 
	-1: "#f2b016", 
	-2: "#f27916", 
	-3: "#eb4228", 
	-4: "#b02a2a", 
	-5: "#801f30"
}


const LEVEL_COLOUR_RANGE: int = 5



const _o7c54e3b1: int = 2




const _oec99195d: Color = Color(0.809041, 0.087457, 0, 1)
const _o76d76d6d: Color = Color(0.878431, 0.878431, 0, 1)
const _of0a0910f: Color = Color(0.458824, 0.960784, 0.258824, 1)






const _oed7d52a4: int = 5
const _o3c64b244: int = 300
const _o4a785006: int = 950



const _oc2f30697: int = 1131
const _odfe606c9: int = 213
const _o555d9e4d: int = 1045
const _odedf9e87: int = 213
const _o0bea3331: int = 32



const _o0fa4d11d: Array[int] = [88, 64, 43, 24, 9, 0, 36, 72]
const _ofd30b269: Array[int] = [200, 146, 98, 55, 21, 0, 52, 104]
const _o0310bee9: Array[int] = [236, 240, 246, 250, 254, 256, 232, 204]
const _oc152ac2f: Array[int] = [56, 50, 42, 32, 20, 0, 10, 18]


const _o549ed903: Array[int] = [
	0, 67, 85, 97, 107, 115, 122, 129, 134, 140, 145, 150, 154, 159, 164, 168, 
	173, 178, 182, 187, 191, 196, 200, 205, 209, 213, 218, 222, 226, 231, 235, 239, 
	244, 248, 252, 256, 260, 264, 269, 273, 277, 281, 285, 289, 293, 297, 301, 305, 
	309, 313, 317, 321, 325, 329, 333, 337, 341, 345, 348, 352, 356, 360, 364, 368, 
	371, 375, 379, 383, 387, 390, 394, 398, 402, 405, 409, 413, 417, 420, 424, 428, 
	431, 435, 439, 442, 446, 450, 453, 457, 460, 464, 468, 471, 475, 478, 482, 485, 
	489, 493, 496, 500, 503, 507, 510, 514, 517, 521, 524, 528, 531, 535, 538, 542, 
	545, 549, 552, 556, 559, 562, 566, 569, 573, 576, 580, 583, 586, 590, 593, 596, 
	600, 603, 607, 610, 613, 617, 620, 623, 627, 630, 633, 637, 640, 643, 647, 650, 
	653, 657, 660, 663, 667, 670, 673, 676, 680, 683, 686, 689, 693, 696, 699, 703, 
	706, 709, 712, 715, 719, 722, 725, 728, 732, 735, 738, 741, 744, 748, 751, 754, 
	757, 760, 764, 767, 770, 773, 776, 779, 783, 786, 789, 792, 795, 798, 802, 805, 
	808, 811, 814, 817, 820, 823, 827, 830, 833, 836, 839, 842, 845, 848, 851, 855, 
	858, 861, 864, 867, 870, 873, 876, 879, 882, 885, 888, 891, 894, 898, 901, 904, 
	907, 910, 913, 916, 919, 922, 925, 928, 931, 934, 937, 940, 943, 946, 949, 952, 
	955, 958, 961, 964, 967, 970, 973, 976, 979, 982, 985, 988, 991, 994, 997, 1000
]



const FAMILY_KBM: int = 0
const _odf874678: int = 1


const FAMILY_KEYS: Array[String] = ["kbm", "pad"]


const _o3baaab1c: int = 2



const _o95edb016: Array[String] = ["close", "chat", "fullscreen", "logout", "settings"]






const _o90868b28: Array[String] = ["ui_accept", "attack", "ui_cancel", "close"]


const _obb20fd83: Array[String] = ["up", "down", "left", "right"]
const _oefc82267: Array[String] = ["aim_up", "aim_down", "aim_left", "aim_right"]


const _o0ed628c9: Dictionary = {
	MOUSE_BUTTON_LEFT: "Left Click", 
	MOUSE_BUTTON_RIGHT: "Right Click", 
	MOUSE_BUTTON_MIDDLE: "Middle Click", 
	MOUSE_BUTTON_XBUTTON1: "Mouse 4", 
	MOUSE_BUTTON_XBUTTON2: "Mouse 5"
}



const _ob30fb34b: Dictionary = {
	MOUSE_BUTTON_LEFT: "LMB", 
	MOUSE_BUTTON_RIGHT: "RMB", 
	MOUSE_BUTTON_MIDDLE: "MMB"
}


const _o6a5e49f9: Dictionary = {
	"poisonous": "ON_HIT_POISONOUS", 
	"burning": "ON_HIT_BURNING", 
	"freezing": "ON_HIT_FREEZING", 
	"stunning": "ON_HIT_STUNNING", 
	"bleeding": "ON_HIT_BLEEDING", 
	"holyHeal": "ON_HIT_HOLY", 
	"terror": "ON_HIT_TERROR"
}




const _o7079dee3: int = 100000


const _o86bfd4dd: float = 1000.0


const _o129566c9: float = 1000000.0


const _o0b74c7f5: String = "#f5d536"


const _o2234c406: String = "#ff6262"


const _o3aa0c341: String = "TAG_"


const _oed32106f: String = "name:piece."


const _ofecd35ff: String = "name:decoration."


const _o2a6afe64: String = "name:material."


const _o963865ed: String = "pet"


const _o7011e367: Array[String] = ["slotLevels", "summonCaps"]


const _o4c783a89: String = " Pet"



const _o50d82569: Dictionary = {
	Enums.Skills.Lumberjacking: Enums.Equipment.ToolAxe, 
	Enums.Skills.Mining: Enums.Equipment.ToolPickaxe, 
	Enums.Skills.Fishing: Enums.Equipment.ToolFishingRod, 
	Enums.Skills.Foraging: Enums.Equipment.ToolScythe
}











func _o83e8f56b() -> PackedScene:
	if hitsplat_scene == null:
		hitsplat_scene = load("res://scenes/game/hitsplat.tscn")

	return hitsplat_scene




func get_plugin(plugin_name: String) -> Object:

	if not Engine.has_singleton(plugin_name):
		return null

	var plugin: Object = Engine.get_singleton(plugin_name)

	return plugin if plugin.is_available() else null



func _oecd34163() -> Dictionary:
	var definitions: Dictionary = parse_file("res://data/pieces.json")
	_o05aad8ca(definitions)
	return definitions



func _o80e538a0() -> Dictionary:
	if not FileAccess.file_exists("res://data/sets.json"):
		push_warning("sets.json not found; set bonuses are unavailable until the data bundle is regenerated.")
		return {}

	return parse_file("res://data/sets.json")









func _o13d199ae() -> void :
	for action in _o35d44486:
		apply_action_binding(action)

	_ob770816e()



func apply_action_binding(action: String) -> void :
	if not InputMap.has_action(action):
		return

	var record: Dictionary = keybind_overrides.get(action, {})
	var resolved: Array[InputEvent] = []

	for family in [FAMILY_KBM, _odf874678]:
		var key: String = FAMILY_KEYS[family]

		if not key in record:
			resolved.append_array(_o5ddd6abf(action, family))
			continue

		for entry in record[key]:
			var event: InputEvent = _o76bdc61f(entry)

			if event:
				resolved.append(event)

	InputMap.action_erase_events(action)

	var filtered: Array[InputEvent] = _o6462834d(action, resolved)

	for event in _o92420032(action, filtered):
		InputMap.action_add_event(action, event)





func _o6462834d(action: String, events: Array[InputEvent]) -> Array[InputEvent]:
	var mode: int = int(Modules.GameSettings.disable_controller)




	if mode == Modules.ControllerMode.Off or action in _o95edb016 or action.begins_with("ui_"):
		return events

	if mode == Modules.ControllerMode.Disabled:
		return events.filter( func(event): return not _obe7b7bc7(event))

	var has_pad_bind: bool = events.any( func(event): return _obe7b7bc7(event))

	if not has_pad_bind:
		return events

	return events.filter(_obe7b7bc7)






func _o92420032(action: String, events: Array[InputEvent]) -> Array[InputEvent]:
	if not action in _o90868b28 or not InputDeviceManager._obd80120e():
		return events

	var swapped: Array[InputEvent] = []

	for event in events:
		swapped.append(_o98635e27(event))

	return swapped





func _o98635e27(event: InputEvent) -> InputEvent:
	var button: InputEventJoypadButton = event as InputEventJoypadButton

	if not button:
		return event

	if button.button_index != JOY_BUTTON_A and button.button_index != JOY_BUTTON_B:
		return event

	var swapped: InputEventJoypadButton = button.duplicate() as InputEventJoypadButton
	swapped.button_index = JOY_BUTTON_B if button.button_index == JOY_BUTTON_A else JOY_BUTTON_A

	return swapped


func _o488c0653(mode: int) -> void :
	Modules.GameSettings.disable_controller = mode

	_o13d199ae()



	if mode == Modules.ControllerMode.Disabled:
		InputDeviceManager.set_device(InputDeviceManager.Device.KEYBOARD_MOUSE)


func _obe7b7bc7(event: InputEvent) -> bool:
	return event is InputEventJoypadButton or event is InputEventJoypadMotion


func _oe0b60fda(event: InputEvent) -> int:
	return _odf874678 if _obe7b7bc7(event) else FAMILY_KBM








func _ob770816e() -> void :
	uncontested_movement_events.clear()

	var aim_events: Array[InputEvent] = []

	for action in _oefc82267:
		aim_events.append_array(InputMap.action_get_events(action))

	for action in _obb20fd83:
		var kept: Array[InputEvent] = []

		for event in InputMap.action_get_events(action):
			if not aim_events.any( func(aim): return _o1b74e5dd(event, aim)):
				kept.append(event)

		uncontested_movement_events[action] = kept


func _o4b4ff343() -> Vector2:
	return Vector2(
		_o8a958793("right") - _o8a958793("left"), 
		_o8a958793("down") - _o8a958793("up")
	)


func _o8a958793(action: String) -> float:
	var strength: float = 0.0

	for event in uncontested_movement_events.get(action, []):
		strength = maxf(strength, _oa9532d77(event, InputMap.action_get_deadzone(action)))

	return strength




func _oa9532d77(event: InputEvent, deadzone: float) -> float:
	if event is InputEventKey:
		if event.physical_keycode != 0:
			return 1.0 if Input.is_physical_key_pressed(event.physical_keycode) else 0.0

		return 1.0 if Input.is_key_pressed(event.keycode) else 0.0

	if event is InputEventMouseButton:
		return 1.0 if Input.is_mouse_button_pressed(event.button_index) else 0.0

	if event is InputEventJoypadButton:
		return 1.0 if Input.is_joy_button_pressed(InputDeviceManager.active_pad, event.button_index) else 0.0

	if event is InputEventJoypadMotion:
		var value: float = Input.get_joy_axis(InputDeviceManager.active_pad, event.axis)

		if signf(value) != signf(event.axis_value) or absf(value) < deadzone:
			return 0.0

		return absf(value)

	return 0.0









func _o75bff6f6(event: InputEvent) -> Dictionary:
	if event is InputEventKey:
		return {
			"type": "key", 
			"physical": event.physical_keycode, 
			"keycode": event.keycode, 
			"shift": event.shift_pressed, 
			"ctrl": event.ctrl_pressed, 
			"alt": event.alt_pressed, 
			"meta": event.meta_pressed
		}

	if event is InputEventMouseButton:
		return {"type": "mouse", "button": event.button_index}

	if event is InputEventJoypadButton:
		return {"type": "joy_button", "button": event.button_index}

	if event is InputEventJoypadMotion:
		return {"type": "joy_axis", "axis": event.axis, "value": event.axis_value}

	return {}


func _o76bdc61f(entry: Dictionary) -> InputEvent:
	match entry.get("type", ""):
		"key":
			var key_event: InputEventKey = InputEventKey.new()
			key_event.physical_keycode = int(entry.get("physical", 0)) as Key
			key_event.keycode = int(entry.get("keycode", 0)) as Key
			key_event.shift_pressed = bool(entry.get("shift", false))
			key_event.ctrl_pressed = bool(entry.get("ctrl", false))
			key_event.alt_pressed = bool(entry.get("alt", false))
			key_event.meta_pressed = bool(entry.get("meta", false))

			return key_event

		"mouse":
			var mouse_event: InputEventMouseButton = InputEventMouseButton.new()
			mouse_event.button_index = int(entry.get("button", 0)) as MouseButton
			mouse_event.pressed = true

			return mouse_event

		"joy_button":
			var button_event: InputEventJoypadButton = InputEventJoypadButton.new()
			button_event.button_index = int(entry.get("button", 0)) as JoyButton
			button_event.pressed = true

			return button_event

		"joy_axis":
			var axis_event: InputEventJoypadMotion = InputEventJoypadMotion.new()
			axis_event.axis = int(entry.get("axis", 0)) as JoyAxis
			axis_event.axis_value = float(entry.get("value", 1.0))

			return axis_event

	return null


func _o1b74e5dd(first: InputEvent, second: InputEvent) -> bool:
	if not first or not second:
		return false

	var left: Dictionary = _o75bff6f6(first)
	var right: Dictionary = _o75bff6f6(second)

	if left.is_empty() or left.get("type", "") != right.get("type", ""):
		return false


	if left.type == "joy_axis":
		return left.axis == right.axis and signf(left.value) == signf(right.value)

	if left.type == "key":
		return _o23a6eb18(left, right)

	return left.button == right.button





func _o23a6eb18(left: Dictionary, right: Dictionary) -> bool:
	if left.shift != right.shift or left.ctrl != right.ctrl or left.alt != right.alt or left.meta != right.meta:
		return false

	if left.physical != 0 and right.physical != 0:
		return left.physical == right.physical

	if left.keycode != 0 and right.keycode != 0:
		return left.keycode == right.keycode

	return maxi(left.physical, left.keycode) == maxi(right.physical, right.keycode)




func _o85c9fb21(action: String, family: int) -> Array[InputEvent]:
	var matches: Array[InputEvent] = []

	if not InputMap.has_action(action):
		return matches

	for event in InputMap.action_get_events(action):
		if _oe0b60fda(event) == family:
			matches.append(event)

	return matches


func _o851bd088(action: String, family: int) -> InputEvent:
	var matches: Array[InputEvent] = _o85c9fb21(action, family)

	return matches[0] if not matches.is_empty() else null


func _o5ddd6abf(action: String, family: int) -> Array[InputEvent]:
	var matches: Array[InputEvent] = []

	for event in _o35d44486.get(action, []):

		if event and _oe0b60fda(event) == family:
			matches.append(event)

	return matches





func _o4f071e77(event: InputEvent) -> String:
	for action in InputMap.get_actions():
		for bound in InputMap.action_get_events(action):
			if _o1b74e5dd(event, bound):
				return action

	return ""


func _o5bffa03a(event: InputEvent) -> String:
	if event is InputEventMouseButton and event.button_index in _o0ed628c9:
		return _o0ed628c9[event.button_index]

	if _obe7b7bc7(event):
		return InputDeviceManager._odf712823(event)


	return event.as_text().trim_suffix(" (Physical)").trim_suffix(" - Physical")











func _o03a2f013(action: String) -> String:
	if not InputMap.has_action(action):
		return ""

	if InputDeviceManager._ode4fd6e0():
		var pad: InputEvent = _o851bd088(action, _odf874678)

		if pad:
			return InputDeviceManager._odf712823(pad).to_upper()

	for event in InputMap.action_get_events(action):
		if _obe7b7bc7(event):
			continue

		if event is InputEventMouseButton:
			return _ob30fb34b.get(event.button_index, "MOUSE")



		var text: String = event.as_text()

		for separator in [" (", " - "]:
			var index: int = text.find(separator)

			if index > 0:
				text = text.substr(0, index)

		return text.strip_edges().to_upper()

	return ""










func _o0839447c() -> Vector2i:
	return Vector2i(Engine.get_physics_frames() + 1, Engine.get_process_frames())






func _o81461437(stamp: Vector2i) -> bool:
	if Engine.is_in_physics_frame():
		return stamp.x == Engine.get_physics_frames()

	return stamp.y == Engine.get_process_frames()







func _o4653ba36() -> void :
	if int(Modules.GameSettings.keybinds_version) < _o3baaab1c:
		migrate_keybinds()

	keybind_overrides = Modules.GameSettings.keybinds.duplicate(true)

	_o13d199ae()





func migrate_keybinds() -> void :
	var legacy: Dictionary = Modules.GameSettings.keybinds
	var migrated: Dictionary = {}

	for action in legacy:
		if not InputMap.has_action(action) or not legacy[action] is String:
			continue

		var event: InputEvent = _o62be8443(legacy[action])

		if event:
			migrated[action] = {FAMILY_KEYS[FAMILY_KBM]: [_o75bff6f6(event)]}

	_o07775195(migrated)

	Modules.GameSettings.keybinds_legacy = legacy
	Modules.GameSettings.keybinds = migrated
	Modules.GameSettings.keybinds_version = _o3baaab1c









func _o07775195(migrated: Dictionary) -> void :
	var cleared: Dictionary = {}


	for action in migrated:
		var entries: Array = migrated[action][FAMILY_KEYS[FAMILY_KBM]]

		if entries.is_empty():
			continue

		var event: InputEvent = _o76bdc61f(entries[0])

		for other in _o35d44486:
			if other == action or other in migrated or other in cleared:
				continue

			for shipped in _o5ddd6abf(other, FAMILY_KBM):
				if not _o1b74e5dd(event, shipped):
					continue

				cleared[other] = true
				break


	for action in cleared:
		migrated[action] = {FAMILY_KEYS[FAMILY_KBM]: []}


func _o62be8443(text: String) -> InputEvent:
	for index in _o0ed628c9:
		if _o0ed628c9[index] == text:
			var mouse_event: InputEventMouseButton = InputEventMouseButton.new()
			mouse_event.button_index = index
			mouse_event.pressed = true

			return mouse_event

	var keycode: Key = OS.find_keycode_from_string(text)

	if keycode == KEY_NONE:
		return null

	var key_event: InputEventKey = InputEventKey.new()
	key_event.keycode = keycode

	return key_event






func _o34b2a807(action: String, family: int, events: Array) -> void :
	var record: Dictionary = keybind_overrides.get(action, {})
	var entries: Array = []

	for event in events:
		var entry: Dictionary = _o75bff6f6(event)

		if not entry.is_empty():
			entries.append(entry)

	record[FAMILY_KEYS[family]] = entries
	keybind_overrides[action] = record

	Modules.GameSettings.keybinds = keybind_overrides.duplicate(true)
	Modules.GameSettings.keybinds_version = _o3baaab1c

	apply_action_binding(action)


func _o484184ea(action: String) -> void :
	keybind_overrides.erase(action)

	Modules.GameSettings.keybinds = keybind_overrides.duplicate(true)

	apply_action_binding(action)


func _o4d2fda13() -> void :
	keybind_overrides.clear()

	Modules.GameSettings.keybinds = {}
	Modules.GameSettings.keybinds_version = _o3baaab1c

	_o13d199ae()





func _o05aad8ca(definitions: Dictionary = piece_definitions) -> void :
	for key in definitions:
		var definition: Dictionary = definitions[key]
		var variants: Array = definition.get("variants", [])

		if variants.is_empty():
			continue

		for variant_key in variants:
			if variant_key in definitions:
				definitions[variant_key]["parentKey"] = key


	_o2aabec13.clear()


func _o144431a3(min_value: int, max_value: int) -> int:

	return randi() % (max_value - min_value + 1) + min_value




func _oa943747c() -> Variant:
	var file_access: FileAccess = FileAccess.open("res://data/animations.json", FileAccess.READ)

	return JSON.parse_string(file_access.get_as_text())



func intersection(first_array: Array, second_array: Array) -> Array:
	var array: Array = []


	for element in first_array:
		if second_array.find(element) != -1:
			array.append(element)

	return array



func _o1447fc35(first_array: Array, second_array: Array) -> Array:
	var array: Array = []


	for element in first_array:
		if second_array.find(element) == -1:
			array.append(element)

	return array




func _oae3b0db7(first_array: Array, second_array: Array) -> Array:
	var array: Array = []


	for index in range(first_array.size()):
		if second_array[index] != first_array[index]:
			array.append(first_array[index])

	return array




func _o0f6563aa(x: float, y: float, deadzone: float = 0.425) -> Vector2:
	if x > deadzone:
		x = 1
	elif x < - deadzone:
		x = -1
	else:
		x = 0

	if y > deadzone:
		y = 1
	elif y < - deadzone:
		y = -1
	else:
		y = 0

	return Vector2(x, y)




func _o9113937a(tile_id: int) -> bool:
	return tile_id > Modules._o0486adf3.DIAGONAL_FLAG


func _oae716bb4(skill: Modules.Skills) -> bool:
	return skill == Modules.Skills.Chiseling or skill == Modules.Skills.Smelting or skill == Modules.Skills.Milling


func _oaed33f45(skill: int) -> bool:
	return skill in [
		Modules.Skills.Accuracy, 
		Modules.Skills.Archery, 
		Modules.Skills.Health, 
		Modules.Skills.Magic, 
		Modules.Skills.Strength, 
		Modules.Skills.Defense
	]



func _o86271237(skill: int) -> bool:
	return _oaed33f45(skill) and skill != Modules.Skills.Health and skill != Modules.Skills.Defense



func _o830c29c2(skill: int) -> String:
	if not skill in Modules._occbfc01c:
		return ""

	return tr(Modules._occbfc01c[skill].to_upper() + "_NAME")


func _ofcda6cf5(skill: Modules.Skills) -> Modules.Skills:
	match skill:
		Modules.Skills.Chiseling: return Modules.Skills.Crafting
		Modules.Skills.Smelting: return Modules.Skills.Smithing
		Modules.Skills.Milling: return Modules.Skills.Fletching
		_: return skill






func _o2609f52c(target_level: int, player_level: int) -> String:
	return _o44d5684e[clampi(player_level - target_level, - LEVEL_COLOUR_RANGE, LEVEL_COLOUR_RANGE)]






func _oce70b18e(skill: int, level: int) -> int:
	if skill < 0 or skill >= Modules.Skills.size():
		return 0

	return maxi(level - StateHub.skills.get_level(skill), 0)



func _oa2599323(shortfall: int) -> String:
	if shortfall <= 0:
		return _o5a1fe059

	return _o44d5684e[clampi(_o7c54e3b1 - shortfall, - LEVEL_COLOUR_RANGE, LEVEL_COLOUR_RANGE)]


func _o48767fa7(skill: int, level: int) -> String:
	return _oa2599323(_oce70b18e(skill, level))



func _of1a99818(requirements: Dictionary) -> String:
	return _oa2599323(maxi(
		_oce70b18e(int(requirements.get("skill", -1)), int(requirements.get("level", 1))), 
		_oce70b18e(int(requirements.get("second_skill", -1)), int(requirements.get("second_level", 1)))))



func _o4883a0a2(tile_id: int) -> int:
	return tile_id & ~ (Modules._o0486adf3.HORIZONTAL_FLAG | Modules._o0486adf3.VERTICAL_FLAG | Modules._o0486adf3.DIAGONAL_FLAG)




func _o255d8f83(rotation_angle: int, flipped: bool) -> bool:
	return (rotation_angle == 270) != flipped



func _o7604d48a() -> String:


	if Modules.GameSettings.last_world_selected != "":
		return Modules.GameSettings.last_world_selected
	else:
		return Modules.Network.HOST













func get_orientation(start: Vector2i, end: Vector2i) -> Orientation.Points:
	var dx: int = end.x - start.x
	var dy: int = end.y - start.y


	if dx == 0 and dy == 0:
		return Orientation.Points.Down

	return _obaf59835(Vector2(dx, dy))









func _obaf59835(offset: Vector2) -> Orientation.Points:

	if absf(offset.x) >= absf(offset.y):
		return Orientation.Points.Left if offset.x < 0 else Orientation.Points.Right

	return Orientation.Points.Up if offset.y < 0 else Orientation.Points.Down





func _oc8e552cf(from: Vector2i, to: Vector2i) -> int:
	return maxi(absi(from.x - to.x), absi(from.y - to.y))




func _of268765f(item: CanvasItem) -> Rect2:
	return item.get_canvas_transform().affine_inverse() * item.get_viewport_rect()














func _o67e1afee(movement_vector: Vector2, current: int = -1, 
		eight_axis: bool = false) -> Orientation.Points:
	if eight_axis:
		return Orientation._o1c13ac6c(movement_vector, current)

	var ax: float = abs(movement_vector.x)
	var ay: float = abs(movement_vector.y)



	const ACQUIRE_RATIO: float = 2.0
	const HOLD_HORIZONTAL_RATIO: float = 3.0
	const HOLD_VERTICAL_RATIO: float = 1.3

	if current != -1:
		match current:
			Orientation.Points.Right:
				if movement_vector.x > 0 and ax * HOLD_HORIZONTAL_RATIO >= ay:
					return Orientation.Points.Right
			Orientation.Points.Left:
				if movement_vector.x < 0 and ax * HOLD_HORIZONTAL_RATIO >= ay:
					return Orientation.Points.Left
			Orientation.Points.Up:
				if movement_vector.y < 0 and ay >= ax * HOLD_VERTICAL_RATIO:
					return Orientation.Points.Up
			Orientation.Points.Down:
				if movement_vector.y > 0 and ay >= ax * HOLD_VERTICAL_RATIO:
					return Orientation.Points.Down



	if ax * ACQUIRE_RATIO >= ay:
		if movement_vector.x > 0:
			return Orientation.Points.Right
		return Orientation.Points.Left

	if movement_vector.y < 0:
		return Orientation.Points.Up
	return Orientation.Points.Down


func _od37e7f1b(entity_type: Modules.EntityType) -> String:
	match entity_type:
		Modules.EntityType.NPC:
			return "npcs"

		Modules.EntityType.Mob:
			return "mobs"

		Modules.EntityType.Pet:
			return "pets"

		Modules.EntityType.Object:
			return "decoration"

		_:
			return "mobs"



func _oeca0ba78(type: String, animation_override: String = "") -> Dictionary:
	var default_data: Dictionary = {}
	var data: Dictionary = {}

	match type:
		"pets", "pet":
			default_data = animations.pet_default

		"npcs", "npc":
			default_data = animations.npc_default

		"players", "player":
			default_data = animations.player_default

		"projectile":
			default_data = animations.projectile_default

		"effectentity":
			default_data = animations.effect_default

		"trees", "tree":
			default_data = animations.tree_default

		"boats", "boat":
			default_data = animations.boat_default

		_:
			default_data = animations.player_default


	for key in default_data:
		data[key] = default_data[key]


	if animation_override != "" and animation_override in animations:

		for key in animations[animation_override]:
			data[key] = animations[animation_override][key]

	return data




func _oa95857f2(key: String) -> Dictionary:
	return _o5011fbfe.get(key, {})





func _o320bc0f7(key: String) -> Dictionary:
	var definition: Dictionary = _o60fa4005.get(key, {})

	return definition.duplicate()




func _o18db31c8(key: String) -> Dictionary:

	if key.ends_with("_noted"):
		key = key.replace("_noted", "")

	var item_name = tr("UNKNOWN_ITEM")


	if key.begins_with("#"):
		var name_key: String = _o24c60725(key)
		var translated: String = tr(name_key)


		item_name = translated if translated != name_key else key.replace("#", "any_").capitalize()


	if not key in item_definitions:
		return {
			"name": item_name
		}

	return item_definitions[key]






func _o24c60725(key: String) -> String:
	return _o3aa0c341 + key.trim_prefix("#").to_upper()






func _o91e35d40(definition: Dictionary) -> bool:

	if definition.get("disabled", false):
		return false

	return not definition.get("fish", {}).get("waters", []).is_empty()




func _o8b72bffa(key: String) -> bool:
	return key.length() > _o963865ed.length() and key.ends_with(_o963865ed)


func _o7ac35a1f(key: String) -> Dictionary:
	return set_definitions.get(key, {})



func _oa8a8eaf8(item_key: String) -> Array:

	if item_key.ends_with("_noted"):
		item_key = item_key.replace("_noted", "")


	if _o848e5d07 != set_definitions.size():
		build_sets_by_item()

	return sets_by_item.get(item_key, [])


func build_sets_by_item() -> void :
	sets_by_item.clear()

	for set_key in set_definitions:
		var requires: Dictionary = set_definitions[set_key].get("requires", {})

		for slot_name in requires:
			for required_key in requires[slot_name]:
				if not required_key in sets_by_item:
					sets_by_item[required_key] = []

				if not set_key in sets_by_item[required_key]:
					sets_by_item[required_key].append(set_key)

	_o848e5d07 = set_definitions.size()




func _o82c9d7d0() -> Dictionary:
	var config: Dictionary = (pet_definitions.get("pets", {}) as Dictionary).duplicate()

	for key in _o7011e367:

		if pet_definitions.has(key):
			config[key] = pet_definitions[key]

	return config





func _o1f615253(key: String) -> Dictionary:
	return pet_definitions.get("perks", {}).get(key, {})




func _o63c90fc9(key: String) -> String:
	return tr(str(_o1f615253(key).get("name", "PETS_PERK_RETIRED")))



func _ob74447c1() -> Dictionary:
	return PetFormation._ob9d2774b(pet_definitions)




func _o3b7d4d2d(key: String) -> String:
	var item_name: String = str(_o18db31c8(key + _o963865ed).get("name", ""))

	return item_name.trim_suffix(_o4c783a89)





func _o96694261(key: String, pet_name: String) -> String:

	if pet_name.is_empty():
		return _o3b7d4d2d(key)

	return pet_name



func _o234cf237(slot_name: String) -> int:
	if equipment_type_by_name.is_empty():
		for enum_name in Modules.Equipment:
			equipment_type_by_name[enum_name.to_lower()] = Modules.Equipment[enum_name]

	return equipment_type_by_name.get(slot_name.replace("_", "").to_lower(), -1)


func _o2d1eb7ae(item_name: String) -> String:

	var lower_case_name: String = item_name.to_lower().replace(" ", "")


	if lower_case_name in item_definitions:
		return lower_case_name


	for key in item_definitions:
		if item_definitions[key].name.to_lower() == item_name.to_lower():
			return key


	return ""


func _o907d4ede(probability: float) -> String:
	if probability <= 0.0:
		return "-"

	if probability >= 1.0:
		return tr("CHANCE_ALWAYS")

	var one_in: int = maxi(1, roundi(1.0 / probability))
	var percent: float = probability * 100.0

	var label: String = ""


	if percent >= 10.0:
		label = "%.0f" % percent
	elif percent >= 1.0:
		label = "%.1f" % percent
	elif percent >= 0.1:
		label = "%.2f" % percent
	else:
		label = "%.3f" % percent

	return "%s%% (1 in %s)" % [label, _obad342f3(one_in)]


func _of1002650(chance: int) -> String:
	return _o907d4ede(float(chance) / float(_o7079dee3))


func _obad342f3(value: int) -> String:
	var digits: String = str(value)
	var grouped: String = ""

	for index in range(digits.length()):
		if index > 0 and (digits.length() - index) % 3 == 0:
			grouped += ","

		grouped += digits[index]

	return grouped



func _o70ed786d(key: String) -> Dictionary:

	if not key in mob_definitions:
		return {
			"name": tr("UNKNOWN_MOB"), 
		}

	return mob_definitions[key]



func _o1538c7b6(key: String) -> Dictionary:

	if not key in npc_definitions:
		return {
			"name": tr("UNKNOWN_NPC"), 
		}

	return npc_definitions[key]





func _o8051c615(key: String) -> Dictionary:
	var entries: Array = ability_definitions.get("abilities", [])



	if ability_index.size() != entries.size():
		ability_index.clear()
		for entry in entries:
			ability_index[entry.get("key", "")] = entry

	if not key in ability_index:
		return {
			"name": tr("UNKNOWN_ABILITY"), 
			"type": "PASSIVE", 
			"branch": "HEALTH_STAMINA", 
			"tier": 1, 
			"cost": 1, 
			"maxRank": 5
		}

	return ability_index[key]


func _o8053ff6d(key: String) -> Dictionary:

	if not key in resource_definitions:
		return {
			"name": tr("UNKNOWN_RESOURCE"), 
		}

	return resource_definitions[key]


func _oc3c1aff9(key: String) -> Dictionary:

	if not key in quest_definitions:
		return {}

	return quest_definitions[key]


func _o8076586a(key: String) -> Dictionary:

	if not key in achievement_definitions:
		return {}

	return achievement_definitions[key]




func _oac986dad(key: String) -> Dictionary:
	var entries: Array = divinity_definitions.get("divinities", [])

	if divinity_index.size() != entries.size():
		divinity_index.clear()
		for entry in entries:
			divinity_index[entry.get("key", "")] = entry


	if not key in divinity_index:
		return {
			"name": tr("UNKNOWN_EFFECT"), 
			"level": 1
		}

	return divinity_index[key]



func _o44931f8d(key: String) -> Dictionary:
	var entries: Array = spells_definitions.get("spells", [])

	if spell_index.size() != entries.size():
		spell_index.clear()
		for entry in entries:
			spell_index[entry.get("key", "")] = entry


	if not key in spell_index:
		return {
			"name": tr("UNKNOWN_SPELL"), 
			"level": 1
		}

	return spell_index[key]


func _o3fc11ae8(key: String) -> Dictionary:

	if not key in effect_entity_definitions:
		return {}

	return effect_entity_definitions[key]



func _o0f328104() -> Array:
	if not _o2aabec13.is_empty():
		return _o2aabec13


	for key in piece_definitions:
		var definition: Dictionary = piece_definitions[key].duplicate()
		definition["key"] = key
		_o2aabec13.append(definition)


	_o2aabec13.sort_custom( func(a, b): return a.get("level", 1) < b.get("level", 1))

	return _o2aabec13



func _o105e7ec9() -> Array:
	if not _o736d3dce.is_empty():
		return _o736d3dce


	for key in _o78099ae8:
		var definition: Dictionary = _o78099ae8[key].duplicate()
		definition["key"] = key
		_o736d3dce.append(definition)


	_o736d3dce.sort_custom( func(a, b): return a.get("level", 1) < b.get("level", 1))

	return _o736d3dce


func _oc4d05beb(key: String) -> Dictionary:

	if not key in _o78099ae8:
		return {
			"name": tr("UNKNOWN_DECORATION"), 
			"width": 1, 
			"height": 1, 
			"collision": true
		}

	return _o78099ae8[key]


func _o1f4d4201(key: String) -> Dictionary:

	if not key in piece_definitions:
		return {
			"name": tr("UNKNOWN_PIECE"), 
			"type": "ground"
		}

	return piece_definitions[key]





func get_piece_name(key: String) -> String:
	return _o4b10aad1(_oed32106f + key, str(_o1f4d4201(key).get("name", key)))





func _o2d088361(key: String) -> String:
	return _o4b10aad1(_ofecd35ff + key, str(_oc4d05beb(key).get("name", key)))





func _oea557eab(kit_material: String) -> String:
	return _o4b10aad1(_o2a6afe64 + kit_material, kit_material.capitalize())




func _o0bd4b974(key: String) -> String:
	return get_piece_name(key) if piece_definitions.has(key) else _o2d088361(key)





func _o4b10aad1(translation_key: String, data_name: String) -> String:
	var translated: String = tr(translation_key)

	return data_name if translated == translation_key else translated


func _o59605080() -> Dictionary:
	return {
		crush = 0, 
		slash = 0, 
		stab = 0, 
		archery = 0, 
		magic = 0
	}


func _o1851f924() -> Dictionary:
	return {
		accuracy = 0, 
		strength = 0, 
		archery = 0, 
		magic = 0
	}



func _oaaa10845(stats: Dictionary) -> bool:
	for key in stats:
		if int(stats[key]) != 0:
			return true

	return false



func _oa8669682(attack_stats: Dictionary, defense_stats: Dictionary, bonuses: Dictionary) -> bool:
	return _oaaa10845(attack_stats) or _oaaa10845(defense_stats) or _oaaa10845(bonuses)


func _o4da7c365() -> Dictionary:
	return {
		skill = -1, 
		level = 1, 
		second_skill = -1, 
		second_level = 1
	}


func _ofd3ba9ad(menu_action: String) -> Opcodes.ContainerOpcode:
	match menu_action:
		"drop_one":
			return Opcodes.ContainerOpcode.Remove

		_:
			return Opcodes.ContainerOpcode.Select




func _o0ec8d398(title: String, stats: Dictionary, compare_stats: Dictionary = {}) -> String:

	for stat in stats:
		stats[stat] = int(stats[stat])

	for stat in compare_stats:
		compare_stats[stat] = int(compare_stats[stat])

	var crush: String = str(stats.crush)
	var slash: String = str(stats.slash)
	var stab: String = str(stats.stab)
	var archery: String = str(stats.archery)
	var magic: String = str(stats.magic)




	if compare_stats != {}:

		if stats.crush != compare_stats.crush:
			var crush_difference = stats.crush - compare_stats.crush
			var crush_text: String = "+" + str(crush_difference) if crush_difference > 0 else str(crush_difference)

			crush = "[color=" + ("#FF0000" if stats.crush < compare_stats.crush else "#00FF00") + "]" + crush + " (" + crush_text + ")[/color]"
		else:
			crush = "[color=#FFFF00]" + crush + "[/color]"

		if stats.slash != compare_stats.slash:
			var slash_difference = stats.slash - compare_stats.slash
			var slash_text: String = "+" + str(slash_difference) if slash_difference > 0 else str(slash_difference)

			slash = "[color=" + ("#FF0000" if stats.slash < compare_stats.slash else "#00FF00") + "]" + slash + " (" + slash_text + ")[/color]"
		else:
			slash = "[color=#FFFF00]" + slash + "[/color]"

		if stats.stab != compare_stats.stab:
			var stab_difference = stats.stab - compare_stats.stab
			var stab_text: String = "+" + str(stab_difference) if stab_difference > 0 else str(stab_difference)

			stab = "[color=" + ("#FF0000" if stats.stab < compare_stats.stab else "#00FF00") + "]" + stab + " (" + stab_text + ")[/color]"
		else:
			stab = "[color=#FFFF00]" + stab + "[/color]"

		if stats.archery != compare_stats.archery:
			var archery_difference = stats.archery - compare_stats.archery
			var archery_text: String = "+" + str(archery_difference) if archery_difference > 0 else str(archery_difference)

			archery = "[color=" + ("#FF0000" if stats.archery < compare_stats.archery else "#00FF00") + "]" + archery + " (" + archery_text + ")[/color]"
		else:
			archery = "[color=#FFFF00]" + archery + "[/color]"

		if stats.magic != compare_stats.magic:
			var magic_difference = stats.magic - compare_stats.magic
			var magic_text: String = "+" + str(magic_difference) if magic_difference > 0 else str(magic_difference)

			magic = "[color=" + ("#FF0000" if stats.magic < compare_stats.magic else "#00FF00") + "]" + magic + " (" + magic_text + ")[/color]"
		else:
			magic = "[color=#FFFF00]" + magic + "[/color]"

	return "[u]" + title + "[/u]\n" + tr("CRUSH") + ": " + str(crush) + "\n" + tr("SLASH") + ": " + str(slash) + "\n" + tr("STAB") + ": " + str(stab) + "\n" + tr("ARCHERY") + ": " + str(archery) + "\n" + tr("MAGIC") + ": " + str(magic)


func _o51bbdcf8(bonuses: Dictionary, compare_bonuses: Dictionary = {}) -> String:

	for bonus in bonuses:
		bonuses[bonus] = int(bonuses[bonus])

	for bonus in compare_bonuses:
		compare_bonuses[bonus] = int(compare_bonuses[bonus])


	var accuracy: String = str(bonuses.accuracy)
	var strength: String = str(bonuses.strength)
	var archery: String = str(bonuses.archery)
	var magic: String = str(bonuses.magic)




	if compare_bonuses != {}:

		if bonuses.accuracy != compare_bonuses.accuracy:
			var accuracy_difference = bonuses.accuracy - compare_bonuses.accuracy
			var accuracy_text: String = "+" + str(accuracy_difference) if accuracy_difference > 0 else str(accuracy_difference)

			accuracy = "[color=" + ("#FF0000" if bonuses.accuracy < compare_bonuses.accuracy else "#00FF00") + "]" + accuracy + " (" + accuracy_text + ")[/color]"
		else:
			accuracy = "[color=#FFFF00]" + accuracy + "[/color]"

		if bonuses.strength != compare_bonuses.strength:
			var strength_difference = bonuses.strength - compare_bonuses.strength
			var strength_text: String = "+" + str(strength_difference) if strength_difference > 0 else str(strength_difference)

			strength = "[color=" + ("#FF0000" if bonuses.strength < compare_bonuses.strength else "#00FF00") + "]" + strength + " (" + strength_text + ")[/color]"
		else:
			strength = "[color=#FFFF00]" + strength + "[/color]"

		if bonuses.archery != compare_bonuses.archery:
			var archery_difference = bonuses.archery - compare_bonuses.archery
			var archery_text: String = "+" + str(archery_difference) if archery_difference > 0 else str(archery_difference)

			archery = "[color=" + ("#FF0000" if bonuses.archery < compare_bonuses.archery else "#00FF00") + "]" + archery + " (" + archery_text + ")[/color]"
		else:
			archery = "[color=#FFFF00]" + archery + "[/color]"

		if bonuses.magic != compare_bonuses.magic:
			var magic_difference = bonuses.magic - compare_bonuses.magic
			var magic_text: String = "+" + str(magic_difference) if magic_difference > 0 else str(magic_difference)

			magic = "[color=" + ("#FF0000" if bonuses.magic < compare_bonuses.magic else "#00FF00") + "]" + magic + " (" + magic_text + ")[/color]"
		else:
			magic = "[color=#FFFF00]" + magic + "[/color]"

	return ("[u]" + tr("BONUSES") + "[/u]\n" + 
		tr("STAT_LINE") % [tr("ACCURACY"), accuracy] + "\n" + 
		tr("STAT_LINE") % [tr("STRENGTH_NAME"), strength] + "\n" + 
		tr("STAT_LINE") % [tr("ARCHERY"), archery] + "\n" + 
		tr("STAT_LINE") % [tr("MAGIC"), magic])











func _o2bd740f4(definition: Dictionary, key: String = "") -> String:
	var lines: PackedStringArray = []
	var heal_field: String = _oa6a17d86(definition)
	var arena_heal: int = _o0681bfa9(key) if not key.is_empty() else -1



	if "healAmount" in definition:
		var heal: int = arena_heal if arena_heal >= 0 and heal_field == "healAmount" else int(definition.healAmount)

		lines.append(tr("HEALTH") + ": +" + str(heal))

	if "healPercentage" in definition:
		lines.append(tr("HEALTH") + ": +" + str(int(definition.healPercentage)) + "%")

	if "manaAmount" in definition:
		var mana: int = arena_heal if arena_heal >= 0 and heal_field == "manaAmount" else int(definition.manaAmount)

		lines.append(tr("MANA") + ": +" + str(mana))

	if "staminaAmount" in definition:
		lines.append(tr("STAMINA") + ": +" + str(int(definition.staminaAmount)))

	if "divinityAmount" in definition:
		lines.append(tr("DIVINITY") + ": +" + str(int(definition.divinityAmount)))


	if "attackSpeed" in definition:
		lines.append(tr("ATTACK_SPEED") + ": " + ("%.1f" % (float(definition.attackSpeed) / 1000.0)) + " " + tr("SECONDS_SUFFIX"))



	if "attackRange" in definition and float(definition.attackRange) > _o3ccd8fd9:
		lines.append(tr("ATTACK_RANGE") + ": " + str(int(round(float(definition.attackRange)))))


	if "element" in definition:

		var elements: Array = definition.get("elements", [definition.element])
		var names: PackedStringArray = []

		for entry in elements:
			var element: int = int(entry)


			if element in Modules._oe3905b8a:
				names.append("[color=" + Modules._oeec23d33[element] + "]" + tr(Modules._oe3905b8a[element]) + "[/color]")


		if not names.is_empty():
			lines.append(tr("ELEMENT") + ": " + ", ".join(names))

	if "weight" in definition and float(definition.weight) != 0.0:
		lines.append(tr("TOTAL_WEIGHT") + ": " + ("%.1f" % float(definition.weight)))



	if "movementModifier" in definition:
		var movement_bonus: float = (1.0 - float(definition.movementModifier)) * 100.0

		if abs(movement_bonus) >= 0.5:
			lines.append(tr("MOVEMENT_SPEED") + ": " + _of4ef9c77(movement_bonus))


	if "smithingModifier" in definition:
		lines.append(tr("SMITHING_SUCCESS") + ": " + _of4ef9c77(float(definition.smithingModifier) * 100.0))

	if "twoHanded" in definition and definition.twoHanded:
		lines.append(tr("TWO_HANDED"))

	if "multiHit" in definition and definition.multiHit:
		lines.append(tr("MULTI_HIT"))

	if "degradable" in definition and definition.degradable:
		lines.append(tr("DEGRADES"))


	for flag in _o6a5e49f9:
		if flag in definition and definition[flag]:
			lines.append(tr(_o6a5e49f9[flag]))

	if lines.is_empty():
		return ""

	return "[u]" + tr("PROPERTIES") + "[/u]\n" + "\n".join(lines)


func _of4ef9c77(value: float) -> String:
	return ("+" if value > 0 else "") + str(int(round(value))) + "%"


func _o92236bf4(id: int) -> String:
	return EnchantData._o85a26e9e(id).to_upper()


func _o64794afe(id: int) -> String:
	return EnchantData.get_display_name(id)


func _o4c60e245(id: int, level: int) -> String:
	return EnchantData.get_label(id, level)






func _o43913d66(enchantments: Dictionary, key: String = "") -> String:
	var lines: Array[String] = EnchantData._ofc7649b2(enchantments, key)


	if lines.is_empty():
		return ""

	return "[u]" + tr("ENCHANTMENTS") + "[/u]\n" + "\n".join(lines) + "\n"


func _o175d55c9(set_keys: Array) -> String:
	if set_keys.is_empty():
		return ""

	var text: String = "[u]" + tr("SET_BONUS") + "[/u]"


	for set_key in set_keys:
		text += "\n" + _o7ac35a1f(set_key).get("name", set_key)

	return text











func _oeb14d728(key: String) -> String:
	var definition: Dictionary = _o18db31c8(key)

	if not definition.get("untradeable", false):
		return ""

	return "[color=" + _o2234c406 + "]" + tr("UNTRADEABLE") + "[/color]"


func _odbc28513(type: String, stats: Dictionary) -> String:
	var text = "\n\n" + tr("ATTACK_STATS" if type == "attack" else "DEFENSE_STATS") + ":\n"


	for stat_name in stats.keys():
		text += tr(String(stat_name).to_upper()) + ":" + " " + str(int(stats[stat_name])) + "\n"

	return text


func _od84ecb1f(bonuses: Dictionary) -> String:
	var text = "\n\n" + tr("BONUSES") + ":\n"

	for bonus_name in bonuses.keys():
		text += tr(String(bonus_name).to_upper()) + ":" + " " + str(int(bonuses[bonus_name])) + "\n"

	return text






func _o9d91f2ae(enchantments: Dictionary, key: String = "") -> String:
	var lines: Array[String] = EnchantData._ofc7649b2(enchantments, key)


	if lines.is_empty():
		return ""

	return "\n\n" + tr("ENCHANTMENTS") + ":\n" + "\n".join(lines) + "\n"






func _oa37df30c(type: int) -> bool:
	return type in _o50d82569.values()





func _o67e8aa85(key: String) -> int:
	return int(_o18db31c8(key).get("toolbelt", -1))



func _o143660f5(type: Modules.Equipment) -> String:
	match type:
		Modules.Equipment.Helmet, Modules.Equipment.HelmetSkin:
			return "helmet"

		Modules.Equipment.Chestplate:
			return "chestplate"

		Modules.Equipment.Legplates:
			return "legplates"

		Modules.Equipment.Weapon, Modules.Equipment.WeaponSkin:
			return "weapon"

		Modules.Equipment.Skin:
			return "skin"

		Modules.Equipment.Shield, Modules.Equipment.ShieldSkin:
			return "shield"

		Modules.Equipment.Cape, Modules.Equipment.CapeSkin:
			return "cape"

		Modules.Equipment.Mount:
			return "mounts"

		Modules.Equipment.Boots:
			return "boots"

		_:
			return ""


func _oef90e7e2(type: Modules.Skills) -> String:
	match type:
		Modules.Skills.Cooking:
			return tr("CRAFTING_ACTION_COOK")

		Modules.Skills.Fletching:
			return tr("CRAFTING_ACTION_FLETCH")

		Modules.Skills.Alchemy:
			return tr("CRAFTING_ACTION_BREW")

		Modules.Skills.Smithing:
			return tr("CRAFTING_ACTION_SMITH")

		Modules.Skills.Smelting:
			return tr("CRAFTING_ACTION_SMELT")

		Modules.Skills.Mining:
			return tr("CRAFTING_ACTION_DIG")

		Modules.Skills.Milling:
			return tr("CRAFTING_ACTION_MILL")

		_:
			return tr("CRAFTING_ACTION_CRAFT")








func _oc5cdc485(type: Modules.Skills, key: String = "") -> String:
	match type:
		Modules.Skills.Cooking:
			return tr("CRAFTING_GERUND_COOK")

		Modules.Skills.Fletching:
			return tr("CRAFTING_GERUND_FLETCH")

		Modules.Skills.Alchemy:
			return tr("CRAFTING_GERUND_BREW")

		Modules.Skills.Smithing:
			return tr("CRAFTING_GERUND_SMITH")

		Modules.Skills.Smelting:
			return tr("CRAFTING_GERUND_SMELT")

		Modules.Skills.Mining:

			return tr("CRAFTING_GERUND_DIG_WORMS") if key.begins_with("worm") else tr("CRAFTING_GERUND_DIG")

		Modules.Skills.Milling:
			return tr("CRAFTING_GERUND_MILL")

		_:
			return tr("CRAFTING_GERUND_CRAFT")


func _o6ba3064c(rgba: String, invert: bool = false) -> Color:

	if not "rgba" in rgba:
		return Color(rgba)

	var chunks: PackedStringArray = rgba.replace("rgba(", "").replace(")", "").split(",")

	var color = Color(float(chunks[0]) / 255, float(chunks[1]) / 255, float(chunks[2]) / 255, float(chunks[3]))

	return color.inverted() if invert else color


func get_tooltip(style: Modules.AttackStyle) -> String:
	match style:
		Modules.AttackStyle.Stab:
			return tr("ATTACK_STYLE_STAB")

		Modules.AttackStyle.Slash:
			return tr("ATTACK_STYLE_SLASH")

		Modules.AttackStyle.Defensive:
			return tr("ATTACK_STYLE_DEFENSIVE")

		Modules.AttackStyle.Crush:
			return tr("ATTACK_STYLE_CRUSH")

		Modules.AttackStyle.Shared:
			return tr("ATTACK_STYLE_SHARED")

		Modules.AttackStyle.Hack:
			return tr("ATTACK_STYLE_HACK")

		Modules.AttackStyle.Chop:
			return tr("ATTACK_STYLE_CHOP")

		Modules.AttackStyle.Accurate:
			return tr("ATTACK_STYLE_ACCURATE")

		Modules.AttackStyle.Fast:
			return tr("ATTACK_STYLE_FAST")

		Modules.AttackStyle.Focused:
			return tr("ATTACK_STYLE_FOCUSED")

		Modules.AttackStyle.LongRange:
			return tr("ATTACK_STYLE_LONG_RANGE")

		_:
			return tr("ATTACK_STYLE_UNKNOWN")



func _oa1d66526(effect: Modules.Effects) -> Texture2D:
	var effect_key: String = _o4fe01d02.get(effect, Modules.Effects.keys()[effect].to_lower())


	return Resources._oa1d66526(effect_key)



func _o7a69e673(progress: float) -> Modules.DiurnalCycles:
	if progress < 0.2:
		return Modules.DiurnalCycles.Night
	elif progress < 0.3:
		return Modules.DiurnalCycles.Dawn
	elif progress < 0.9:
		return Modules.DiurnalCycles.Day
	else:
		return Modules.DiurnalCycles.Dusk


func _odd8e7250(index: int = Modules.GameSettings.gui_scale) -> float:
	var zoom_scaling = 1.0

	if index == 0:
		zoom_scaling = 1.0
	elif index == 1:
		zoom_scaling = 0.85
	elif index == 2:
		zoom_scaling = 0.7
	elif index == 3:
		zoom_scaling = 1.2


	var min_scale = _o1315b135()
	return max(zoom_scaling, min_scale)












func _o050e86da(control: Control, drawn_x: float) -> float:
	return control.size.x - drawn_x if control.is_layout_rtl() else drawn_x









func _oc98a2063(control: Control) -> float:
	if not control.is_layout_rtl():
		return control.position.x

	return control.get_parent_area_size().x - control.position.x - control.size.x



func _o1315b135() -> float:
	var window_size: Vector2 = DisplayServer.window_get_size()
	var screen_dpi: int = DisplayServer.screen_get_dpi()


	var base_width: float = 800.0
	var base_height: float = 450.0


	var scale_x: float = window_size.x / base_width
	var scale_y: float = window_size.y / base_height
	var viewport_scale: float = min(scale_x, scale_y)


	var aspect_ratio: float = window_size.x / window_size.y
	var base_aspect: float = base_width / base_height


	var min_scale: float = 0.5


	if Modules._o8fc0f70e:



		var dpi_factor: float = screen_dpi / 160.0


		var aspect_compensation: float = 1.0
		if aspect_ratio > 2.0:

			aspect_compensation = aspect_ratio / 2.0
		elif aspect_ratio > base_aspect:

			aspect_compensation = lerp(1.0, aspect_ratio / base_aspect, 0.5)



		min_scale = clamp(0.7 * dpi_factor * aspect_compensation / viewport_scale, 0.8, 1.5)
	else:

		if viewport_scale > 2.5:
			min_scale = 0.6
		elif viewport_scale > 2.0:
			min_scale = 0.5

	return min_scale



func _o72b77a37() -> Array[float]:
	var min_scale = _o1315b135()
	var options: Array[float] = []


	var standard_options: Array[float] = [0.6, 0.8, 1.0, 1.2]
	for option in standard_options:
		if option >= min_scale:
			options.append(option)


	if options.size() == 0:
		options.append(min_scale)

	return options






func get_font_size(index: int = Modules.GameSettings.font_size) -> int:

	if index < 0 or index >= TextConstants._o4b7562a7.size():
		index = TextConstants._o07e6816d

	return TextConstants._o4b7562a7[index]






func _o60f989dd(role: StringName, index: int = Modules.GameSettings.font_size) -> int:
	var scaled: int = roundi(TextConstants._o20a7bd03[role] * get_font_size(index) / float(TextConstants._o65cfb0b5))

	return mini(scaled, TextConstants._o10b8265e.get(role, scaled))





func apply_font_size(index: int = Modules.GameSettings.font_size) -> void :
	var sizes: Theme = Theme.new()
	var size: int = get_font_size(index)

	for role in TextConstants._o20a7bd03:
		for size_name in TextConstants._o54b7f7c8:
			sizes.set_font_size(size_name, role, _o60f989dd(role, index))

	for type in TextConstants._o747166b4:
		sizes.set_font_size(&"font_size", type, _o60f989dd(TextConstants._o747166b4[type], index))



	if Modules.GameSettings.locale == "hi":
		size -= TextConstants._of503f22d

	sizes.default_font_size = size

	Modules._o5d4807f9.merge_with(sizes)





func _o59a5c109(root: Node) -> void :
	for node in root.find_children("*", "", true, false):


		if node is OptionButton or node is MenuButton:
			node.get_popup().canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
		elif node is Window:
			node.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST












func _o1690df70(root: Node) -> void :
	for node in root.find_children("*", "TextureButton", true, false):
		var button: TextureButton = node as TextureButton

		if button.texture_focused != null or button.texture_hover == null:
			continue

		button.texture_focused = button.texture_hover


func _o71fb74ae(key: String) -> Modules.Effects:
	match key:
		"accuracyboost":
			return Modules.Effects.AccuracyBoost

		"strengthboost":
			return Modules.Effects.StrengthBoost

		"defenseboost":
			return Modules.Effects.DefenseBoost

		"archeryboost":
			return Modules.Effects.ArcheryBoost

		"magicboost":
			return Modules.Effects.MagicBoost

		"accuracysuperboost":
			return Modules.Effects.AccuracySuperBoost

		"strengthsuperboost":
			return Modules.Effects.StrengthSuperBoost

		"defensesuperboost":
			return Modules.Effects.DefenseSuperBoost

		"archerysuperboost":
			return Modules.Effects.ArcherySuperBoost

		"magicsuperboost":
			return Modules.Effects.MagicSuperBoost

		"protectfrommelee":
			return Modules.Effects.ProtectFromMelee

		"protectfromarchery":
			return Modules.Effects.ProtectFromArchery

		"protectfrommagic":
			return Modules.Effects.ProtectFromMagic

		"boostregeneration":
			return Modules.Effects.BoostRegeneration

		"deathsgrace":
			return Modules.Effects.DeathsGrace

		"superboostregeneration":
			return Modules.Effects.SuperBoostRegeneration

		"warriorsblessing":
			return Modules.Effects.WarriorsBlessing

		"rangersblessing":
			return Modules.Effects.RangersBlessing

		"sorcerersblessing":
			return Modules.Effects.SorcerersBlessing

		_:
			return Modules.Effects.AccuracyBoost


func _oad8b247f(base64: String) -> Texture2D:
	var image: Image = Image.new()

	image.load_png_from_buffer(Marshalls.base64_to_raw(base64.strip_edges()))

	return ImageTexture.create_from_image(image)


func _oe7274a75(type: Modules.Equipment, key: String) -> Texture2D:
	var simplified_path: String = "player/" + Utils._o143660f5(type) + "/" + key + ".png"


	if simplified_path in Resources.SpriteOverrides:
		return Resources.SpriteOverrides[simplified_path]


	if not ResourceLoader.exists("res://images/sprites/" + simplified_path):
		return null


	return load("res://images/sprites/" + simplified_path)





func _o1108a66f(source: String) -> String:
	if not source.begins_with("["):
		return ""

	var join: int = source.find(_o9d7ec1ef)


	if join < 0:
		return source

	return source.substr(0, join + 1)



func _oc9739bcf(source: String) -> String:
	var label: String = _o1108a66f(source)


	var start: int = label.length() + 1 if not label.is_empty() else 0

	return source.substr(start) if start < source.length() else ""






func _o46a4f0d4(source: String) -> String:
	var label: String = _o1108a66f(source)
	var source_name: String = _oc9739bcf(source)


	if source_name.is_empty() and label.contains("] "):
		source_name = label.substr(label.find("] ") + 2)

	return source_name if not source_name.is_empty() else source







func _o84a7d8a2(message: String) -> bool:

	var head: String = message.split(";")[0]
	var separator: int = head.find(":")

	if separator <= 0 or separator + 1 >= head.length():
		return false

	var space: String = head.substr(0, separator)


	if space != space.to_lower() or space.contains(" "):
		return false

	var first: String = head.substr(separator + 1, 1)


	return first == first.to_upper() and first != first.to_lower()




func _o21becd7d(message: String) -> String:

	if not message.contains(":"):
		return message



	if not message.contains(";"):
		return tr(message)



	var blocks: PackedStringArray = message.split(";")
	var data: Dictionary = {}


	for index in range(1, blocks.size()):



		var parameter_info: PackedStringArray = blocks[index].split("=", true, 1)


		if parameter_info.size() != 2:
			continue


		var key: String = parameter_info[0]
		var value: String = parameter_info[1]


		if value.contains(":"):
			value = _o21becd7d(value)


		data[key] = value


	return tr(blocks[0]).format(data, "{{_}}").replace("$", "")






func _o56132f10(message: String) -> Dictionary:
	var params: Dictionary = {}
	var parts: PackedStringArray = message.split(";")

	for i in range(1, parts.size()):


		var kv: PackedStringArray = parts[i].split("=", true, 1)

		if kv.size() == 2:
			params[kv[0]] = kv[1]

	return params






func _o0681bfa9(key: String) -> int:
	var share: float = StateHub.colosseum._o94f11a75(key)

	if share < 0.0:
		return -1

	var definition: Dictionary = _o18db31c8(key)
	var pool: int = StateHub.player.max_mana if _oa6a17d86(definition) == "manaAmount" else StateHub.player.max_health

	return int(floor(pool * share))





func _oa6a17d86(definition: Dictionary) -> String:
	return "manaAmount" if "manaAmount" in definition else "healAmount"






func _odcfe439f(key: String, description: String) -> String:
	var arena_heal: int = _o0681bfa9(key)

	if arena_heal < 0:
		return description

	var field: String = _oa6a17d86(_o18db31c8(key))
	var blocks: PackedStringArray = description.split(";")

	for index in range(1, blocks.size()):
		if blocks[index].begins_with(field + "="):
			blocks[index] = field + "=" + str(arena_heal)

	return ";".join(blocks)


func parse_file(items_file: String) -> Dictionary:

	if not FileAccess.file_exists(items_file):
		return {}


	var file = FileAccess.open(items_file, FileAccess.READ)


	var json_text = file.get_as_text()

	file.close()


	var json = JSON.new()
	var json_result = json.parse(json_text)


	if json_result != OK:
		return {}


	return json.get_data()




func _o17a407cb(text: String) -> String:
	return text.replace("[", "[lb]")






func _o1788ee7d(ratio: float) -> Color:
	var progress: float = clampf(ratio, 0.0, 1.0)

	if progress < 0.5:
		return _oec99195d.lerp(_o76d76d6d, progress / 0.5)

	return _o76d76d6d.lerp(_of0a0910f, (progress - 0.5) / 0.5)



func _oc3bfad7f(colour: String) -> bool:
	if colour.is_empty() or colour.length() > 24:
		return false

	for index in colour.length():
		var character: String = colour[index]

		if not (character.is_valid_identifier() or character == "#" or character.is_valid_int()):
			return false

	return true


func _o67e8cf1d(message: String) -> String:
	suffixes = []
	var formatted_message: String = _oe92247e6(message, "@")


	for type in suffixes:
		formatted_message = formatted_message + "[/" + type + "]"

	return formatted_message


func _oe92247e6(message: String, delimiter: String = "@") -> String:
	var formatted: String = ""
	var cursor: int = 0


	while cursor < message.length():
		var opening: int = message.find(delimiter, cursor)


		if opening == -1:
			break

		var closing: int = message.find(delimiter, opening + delimiter.length())


		if closing == -1:
			break

		var token_start: int = opening + delimiter.length()
		var token: String = message.substr(token_start, closing - token_start)


		var converted: String = _o84847983(token) if _obc3e558e(token) else ""

		formatted += message.substr(cursor, opening - cursor)


		if converted != "":
			formatted += converted
			cursor = closing + delimiter.length()
			continue


		formatted += message.substr(opening, closing - opening)
		cursor = closing

	return formatted + message.substr(cursor)







func _obc3e558e(token: String) -> bool:
	token = token.trim_prefix(_o45925730)

	if token.is_empty():
		return false

	for character in token:
		if not _o046ceb00.contains(character):

			return not token.strip_edges().is_empty() and _o2d1eb7ae(token) != ""

	return true






func _o84847983(token: String) -> String:
	var suffix: String = ""
	var converted: String = ""


	if token.begins_with(_o45925730):
		var prefixed_key: String = _o2d1eb7ae(token.trim_prefix(_o45925730))

		return "[img]res://images/sprites/items/" + prefixed_key + ".png[/img]" if prefixed_key != "" else ""

	match token:
		"orange":
			suffix = "color"
			converted = "[color=orange]"

		"wave", "shake", "tornado", "rainbow", "pulse":
			suffix = token
			converted = "[" + token + "]"

		"big":
			suffix = "font_size"
			converted = "[font_size=32]"

		"gfkiss", "goblingf", "goblingfkiss":
			converted = "[img]res://resources/emojis/goblingfkiss.tres[/img]"

		"queenkiss", "queenskiss":
			converted = "[img]res://resources/emojis/queenkiss.tres[/img]"

		"heart":
			converted = "[img]res://images/interface/emojis/heart.png[/img]"

		"heart_animated":
			converted = "[img]res://resources/emojis/heart.tres[/img]"

		"cheese", "mrcheese":
			converted = "[img]res://resources/emojis/cheese.tres[/img]"

		"cheese_angry", "angry_cheese", "mrcheese_angry", "angry_mrcheese":
			converted = "[img]res://resources/emojis/cheese_angry.tres[/img]"

		"cheese_holy", "holy_cheese", "mrcheese_holy", "holy_mrcheese", "holy_cheesus":
			converted = "[img]res://resources/emojis/cheese_holy.tres[/img]"

		"cheese_sus", "sus_cheese", "suspicious_cheese", "mrcheese_sus", "mrcheese_suspicious", "cheese_suspicious", "suspicious_cheese":
			converted = "[img]res://resources/emojis/cheese_sus.tres[/img]"

		"thumbsup":
			converted = "[img]res://resources/emojis/thumbs_up.tres[/img]"

		"smile_male", "laugh_male", "think_male", "thumbs_up_male":
			converted = "[img]res://images/interface/emojis/" + token + ".png[/img]"

		"smile_female", "laugh_female", "think_female", "thumbs_up_female":
			converted = "[img]res://images/interface/emojis/" + token + ".png[/img]"

		"rat", "mouse", "anubis":
			converted = "[img]res://resources/emojis/rat.tres[/img]"

		"gingerbread", "gingy":
			converted = "[img]res://resources/emojis/gingerbread.tres[/img]"

		_:
			var item_key: String = _o2d1eb7ae(token)


			if item_key != "":
				converted = "[img]res://images/sprites/items/" + item_key + ".png[/img]"


			elif Color.from_string(token, _o2a2b26ca) != _o2a2b26ca:
				suffix = "color"
				converted = "[color=" + token + "]"


	if suffix != "":
		suffixes.push_front(suffix)

	return converted




func _o98fb07fd(text: String, line_max: int = 6) -> String:

	if line_max == -1:
		return text

	var lines: PackedStringArray = []
	var current_line: PackedStringArray = []
	var words_per_line: int = 0


	for word in text.split(" "):

		if _odcc3db71(word):
			current_line.append(word)
			continue


		if word.contains("\n"):
			current_line.append(word)
			words_per_line = 1
			continue

		if words_per_line >= line_max:
			lines.append(" ".join(current_line))
			current_line = PackedStringArray()
			words_per_line = 0

		words_per_line += 1

		current_line.append(word)

	lines.append(" ".join(current_line))


	return "\n".join(lines)



func _odcc3db71(word: String) -> bool:
	return word.length() > 1 and word.begins_with("[") and word.ends_with("]")


func _o8a5fe642(username: String) -> String:
	var chunks = username.split(" ")

	for index in range(chunks.size()):
		if chunks[index] != "":
			chunks[index][0] = chunks[index][0].to_upper()

	return " ".join(chunks)




func _o666acd72(grams: int) -> String:
	if grams < _o86bfd4dd:
		return tr("F_RECORDS_GRAMS") % _obad342f3(grams)

	return tr("F_RECORDS_KILOGRAMS") % ("%.1f" % (grams / _o86bfd4dd))








func _o81c2a15e(stat: String, value: int) -> String:
	match _o83830bc0.get(stat, "count"):

		"seconds":

			if value < SECONDS_PER_HOUR:
				return _o1bd2bf0b(value)

			return _o5e0dd7bd(value)


		"duration":
			return _oae91a6b2(value)


		"days":
			return _o64782c6d(value)


		"grams":
			return _o5b9293c6(value)


		"dollars":
			return tr("PROFILE_UNIT_DOLLARS") % _obad342f3(value)


		"percent":
			return tr("PROFILE_UNIT_PERCENT") % _obad342f3(value)


		"edits":
			return _o4f19b988(value, "PROFILE_UNIT_EDIT", "PROFILE_UNIT_EDITS")


		"skills":
			return _o4f19b988(value, "PROFILE_UNIT_SKILL", "PROFILE_UNIT_SKILLS")


	return _obad342f3(value)




func _o1bd2bf0b(seconds: int) -> String:
	var minutes: float = seconds / float(SECONDS_PER_MINUTE)

	return _o4f19b988(minutes, "PROFILE_UNIT_MINUTE", "PROFILE_UNIT_MINUTES")




func _o5e0dd7bd(seconds: int) -> String:
	return _o4f19b988(seconds / float(SECONDS_PER_HOUR), "PROFILE_UNIT_HOUR", "PROFILE_UNIT_HOURS")





func _oae91a6b2(seconds: int) -> String:
	var unit: Dictionary = _oa065af8a(seconds)

	return _o4f19b988(seconds / float(unit.seconds), unit.one, unit.many)






func _oa065af8a(seconds: int) -> Dictionary:
	for unit in _o06dcc7fa:

		if seconds >= unit.seconds and seconds % unit.seconds == 0:
			return unit

	for unit in _o06dcc7fa:

		if seconds >= unit.seconds:
			return unit


	return _o06dcc7fa.back()




func _o64782c6d(days: int) -> String:

	if days >= _o417e583b and days % _o417e583b == 0:
		return _o4f19b988(days / float(_o417e583b), "PROFILE_UNIT_YEAR", "PROFILE_UNIT_YEARS")


	if days >= _o882abe80 and days % _o882abe80 == 0:
		return _o4f19b988(days / float(_o882abe80), "PROFILE_UNIT_MONTH", "PROFILE_UNIT_MONTHS")

	return _o4f19b988(days, "PROFILE_UNIT_DAY", "PROFILE_UNIT_DAYS")




func _o5b9293c6(grams: int) -> String:

	if grams >= _o129566c9:
		return tr("PROFILE_UNIT_TONNES") % _o332cbbcd(grams / _o129566c9)


	if grams >= _o86bfd4dd:
		return tr("F_RECORDS_KILOGRAMS") % _o332cbbcd(grams / _o86bfd4dd)

	return tr("F_RECORDS_GRAMS") % _obad342f3(grams)







func _o4f19b988(amount: float, singular: String, plural: String) -> String:

	if roundi(amount * 10.0) == 10:
		return tr(singular)

	return tr(plural) % _o332cbbcd(amount)





func _o332cbbcd(value: float) -> String:
	var tenths: int = roundi(value * 10.0)


	if tenths % 10 == 0:
		return _obad342f3(floori(tenths / 10.0))

	return "%.1f" % (tenths / 10.0)





func _ob0ec7944(number: int) -> String:

	if number < 1:
		return str(number)

	var numeral: String = ""
	var remaining: int = number

	for index in _o2ba66ebf.size():
		while remaining >= _o2ba66ebf[index]:
			numeral += _o56fe094a[index]
			remaining -= _o2ba66ebf[index]

	return numeral




func _ob84176ae(epoch_ms: int) -> String:
	if epoch_ms <= 0:
		return "-"

	var stamp: Dictionary = Time.get_datetime_dict_from_unix_time(int(epoch_ms / 1000.0))

	return "%04d-%02d-%02d" % [stamp.year, stamp.month, stamp.day]










func _o57b55461(trophy: Dictionary) -> String:
	if trophy.is_empty():
		return ""

	var lines: Array[String] = [
		tr("TROPHY_WEIGHT") % _o666acd72(int(trophy.get("weight", 0))), 
		tr("TROPHY_CAUGHT_BY") % _o8a5fe642(String(trophy.get("catcher", ""))), 
		tr("TROPHY_CAUGHT_ON") % _ob84176ae(int(trophy.get("caught_at", 0)))
	]


	var variant: String = String(trophy.get("variant", ""))

	if not variant.is_empty():
		lines.append(tr("TROPHY_VARIANT") % variant.capitalize())

	return "[color=" + _o0b74c7f5 + "]" + "\n".join(lines) + "[/color]"






func _o97c085d9(stamp: Dictionary) -> String:
	if stamp.is_empty():
		return ""

	return tr("GIFT_EXCHANGE_GIFT_LINE").replace("{{name}}", str(stamp.get("from", ""))).replace("{{year}}", str(stamp.get("year", "")))









func _oa84e9c36(stamp: Dictionary) -> String:
	var lines: PackedStringArray = []

	for perk in stamp.get("perks", []):
		lines.append(tr("PETS_STAMP_COMES_WITH") % _o63c90fc9(str(perk)))

	var built_in: String = str(stamp.get("built_in", ""))


	if not built_in.is_empty():
		lines.append(tr("PETS_STAMP_BUILT_IN") % _o63c90fc9(built_in))

	return "\n".join(lines)












func _oc8562a19(key: String, charges: int) -> String:
	var definition: Dictionary = _o18db31c8(key)

	if "hook" not in definition or String(definition.hook.get("bait", "")).is_empty():
		return ""

	var bait: Dictionary = _o18db31c8(String(definition.hook.bait))
	var line: String = tr("HOOK_BAIT_LEFT") % [charges, bait.get("name", definition.hook.bait)]

	return "[color=" + _o0b74c7f5 + "]" + line + "[/color]"



func _oc51bb254(value: String) -> bool:
	return value.length() == 36 and value.count("-") == 4




func _oa722637c(display_name: String, username: String) -> String:
	if display_name != "":
		return _o8a5fe642(display_name)

	if _oc51bb254(username):
		return tr("UNNAMED_CHARACTER")

	return _o8a5fe642(username)





func _o359220a7(display_name: String, past_names: Array, username: String) -> String:
	if display_name != "":
		return display_name

	if past_names.size() > 0:
		return _o8a5fe642(past_names[0])

	if _oc51bb254(username):
		return tr("DELETED_PLAYER")

	return _o8a5fe642(username)


func _odaa9ab7d(number: int) -> String:
	var num_str: String = str(abs(number))
	var result: String = ""
	var count: int = 0

	for i in range(num_str.length() - 1, -1, -1):
		result = num_str[i] + result
		count += 1
		if count % 3 == 0 and i != 0:
			result = "," + result

	if number < 0:
		result = "-" + result

	return result



func _o0ebc417a(username: String, max_length: int = 16) -> String:
	return username if username.length() <= max_length else username.left(max_length - 4) + "..."



func _oab08f67b(server_movement_speed: int, _type = Modules.EntityType.Mob) -> int:
	return ceil(1000 / float(server_movement_speed) * MapParser.tile_size)




func _o7c75ddb5(path: Array) -> Array[Vector2i]:
	var formatted_path: Array[Vector2i] = []

	for point in path:
		formatted_path.append(Vector2i(point[0], point[1]))

	return formatted_path





func _o05da085f(path_data: Dictionary) -> Dictionary:
	var path: Array = path_data.get("path", [])
	var timestamp: int = path_data.get("timestamp", -1)
	var speed_per_tile: int = path_data.get("speed_per_tile", 400)


	var movement_speed_ticks: int = int(ceil(float(speed_per_tile) / _o586802f6))

	if path.is_empty() or timestamp == -1:
		return {"valid": false}


	var server_time_now: int = Time.get_ticks_msec() - Modules._oa0f5cfbb
	var elapsed_ms: int = max(0, server_time_now - timestamp)
	var ticks_remaining: float = float(elapsed_ms) / _o586802f6

	var index: int = 0
	var segment_ticks: int = movement_speed_ticks


	while ticks_remaining >= segment_ticks and index < path.size() - 1:
		ticks_remaining -= segment_ticks
		index += 1


		if index < path.size() - 1:
			var current_tile: Vector2i = path[index]
			var next_tile: Vector2i = path[index + 1]
			var is_diagonal: bool = current_tile.x != next_tile.x and current_tile.y != next_tile.y

			segment_ticks = ceil(movement_speed_ticks * 1.2) if is_diagonal else movement_speed_ticks

	var progress: float = min(ticks_remaining / segment_ticks, 1.0) if segment_ticks > 0 else 0.0

	index = min(index, path.size() - 1)

	var at_destination: bool = index >= path.size() - 1 and progress >= 1.0

	return {
		"valid": true, 
		"index": index, 
		"progress": progress, 
		"at_destination": at_destination, 
		"path": path
	}





func _o2007cefe(seconds: int) -> String:
	if seconds < SECONDS_PER_MINUTE:
		return tr("TIME_SECOND_AGO") if seconds == 1 else tr("TIME_SECONDS_AGO") % str(seconds)

	if seconds < SECONDS_PER_HOUR:
		var minutes: int = int(seconds / float(SECONDS_PER_MINUTE))
		return tr("TIME_MINUTE_AGO") if minutes == 1 else tr("TIME_MINUTES_AGO") % str(minutes)

	if seconds < SECONDS_PER_DAY:
		var hours: int = int(seconds / float(SECONDS_PER_HOUR))
		return tr("TIME_HOUR_AGO") if hours == 1 else tr("TIME_HOURS_AGO") % str(hours)

	if seconds < SECONDS_PER_WEEK:
		var days: int = int(seconds / float(SECONDS_PER_DAY))
		return tr("TIME_DAY_AGO") if days == 1 else tr("TIME_DAYS_AGO") % str(days)

	if seconds < _o390ae862:
		var weeks: int = int(seconds / float(SECONDS_PER_WEEK))
		return tr("TIME_WEEK_AGO") if weeks == 1 else tr("TIME_WEEKS_AGO") % str(weeks)

	if seconds < _o6a4f9d9d:
		var months: int = int(seconds / float(_o390ae862))
		return tr("TIME_MONTH_AGO") if months == 1 else tr("TIME_MONTHS_AGO") % str(months)

	var years: int = int(seconds / float(_o6a4f9d9d))

	return tr("TIME_YEAR_AGO") if years == 1 else tr("TIME_YEARS_AGO") % str(years)



func _o62585026(epoch_ms: int) -> String:
	if epoch_ms <= 0:
		return ""

	var elapsed: int = int((Time.get_unix_time_from_system() * 1000.0 - epoch_ms) / 1000.0)


	return _o2007cefe(max(elapsed, 0))



func _o3b94163b(epoch_ms: int) -> String:
	if epoch_ms <= 0:
		return ""

	var bias_seconds: int = Time.get_time_zone_from_system().bias * 60
	var local: Dictionary = Time.get_datetime_dict_from_unix_time(int(epoch_ms / 1000) + bias_seconds)

	return "%04d-%02d-%02d %02d:%02d" % [local.year, local.month, local.day, local.hour, local.minute]



func _o45cdeadf(value: String) -> int:
	var parts: PackedStringArray = value.strip_edges().split(" ", false)

	if parts.size() != 2:
		return 0

	var date: PackedStringArray = parts[0].split("-", false)
	var clock: PackedStringArray = parts[1].split(":", false)

	if date.size() != 3 or clock.size() != 2:
		return 0

	for chunk in [date[0], date[1], date[2], clock[0], clock[1]]:
		if not chunk.is_valid_int():
			return 0

	var local: Dictionary = {
		"year" = int(date[0]), 
		"month" = int(date[1]), 
		"day" = int(date[2]), 
		"hour" = int(clock[0]), 
		"minute" = int(clock[1]), 
		"second" = 0
	}

	if local.month < 1 or local.month > 12 or local.day < 1 or local.day > 31:
		return 0

	if local.hour > 23 or local.minute > 59:
		return 0

	var bias_seconds: int = Time.get_time_zone_from_system().bias * 60

	return (Time.get_unix_time_from_datetime_dict(local) - bias_seconds) * 1000



func _of3bb28bf(ms: int) -> String:
	var total_seconds: int = int(ms / 1000)
	var days: int = int(total_seconds / 86400)
	var hours: int = int((total_seconds % 86400) / 3600)
	var minutes: int = int((total_seconds % 3600) / 60)
	var seconds: int = total_seconds % 60

	var parts: Array[String] = []


	if days > 0:
		parts.append("%dd" % days)

	if hours > 0:
		parts.append("%dh" % hours)

	if minutes > 0:
		parts.append("%dm" % minutes)

	parts.append("%ds" % seconds)

	return " ".join(parts)






func _o5395c18f(price: int) -> String:
	return _odaa9ab7d(price) if price < 10000000 else _o1d4231fd(price, true)





func _o1d4231fd(count: int, condensed: bool = false) -> String:
	if condensed:

		if count < 1000:
			return str(count)
		elif count < 100000:

			@warning_ignore("integer_division")
			return str(floor(count / 1000)) + "k"
		elif count < 100000000:

			@warning_ignore("integer_division")
			var whole_millions: int = count / 1000000

			if whole_millions < 10:
				@warning_ignore("integer_division")
				var tenths_of_millions: int = count / 100000
				var remainder: int = tenths_of_millions % 10
				if remainder == 0:
					return str(whole_millions) + "m"
				else:
					return str(whole_millions) + "." + str(remainder) + "m"
			else:
				return str(whole_millions) + "m"
		else:

			@warning_ignore("integer_division")
			var tenths_of_billions: int = count / 100000000
			@warning_ignore("integer_division")
			var whole_billions: int = tenths_of_billions / 10
			var remainder: int = tenths_of_billions % 10
			if remainder == 0:
				return str(whole_billions) + "B"
			else:
				return str(whole_billions) + "." + str(remainder) + "B"
	else:

		if count < 100000:
			return str(count)
		elif count < 10000000:
			@warning_ignore("integer_division")
			return str(floor(count / 1000)) + "k"
		else:
			@warning_ignore("integer_division")
			return str(floor(count / 1000000)) + "m"


func _o3d1535ca(experience: int) -> String:
	if experience < 1000:
		return str(experience)
	elif experience < 1000000:
		@warning_ignore("integer_division")
		return str(floor(experience / 1000)) + "k"
	else:
		@warning_ignore("integer_division")
		return str(floor(experience / 1000000)) + "m"



func _ob31cb750(raw_input: String) -> String:

	if raw_input.containsn("m"):
		return str(int(float(raw_input.replace("m", "")) * 1000000))
	elif raw_input.containsn("kk"):
		return str(int(float(raw_input.replace("kk", "")) * 1000000))
	elif raw_input.containsn("k"):
		return str(int(float(raw_input.replace("k", "")) * 1000))

	return raw_input


func _o1e91d186(raw_requirements: Dictionary) -> Dictionary:
	var empty_requirements = Utils._o4da7c365()

	if "skill" in raw_requirements:
		empty_requirements.skill = int(raw_requirements.skill)

	if "level" in raw_requirements:
		empty_requirements.level = int(raw_requirements.level)

	if "secondSkill" in raw_requirements:
		empty_requirements.second_skill = int(raw_requirements.secondSkill)

	if "secondLevel" in raw_requirements:
		empty_requirements.second_level = int(raw_requirements.secondLevel)

	return empty_requirements



func _of03a8fa4(new_text: String, old_text: String) -> bool:
	if new_text.containsn("m") and old_text.containsn("m"):
		return true

	if new_text.containsn("kk") and old_text.containsn("kk"):
		return true

	if new_text.containsn("m") and old_text.containsn("k"):
		return true

	if new_text.containsn("k") and old_text.containsn("m"):
		return true

	return false



func _oba56cef8(parent: Node, overrides: Dictionary = {}) -> CPUParticles2D:
	var particles: CPUParticles2D = CPUParticles2D.new()

	particles.position = overrides.get("position", Vector2.ZERO)
	particles.emitting = true
	particles.one_shot = true
	particles.explosiveness = 1.0
	particles.amount = overrides.get("amount", 6)
	particles.lifetime = overrides.get("lifetime", 0.4)
	particles.direction = overrides.get("direction", Vector2(0, -1))
	particles.spread = overrides.get("spread", 140.0)
	particles.gravity = overrides.get("gravity", Vector2(0, 150))
	particles.initial_velocity_min = overrides.get("velocity_min", 20.0)
	particles.initial_velocity_max = overrides.get("velocity_max", 50.0)
	particles.scale_amount_min = overrides.get("scale_min", 1.0)
	particles.scale_amount_max = overrides.get("scale_max", 2.0)
	particles.color = overrides.get("color", Color(0.9, 0.15, 0.1))
	particles.z_index = overrides.get("z_index", 1)

	parent.add_child(particles)
	parent.get_tree().create_timer(particles.lifetime + 0.1).timeout.connect(particles.queue_free)

	return particles






func _o6b65d908(sprite_data) -> AnimationPlayer:
	var animation_player: AnimationPlayer = AnimationPlayer.new()
	var animation_library: AnimationLibrary = AnimationLibrary.new()


	var horizontal_frames: int = sprite_data.horizontal_frames
	var idle_speed = float(sprite_data.idle_speed if "idle_speed" in sprite_data else 250) / 1000
	var walk_speed = float(sprite_data.walk_speed if "walk_speed" in sprite_data else 220) / 1000
	var attack_speed = float(sprite_data.attack_speed if "attack_speed" in sprite_data else 140) / 1000


	var death_speed = float(sprite_data.death_speed) / 1000 if "death_speed" in sprite_data else idle_speed
	var index = 0


	var reset_animation: Animation = Animation.new()
	var reset_animation_track_index = reset_animation.add_track(Animation.TYPE_VALUE)

	reset_animation.track_set_path(reset_animation_track_index, "Base Sprite:frame")
	reset_animation.track_insert_key(reset_animation_track_index, 0, 0)

	animation_library.add_animation("RESET", reset_animation)


	var animation_list: Dictionary = {}


	for animation_data in sprite_data.animations:
		var animation: Animation = Animation.new()


		var animation_name = animation_data.keys()[0]
		var length = animation_data[animation_name]


		animation_list[animation_name] = {
			length = length, 
			index = index
		}


		if typeof(length) == TYPE_STRING:
			index = animation_list[length].index
			length = animation_list[length].length

		var track_index = animation.add_track(Animation.TYPE_VALUE)
		var speed = idle_speed


		if animation_name.contains("walk"):
			speed = walk_speed
		elif animation_name.contains("attack"):
			speed = attack_speed
		elif animation_name == "death":
			speed = death_speed


		animation.track_set_path(track_index, "Base Sprite:frame")


		animation.length = (length - 1) * speed


		if animation_name.contains("walk") or animation_name.contains("idle"):
			animation.loop_mode = Animation.LOOP_LINEAR
			animation.track_set_interpolation_loop_wrap(track_index, false)



		for frame in length:
			animation.track_insert_key(track_index, frame * speed, (index * horizontal_frames) + frame)


		animation_library.add_animation(animation_name, animation)


		index += 1


	if not "death" in animation_list:
		build_death_animation(animation_library)


	animation_player.add_animation_library("", animation_library)

	return animation_player


func build_death_animation(animation_library: AnimationLibrary) -> void :

	var death_animation: Animation = Animation.new()
	var death_animation_track_index = death_animation.add_track(Animation.TYPE_VALUE)

	death_animation.track_set_path(death_animation_track_index, "Base Sprite:frame")
	death_animation.length = 1.25


	for frame in range(18):
		death_animation.track_insert_key(death_animation_track_index, frame * 0.068, frame)

	animation_library.add_animation("death", death_animation)



func _o5610db73(property_name: String = ".", length: int = 10, frame_time: float = 0.15, duration: float = 1.5, loop: bool = true, animation_name: String = "effect") -> AnimationPlayer:
	var animation_player: AnimationPlayer = AnimationPlayer.new()
	var animation_library: AnimationLibrary = AnimationLibrary.new()


	var animation: Animation = Animation.new()
	var track_index = animation.add_track(Animation.TYPE_VALUE)

	animation.track_set_path(track_index, property_name + ":frame")

	animation.length = duration
	animation.loop_mode = Animation.LOOP_LINEAR if loop else Animation.LOOP_NONE
	animation.track_set_interpolation_loop_wrap(track_index, false)
	animation.value_track_set_update_mode(track_index, Animation.UPDATE_DISCRETE)


	for frame in range(length):
		animation.track_insert_key(track_index, frame * frame_time, frame)

	animation_library.add_animation(animation_name, animation)


	animation_player.add_animation_library("", animation_library)

	return animation_player






















func _o5e59b483(property_name: String, stride: int, frame_counts: Array, 
		phase_seconds: Array, frame_time: float, animation_name: String = "effect", hold_once: bool = false) -> AnimationPlayer:
	var animation_player: AnimationPlayer = AnimationPlayer.new()
	var animation_library: AnimationLibrary = AnimationLibrary.new()

	var animation: Animation = Animation.new()
	var track_index = animation.add_track(Animation.TYPE_VALUE)

	animation.track_set_path(track_index, property_name + ":frame")

	var length: float = 0.0

	for seconds in phase_seconds:
		length += seconds

	animation.length = length
	animation.loop_mode = Animation.LOOP_NONE
	animation.track_set_interpolation_loop_wrap(track_index, false)
	animation.value_track_set_update_mode(track_index, Animation.UPDATE_DISCRETE)

	var time: float = 0.0

	for phase in range(min(frame_counts.size(), phase_seconds.size())):
		var count: int = int(frame_counts[phase])
		var seconds: float = float(phase_seconds[phase])
		var first: int = phase * stride

		if count <= 0 or seconds <= 0.0:
			time += max(seconds, 0.0)
			continue



		if phase == 1 and frame_time > 0.0:
			var held: int = int(ceil(seconds / frame_time))


			if hold_once:
				held = mini(held, count)

			for index in range(held):
				animation.track_insert_key(track_index, time + index * frame_time, first + (index % count))
		else:
			var step: float = seconds / count

			for index in range(count):
				animation.track_insert_key(track_index, time + index * step, first + index)

		time += seconds

	animation_library.add_animation(animation_name, animation)
	animation_player.add_animation_library("", animation_library)

	return animation_player



func _o440f7e31() -> AnimationPlayer:
	var animation_player: AnimationPlayer = AnimationPlayer.new()
	var animation_library: AnimationLibrary = AnimationLibrary.new()


	var animation: Animation = Animation.new()
	var track_index = animation.add_track(Animation.TYPE_VALUE)

	animation.track_set_path(track_index, "Container/Exclamation:frame")

	animation.length = 0.45
	animation.loop_mode = Animation.LOOP_LINEAR
	animation.track_set_interpolation_loop_wrap(track_index, false)
	animation.value_track_set_update_mode(track_index, Animation.UPDATE_DISCRETE)


	for frame in range(2):
		animation.track_insert_key(track_index, frame * 0.25, frame)

	animation_library.add_animation("exclamation", animation)


	animation_player.add_animation_library("", animation_library)

	return animation_player



func _o86f9418a(sprite_path: String, frames: int, animation_speed: float = 0.25) -> AnimationPlayer:
	var animation_player: AnimationPlayer = AnimationPlayer.new()
	var animation_library: AnimationLibrary = AnimationLibrary.new()


	var animation: Animation = Animation.new()
	var track_index = animation.add_track(Animation.TYPE_VALUE)

	animation.track_set_path(track_index, sprite_path + ":frame")

	animation.length = frames * animation_speed
	animation.loop_mode = Animation.LOOP_LINEAR
	animation.track_set_interpolation_loop_wrap(track_index, false)
	animation.value_track_set_update_mode(track_index, Animation.UPDATE_DISCRETE)


	for frame in range(frames):
		animation.track_insert_key(track_index, frame * animation_speed, frame)

	animation_library.add_animation("idle", animation)


	animation_player.add_animation_library("", animation_library)

	return animation_player


func _ofd8e5f4c(frames: int, offset: int = 0, animation_speed: float = 0.25) -> AnimationPlayer:
	var animation_player: AnimationPlayer = AnimationPlayer.new()
	var animation_library: AnimationLibrary = AnimationLibrary.new()


	var animation: Animation = Animation.new()
	var track_index = animation.add_track(Animation.TYPE_VALUE)

	animation.track_set_path(track_index, "Sprite:frame")

	animation.length = frames * animation_speed
	animation.loop_mode = Animation.LOOP_LINEAR
	animation.track_set_interpolation_loop_wrap(track_index, false)
	animation.value_track_set_update_mode(track_index, Animation.UPDATE_DISCRETE)


	for frame in range(frames):
		animation.track_insert_key(track_index, frame * animation_speed, offset + (frame * 2))

	animation_library.add_animation("idle", animation)


	animation_player.add_animation_library("", animation_library)

	return animation_player



func _o821e1252(slot: Button, instance: String = "") -> void :

	if " " in slot.name:
		slot.name = slot.name.replace(" ", "")


	if not slot.name in Modules.Equipment:
		return


	var icon: TextureRect = slot.get_node_or_null("Icon") as TextureRect


	if not icon or not icon.texture:
		return


	Network.send(Packets.Equipment, Opcodes.Equipment.Unequip, {
		"instance_string": instance, 
		"type_byte": Modules.Equipment[slot.name]
	})


func _o601f60d6(account_type: Modules.AccountType, short: bool = false) -> String:
	match account_type:
		Modules.AccountType.Normal:
			return tr("ACCOUNT_NORMAL_TITLE")

		Modules.AccountType.Ironman:
			return tr("ACCOUNT_IRONMAN_TITLE")

		Modules.AccountType.HardcoreIronman:
			return tr("ACCOUNT_HARDCORE_IRONMAN_TITLE")

		Modules.AccountType.UltimateIronman:
			return tr("ACCOUNT_ULTIMATE_IRONMAN_TITLE")

		Modules.AccountType.PacifistIronman:
			return tr("ACCOUNT_PACIFIST_IRONMAN_TITLE")

		Modules.AccountType.GroupIronman:
			return tr("ACCOUNT_GROUP_IRONMAN_TITLE")

		Modules.AccountType.UltimatePacifistIronman:
			return tr("ACCOUNT_ULTIMATE_PACIFIST_IRONMAN_TITLE")

		Modules.AccountType.HardcoreUltimateIronman:
			return tr("ACCOUNT_HARDCORE_ULTIMATE_IRONMAN_TITLE")

		Modules.AccountType.HardcorePacifistIronman:
			return tr("ACCOUNT_HARDCORE_PACIFIST_IRONMAN_TITLE")

		Modules.AccountType.HardcoreUltimatePacifistIronman:
			if short:
				return tr("ACCOUNT_HARDCORE_ULTIMATE_PACIFIST_IRONMAN_TITLE_SHORT")
			else:
				return tr("ACCOUNT_HARDCORE_ULTIMATE_PACIFIST_IRONMAN_TITLE")

		Modules.AccountType.HardcoreGroupIronman:
			return tr("ACCOUNT_HARDCORE_GROUP_IRONMAN_TITLE")

		_:
			return tr("ACCOUNT_NORMAL_TITLE")






func _o45465ffb(account_type: int) -> bool:
	return account_type != Modules.AccountType.Normal






func _oc98dbf9d(account_type: int) -> bool:
	return account_type in [
		Modules.AccountType.UltimateIronman, 
		Modules.AccountType.UltimatePacifistIronman, 
		Modules.AccountType.HardcoreUltimateIronman, 
		Modules.AccountType.HardcoreUltimatePacifistIronman
	]






func _o90c9778b(account_type: int) -> bool:
	return account_type in [
		Modules.AccountType.PacifistIronman, 
		Modules.AccountType.UltimatePacifistIronman, 
		Modules.AccountType.HardcorePacifistIronman, 
		Modules.AccountType.HardcoreUltimatePacifistIronman
	]


func _o821b3e4e() -> bool:
	return _o90c9778b(Modules.ACCOUNT_TYPE)



func _oa255453f(rank: Modules.Ranks) -> String:

	if not _o9399ed2b.has(rank):
		return tr("NO_MEMBERSHIP")


	if _ode9a5c9c.has(rank):
		return "%s (T%d)" % [tr(_o9399ed2b[rank]), _ode9a5c9c[rank]]

	return tr(_o9399ed2b[rank])






func _o69bab479(definitions: Dictionary) -> void :
	profile_definitions.clear()
	profile_definitions.merge(definitions)

	_o778be3cb += 1

	Resources._od2a96712()






func _o51c6e871(icons: Array) -> Array[Texture2D]:
	var textures: Array[Texture2D] = []

	for icon in icons:
		var family: Dictionary = BadgeText._o64a901df(str(icon.get("family", "")))
		var tier: int = int(icon.get("tier", -1))



		if tier < 0 or tier >= BadgeText._o28dcbb0c(family).size():
			continue

		var texture: Texture2D = BadgeText._o5cdbf949(family, tier)


		if texture != null:
			textures.append(texture)

	return textures



func _o98bcd633() -> Dictionary:
	var actions: Dictionary = {}

	for input_action in InputMap.get_actions():
		actions[input_action] = InputMap.action_get_events(input_action).duplicate()

	return actions


func _o7c653432(catalog_id: String) -> Dictionary:
	if not catalog_definitions.has(catalog_id):
		return {}

	return catalog_definitions[catalog_id]












func _o422308ac(packed: int) -> Color:
	var intensity: int = (packed >> 24) & 255



	if intensity == 0:
		intensity = 255

	return Color8((packed >> 16) & 255, (packed >> 8) & 255, packed & 255, intensity)








func _o00c644c0(packed: int) -> int:
	return (packed >> 24) & 255










func _o7b2b31b3(colour: Color) -> int:
	return (colour.a8 << 24) | (colour.r8 << 16) | (colour.g8 << 8) | colour.b8











func _o53d41bf3(source: ShaderMaterial) -> ShaderMaterial:
	var clone: ShaderMaterial = ShaderMaterial.new()

	if source == null:
		return clone

	clone.shader = source.shader
	clone.render_priority = source.render_priority
	clone.next_pass = source.next_pass

	var parameters: Dictionary = _obb3457ff(source)

	for parameter in parameters:
		clone.set_shader_parameter(parameter, parameters[parameter])

	return clone







func _obb3457ff(source: ShaderMaterial) -> Dictionary:
	var id: int = source.get_instance_id()

	if shader_parameter_snapshots.has(id):
		return shader_parameter_snapshots[id]

	var parameters: Dictionary = {}

	if source.shader != null:
		for uniform in source.shader.get_shader_uniform_list():
			var value = source.get_shader_parameter(uniform.name)

			if value != null:
				parameters[uniform.name] = value


	if not source.resource_path.is_empty():
		shader_parameter_snapshots[id] = parameters

	return parameters










func _o163fc5af(node: CanvasItem, colour: Color) -> void :
	var tint: ShaderMaterial = node.material as ShaderMaterial

	if tint == null:
		tint = _o53d41bf3(Resources._o3ef4f22c)
		node.material = tint

	tint.set_shader_parameter("tint_colour", colour)
















func _o14c02072(node: CanvasItem, packed: int, reference: Vector2) -> void :
	var strength: float = _o00c644c0(packed) / 255.0


	if is_zero_approx(strength):
		node.material = null

		return

	var tint: ShaderMaterial = node.material as ShaderMaterial

	if tint == null:
		tint = _o53d41bf3(Resources._o951f8d99)
		node.material = tint


	tint.set_shader_parameter("tint_primary", _o422308ac(packed))
	tint.set_shader_parameter("strength", strength)
	tint.set_shader_parameter("reference_saturation", reference.x)
	tint.set_shader_parameter("reference_value", reference.y)











func _o7d232eee(colour: Color) -> PackedColorArray:
	var picked: Vector3i = Vector3i(colour.r8, colour.g8, colour.b8)
	var hsv: Vector3i = _oe4f9e12d(picked)
	var nominal: Vector3i = picked
	var top: int = hsv.z
	var lightness: int = _o549ed903[paint_ramp_p3(picked) / 3000]
	var ramp: PackedColorArray = PackedColorArray()


	if lightness < _o3c64b244 or lightness > _o4a785006:
		lightness = clampi(lightness, _o3c64b244, _o4a785006)
		nominal = _o6d960c0b(hsv.x, hsv.y, _o285c939e(lightness), 0)
		top = maxi(nominal.x, maxi(nominal.y, nominal.z))

	var darkest: int = 150 + (lightness - 300) * 385 / 1000
	var lightest: int = lightness + mini(160, (1000 - lightness) * 550 / 1000)


	if lightness > 600:
		darkest = 265 + (lightness - 600) * 670 / 1000

	for step in range(BoatLivery.RAMP_STEPS):
		var shade: Vector3i = nominal


		if step < _oed7d52a4:
			shade = _oe30d69ca(step, hsv, _o285c939e(darkest + (lightness - darkest) * step / 5), top)
		elif step == _oed7d52a4 + 1:
			shade = _oe30d69ca(step, hsv, _o285c939e(lightness + (lightest - lightness) / 2), top)
		elif step > _oed7d52a4:
			shade = _oe30d69ca(step, hsv, _o285c939e(lightest), top)

		ramp.append(Color8(shade.x, shade.y, shade.z))

	return ramp








func _oe30d69ca(step: int, hsv: Vector3i, level: int, top: int) -> Vector3i:
	var dark: bool = step < _oed7d52a4
	var pole: int = _oc2f30697 if dark else _odfe606c9
	var weak: int = _o555d9e4d if dark else _odedf9e87
	var floor_value: int = 0 if dark else top
	var weight: int = mini(hsv.y, _o0bea3331)
	var fraction: int = _o0fa4d11d[step]
	var cap: int = _ofd30b269[step]
	var own: Vector3i = Vector3i.ZERO
	var cool: Vector3i = Vector3i.ZERO


	if weight > 0:
		own = _o6d960c0b(_o09f4aec7(hsv.x, pole, fraction, cap), 
			maxi(hsv.y * _o0310bee9[step] / 256, _oc152ac2f[step]), level, floor_value)


	if weight == _o0bea3331:
		return own

	cool = _o6d960c0b(_o09f4aec7(weak, pole, fraction, cap), _oc152ac2f[step], level, 
		floor_value)


	if weight == 0:
		return cool

	var half: int = _o0bea3331 / 2
	var rest: int = _o0bea3331 - weight

	return Vector3i((own.x * weight + cool.x * rest + half) / _o0bea3331, 
		(own.y * weight + cool.y * rest + half) / _o0bea3331, 
		(own.z * weight + cool.z * rest + half) / _o0bea3331)




func _oe4f9e12d(rgb: Vector3i) -> Vector3i:
	var value: int = maxi(rgb.x, maxi(rgb.y, rgb.z))
	var chroma: int = value - mini(rgb.x, mini(rgb.y, rgb.z))
	var hue: int = 0


	if chroma == 0:
		return Vector3i(0, 0, value)


	if value == rgb.x:
		hue = (rgb.y - rgb.z) * 256 / chroma if rgb.y >= rgb.z else 1536 - (rgb.z - rgb.y) * 256 / chroma
	elif value == rgb.y:
		hue = 512 + (rgb.z - rgb.x) * 256 / chroma if rgb.z >= rgb.x else 512 - (rgb.x - rgb.z) * 256 / chroma
	else:
		hue = 1024 + (rgb.x - rgb.y) * 256 / chroma if rgb.x >= rgb.y else 1024 - (rgb.y - rgb.x) * 256 / chroma

	return Vector3i(hue % 1536, chroma * 255 / value, value)






func _oe0caacab(hue: int, saturation: int, value: int) -> Vector3i:
	var sector: int = hue / 256
	var along: int = hue % 256
	var p: int = (value * (255 - saturation) + 127) / 255
	var q: int = (value * (65280 - saturation * along) + 32640) / 65280
	var t: int = (value * (65280 - saturation * (256 - along)) + 32640) / 65280

	match sector:
		0:
			return Vector3i(value, t, p)
		1:
			return Vector3i(q, value, p)
		2:
			return Vector3i(p, value, t)
		3:
			return Vector3i(p, q, value)
		4:
			return Vector3i(t, p, value)

	return Vector3i(value, p, q)





func paint_ramp_p3(rgb: Vector3i) -> int:
	return 2 * (299 * rgb.x + 587 * rgb.y + 114 * rgb.z) + 1000 * maxi(rgb.x, maxi(rgb.y, rgb.z))




func _o285c939e(lightness: int) -> int:
	for level in range(_o549ed903.size()):

		if _o549ed903[level] >= lightness:
			return level

	return 255








func _o6d960c0b(hue: int, saturation: int, level: int, floor_value: int) -> Vector3i:
	var want: int = level * 3000 + 1500
	var full: int = paint_ramp_p3(_oe0caacab(hue, saturation, 255))
	var value: int = maxi((want * 255 + full / 2) / full, floor_value)


	if value <= 255:
		return _oe0caacab(hue, saturation, value)

	var pure: int = paint_ramp_p3(_oe0caacab(hue, 255, 255))
	var washed: int = 255 * (765000 - mini(want, 765000)) / (765000 - pure)

	return _oe0caacab(hue, mini(saturation, washed), 255)








func _o09f4aec7(hue: int, pole: int, fraction: int, cap: int) -> int:
	var distance: int = (pole + 1536 - hue) % 1536
	var forward: bool = distance <= 768
	var arc: int = distance if forward else 1536 - distance
	var shift: int = mini(arc * fraction / 256, cap)

	shift = shift * mini(256, (768 - arc) * 256 / 86) / 256


	if forward:
		return (hue + shift) % 1536

	return (hue + 1536 - shift) % 1536
