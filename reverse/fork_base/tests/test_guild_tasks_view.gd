extends GutTest










var guilds: Guilds


var saved_fade_duration: float = 0.0
var saved_packer: RefCounted






const PRICE: int = 45
const _od9d94127: int = 6


const _o0c66935a: int = 15
const _o50f84296: int = 60


const _o94b3e575: int = 3600000


const _o6a217ad7: Array[String] = ["OFFERS", "PURCHASE", "SLOTS", "PROGRESS", "REWARDS", "LEVELS", "GIVE_UP"]








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration



func _o7594f807() -> void :
	saved_packer = Network.packer
	Network.packer = IdentityPacker.new()

	var state: GuildState = StateHub.guild

	state.in_guild = true
	state.type = Modules.GuildType.Competitive
	state.permissions = 1 << Modules.GuildPermission.AcceptGuildTasks
	state.task_purchase_price = PRICE
	state.task_purchase_size = _od9d94127
	state.task_refresh_due = now() + 6 * _o94b3e575

	guilds = (load("res://scenes/gui/elements/guilds.tscn") as PackedScene).instantiate() as Guilds

	add_child_autofree(guilds)

	guilds.visible = true
	guilds.overview.hide()
	guilds.guild_info.show()
	guilds._o505c149d("tasks")

	Network.send_queue.clear()


func _o8d502f94() -> void :
	StateHub.guild.clear()

	Network.send_queue.clear()
	Network.packer = saved_packer


	await wait_process_frames(2)


func now() -> int:
	return int(Time.get_unix_time_from_system() * 1000.0)


func _o36364348() -> Array[int]:
	var prices: Array[int] = []

	for sealed in Network.send_queue:
		var packet: IncomingPacket = IncomingPacket.new(sealed)


		if packet.id != Packets.Guild or packet.read_byte() != Opcodes.Guild.TaskPurchase:
			continue

		prices.append(packet.read_int())

	return prices





func _oac28c52a(text: String, detail: String) -> void :
	assert_eq(guilds.task_purchase_tooltip.text, text, detail + ", on the button")
	assert_eq(guilds._ob9aa34d9.text, text, detail + ", on the readout")




func _o787154b4() -> void :
	guilds.refresh_task_purchase_controls()

	assert_false(guilds.task_purchase_button.disabled, "the button is open")
	assert_eq(guilds.task_purchase_button.text, tr("GUILD_TASK_PURCHASE") % PRICE, "captioned with the price")
	assert_eq(guilds.task_purchase_size_label.text, tr("GUILD_TASK_PURCHASE_SIZE") % _od9d94127, "the readout says how many")
	_oac28c52a(tr("GUILD_TASK_PURCHASE_TOOLTIP") % [_od9d94127, PRICE, _o0c66935a, _o50f84296], 
		"the tooltip quotes the size, the price, the step and the ceiling")


func _o0be1d6e2() -> void :
	StateHub.guild.permissions = 0

	guilds.refresh_task_purchase_controls()

	assert_true(guilds.task_purchase_button.disabled, "the button is shut")
	assert_eq(guilds.task_purchase_size_label.text, tr("GUILD_TASK_PURCHASE_SIZE") % _od9d94127, "the readout still counts")
	_oac28c52a(tr("GUILD_TASK_PURCHASE_RIGHT_TOOLTIP"), "the tooltip names the right")


func _o33efffcc() -> void :
	StateHub.guild.task_purchase_size = 0

	guilds.refresh_task_purchase_controls()

	assert_true(guilds.task_purchase_button.disabled, "the button is shut")
	assert_eq(guilds.task_purchase_size_label.text, tr("GUILD_TASK_PURCHASE_NONE"), "the readout says none are left")
	_oac28c52a(tr("GUILD_TASK_PURCHASE_NONE_TOOLTIP"), "the tooltip says why")



func _oddf20b96() -> void :
	guilds.refresh_task_purchase_controls()

	assert_false(guilds.task_purchase_button.disabled, "open while the set is hours away")

	StateHub.guild.task_refresh_due = now() - 1000

	guilds._od17c547f()

	assert_true(guilds.task_purchase_button.disabled, "shut once the set falls due")
	assert_eq(guilds.task_refresh_label.text, tr("GUILD_TASK_REFRESH_SOON"), "while the countdown says it is coming")
	_oac28c52a(tr("GUILD_TASK_PURCHASE_TOOLTIP") % [_od9d94127, PRICE, _o0c66935a, _o50f84296], 
		"the tooltip still explains the purchase")

	StateHub.guild.task_refresh_due = now() + 12 * _o94b3e575

	guilds._o338bc3cf()

	assert_false(guilds.task_purchase_button.disabled, "the fresh board opens it again")



func _oef2f272b() -> void :
	guilds.refresh_task_purchase_controls()
	guilds.task_purchase_button.pressed.emit()

	var remaining: int = StateHub.guild.task_refresh_due - now()
	var named: Array[String] = [
		tr("GUILD_TASK_PURCHASE_CONFIRM") % [_od9d94127, PRICE, Utils._of3bb28bf(remaining)], 
		tr("GUILD_TASK_PURCHASE_CONFIRM") % [_od9d94127, PRICE, Utils._of3bb28bf(remaining + 1000)]
	]

	assert_true(guilds.task_purchase_confirm.visible, "the confirmation opens")
	assert_has(named, guilds._oe38e9ee5.text, "naming the set, the price and the time left")

	guilds.task_purchase_confirm.accepted.emit()

	assert_false(guilds.task_purchase_confirm.visible, "the confirmation closes")
	assert_eq(_o36364348(), [PRICE] as Array[int], "one purchase goes, at the price shown")
	assert_true(guilds.task_purchase_button.disabled, "the bar waits for the answer")

	guilds._o338bc3cf()

	assert_false(guilds.task_purchase_button.disabled, "the board is the answer")


func _obb79938b() -> void :
	guilds.task_purchase_button.pressed.emit()
	guilds.task_purchase_confirm.accepted.emit()

	assert_true(guilds.task_purchase_button.disabled, "the bar waits for the answer")

	guilds.handle_error({})

	assert_false(guilds.task_purchase_button.disabled, "the refusal frees it")



func _o011a2604() -> void :
	guilds.task_purchase_button.pressed.emit()

	StateHub.guild.task_purchase_price = _o50f84296

	guilds.task_purchase_confirm.accepted.emit()

	assert_eq(_o36364348(), [PRICE] as Array[int], "the named price goes, not the new one")


func _o55defb0f() -> void :
	guilds.task_purchase_button.pressed.emit()
	guilds.task_purchase_confirm.declined.emit()

	assert_false(guilds.task_purchase_confirm.visible, "the confirmation closes")
	assert_eq(_o36364348(), [] as Array[int], "and nothing is bought")
	assert_false(guilds.task_purchase_button.disabled, "the bar stays open")




func _o76628ed5() -> void :
	var state: GuildState = StateHub.guild

	state.permissions |= 1 << Modules.GuildPermission.PurchaseTaskSlot
	state.task_slot_entitlement = 4
	state.task_slot_max = 15

	guilds._o64114c0f()

	assert_eq(guilds._o9d0b3719.text, tr("GUILD_TASK_SLOTS_TOOLTIP") % 15, "the counter quotes the ceiling")
	assert_eq(guilds._o1135777f.text, 
		tr("GUILD_TASK_SLOT_BUY_TOOLTIP") % [guilds._oe11229b0(4), Guilds._o6d31eae3], 
		"the buy button quotes the cost and the step")




func _o01a54828() -> void :
	assert_true(guilds.task_info_button.visible, "up on the Tasks view")

	guilds._o505c149d("chat")

	assert_false(guilds.task_info_button.visible, "gone on another view")

	guilds._o505c149d("tasks")
	guilds.guild_info.hide()

	assert_false(guilds.task_info_button.visible, "gone once the guild view is")


func _o67fdc496() -> void :
	guilds.task_info_button.pressed.emit()

	assert_true(guilds.task_info_popup.visible, "the popup opens")
	assert_true(guilds._o036b8348(), "as one of the panel popups, so the frame dims")

	guilds.task_info_popup._oca25c803().accepted.emit()

	assert_false(guilds.task_info_popup.visible, "its button closes it")
	assert_false(guilds._o036b8348(), "and the frame comes back")


func _o29e06c42() -> void :
	var list: Node = guilds.task_info_popup.get_node("Frame/Container/Content/Body/Scroll/List")

	assert_eq(list.get_child_count(), _o6a217ad7.size(), "one section per rule")

	for index in range(mini(list.get_child_count(), _o6a217ad7.size())):
		var section: Node = list.get_child(index)
		var key: String = "GUILD_TASK_INFO_" + _o6a217ad7[index]

		assert_eq((section.get_node("Header/Label") as Label).text, key + "_TITLE", "%s is titled" % section.name)
		assert_eq((section.get_node("Body/Label") as Label).text, key, "%s explains its rule" % section.name)




func _o8631ce12() -> void :
	var row: GuildTaskElement = _oe1d12dc5()

	row.update(_obe6c957a(Modules.GuildTaskCategory.Killing, ["chicken", "chick"], 45), -1, true)

	assert_eq(row.tooltip.text, tr("GUILD_TASK_OFFER_TOOLTIP") % [tr("GUILD_TASK_HOW_KILLING"), 150, 10], 
		"the sentence for its category, then the reward and the level")
	assert_eq(row.detail_label.text, tr("GUILD_TASK_DETAIL") % [tr("GUILD_TASK_CATEGORY_KILLING"), 10, 150], 
		"the category, the level and the reward")


func _obc664475() -> void :
	var row: GuildTaskElement = _oe1d12dc5()
	var mode: String = tr("GUILD_WAR_MODE_CAPTURE_THE_FLAG")

	row.update(_obe6c957a(Modules.GuildTaskCategory.GuildWar, ["capture_the_flag"], 1), -1, true)

	assert_eq(row.name_label.text, tr("GUILD_TASK_NAME") % [mode, 1], "named by its mode")
	assert_eq(row.tooltip.text, tr("GUILD_TASK_OFFER_TOOLTIP") % [tr("GUILD_TASK_HOW_GUILD_WAR_MODE") % mode, 150, 10], 
		"and the tooltip names the mode that counts")


func _o7694d21d() -> void :
	var row: GuildTaskElement = _oe1d12dc5()
	var slot: Dictionary = _obe6c957a(Modules.GuildTaskCategory.GuildWar, ["any"], 3)

	slot.merge({"occupied": true, "target": 3, "progress": 1, "contributions": [], "expires_at": 0})

	row.update(slot, 0, true)

	assert_eq(row.name_label.text, tr("GUILD_TASK_NAME") % [tr("GUILD_TASK_WAR_ANY"), 3], "named as any war mode")
	assert_eq(row.tooltip.text, tr("GUILD_TASK_SLOT_TOOLTIP") % [tr("GUILD_TASK_HOW_GUILD_WAR"), 150], 
		"and the tooltip counts every rated war")


func _oe1d12dc5() -> GuildTaskElement:
	var row: GuildTaskElement = (load("res://resources/guilds/guild_task_element.tscn") as PackedScene).instantiate() as GuildTaskElement

	add_child_autofree(row)

	return row






func _obe6c957a(category: int, targets: Array, count: int) -> Dictionary:
	return {
		"task_key": "guild_task", "category": category, "target_keys": targets, "required_count": count, 
		"level_requirement": 10, "difficulty_tier": 2, "guild_experience": 150, "points_reward": 15
	}






class IdentityPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
