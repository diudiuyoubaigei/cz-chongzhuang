class_name PartyTracker

extends DraggableTracker

































@onready var title_label: Label = $"Frame/Container/Header/Elements/Title"


@onready var count_label: Label = $"Frame/Container/Header/Elements/Count"


@onready var _o3f56e529: TextureButton = $"Frame/Container/Header/Elements/Experience Chip"


@onready var _of816dc07: TextureButton = $"Frame/Container/Header/Elements/Loot Chip"



@onready var _o9c298a92: Tooltip = $"Frame/Container/Header/Elements/Experience Chip"
@onready var _obb206b38: Tooltip = $"Frame/Container/Header/Elements/Loot Chip"


@onready var _o2f73af5f: PanelContainer = $"Frame/Container/Content"


@onready var rows_container: VBoxContainer = $"Frame/Container/Content/Rows"






var row_scene: PackedScene = preload("res://resources/party_tracker_row.tscn")


var rows: Dictionary = {}


var refresh_elapsed: float = 0.0







const _odec53043: float = 1.0


const _o22f7f39a: int = 2



const _o6112b160: Texture2D = preload("res://resources/party/loot_share.tres")
const _o05d9a326: Texture2D = preload("res://resources/party/loot_share_disabled.tres")







signal whisper_requested(display_name: String)


signal profile_requested(target: String)






func _ready() -> void :
	StateHub.party.changed.connect(handle_party_changed)


	enabled = Modules.GameSettings.show_party_tracker

	super ()



	handle_party_changed()



func handle_party_changed() -> void :
	var state: PartyState = StateHub.party
	var roster: Array[String] = _o02cb9b7c(state)


	if _o5f5a4bfa(roster):
		build_rows(roster)

	_ob8d6c44a(state)
	_o39b4d446(state)
	refresh_visibility()








func _o02cb9b7c(state: PartyState) -> Array[String]:
	var ids: Array[String] = []


	for id in state.order:
		if id in state.members:
			ids.append(id)

	return ids





func _o5f5a4bfa(roster: Array[String]) -> bool:

	if rows.size() != roster.size():
		return true

	var index: int = 0


	for id in rows:
		if id != roster[index]:
			return true

		index += 1


	return false




func build_rows(roster: Array[String]) -> void :


	for existing in rows_container.get_children():
		rows_container.remove_child(existing)
		existing.queue_free()

	rows.clear()


	for id in roster:
		var row: PartyTrackerRow = row_scene.instantiate() as PartyTrackerRow



		rows_container.add_child(row)

		row.context_requested.connect(_o12d1f057)

		rows[id] = row



	_o46b8768c()




func _ob8d6c44a(state: PartyState) -> void :

	for id in rows:
		rows[id].set_member(state._o52722c65(id), id == state.leader_id, state.experience_share)




func _o39b4d446(state: PartyState) -> void :
	count_label.text = get_count_text(state)

	var sharing: bool = state.experience_share

	_o3f56e529.texture_normal = PartyState._o3e7cace0 if sharing else PartyState._o94a13b3c
	_o9c298a92.set_text("P_RULE_EXPERIENCE_TOOLTIP" if sharing else "P_SHIELD_OFF")

	var personal: bool = state.loot_mode == Modules.PartyLootMode.Personal

	_of816dc07.texture_normal = _o05d9a326 if personal else _o6112b160
	_obb206b38.set_text(PartyState._oda5e8c31(state.loot_mode))








func get_count_text(state: PartyState) -> String:
	var remaining: int = _ob99788a6(state)


	if remaining <= 0:
		return "%d/%d" % [state.members.size(), PartyState._o2ea9ac70]

	return Utils._of3bb28bf(remaining)





func _ob99788a6(state: PartyState) -> int:

	if not state._oc3b0dcdd():
		return 0

	return maxi(int(state.ready_check.get("expires_at_ms", 0)) - Time.get_ticks_msec(), 0)



func handle_chip_pressed() -> void :
	var game: Game = get_tree().current_scene as Game


	if game == null:
		return

	game.interface.open_social(Social.Section.PARTY)









func _o12d1f057(id: String, at: Vector2) -> void :
	var state: PartyState = StateHub.party
	var member: Dictionary = state._o52722c65(id)


	if member.is_empty() or id == Modules.USERNAME:
		return

	var display_name: String = str(member.get("name", ""))




	var entries: Array = [{
		"label": "VIEW_PROFILE", 
		"callback": handle_profile.bind(id)
	}, {
		"label": tr("MESSAGE_PLAYER") % display_name, 
		"callback": handle_whisper.bind(display_name)
	}]


	if state.is_leader():
		entries.append({"label": "P_PROMOTE", "callback": send_promote.bind(id)})
		entries.append({"label": "P_KICK", "callback": send_remove.bind(id)})

	var game: Game = get_tree().current_scene as Game


	if game == null:
		return

	game.interface.option_menu._o7f7d39a2(display_name, entries, at)




func handle_profile(id: String) -> void :
	profile_requested.emit(id)




func handle_whisper(display_name: String) -> void :
	whisper_requested.emit(display_name)





func send_promote(id: String) -> void :
	Network.send(Packets.Party, Opcodes.Party.Promote, {"id_string": id})




func send_remove(id: String) -> void :
	Network.send(Packets.Party, Opcodes.Party.Remove, {"id_string": id})






func _o46b8768c() -> void :
	super ()


	for id in rows:
		rows[id]._o2679aeba()


func refresh_visibility() -> void :

	if not enabled:

		if visible:
			close()

		set_process(false)

		return

	var state: PartyState = StateHub.party


	if not state.in_party or state.members.size() < _o22f7f39a:

		if visible:
			close()

		set_process(false)

		return

	_o2f73af5f.visible = not collapsed


	set_process(_ob99788a6(state) > 0)



	if not visible or fading_out:
		open()


func _exit_tree() -> void :

	if StateHub.party.changed.is_connected(handle_party_changed):
		StateHub.party.changed.disconnect(handle_party_changed)





func _notification(what: int) -> void :


	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		handle_party_changed()








func _process(delta: float) -> void :
	refresh_elapsed += delta


	if refresh_elapsed < _odec53043:
		return

	refresh_elapsed = 0.0

	var state: PartyState = StateHub.party


	if not state.ready_check.is_empty() and not state._oc3b0dcdd():
		state._o9d4df972()


		return

	_o39b4d446(state)
