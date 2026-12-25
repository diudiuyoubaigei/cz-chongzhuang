class_name Colosseum

extends ListInterface





















@onready var rail: VBoxContainer = $"Frame/Container/Body/Panels/Sections/Scroll/Grid"


@onready var _o41b3aef6: Control = $"Frame/Container/Body/Panels/Pane/Play Page"
@onready var _o331d6d9f: Control = $"Frame/Container/Body/Panels/Pane/Practice Page"
@onready var _of90a641d: Control = $"Frame/Container/Body/Panels/Pane/Spectate Page"
@onready var _o33333d05: Control = $"Frame/Container/Body/Panels/Pane/Boons Page"
@onready var _o0c8ffae6: Control = $"Frame/Container/Body/Panels/Pane/Modifiers Page"
@onready var _ob054ac8e: Control = $"Frame/Container/Body/Panels/Pane/Records Page"


@onready var description_label: Label = $"Frame/Container/Body/Panels/Pane/Play Page/Frame/Scroll/Content/Description/Label"
@onready var door_label: Label = $"Frame/Container/Body/Panels/Pane/Play Page/Frame/Scroll/Content/Door/Label"


@onready var _od3b7dc9e: VBoxContainer = $"Frame/Container/Body/Panels/Pane/Play Page/Frame/Scroll/Content/Party Group"
@onready var members_label: Label = $"Frame/Container/Body/Panels/Pane/Play Page/Frame/Scroll/Content/Party Group/Body/List/Members"


@onready var _ocd18c623: VBoxContainer = $"Frame/Container/Body/Panels/Pane/Play Page/Frame/Scroll/Content/Class Group/Body/List"


@onready var _o9cb9f834: VBoxContainer = $"Frame/Container/Body/Panels/Pane/Play Page/Frame/Scroll/Content/Difficulty Group/Body/List"


@onready var _of2e474bf: Label = $"Frame/Container/Body/Panels/Pane/Play Page/Frame/Scroll/Content/Summary/Label"


@onready var _o060841a9: Button = $"Frame/Container/Body/Panels/Pane/Play Page/Actions/Enter"


@onready var _o3ea6f07f: VBoxContainer = $"Frame/Container/Body/Panels/Pane/Practice Page/Frame/Scroll/Content/Act Group/Body/List"
@onready var practice_summary: Label = $"Frame/Container/Body/Panels/Pane/Practice Page/Frame/Scroll/Content/Summary/Label"
@onready var _o6eeeac20: Button = $"Frame/Container/Body/Panels/Pane/Practice Page/Actions/Enter"


@onready var _o5947e12e: Button = $"Frame/Container/Body/Panels/Pane/Spectate Page/Actions/Watch"


@onready var _oaf5c14a8: Button = $"Frame/Container/Body/Panels/Pane/Spectate Page/Actions/Profile"


@onready var _o649a8ead: VBoxContainer = $"Frame/Container/Body/Panels/Pane/Boons Page/Scroll/Content/Catalogue"
@onready var catalogue_list: VBoxContainer = $"Frame/Container/Body/Panels/Pane/Modifiers Page/Scroll/Content/Catalogue"


@onready var _o1b550859: VBoxContainer = $"Frame/Container/Body/Panels/Pane/Records Page/Scroll/Content/Records Group/Body/List"
@onready var _o8abacc9f: Label = $"Frame/Container/Body/Panels/Pane/Records Page/Loading"






var page: int = PAGE_SOLO


var selected_class: int = Modules.ColosseumClass.None


var selected_difficulty: int = Modules.ColosseumDifficulty.Normal


var selected_act: int = 1


var selected_spectate_owner: String = ""


var class_checkmarks: Array[Checkmark] = []
var checkmarks: Array[Checkmark] = []
var act_checkmarks: Array[Checkmark] = []






const PAGE_SOLO: int = 0
const _ofd34e222: int = 1
const _o2e3cdb43: int = 2
const _oa022b0fd: int = 3
const PAGE_BOONS: int = 4
const _oe2b7ea58: int = 5
const _oe5a7a500: int = 6


const _oed5f9c96: Array[int] = [
	Modules.ColosseumClass.Warrior, Modules.ColosseumClass.Mage, Modules.ColosseumClass.Ranger
]


const _ob70334e1: Array[int] = [
	Modules.ColosseumDifficulty.Normal, Modules.ColosseumDifficulty.Veteran, Modules.ColosseumDifficulty.Champion
]



const _oae11ba44: NodePath = ^"Row/Checkmark"
const _of0d02bdc: NodePath = ^"Row/Text/Label"
const _od7ab00fe: NodePath = ^"Row/Text/Detail"
const _ocf8ad846: NodePath = ^"Row/Text/Count"


const _ob566f310: Color = Color(1, 0.85, 0.4, 1)






signal profile_requested(target: String)



signal free_movement_requested







func _ready() -> void :
	list_container = $"Frame/Container/Body/Panels/Pane/Spectate Page/Frame/Scroll/List"
	empty_state = $"Frame/Container/Body/Panels/Pane/Spectate Page/Frame/Empty"
	row_scene = preload("res://resources/colosseum_element.tscn")

	super._ready()

	for index in rail.get_child_count():
		(rail.get_child(index) as Button).pressed.connect(select_page.bind(index))


	_o060841a9.pressed.connect(_o9938b991.bind(_oce2011f9))
	_o6eeeac20.pressed.connect(_o9938b991.bind(_oa8bc94c4))

	for index in _oed5f9c96.size():
		var checkmark: Checkmark = _ocd18c623.get_child(index).get_node(_oae11ba44) as Checkmark

		class_checkmarks.append(checkmark)
		checkmark.toggled.connect(_o71793cb0.bind(index))

	for index in _ob70334e1.size():
		var checkmark: Checkmark = _o9cb9f834.get_child(index).get_node(_oae11ba44) as Checkmark

		checkmarks.append(checkmark)
		checkmark.toggled.connect(_o15b017d3.bind(index))

	for index in _o3ea6f07f.get_child_count():
		var checkmark: Checkmark = _o3ea6f07f.get_child(index).get_node(_oae11ba44) as Checkmark

		act_checkmarks.append(checkmark)
		checkmark.toggled.connect(_o6118c2ec.bind(index))

	StateHub.colosseum.changed.connect(handle_state_changed)
	StateHub.party.changed.connect(handle_party_changed)

	render_catalogues()





func open() -> void :
	super.open()

	selected_class = Modules.ColosseumClass.None

	_o492fae69()
	select_page(_ofd34e222 if StateHub.party.in_party else PAGE_SOLO)



func handle_close() -> void :
	selected_difficulty = Modules.ColosseumDifficulty.Normal
	selected_act = 1
	selected_spectate_owner = ""

	close()




func select_page(index: int) -> void :
	page = index

	for entry in rail.get_child_count():
		(rail.get_child(entry) as Button).set_pressed_no_signal(entry == index)

	_o41b3aef6.visible = index == PAGE_SOLO or index == _ofd34e222
	_o331d6d9f.visible = index == _o2e3cdb43
	_of90a641d.visible = index == _oa022b0fd
	_o33333d05.visible = index == PAGE_BOONS
	_o0c8ffae6.visible = index == _oe2b7ea58
	_ob054ac8e.visible = index == _oe5a7a500


	if index == _oa022b0fd:
		selected_spectate_owner = ""
		_o5947e12e.disabled = true
		_oaf5c14a8.disabled = true

		_o1b21e914()

	render_page()


func render_page() -> void :
	match page:
		PAGE_SOLO, _ofd34e222:
			render_play()
		_o2e3cdb43:
			render_practice()
		_oa022b0fd:
			render_spectate()
		_oe5a7a500:
			render_records()


func render_play() -> void :
	var state: ColosseumState = StateHub.colosseum
	var party_page: bool = page == _ofd34e222

	_od3b7dc9e.visible = party_page
	description_label.text = "COLOSSEUM_PARTY_DESCRIPTION" if party_page else "COLOSSEUM_SOLO_DESCRIPTION"
	_o060841a9.text = "COLOSSEUM_ENTER_PARTY" if party_page else "COLOSSEUM_ENTER"

	render_classes(state)



	_o060841a9.disabled = party_page != StateHub.party.in_party or not _oa16cdee3(state) or not _of67fa7ef()

	if party_page:
		render_members()

	_o695d4e27(state)
	_o75591dce()





func _oa16cdee3(state: ColosseumState) -> bool:
	return state.profile_loaded and state.runs_left > 0


func _of67fa7ef() -> bool:
	return selected_class != Modules.ColosseumClass.None





func _o695d4e27(state: ColosseumState) -> void :
	if not state.profile_loaded:
		door_label.text = tr("COLOSSEUM_RECORDS_LOADING")

		return

	var lines: Array[String] = []


	if state.runs_left > 0:
		lines.append(tr("COLOSSEUM_DOOR_OPEN") % [state.runs_left, state.daily_runs])
	else:
		lines.append(tr("COLOSSEUM_DOOR_SPENT") % [state.daily_runs])


	if page == PAGE_SOLO and StateHub.party.in_party:
		lines.append(tr("COLOSSEUM_SOLO_IN_PARTY"))

	if state.learner:
		lines.append(tr("COLOSSEUM_DOOR_LEARNER"))


	if not _of67fa7ef():
		lines.append(tr("misc:COLOSSEUM_PICK_CLASS"))

	door_label.text = "\n".join(lines)


func render_members() -> void :
	var names: Array[String] = []

	for member in StateHub.party._o8504f753():
		names.append("%s (%s)" % [str(member.name), tr("LEVEL_VALUE") % [int(member.level)]])

	if names.is_empty():
		members_label.text = tr("COLOSSEUM_NO_PARTY")

		return

	members_label.text = ", ".join(names)







func render_classes(state: ColosseumState) -> void :
	if selected_class == Modules.ColosseumClass.None:
		selected_class = state.selected_class

	for index in _oed5f9c96.size():
		var type: int = _oed5f9c96[index]
		var row: Node = _ocd18c623.get_child(index)

		class_checkmarks[index].set_pressed_no_signal(type == selected_class)
		class_checkmarks[index].refresh_texture(false)

		(row.get_node(_od7ab00fe) as Label).text = tr(state._ocea186e2(type) + "_KIT")
		(row.get_node(_ocf8ad846) as Label).text = _o9552284a(int(state._o88aeac62[type]))

	_o78898d02.call_deferred(_ocd18c623)





func _o78898d02(list: VBoxContainer) -> void :
	var rows: Array[Control] = []
	var tallest: float = 0.0

	for child in list.get_children():
		rows.append(child as Control)


	for row in rows:
		row.custom_minimum_size.y = 0.0

	for row in rows:
		tallest = maxf(tallest, row.get_combined_minimum_size().y)

	for row in rows:
		row.custom_minimum_size.y = tallest





func _o9552284a(clears: int) -> String:
	return tr("COLOSSEUM_CLASS_CLEARS_ONE" if clears == 1 else "COLOSSEUM_CLASS_CLEARS_MANY") % [clears]





func _o75591dce() -> void :
	var state: ColosseumState = StateHub.colosseum

	if not state._o2e8cb606(selected_difficulty):
		selected_difficulty = Modules.ColosseumDifficulty.Normal

	for index in _ob70334e1.size():
		var difficulty: int = _ob70334e1[index]
		var row: Node = _o9cb9f834.get_child(index)
		var count: Label = row.get_node(_ocf8ad846) as Label
		var unlocked: bool = state._o2e8cb606(difficulty)

		checkmarks[index].disabled = not unlocked
		checkmarks[index].set_pressed_no_signal(difficulty == selected_difficulty)
		checkmarks[index].refresh_texture(false)

		(row.get_node(_od7ab00fe) as Label).text = tr("COLOSSEUM_DIFFICULTY_DETAIL_" + state._o3e63c3fb(difficulty))

		if unlocked:
			count.text = tr("COLOSSEUM_UNLOCKED")
		else:
			count.text = tr("COLOSSEUM_LOCKED_CLEARS") % [state._oeb164937(difficulty)]

	_o78898d02.call_deferred(_o9cb9f834)

	_of2e474bf.text = "COLOSSEUM_SUMMARY_" + state._o3e63c3fb(selected_difficulty)



func render_practice() -> void :
	var state: ColosseumState = StateHub.colosseum

	if selected_class == Modules.ColosseumClass.None:
		render_classes(state)

	if selected_act > state.best_act:
		selected_act = 1

	for index in _o3ea6f07f.get_child_count():
		var act: int = index + 1
		var row: Node = _o3ea6f07f.get_child(index)
		var unlocked: bool = act <= state.best_act

		(row.get_node(_of0d02bdc) as Label).text = tr("COLOSSEUM_ACT") % [act]
		(row.get_node(_ocf8ad846) as Label).text = tr("COLOSSEUM_UNLOCKED") if unlocked else tr("COLOSSEUM_PRACTICE_LOCKED")

		act_checkmarks[index].disabled = not unlocked
		act_checkmarks[index].set_pressed_no_signal(act == selected_act)
		act_checkmarks[index].refresh_texture(false)

	_o78898d02.call_deferred(_o3ea6f07f)

	if _of67fa7ef():
		practice_summary.text = tr("COLOSSEUM_PRACTICE_SUMMARY") % [
			selected_act, tr(state._ocea186e2(selected_class)), tr(state._o3e63c3fb(selected_difficulty))
		]
	else:
		practice_summary.text = tr("misc:COLOSSEUM_PICK_CLASS")

	_o6eeeac20.disabled = not state.profile_loaded or not _of67fa7ef()







func _o71793cb0(pressed: bool, index: int) -> void :
	if not pressed:
		class_checkmarks[index].set_pressed_no_signal(true)
		class_checkmarks[index].refresh_texture()

		return

	selected_class = _oed5f9c96[index]

	_o492fae69()


	render_page()






func _o15b017d3(pressed: bool, index: int) -> void :
	if not pressed:
		checkmarks[index].set_pressed_no_signal(true)
		checkmarks[index].refresh_texture()

		return

	selected_difficulty = _ob70334e1[index]

	_o75591dce()





func _o6118c2ec(pressed: bool, index: int) -> void :
	if not pressed:
		act_checkmarks[index].set_pressed_no_signal(true)
		act_checkmarks[index].refresh_texture()

		return

	selected_act = index + 1

	render_practice()






func _o9938b991(send: Callable) -> void :

	if Modules.GameSettings.movement_mode == Modules.MovementMode.Free:
		send.call()

		return

	var message: String = "[color=#%s]%s[/color]\n%s" % [
		_ob566f310.to_html(false), tr("COLOSSEUM_HYBRID_TITLE"), tr("COLOSSEUM_HYBRID_BODY")
	]

	ask_confirmation(message, _oa7e7a20b.bind(send), "COLOSSEUM_SWITCH_FREE", "CANCEL", send, "COLOSSEUM_ENTER_ANYWAY")




func _oa7e7a20b(send: Callable) -> void :
	free_movement_requested.emit()

	send.call()



func _oce2011f9() -> void :
	var mode: int = Modules.ColosseumGameMode.Party if page == _ofd34e222 else Modules.ColosseumGameMode.Normal

	Network.send(Packets.Minigame, Opcodes.Minigame.Select, {
		"type_byte": Modules.Minigame.Colosseum, 
		"gameMode_byte": mode, 
		"difficulty_byte": selected_difficulty, 
		"class_byte": selected_class
	})


func _oa8bc94c4() -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.Select, {
		"type_byte": Modules.Minigame.Colosseum, 
		"gameMode_byte": Modules.ColosseumGameMode.Challenge, 
		"difficulty_byte": selected_difficulty, 
		"class_byte": selected_class, 
		"act_byte": selected_act
	})


func handle_watch() -> void :
	if selected_spectate_owner.is_empty():
		return

	Network.send(Packets.Minigame, Opcodes.Minigame.Select, {
		"type_byte": Modules.Minigame.Colosseum, 
		"gameMode_byte": Modules.ColosseumGameMode.Spectate, 
		"picked_boolean": true, 
		"owner_string": selected_spectate_owner
	})


func handle_spectate_profile() -> void :

	if selected_spectate_owner.is_empty():
		return

	profile_requested.emit(selected_spectate_owner)



func _o1b21e914() -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.Select, {
		"type_byte": Modules.Minigame.Colosseum, 
		"gameMode_byte": Modules.ColosseumGameMode.Spectate, 
		"picked_boolean": false
	})


func _o492fae69() -> void :
	Network.send(Packets.Minigame, Opcodes.Minigame.Profile, {
		"type_byte": Modules.Minigame.Colosseum, 
		"class_byte": selected_class
	})


func render_spectate() -> void :
	var state: ColosseumState = StateHub.colosseum
	var items: Array = []

	for instance in state.spectate_instances:
		items.append({
			"key": instance.owner, 
			"name": instance.owner_display, 
			"detail": tr("COLOSSEUM_SPECTATE_DETAIL") % [
				tr(state._o3e63c3fb(instance.difficulty)), int(instance.wave), int(instance.peril), int(instance.party_size)
			]
		})

	set_items(items)


	if not selected_spectate_owner.is_empty() and not has_key(selected_spectate_owner):
		selected_spectate_owner = ""
		_o5947e12e.disabled = true
		_oaf5c14a8.disabled = true

	_ofd2f6896()





func _o4ad0108a(row_key: String) -> void :
	selected_spectate_owner = row_key
	_o5947e12e.disabled = false
	_oaf5c14a8.disabled = false

	_ofd2f6896()





func populate_row(row: Node, data: Dictionary) -> void :
	(row as ColosseumElement).populate(data)


func _ofd2f6896() -> void :
	for row_key in _o0d41f804:
		(_o7e45072e(row_key) as Button).set_pressed_no_signal(row_key == selected_spectate_owner)




func render_catalogues() -> void :
	var state: ColosseumState = StateHub.colosseum

	for index in _o649a8ead.get_child_count():
		(_o649a8ead.get_child(index).get_node("Content/Description") as Label).text = tr(state._o6a568388(index) + "_DESC")

	for index in catalogue_list.get_child_count():
		var description: Label = catalogue_list.get_child(index).get_node("Content/Description") as Label
		var lines: Array[String] = []

		for rank in range(1, ColosseumState.RANK_NUMERALS.size()):
			var key: String = state._o81640592(index, rank)

			if tr(key) == key:
				continue

			lines.append("%s: %s" % [ColosseumState.RANK_NUMERALS[rank], tr(key)])

		description.text = "\n".join(lines)


func render_records() -> void :
	var state: ColosseumState = StateHub.colosseum

	_o8abacc9f.visible = not state.profile_loaded

	var fastest: String = tr("COLOSSEUM_NO_CLEAR")

	if state.fastest_clear > 0:
		fastest = Utils._of3bb28bf(state.fastest_clear * 1000)

	var values: Array[String] = [
		str(state.completions), str(state.best_laurels), str(state.best_party_laurels), str(state.best_wave), 
		"+%d%%" % state.best_peril, fastest, str(state._o88aeac62[Modules.ColosseumClass.Warrior]), 
		str(state._o88aeac62[Modules.ColosseumClass.Mage]), str(state._o88aeac62[Modules.ColosseumClass.Ranger])
	]

	for index in _o1b550859.get_child_count():
		(_o1b550859.get_child(index).get_node("Value") as Label).text = values[index]



func handle_state_changed() -> void :
	if not visible:
		return

	render_page()



func handle_party_changed() -> void :
	if visible and (page == _ofd34e222 or page == PAGE_SOLO):
		render_play()


func _exit_tree() -> void :
	if StateHub.colosseum.changed.is_connected(handle_state_changed):
		StateHub.colosseum.changed.disconnect(handle_state_changed)

	if StateHub.party.changed.is_connected(handle_party_changed):
		StateHub.party.changed.disconnect(handle_party_changed)





func _notification(what: int) -> void :


	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		render_catalogues()

		if visible:
			render_page()
