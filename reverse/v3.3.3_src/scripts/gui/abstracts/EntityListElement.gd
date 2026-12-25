class_name EntityListElement

extends Button








@onready var entity_name: RichTextLabel = $"Container/Name"


@onready var option_label: Label = $"Container/Option"






var instance: String = ""







const _off630529: Dictionary = {
	"attack": "ATTACK", 
	"equip": "OPTION_EQUIP", 
	"drop_one": "OPTION_DROP_ONE", 
	"drop_many": "OPTION_DROP_MANY", 
	"eat": "OPTION_EAT", 
	"interact": "INTERACT", 
	"interact_object": "OPTION_INTERACT_OBJECT", 
	"trade": "TRADE", 
	"potion": "OPTION_POTION", 
	"follow": "OPTION_FOLLOW", 
	"examine": "OPTION_EXAMINE", 
	"add_friend": "OPTION_ADD_FRIEND", 
	"pick_up": "OPTION_PICK_UP", 
	"walk_here": "OPTION_WALK_HERE", 
	"invite": "INVITE", 
	"inspect": "VIEW_PROFILE", 
	"duel": "OPTION_DUEL", 
	"remove": "REMOVE", 
	"add_block": "OPTION_ADD_BLOCK", 
	"check_task": "OPTION_CHECK_TASK", 
	"check_time": "OPTION_CHECK_TIME", 
	"check_clue": "OPTION_CHECK_CLUE", 
	"rest_pet": "PET_OPTION_REST", 
	"view_owner": "PET_OPTION_VIEW_OWNER", 
	"feed_pet": "PETS_FEED", 
	"pick_up_pet": "PICK_UP", 
	"set_sweetheart": "OPTION_SET_SWEETHEART", 
	"remove_sweetheart": "OPTION_REMOVE_SWEETHEART", 
	"travel": "OPTION_TRAVEL"
}


const _o140bb262: String = "#aaaaaa"


const _o34727f15: int = 32
const _o87fdbe65: int = 16






func update(_0: Entity, _1: String, _2: int) -> void :
	if _1 == Modules._oa5ebe96e.WalkHere:
		option_label.text = tr("OPTION_WALK_HERE")
		entity_name.text = ""
		return



	var _3: String = (_0 as Decoration)._oc3b0d926(_1) if _0 is Decoration else _0.display_name
	var _4: String = Utils._o17a407cb(Utils._o0ebc417a(_3, _o34727f15 if _0.is_item() else _o87fdbe65))

	if _0.is_mob() or _0.is_player():
		entity_name.text = _o1f90b8df(_4, _0.level, _2)
	elif _0.is_item() and _0.display_count > 1:
		entity_name.text = "[color=" + _o140bb262 + "]" + (tr("ENTITY_ITEM_COUNT") % [_4, Utils._o1d4231fd(_0.display_count)]) + "[/color]"
	else:
		entity_name.text = "[color=" + _o140bb262 + "]" + _4 + "[/color]"

	option_label.text = tr(_off630529[_1]) if _1 in _off630529 else _1.capitalize()
	entity_name.mouse_filter = Control.MOUSE_FILTER_PASS
	instance = _0.instance








func _o60f5ece9(_5: String, _6: String) -> void :
	option_label.text = _5.capitalize()
	entity_name.text = "" if _6.is_empty() else "[color=#aaaaaa]" + _6 + "[/color]"
	entity_name.mouse_filter = Control.MOUSE_FILTER_PASS


func _o1f90b8df(_7: String, _8: int, _9: int, _10: bool = false) -> String:
	var _11: String = Utils._o2609f52c(_8, _9)
	var _12: String = "[color=" + _o140bb262 + "]" + _7 + "[/color] [color=" + _11 + "]" + (tr("ENTITY_LEVEL") % [_8]) + "[/color]"

	if _10:
		return "[center]" + _12 + "[/center]"

	return _12
