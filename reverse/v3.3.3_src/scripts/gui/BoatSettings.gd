class_name BoatSettings

extends Menu




















@onready var frame: NinePatchRect = $"Frame"


@onready var _o58bc4f1c: Label = $"Frame/Container/Header/Elements/Hull"



@onready var _oe57bfd83: OptionButton = $"Frame/Container/Content/Panel/Scroll/Margin/List/Board Group/Body/List/Level/Dropdown"
@onready var _oee0c44e5: HBoxContainer = $"Frame/Container/Content/Panel/Scroll/Margin/List/Board Group/Body/List/Allowed"
@onready var board_count: Label = $"Frame/Container/Content/Panel/Scroll/Margin/List/Board Group/Body/List/Allowed/Count"
@onready var _o89193704: Button = $"Frame/Container/Content/Panel/Scroll/Margin/List/Board Group/Body/List/Allowed/Manage"




@onready var _oc9e65b09: Tooltip = $"Frame/Container/Content/Panel/Scroll/Margin/List/Hold Group/Body/List/Level"

@onready var hold_level: OptionButton = $"Frame/Container/Content/Panel/Scroll/Margin/List/Hold Group/Body/List/Level/Dropdown"
@onready var _o2afc4168: HBoxContainer = $"Frame/Container/Content/Panel/Scroll/Margin/List/Hold Group/Body/List/Allowed"
@onready var _oc6180097: Label = $"Frame/Container/Content/Panel/Scroll/Margin/List/Hold Group/Body/List/Allowed/Count"
@onready var _o08ae0d2f: Button = $"Frame/Container/Content/Panel/Scroll/Margin/List/Hold Group/Body/List/Allowed/Manage"



@onready var _o5ab702ef: OptionButton = $"Frame/Container/Content/Panel/Scroll/Margin/List/Helm Group/Body/List/Level/Dropdown"
@onready var _o91b0b949: HBoxContainer = $"Frame/Container/Content/Panel/Scroll/Margin/List/Helm Group/Body/List/Allowed"
@onready var _o80fb3e56: Label = $"Frame/Container/Content/Panel/Scroll/Margin/List/Helm Group/Body/List/Allowed/Count"
@onready var _ob83866f0: Button = $"Frame/Container/Content/Panel/Scroll/Margin/List/Helm Group/Body/List/Allowed/Manage"





@onready var list_popup: MenuPopup = $"Whitelist Popup"

@onready var list_scroll: ScrollContainer = $"Whitelist Popup/Frame/Container/Content/Body/Scroll"
@onready var list_rows: VBoxContainer = $"Whitelist Popup/Frame/Container/Content/Body/Scroll/List"
@onready var _ode6f5624: PanelContainer = $"Whitelist Popup/Frame/Container/Content/Body/Empty"
@onready var _o0acd21f5: LineEdit = $"Whitelist Popup/Frame/Container/Content/Body/Entry/Input"
@onready var _o37db5f82: Button = $"Whitelist Popup/Frame/Container/Content/Body/Entry/Add"






var _o667fabf1: PackedScene = preload("res://resources/lists/list_static_remove_element.tscn")


var level_dropdowns: Array[OptionButton] = []
var _o8816e08a: Array[HBoxContainer] = []
var _o4b63e43f: Array[Label] = []
var _o63e0d897: Array[Button] = []


var axes: Dictionary = {}


var editing: int = Modules.BoatPermission.Board







const _o23700375: Array[String] = [
	"ACCESS_EVERYONE", 
	"BOAT_ACCESS_PARTY", 
	"BOAT_ACCESS_GUILD", 
	"BOAT_ACCESS_FRIENDS", 
	"BOAT_ACCESS_WHITELIST", 
	"BOAT_ACCESS_PRIVATE"
]


const _o988d69c4: Array[String] = [
	"BOAT_ALLOWED_BOARD", 
	"BOAT_ALLOWED_HOLD", 
	"BOAT_ALLOWED_HELM"
]


const _oc10b8403: String = "BOAT_PERMISSION_HOLD_TOOLTIP"


const _oecfaea52: String = "BOAT_PERMISSION_HOLD_IRONMAN_TOOLTIP"






func _ready() -> void :
	level_dropdowns = [_oe57bfd83, hold_level, _o5ab702ef]
	_o8816e08a = [_oee0c44e5, _o2afc4168, _o91b0b949]
	_o4b63e43f = [board_count, _oc6180097, _o80fb3e56]
	_o63e0d897 = [_o89193704, _o08ae0d2f, _ob83866f0]

	for _0 in level_dropdowns.size():
		fill_levels(level_dropdowns[_0])

		level_dropdowns[_0].item_selected.connect(_o4a2c5347.bind(_0))
		_o63e0d897[_0].pressed.connect(_o5b0f70db.bind(_0))


	register_popups([list_popup])



	_o37db5f82.pressed.connect(handle_add_pressed)
	_o0acd21f5.text_submitted.connect(handle_add_pressed)







func fill_levels(_1: OptionButton) -> void :
	for _2 in _o23700375.size():
		_1.set_item_text(_2, tr(_o23700375[_2]))







func _o8da5ae30(_3: Dictionary) -> void :
	axes = _3.axes


	_o58bc4f1c.text = tr(Utils._o320bc0f7(_3.tier).get("name", ""))

	for _4 in level_dropdowns.size():
		refresh_axis(_4)

	_od5345dbf()



	if _3.get("notice", "") != "":
		show_notification(tr(_3.notice), "crimson")

	if not list_popup.visible:
		return



	if axes.get(editing, {}).get("level", Modules.BoatAccess.Private) != Modules.BoatAccess.Whitelist:
		list_popup.close()
		return

	_o43ef7322()




func refresh_axis(_5: int) -> void :
	var _6: Dictionary = axes.get(_5, {})
	var _7: int = _6.get("level", Modules.BoatAccess.Private)
	var _8: Array = _6.get("allowed", [])


	level_dropdowns[_5].select(_7)

	_o4b63e43f[_5].text = str(_8.size())



	_o8816e08a[_5].visible = _7 == Modules.BoatAccess.Whitelist



func _od5345dbf() -> void :
	var _9: Game = get_tree().current_scene as Game
	var _10: bool = _9 != null and _9.player != null and Utils._o45465ffb(_9.player.account_type)

	hold_level.disabled = _10
	_o08ae0d2f.disabled = _10
	_oc9e65b09.text = _oecfaea52 if _10 else _oc10b8403


	if _10:
		hold_level.select(Modules.BoatAccess.Private)
		_o2afc4168.visible = false





func _o4a2c5347(_11: int, _12: int) -> void :
	var _13: Game = get_tree().current_scene as Game

	if _13 == null:
		return

	_13._o262525d2(_12, _11)




func _o5b0f70db(_14: int) -> void :
	editing = _14
	_o0acd21f5.text = ""

	_o43ef7322()

	list_popup.open()



	focus_overlay(list_popup)

	if not Modules._o8fc0f70e:
		TextEntry.request(_o0acd21f5, "BOAT_ALLOWED_ADD")


func _o43ef7322() -> void :
	var _15: Array = axes.get(editing, {}).get("allowed", [])

	list_popup.set_title(tr(_o988d69c4[editing]))


	for _16 in list_rows.get_children():
		list_rows.remove_child(_16)
		_16.queue_free()

	for _17 in _15:
		var _18: ListStaticRemoveElement = _o667fabf1.instantiate() as ListStaticRemoveElement


		list_rows.add_child(_18)

		_18.update(_17.id, _17.name)
		_18.removed.connect(_o14c70838)



	_ode6f5624.visible = _15.is_empty()
	list_scroll.visible = not _15.is_empty()

	UIManager._ocede837d(list_popup)




func handle_add_pressed(_19: String = "") -> void :
	var _20: String = _o0acd21f5.text.strip_edges()

	if _20.is_empty():
		return

	_o0acd21f5.text = ""

	send_allow(true, _20)





func _o14c70838(_21: Variant) -> void :
	send_allow(false, str(_21))





func send_allow(_22: bool, _23: String) -> void :
	var _24: Game = get_tree().current_scene as Game

	if _24 == null:
		return

	_24._oc4b84f39(editing, _22, _23)


func close(_25 = null) -> void :
	if not visible:
		return

	list_popup.close()

	super.close()
