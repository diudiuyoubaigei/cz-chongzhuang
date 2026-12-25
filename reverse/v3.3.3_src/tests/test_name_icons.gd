extends GutTest










var saved_definitions: Dictionary = {}
var saved_font_size: int = 1
var _o686ef336: bool = true
var _o81ef8430: bool = false






const FAMILIES: Dictionary = {
	"test_ladder": {
		"name": "Test Angler", "category": "fishing", "source": "stat", "slot": "chosen", 
		"tiers": [
			{"icon": "interface/badges/wild_fishing_quantity/quantity_1"}, 
			{"icon": "interface/badges/wild_fishing_quantity/quantity_2"}
		]
	}, 
	"test_staff": {
		"name": "Test Staff", "category": "identity", "source": "rank", "slot": "staff", 
		"tiers": [{"icon": "sprites/crowns/moderator", "value": ["MODERATOR"]}]
	}, 
	"test_account": {
		"name": "Test Account", "category": "identity", "source": "account_type", "slot": "account", 
		"tiers": [{"icon": "sprites/crowns/ironman", "value": ["IRONMAN"]}]
	}, 
	"test_no_art": {
		"name": "Test Missing", "category": "events", "source": "grant", 
		"tiers": [{"icon": "interface/badges/no_such_family/none"}]
	}
}


const _o3505cf80: Array = [
	{"family": "test_staff", "tier": 0}, 
	{"family": "test_account", "tier": 0}, 
	{"family": "test_ladder", "tier": 1}
]



const _o8c462214: Array = [
	{"family": "nobody_knows", "tier": 0}, 
	{"family": "test_ladder", "tier": 7}, 
	{"family": "test_account", "tier": 0}, 
	{"family": "test_no_art", "tier": 0}
]


const _o7026bdce: String = "res://images/sprites/crowns/moderator.png"
const _o489167af: String = "res://images/sprites/crowns/ironman.png"
const _ofc17f058: String = "res://images/interface/badges/wild_fishing_quantity/quantity_2.png"


const _o9b3caa80: String = "res://resources/chat/chat_element.tscn"
const _ofcd39658: String = "res://scenes/entities/player.tscn"


const _o89ca83f6: String = "Player Animation"


const SENDER_ID: String = "019f35b5-b76e-7cc8-8bf5-850b2ac8f223"
const SENDER_NAME: String = "Thessaly"


const _o3d2e2f17: int = 1
const _od817c7eb: int = 2








func _o7594f807() -> void :
	saved_definitions = Utils.profile_definitions.duplicate(true)
	saved_font_size = Modules.GameSettings.font_size
	_o686ef336 = Modules.GameSettings.show_name_icons
	_o81ef8430 = Modules.GameSettings.hide_other_names

	Utils.profile_definitions["badges"] = FAMILIES.duplicate(true)
	Utils._o778be3cb += 1

	Modules.GameSettings.font_size = _o3d2e2f17
	Modules.GameSettings.show_name_icons = true
	Modules.GameSettings.hide_other_names = false


func _o8d502f94() -> void :
	Utils.profile_definitions.clear()
	Utils.profile_definitions.merge(saved_definitions)
	Utils._o778be3cb += 1

	Modules.GameSettings.font_size = saved_font_size
	Utils.apply_font_size()
	Modules.GameSettings.show_name_icons = _o686ef336
	Modules.GameSettings.hide_other_names = _o81ef8430




func _o6d1848a0() -> Array[Texture2D]:
	return [load(_o7026bdce), load(_o489167af), load(_ofc17f058)]





func _o9f666833(source: String, icons: Array) -> ChatElement:
	var line: ChatElement = (load(_o9b3caa80) as PackedScene).instantiate() as ChatElement

	add_child_autofree(line)
	line.update(Modules.ChatType.Game, source, "well met", "#ffffff", SENDER_ID, false, 1, icons)

	return line




func _oe12eaf3f(label: RichTextLabel) -> int:
	var text: String = label.get_parsed_text()

	return (text.length() - text.lstrip(" ").length()) / 2







func _oe8085e7c(label: RichTextLabel, count: int, size: int) -> float:
	var font: Font = label.get_theme_font("normal_font")
	var spaced: TextLine = TextLine.new()
	var bare: TextLine = TextLine.new()

	spaced.add_string(ChatElement._o79e65708 + SENDER_NAME, font, size)
	bare.add_string(SENDER_NAME, font, size)

	return count * (size + spaced.get_size().x - bare.get_size().x)



func make_player() -> Player:
	var player: Player = (load(_ofcd39658) as PackedScene).instantiate() as Player
	var rig: PlayerAnimation = player.get_node(_o89ca83f6) as PlayerAnimation


	for stock in [rig.shadow_sprite, rig.base_sprite, rig.mask_sprite]:
		autofree(stock)

	add_child_autofree(player)


	for equipment in rig.equipments.values():
		autofree(equipment)

	for layer in rig.shadow_caster.layers:
		autofree(layer)

	return player





func _obf671b84(instance: String, icons: Array) -> Dictionary:
	return {
		"instance": instance, 
		"x": 10.0, 
		"y": 12.0, 
		"name": SENDER_NAME, 
		"movement_speed": 250, 
		"level": 3, 
		"pvp": false, 
		"rank": Modules.Ranks.None, 
		"account_type": Modules.AccountType.Ironman, 
		"name_icons": icons.duplicate(true), 
		"equipments": {}, 
		"appearance": {}, 
		"guild": {}
	}




func _o2871d3fb(info: EntityInfo) -> Array[Texture2D]:
	var art: Array[Texture2D] = []

	for rect in info.icons_row.get_children():

		if (rect as TextureRect).visible:
			art.append((rect as TextureRect).texture)

	return art




func _oe5b8aafa(icons: Array) -> IncomingPacket:
	var outgoing: OutgoingPacket = OutgoingPacket.new(Packets.Entity)

	outgoing.write_byte(Modules.UpdateFlag.Identity)
	outgoing.write_byte(Modules.Ranks.Moderator)
	outgoing.write_byte(Modules.AccountType.Ironman)
	_o11aac3ec(outgoing, icons)

	return IncomingPacket.new(outgoing.buffer)





static func _o11aac3ec(outgoing: OutgoingPacket, icons: Array) -> void :
	outgoing.write_unsigned_byte(icons.size())

	for icon in icons:
		outgoing.write_string(icon.family)
		outgoing.write_byte(icon.tier)





func _oe1127fb0() -> void :
	var line: ChatElement = _o9f666833(SENDER_NAME, _o3505cf80)
	var plain: ChatElement = _o9f666833(SENDER_NAME, [])

	await wait_process_frames(2)

	assert_eq(line._o3fabbda4, _o6d1848a0(), "the art of every icon, in the order they show")
	assert_eq(_oe12eaf3f(line.message_label), _o3505cf80.size(), "one image per icon ahead of the text")
	assert_true(line.message_label.get_parsed_text().strip_edges().begins_with(SENDER_NAME), "then the name")

	var medium: int = Utils.get_font_size(_o3d2e2f17)

	assert_almost_eq(float(line.message_label.get_line_width(0) - plain.message_label.get_line_width(0)), 
		_oe8085e7c(line.message_label, _o3505cf80.size(), medium), 1.0, "each icon is as tall as the font is big")

	Modules.GameSettings.font_size = _od817c7eb
	Utils.apply_font_size()

	await wait_process_frames(2)

	var large: int = Utils.get_font_size(_od817c7eb)

	assert_almost_eq(float(line.message_label.get_line_width(0) - plain.message_label.get_line_width(0)), 
		_oe8085e7c(line.message_label, _o3505cf80.size(), large), 1.0, "and grows with the font size setting")


func _o6a9220b5() -> void :
	var expected: Array[Texture2D] = [load(_o489167af)]

	assert_eq(Utils._o51c6e871(_o8c462214), expected, "only the icon it can draw")

	var line: ChatElement = _o9f666833(SENDER_NAME, _o8c462214)

	assert_eq(line._o3fabbda4, expected, "the line keeps the one it can draw")
	assert_eq(_oe12eaf3f(line.message_label), 1, "and draws it alone")
	assert_eq(_oe12eaf3f(_o9f666833(SENDER_NAME, []).message_label), 0, "a name without icons draws none")


func _oedc7f90a() -> void :
	var line: ChatElement = _o9f666833("<0,7>-" + SENDER_NAME, [])

	assert_false(line.has_method("update_icon"), "the markup reader is gone")
	assert_true(line._o3fabbda4.is_empty(), "no crown comes out of the source")
	assert_eq(_oe12eaf3f(line.message_label), 0, "so none is drawn")
	assert_false(line._od5964a6f().contains("[img"), "nor put in the markup")

	var global_line: ChatElement = _o9f666833("[Global W1]-" + SENDER_NAME, _o3505cf80)

	assert_eq(_oe12eaf3f(global_line.message_label), _o3505cf80.size(), "a global line draws its icons")
	assert_string_contains(global_line._od5964a6f(), "Global W1] " + SENDER_NAME, "and keeps its world ahead of the name")


func _oca1d2fd0() -> void :
	var line: ChatElement = _o9f666833(SENDER_NAME, _o3505cf80)

	line._o78393696(SENDER_ID, SENDER_NAME)
	line._o61866de8 = true
	line.render()

	assert_eq(_oe12eaf3f(line.message_label), _o3505cf80.size(), "the icons are drawn once, not stacked")
	assert_string_contains(line._od5964a6f(), "[url href=" + ChatElement._oe6498ccc, "with the name a link")




func _of24078c4() -> void :
	var chat: OutgoingPacket = OutgoingPacket.new(Packets.Chat)

	chat.write_byte(Modules.ChatType.Party)
	chat.write_string(SENDER_NAME)
	chat.write_string(SENDER_ID)
	chat.write_string("well met")
	chat.write_string("#ffffff")
	_o11aac3ec(chat, _o3505cf80)

	var chat_packet: IncomingPacket = IncomingPacket.new(chat.buffer)

	assert_eq_deep(ChatHandler.read(chat_packet).name_icons, _o3505cf80)
	assert_eq(chat_packet.remaining(), 0, "every byte of the chat line is read")

	var guild: OutgoingPacket = OutgoingPacket.new(Packets.Guild, Opcodes.Guild.Chat)

	guild.write_short(1)
	guild.write_string("[W1] " + SENDER_NAME)
	guild.write_string("well met")
	guild.write_string("green")
	guild.write_byte(Modules.GuildChatChannel.Guild)
	_o11aac3ec(guild, _o3505cf80)

	var guild_packet: IncomingPacket = IncomingPacket.new(guild.buffer)
	var info: Dictionary = GuildHandler.read(guild_packet)

	assert_eq_deep(info.name_icons, _o3505cf80)
	assert_eq(guild_packet.remaining(), 0, "every byte of the guild line is read")




func _oc1dd4cc3() -> void :
	var player: Player = make_player()

	player._o97410544(_obf671b84("1-a", _o3505cf80))

	assert_true(player.entity_info.icons_row.visible, "the row shows")
	assert_eq(_o2871d3fb(player.entity_info), _o6d1848a0(), "each icon in its place")
	assert_true(player.entity_info._o9a435cac(), "and a speech bubble makes room for it")

	for index in range(_o3505cf80.size(), player.entity_info.icons_row.get_child_count()):
		assert_null((player.entity_info.icons_row.get_child(index) as TextureRect).texture, "slot %d stays empty" % index)


func _o929f7688() -> void :
	var first: Player = make_player()
	var second: Player = make_player()

	first._o97410544(_obf671b84("1-a", _o3505cf80))
	second._o97410544(_obf671b84("1-b", _o3505cf80))

	for index in _o3505cf80.size():
		assert_same(_o2871d3fb(first.entity_info)[index], _o2871d3fb(second.entity_info)[index], 
			"icon %d is one texture on both plates" % index)


func _o42b67d94() -> void :
	var player: Player = make_player()
	var controller: EntityController = autofree(EntityController.new())

	player._o97410544(_obf671b84("1-a", []))

	assert_false(player.entity_info.icons_row.visible, "no icons take no room")

	var payload: IncomingPacket = _oe5b8aafa([_o3505cf80[2], _o3505cf80[0]])

	controller.handle_entity_flags(player, 1, payload)

	var expected: Array[Texture2D] = [load(_ofc17f058), load(_o7026bdce)]

	assert_eq(payload.remaining(), 0, "the whole flag is read")
	assert_eq_deep(player.name_icons, [_o3505cf80[2], _o3505cf80[0]])
	assert_eq(_o2871d3fb(player.entity_info), expected, "the row follows the flag")

	controller.handle_entity_flags(player, 1, _oe5b8aafa([]))

	assert_false(player.entity_info.icons_row.visible, "an empty list clears it")



func _o0a473174() -> void :
	var player: Player = make_player()
	var controller: EntityController = autofree(EntityController.new())
	var saved_instance: String = Modules.INSTANCE
	var saved_account_type: int = StateHub.player.account_type
	var saved_hide_own_name: bool = Modules.GameSettings.hide_own_name

	Modules.INSTANCE = "1-own"
	Modules.GameSettings.hide_own_name = false
	StateHub.player.account_type = Modules.AccountType.Normal

	player._o97410544(_obf671b84(Modules.INSTANCE, [_o3505cf80[2]]))
	player.entity_info._obf551629()

	controller.handle_entity_flags(player, 1, _oe5b8aafa([_o3505cf80[0], _o3505cf80[2]]))

	var expected: Array[Texture2D] = [load(_o7026bdce), load(_ofc17f058)]

	assert_true(player.entity_info.icons_row.visible, "your row shows")
	assert_eq(_o2871d3fb(player.entity_info), expected, "with the icons your flag carries")
	assert_eq(StateHub.player.account_type, Modules.AccountType.Ironman, "and your account type follows it")

	Modules.INSTANCE = saved_instance
	Modules.GameSettings.hide_own_name = saved_hide_own_name
	StateHub.player.account_type = saved_account_type


func _o4aa9b1df() -> void :
	var player: Player = make_player()

	player._o97410544(_obf671b84("1-a", _o3505cf80))
	player.destroy()

	assert_false(player.entity_info.icons_row.visible, "a despawned plate shows no icons")

	for rect in player.entity_info.icons_row.get_children():
		assert_null((rect as TextureRect).texture, "and holds none")

	player._o97410544(_obf671b84("1-b", [_o3505cf80[1]]))

	var expected: Array[Texture2D] = [load(_o489167af)]

	assert_eq(_o2871d3fb(player.entity_info), expected, "the next occupant shows only their own")

	player._o97410544(_obf671b84("1-c", []))

	assert_false(player.entity_info.icons_row.visible, "and one with none shows nothing")



func _o532f5959() -> void :
	var player: Player = make_player()
	var controller: EntityController = autofree(EntityController.new())

	player._o97410544(_obf671b84("1-a", _o3505cf80))
	controller.entities[player.instance] = player

	Modules.GameSettings.show_name_icons = false
	controller._o96383d98()

	assert_false(player.entity_info.icons_row.visible, "the setting hides the row")
	assert_eq(_oe12eaf3f(_o9f666833(SENDER_NAME, _o3505cf80).message_label), _o3505cf80.size(), "the chat keeps its icons")

	Modules.GameSettings.show_name_icons = true
	controller._o96383d98()

	assert_true(player.entity_info.icons_row.visible, "and switched back on, the row returns")

	Modules.GameSettings.hide_other_names = true
	controller._ofcf10533(true)

	assert_false(player.entity_info.icons_row.visible, "hidden names take their icons with them")

	Modules.GameSettings.hide_other_names = false
	controller._ofcf10533(false)

	assert_true(player.entity_info.icons_row.visible, "and bring them back")








class TestThroughTheInterface:
	extends GutTest


	var gui: GUI


	var saved_definitions: Dictionary = {}
	var saved_fade_duration: float = 0.0


	func before_all() -> void :
		saved_fade_duration = Modules.GameSettings.fade_duration
		Modules.GameSettings.fade_duration = 0.0


	func after_all() -> void :
		Modules.GameSettings.fade_duration = saved_fade_duration


	func _o7594f807() -> void :
		saved_definitions = Utils.profile_definitions.duplicate(true)
		Utils.profile_definitions["badges"] = FAMILIES.duplicate(true)
		Utils._o778be3cb += 1

		gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

		_o57cdab87(gui)


	func _o8d502f94() -> void :
		Utils.profile_definitions.clear()
		Utils.profile_definitions.merge(saved_definitions)
		Utils._o778be3cb += 1

		await wait_process_frames(4)






	func _o41ea2b91(chat_type: int, source: String, icons: Array) -> Dictionary:
		return {
			"chat_type": chat_type, 
			"source": source, 
			"username": SENDER_ID, 
			"message": "well met", 
			"colour": "#ffffff", 
			"name_icons": icons.duplicate(true)
		}




	func _o29daa4c1(lines: VBoxContainer) -> ChatElement:
		return lines.get_child(lines.get_child_count() - 1) as ChatElement




	func _oe12eaf3f(label: RichTextLabel) -> int:
		var text: String = label.get_parsed_text()

		return (text.length() - text.lstrip(" ").length()) / 2


	func _o518bd865() -> void :
		var info: Dictionary = _o41ea2b91(Modules.ChatType.Guild, "[W1] " + SENDER_NAME, _o3505cf80)

		info["channel"] = Modules.GuildChatChannel.Guild

		gui.guilds._o469bd163(info.duplicate(true))
		gui.chatbox._o469bd163(info)

		assert_eq(_oe12eaf3f(_o29daa4c1(gui.chatbox.chat_log).message_label), _o3505cf80.size(), "in the chatbox")
		assert_eq(_oe12eaf3f(gui.guilds.guild_info_chat_log), _o3505cf80.size(), "and in the guild panel")


	func _oc01ed4b8() -> void :
		gui.chatbox._o469bd163(_o41ea2b91(Modules.ChatType.Party, SENDER_NAME, _o3505cf80))

		assert_eq(_oe12eaf3f(_o29daa4c1(gui.chatbox.chat_log).message_label), _o3505cf80.size())


	func _oadb83b98() -> void :
		var received: Dictionary = _o41ea2b91(Modules.ChatType.PrivateMessage, "[From " + SENDER_NAME + "]", _o3505cf80)

		received["display_name"] = SENDER_NAME
		gui.chatbox._o469bd163(received)

		assert_eq(_oe12eaf3f(_o29daa4c1(gui.chatbox.chat_log).message_label), _o3505cf80.size(), "the log")
		assert_eq(_oe12eaf3f(_o29daa4c1(gui.chatbox._o93ec8a81).message_label), _o3505cf80.size(), 
			"and the whisper view")

		var sent: Dictionary = _o41ea2b91(Modules.ChatType.PrivateMessage, "[To " + SENDER_NAME + "]", [])

		sent["display_name"] = SENDER_NAME
		gui.chatbox._o469bd163(sent)

		assert_eq(_oe12eaf3f(_o29daa4c1(gui.chatbox.chat_log).message_label), 0, "the echo draws none")


	func _o8c04ccc6() -> void :
		var checkbox: Checkmark = gui.settings.show_name_icons

		assert_eq(checkbox.button_pressed, Modules.GameSettings.show_name_icons, "the box shows the setting")
		assert_true(checkbox.toggled.is_connected(gui.settings.handle_show_name_icons_toggled), "and changes it")
		assert_ne(tr("SHOW_NAME_ICONS"), "SHOW_NAME_ICONS", "the row is named")
