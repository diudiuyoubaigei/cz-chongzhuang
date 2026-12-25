class_name PartyInvite

extends Menu





























@onready var frame: NinePatchRect = $"Frame"


@onready var container: VBoxContainer = $"Frame/Container"


@onready var title_label: Label = $"Frame/Container/Title"


@onready var details_label: Label = $"Frame/Container/Details"



@onready var countdown: ProgressBar = $"Frame/Container/Countdown"






var current: Dictionary = {}


var queue: Array = []


var expires_at_ms: int = 0


var duration_ms: int = 1






signal profile_requested(target: String)








func _ready() -> void :


	set_process(false)

	container.minimum_size_changed.connect(_o4533428a)

	_o4533428a()

	StateHub.party.changed.connect(handle_party_changed)








func show_invite(info: Dictionary) -> void :



	info.expires_at_ms = Time.get_ticks_msec() + maxi(int(info.get("expires_in_ms", 0)), 1)


	if not current.is_empty():
		queue.append(info)

		return

	_of4bef28a(info)




func _of4bef28a(info: Dictionary) -> void :
	current = info

	render_text(info)


	duration_ms = maxi(int(info.get("expires_in_ms", 0)), 1)
	expires_at_ms = int(info.get("expires_at_ms", 0))

	render_countdown()

	set_process(true)


	if not visible or fading_out:
		open()







func render_text(info: Dictionary) -> void :
	title_label.text = tr("P_INVITE_TITLE") % str(info.get("inviter_name", ""))
	details_label.text = _obefbbba7(info)








func _obefbbba7(info: Dictionary) -> String:
	var details: String = tr("P_INVITE_DETAILS") % [
		int(info.get("inviter_level", 0)), 
		int(info.get("member_count", 0)), 
		int(info.get("capacity", 0)), 
		tr(PartyState._oda5e8c31(int(info.get("loot_mode", Modules.PartyLootMode.Personal))))
	]

	var share_key: String = "P_EXPERIENCE_OFF"


	if info.get("experience_share", false):
		share_key = "P_EXPERIENCE_ON"

	return "%s\n%s" % [details, tr(share_key)]








func _o4533428a() -> void :


	var padding: float = container.offset_top - container.offset_bottom

	frame.offset_bottom = frame.offset_top + container.get_combined_minimum_size().y + padding




func render_countdown() -> int:
	var remaining: int = expires_at_ms - Time.get_ticks_msec()

	countdown.value = clampf(float(remaining) / float(duration_ms), 0.0, 1.0)

	return remaining


func handle_accept_button() -> void :
	send_response(true)

	advance()


func handle_decline_button() -> void :
	send_response(false)

	advance()


func handle_profile_button() -> void :

	if current.is_empty():
		return

	profile_requested.emit(str(current.get("inviter_id", "")))




func send_response(accepted: bool) -> void :
	Network.send(Packets.Party, Opcodes.Party.Respond, {
		"id_string": current.get("inviter_id", ""), 
		"accept_boolean": accepted
	})




func advance() -> void :
	current = {}



	while not queue.is_empty():
		var next: Dictionary = queue.pop_front()


		if int(next.get("expires_at_ms", 0)) - Time.get_ticks_msec() <= 0:
			continue

		_of4bef28a(next)

		return

	set_process(false)

	close()





func handle_party_changed() -> void :

	if not StateHub.party.in_party:
		return

	current = {}
	queue.clear()

	set_process(false)


	if visible:
		close()








func close(_unused = null) -> void :

	if not current.is_empty():
		send_response(false)

	current = {}
	queue.clear()

	set_process(false)

	super.close()


func _exit_tree() -> void :

	if StateHub.party.changed.is_connected(handle_party_changed):
		StateHub.party.changed.disconnect(handle_party_changed)





func _notification(what: int) -> void :


	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready() and not current.is_empty():
		render_text(current)





func _process(_delta: float) -> void :

	if current.is_empty():
		return


	if render_countdown() > 0:
		return



	advance()
