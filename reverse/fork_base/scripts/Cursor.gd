extends Node2D
















var cursors = {
	"adventuring": "res://images/sprites/cursors/adventuring.png", 
	"alchemy": "res://images/sprites/cursors/alchemy.png", 
	"axe": "res://images/sprites/cursors/axe.png", 
	"bow": "res://images/sprites/cursors/bow.png", 
	"cooking": "res://images/sprites/cursors/cooking.png", 
	"crafting": "res://images/sprites/cursors/crafting.png", 
	"divinity": "res://images/sprites/cursors/divinity.png", 
	"mana": "res://images/sprites/cursors/mana.png", 
	"fishing": "res://images/sprites/cursors/fishing.png", 
	"foraging": "res://images/sprites/cursors/foraging.png", 
	"hand": "res://images/sprites/cursors/hand.png", 
	"loot": "res://images/sprites/cursors/loot.png", 
	"pickaxe": "res://images/sprites/cursors/pickaxe.png", 
	"points": "res://images/sprites/cursors/points.png", 
	"smelting": "res://images/sprites/cursors/smelting.png", 
	"smithing": "res://images/sprites/cursors/smithing.png", 
	"spell": "res://images/sprites/cursors/spell.png", 
	"spell_invalid": "res://images/sprites/cursors/spell_invalid.png", 
	"sword": "res://images/sprites/cursors/sword.png", 
	"talk": "res://images/sprites/cursors/talk.png", 
	"bank": "res://images/sprites/cursors/bank.png", 
	"kosmetic": "res://images/sprites/cursors/kosmetic.png", 
	"startshop": "res://images/sprites/cursors/startshop.png", 
	"task": "res://images/sprites/cursors/task.png", 
	"billboard": "res://images/sprites/cursors/billboard.png", 
	"exchange": "res://images/sprites/cursors/exchange.png", 
	"water": "res://images/sprites/cursors/water.png", 
	"wastelands": "res://images/sprites/cursors/talk.png", 
	"remove": "res://images/sprites/cursors/remove.png", 
	"guildboard": "res://images/sprites/cursors/guildboard.png", 
	"guildchest": "res://images/sprites/cursors/guildchest.png", 
	"tablets": "res://images/sprites/cursors/crafting.png"
}


var _o720692c9: Dictionary = {}


var hotspots = {
	"adventuring": Vector2(0, 0), 
	"alchemy": Vector2(0, 0), 
	"axe": Vector2(0, 0), 
	"bow": Vector2(0, 0), 
	"cooking": Vector2(0, 0), 
	"crafting": Vector2(0, 0), 
	"divinity": Vector2(7, 7), 
	"mana": Vector2(11, 11), 
	"fishing": Vector2(0, 0), 
	"foraging": Vector2(0, 0), 
	"hand": Vector2(0, 0), 
	"loot": Vector2(3, 3), 
	"pickaxe": Vector2(0, 0), 
	"points": Vector2(0, 0), 
	"smelting": Vector2(0, 0), 
	"smithing": Vector2(0, 0), 
	"spell": Vector2(0, 0), 
	"spell_invalid": Vector2(0, 0), 
	"sword": Vector2(0, 0), 
	"talk": Vector2(0, 0), 
	"bank": Vector2(0, 0), 
	"kosmetic": Vector2(0, 0), 
	"startshop": Vector2(0, 0), 
	"task": Vector2(0, 0), 
	"billboard": Vector2(0, 0), 
	"exchange": Vector2(0, 0), 
	"water": Vector2(7, 7), 
	"wastelands": Vector2(0, 0), 
	"remove": Vector2(0, 0), 
	"guildboard": Vector2(0, 0), 
	"guildchest": Vector2(0, 0), 
	"tablets": Vector2(0, 0)
}




var entities_hovered: Array = []


var _oe9640dd2: Dictionary = {}


var entity_instance = ""
var entity_name = ""
var _o78f6f3f9 = ""
var _ode739e02 = ""



var _ob98f5c04: bool = DisplayServer.has_feature(DisplayServer.FEATURE_CUSTOM_CURSOR_SHAPE)




var _o002db90a: bool = false



var armed_ability: String = ""


var _o0614a9be: String = ""


var _o8d6ecdf2: Vector2i = Modules._ob4db47ae.Hover
var current_cursor_flag: Vector2i = Modules._ob4db47ae.Walk


var _ofbca29dc: int = 0
var _o1d144cc7: int = 0






signal on_entity_hover(name: String, health: int, max_health: int)




@warning_ignore("unused_signal")
signal on_entity_click(instance: String, event_position: Vector2)



@warning_ignore("unused_signal")
signal on_entity_right_click(instance: String, event_position: Vector2)


@warning_ignore("unused_signal")
signal on_entity_walk_here(position: Vector2i)








func _ready() -> void :
	InputDeviceManager.device_changed.connect(_o30c05478)

	_o30c05478(0)


func _o32cb5c09(_0: String, _1: String, _2: String = "", _3: int = -1, _4: int = -1) -> void :

	if not entities_hovered.has(_1):
		entities_hovered.append(_1)


		_oe9640dd2[_1] = {"cursor": _0, "display_name": _2, "health": _3, "max_health": _4}

	update_via_hover(_1)


func mouse_left(_5: String) -> void :

	if entities_hovered.has(_5):

		entities_hovered.remove_at(entities_hovered.find(_5))
		_oe9640dd2.erase(_5)


	if entities_hovered.size() > 0:
		update_via_hover(entities_hovered[0])
	else:
		update()


func update_via_hover(_6: String) -> void :

	if not _6 in _oe9640dd2:
		return


	var _7 = _oe9640dd2[_6]

	update(_7.cursor, _6, _7.display_name, _7.health, _7.max_health)


func _od2ff3339() -> void :
	entities_hovered.clear()
	_oe9640dd2.clear()
	update()


func _ofa757f41(_8: String, _9: String = "spell") -> void :
	armed_ability = _8
	_o0614a9be = _9
	update(_9)



func _o1b6a16d3(_10: bool) -> void :
	if armed_ability.is_empty():
		return

	var _11: String = "spell" if _10 else "spell_invalid"

	if _o0614a9be == _11:
		return

	_o0614a9be = _11
	update(_11)


func _oea6bfba3() -> void :
	armed_ability = ""
	_o0614a9be = ""
	_od2ff3339()










func _o87808961(_12: String) -> Texture2D:
	if _o720692c9.has(_12):
		return _o720692c9[_12]

	var _13: Texture2D = load(cursors[_12]) as Texture2D

	_o720692c9[_12] = _13

	return _13



func apply_texture(_14: String = "") -> void :
	if not _ob98f5c04:
		return

	if _14.is_empty() or not _14 in cursors:
		Input.set_custom_mouse_cursor(null)

		return

	Input.set_custom_mouse_cursor(_o87808961(_14), Input.CURSOR_ARROW, hotspots[_14])




func update(_15: String = "hand", _16: String = "", _17: String = "", _18: int = -1, _19: int = -1) -> void :

	if _o0614a9be != "":
		_15 = _o0614a9be


	entity_name = _17
	_ofbca29dc = _18
	_o1d144cc7 = _19


	if _15 == "hand":
		entity_instance = ""


	if not _15 in cursors:
		entity_instance = ""
		Log.error("No cursor found: " + _15, "Cursor")
		return

	match _15:
		"sword", "spell", "spell_invalid", "bow":
			current_cursor_flag = Modules._ob4db47ae.Attack
			_o8d6ecdf2 = Modules._ob4db47ae.HoverAttack

		"talk", "foraging", "loot", "points", "divinity", "guildboard", "guildchest":
			current_cursor_flag = Modules._ob4db47ae.Interact
			_o8d6ecdf2 = Modules._ob4db47ae.HoverInteract

		_:
			current_cursor_flag = Modules._ob4db47ae.Walk
			_o8d6ecdf2 = Modules._ob4db47ae.Hover


	if not Modules._o8fc0f70e:
		apply_texture("" if Modules.GameSettings.system_cursor else _15)


		on_entity_hover.emit(entity_name, _ofbca29dc, _o1d144cc7)


	_ode739e02 = _15


	entity_instance = _16








func _o30c05478(_20: int) -> void :
	if Modules._o8fc0f70e:
		return

	var _21: bool = InputDeviceManager._ode4fd6e0()

	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN if _21 else Input.MOUSE_MODE_VISIBLE


	if not _21 and _ode739e02 in cursors and not Modules.GameSettings.system_cursor:
		apply_texture(_ode739e02)


func _notification(_22: int) -> void :
	if _22 == NOTIFICATION_APPLICATION_FOCUS_IN:
		if _ode739e02 in cursors and not Modules.GameSettings.system_cursor:
			apply_texture(_ode739e02)
	elif _22 == NOTIFICATION_APPLICATION_FOCUS_OUT:

		apply_texture()
