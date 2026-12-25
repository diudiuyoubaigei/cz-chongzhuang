extends GutTest










var guilds: Guilds


var saved_fade_duration: float = 0.0
var saved_packer: RefCounted






const _o1d8d1f45: int = 86400000








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration


func _o7594f807() -> void :
	saved_packer = Network.packer
	Network.packer = IdentityPacker.new()

	var _0: GuildState = StateHub.guild

	_0.in_guild = true
	_0.name = "Lanterns"

	guilds = (load("res://scenes/gui/elements/guilds.tscn") as PackedScene).instantiate() as Guilds

	add_child_autofree(guilds)

	guilds.visible = true
	guilds.overview.hide()
	guilds.guild_info.show()
	guilds._o505c149d("info")

	Network.send_queue.clear()


func _o8d502f94() -> void :
	StateHub.guild.clear()

	Network.send_queue.clear()
	Network.packer = saved_packer


	await wait_process_frames(2)


func now() -> int:
	return int(Time.get_unix_time_from_system() * 1000.0)




func _ob9e0f595(_1: int) -> IncomingPacket:
	var _2: OutgoingPacket = OutgoingPacket.new(Packets.Guild)

	_2.write_byte(Opcodes.Guild.DisbandDate)
	_2.write_long(_1)

	return IncomingPacket.new(_2.buffer)




func receive(_3: int) -> void :
	StateHub.guild.apply(GuildHandler.read(_ob9e0f595(_3)))




func _o47c89c53() -> void :
	var _4: int = now() + 10 * _o1d8d1f45
	var _5: IncomingPacket = _ob9e0f595(_4)
	var _6: Dictionary = GuildHandler.read(_5)

	assert_eq(_6.opcode, Opcodes.Guild.DisbandDate, "the opcode")
	assert_eq(_6.disband_at, _4, "the date")
	assert_eq(_5.position, _5.buffer.size(), "nothing left unread")


func _o092f3205() -> void :
	var _7: int = now() + 10 * _o1d8d1f45

	receive(_7)

	assert_eq(StateHub.guild.disband_at, _7, "stored")

	receive(0)

	assert_eq(StateHub.guild.disband_at, 0, "cleared when the leader returns")


func _oa52740f1() -> void :
	receive(now() + 10 * _o1d8d1f45)

	StateHub.guild.apply({"opcode": Opcodes.Guild.Leave, "username": Modules.USERNAME})

	assert_eq(StateHub.guild.disband_at, 0, "reset with the guild")




func _off299609() -> void :
	receive(0)

	assert_false(guilds._o8ad52096.visible, "hidden")


func _o9db5d999() -> void :
	var _8: int = now() + 10 * _o1d8d1f45

	receive(_8)

	var _9: String = Utils._o3b94163b(_8).get_slice(" ", 0)

	assert_true(guilds._o8ad52096.visible, "shown")
	assert_eq(guilds.disband_warning_text.text, tr("GUILD_DISBAND_WARNING") % _9, "names the date")
	assert_false(":" in guilds.disband_warning_text.text, "no time of day")


func _o23f6eae8() -> void :
	receive(now() + 10 * _o1d8d1f45)

	StateHub.guild.disband_at = now() - 1000

	guilds._o74fd39f2()

	assert_true(guilds._o8ad52096.visible, "still shown")
	assert_eq(guilds.disband_warning_text.text, tr("GUILD_DISBAND_WARNING_OVERDUE"), "overdue line")


func _o3e97640d() -> void :
	receive(now() + 10 * _o1d8d1f45)

	StateHub.guild.info_sections = [
		{"section": Modules.GuildInfoSection.Chronicle, "enabled": true}, 
		{"section": Modules.GuildInfoSection.About, "enabled": true}, 
		{"section": Modules.GuildInfoSection.Motd, "enabled": false}
	]

	guilds._o0dbd23fe(StateHub.guild)

	var _10: Control = guilds._ob96f86d5[Modules.GuildInfoSection.Chronicle]

	assert_eq(guilds._o8ad52096.get_index(), 0, "the warning is first")
	assert_eq(_10.get_index(), 1, "the guild's first block follows it")
	assert_true(guilds._o8ad52096.visible, "and is still shown")






class IdentityPacker extends RefCounted:



	func pack(_11: PackedByteArray) -> PackedByteArray:
		return _11
