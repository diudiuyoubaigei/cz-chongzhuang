extends Node















var player: PlayerState = PlayerState.new()


var inventory: InventoryState = InventoryState.new()


var equipment: EquipmentState = EquipmentState.new()


var skills: SkillsState = SkillsState.new()


var social: SocialState = SocialState.new()


var guild: GuildState = GuildState.new()


var party: PartyState = PartyState.new()


var adventuring: AdventuringState = AdventuringState.new()


var store: StoreState = StoreState.new()


var fishing: FishingState = FishingState.new()


var vehicle: VehicleState = VehicleState.new()


var colosseum: ColosseumState = ColosseumState.new()


var auto_loot: AutoLootState = AutoLootState.new()


var profile: ProfileState = ProfileState.new()


var markers: MarkerState = MarkerState.new()


var tablets: TabletState = TabletState.new()


var quest_stages: QuestStageData = QuestStageData.new()


var lessons: LessonState = LessonState.new()


var event: EventState = EventState.new()



var camera_path_bounds: Dictionary = {}




var pets: Dictionary = {}


var _o1b5342b0: int = _o8159f5ee



var _o76d6ef83: String = PetFormation.TRAIL
var _od650a7c6: Array[String] = []



var _ob54e031b: bool = false




var viewed_profile: Dictionary = {}




var _o5e128806: Dictionary = {}



var pending_friend_status: Array[Dictionary] = []




var _o20b9070e: bool = false












var _od14b0115: Dictionary = {}







const _o708ab3e1: float = 0.05


const _oe91b690f: String = "res://scenes/entities/ability_sheet.tscn"



const _o0cbf7535: String = "dash_kick"
const _ob2e5d8e1: String = "dash_streak"
const _od6a36664: String = "dash_skid"



const _o1d17c563: int = 200



const _oab2f3d76: float = 0.1






const _o97cda69b: float = 3.0



const _od15629ba: float = 0.7


const _o217210d0: float = 1.0



const PARTY_CHAT_COLOUR: String = "#e600ff"



const _o2937d8dd: float = 0.1


const _o8159f5ee: int = 1


const _ocf99907c: String = "housing:ROOMMATE_INVITE_RECEIVED"



const _o10e60675: Dictionary = {
	Enums.ContainerType.CosmeticBank: "cosmetic_bank"
}






signal pets_changed




signal pet_changed(id: int)




signal camera_path_requested(key: String)




signal camera_path_started(key: String)




signal camera_path_ended(key: String)








func _ready() -> void :


	NetEvents.points_changed.connect(_o23420ca9)

	NetEvents.social_updated.connect(_oaa7f190e)

	NetEvents.notification_received.connect(_o2fc84c8c)
	NetEvents.minigame_received.connect(_o269bfe9a)
	NetEvents.lootbag_received.connect(_o578739bb)
	NetEvents.prompt_received.connect(_o9c88c5d7)
	NetEvents.party_updated.connect(_odd0158df)
	NetEvents.request_received.connect(_ob48983a0)
	NetEvents.tasks_received.connect(_o6479eedd)
	NetEvents.hotbar_received.connect(_oed965459)
	NetEvents.billboard_received.connect(_ode3b0ece)
	NetEvents.wishingwell_received.connect(_o41164bac)
	NetEvents.atm_received.connect(_oab123773)
	NetEvents.diurnal_received.connect(_oced12922)
	NetEvents.crafting_received.connect(_o86e2bab3)
	NetEvents.divinity_received.connect(_o609afae1)
	NetEvents.appearance_received.connect(_o72a83ce3)
	NetEvents.exchange_received.connect(_o43e36672)
	NetEvents.experiencelamp_received.connect(_od7b178a3)
	NetEvents.spellbook_received.connect(_o8f927236)
	NetEvents.globalchat_received.connect(_o905bbb52)
	NetEvents.emoji_received.connect(_o64cf75dd)
	NetEvents.totalweight_received.connect(_o1dfc6ce9)
	NetEvents.dice_received.connect(_o647b6a9c)
	NetEvents.interface_received.connect(_occ050942)
	NetEvents.profile_view_received.connect(_o59491a6c)
	NetEvents.profile_state_received.connect(_ofb8fc0fe)
	NetEvents.profile_unlocked.connect(_oe26e8fd2)
	NetEvents.profile_definitions_received.connect(_o6f38244b)
	NetEvents.pet_state_received.connect(_oe7cb99de)
	NetEvents.pet_updated.connect(_ob04466aa)
	NetEvents.pet_info_received.connect(_o06cb034b)
	NetEvents.pet_keeper_received.connect(_oc5b44ac5)
	NetEvents.enchant_received.connect(_ofd2de010)
	NetEvents.collectionlog_received.connect(_oe0036ecd)
	NetEvents.chat_received.connect(_o611ca5f7)
	NetEvents.store_updated.connect(_oac2e30ea)
	NetEvents.guild_updated.connect(_oea45f630)
	NetEvents.guild_war_updated.connect(_o1eb59209)
	NetEvents.settings_received.connect(_ob0743c9a)
	NetEvents.adventuring_updated.connect(_o2e338516)
	NetEvents.housing_updated.connect(_o5725ef3c)
	NetEvents.progression_updated.connect(_o3e810b68)
	NetEvents.quest_received.connect(_o3e723b1d)
	NetEvents.player_updated.connect(_oae6e9000)
	NetEvents.effect_received.connect(_o1a43180e)
	NetEvents.command_received.connect(_o99213700)
	NetEvents.logout_received.connect(_o1eb1d897)
	NetEvents.dialogue_received.connect(_o0bde752f)
	NetEvents.skill_updated.connect(_o5fbecbf2)
	NetEvents.warp_received.connect(_occ55dec3)
	NetEvents.sound_received.connect(_od1a1141e)
	NetEvents.equipment_updated.connect(_ob566aeff)
	NetEvents.containerpacket_received.connect(_oe06144a2)
	NetEvents.trade_updated.connect(_o8fe2e441)
	NetEvents.pointer_received.connect(_o5fee8a58)
	NetEvents.death_received.connect(_o98c2185d)
	NetEvents.respawn_received.connect(_o8e333833)
	NetEvents.bubble_received.connect(_oad914253)
	NetEvents.npc_received.connect(_o78a25992)
	NetEvents.heal_received.connect(_od9167af7)
	NetEvents.target_received.connect(_o4c1cdefa)
	NetEvents.poison_received.connect(_oa61de479)
	NetEvents.ability_received.connect(_o51f08849)
	NetEvents.area_received.connect(_o30ca6abe)
	NetEvents.duel_received.connect(_o73b20b27)
	NetEvents.hit_received.connect(_obb338848)
	NetEvents.animationpacket_received.connect(_oac5b4111)
	NetEvents.teleport_received.connect(_o903918a4)
	NetEvents.teleporter_received.connect(_o8f8f8281)
	NetEvents.entity_received.connect(_oba980118)
	NetEvents.fishing_received.connect(_o53175e65)
	NetEvents.vehicle_received.connect(_o4f7dd8c3)
	NetEvents.marker_received.connect(_o579768bb)
	NetEvents.repair_received.connect(_o4a7cbebe)
	NetEvents.gift_exchange_received.connect(_ob73c281d)
	NetEvents.lesson_received.connect(_ob67201f9)
	NetEvents.event_received.connect(_o960ba753)
	NetEvents.camera_received.connect(_o3705f2e4)









func _o23420ca9(instance: String, point: Dictionary) -> void :
	if instance != Modules.INSTANCE:
		return

	player._ocaa6dcdb(point.type, point.value, point.max_value)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return



	match point.type:
		Modules.PointsType.Health:
			game.player.health = point.value
			game.player.max_health = point.max_value
			game.player.update_health(point.value, point.max_value)

		Modules.PointsType.Stamina:
			game.interface.athletics._o7563d975(point.value, point.max_value)



func _oaa7f190e(info: Dictionary) -> void :
	social.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	if info.opcode == Opcodes.Social.List:
		flush_friend_status_chat(game)


	if info.opcode == Opcodes.Social.Status and Modules.GameSettings.show_friends_notification:
		emit_friend_status_chat(game, info)



func emit_friend_status_chat(game: GameBase, info: Dictionary) -> void :

	if not social.loaded:
		pending_friend_status.append(info)

		return

	var friend_name: String = _o031b0a57(game, str(info.username))


	if friend_name.is_empty():
		return

	var key: String = "misc:FRIEND_LOGGED_OUT;username=" if info.server_id == -1 else "misc:FRIEND_LOGGED_IN;username="

	game.interface.chatbox._o469bd163({
		"source": "SERVER", 
		"message": Utils._o21becd7d(key + friend_name), 
		"colour": "aqua", 
		"chat_type": Modules.ChatType.Game, 
		"target": info.username
	})


func flush_friend_status_chat(game: GameBase) -> void :
	var held: Array[Dictionary] = pending_friend_status.duplicate()

	pending_friend_status.clear()

	for info in held:
		emit_friend_status_chat(game, info)






func _o031b0a57(game: GameBase, username: String) -> String:
	var friend_element: Control = game.interface.social._o49a2be7f(username.to_lower())


	if friend_element:
		return friend_element._o9a0d7d08()

	var entry_name: String = str(social.friends.get(username.to_lower(), {}).get("display_name", ""))


	if not entry_name.is_empty():
		return Utils._o8a5fe642(entry_name)

	return "" if Utils._oc51bb254(username) else Utils._o8a5fe642(username)



func _o2fc84c8c(info: Dictionary) -> void :

	if info.opcode == Opcodes.Notification.Interface and str(info.get("key", "")) == ProfileState._o667acdb6:
		profile._o1fd39c30()

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Notification.Text:
			if not "message" in info:
				Log.error("Received invalid notification packet.", "State")
				return

			if str(info.message).begins_with("housing:"):

				game.interface.housing.notice_heard.emit(str(info.message))


				if game.interface.housing._oc65b6d46(str(info.message)):
					return

			game.interface.chatbox._o469bd163(info)

		Opcodes.Notification.Banner:
			if not info.sound_effect.is_empty():
				game.audio.play_ui_sfx(info.sound_effect)


			game.interface.handle_banner(game.interface.housing._o204365d0(str(info.message)), info.colour, info.duration)



			if colosseum._of556b47f(str(info.message)):
				echo_banner_to_chat(game, info)

		Opcodes.Notification.VolatileBanner:
			game.interface.handle_volatile_banner(info.message, info.colour, info.duration)

		Opcodes.Notification.Interface:
			handle_interface_notification(game, info)





func echo_banner_to_chat(game: GameBase, info: Dictionary) -> void :
	for line in str(info.message).split("\n", false):
		game.interface.chatbox._o469bd163({
			"source": "SERVER", 
			"message": line, 
			"colour": info.colour, 
			"chat_type": Modules.ChatType.Game, 
			"target": ""
		})







func handle_interface_notification(game: GameBase, info: Dictionary) -> void :
	var host: Control = _obf17bc4b(game, String(info.key))


	if host:
		host.show_notification(info.message, info.colour)
		return

	game.interface.chatbox._o469bd163({
		"source": "SERVER", 
		"message": info.message, 
		"colour": info.colour, 
		"chat_type": Modules.ChatType.Game, 
		"target": ""
	})










func _obf17bc4b(game: GameBase, key: String) -> Control:
	if not game.interface._o1083f69a(key):
		return null

	var interface: Node = game.interface.interfaces[key]

	if not interface.has_method("is_menu") or not interface.visible:
		return null


	if key == "inventory":
		for companion_key in game.interface._o517d93ef:
			var companion: Control = game.interface.interfaces.get(companion_key) as Control


			if companion and companion.visible and companion._o67871f8a():
				return companion

	return interface as Control



func _o21be16e8() -> void :
	reset()

	_o20b9070e = true



func _ocb1277de() -> void :

	if not _o20b9070e:
		reset()

	_o20b9070e = false




func reset() -> void :
	player.clear()
	inventory.clear()
	equipment.clear()
	skills.clear()
	social.clear()
	guild.clear()
	party.clear()
	adventuring.clear()
	store.clear()
	fishing.clear()
	vehicle.clear()
	auto_loot.clear()
	profile.clear()
	markers.clear()
	tablets.clear()
	colosseum.clear()
	quest_stages.clear()
	lessons.clear()
	event.clear()
	pets.clear()
	_o5e128806.clear()
	pending_friend_status.clear()

	viewed_profile = {}
	_o1b5342b0 = _o8159f5ee
	_o76d6ef83 = PetFormation.TRAIL
	_od650a7c6.clear()
	_ob54e031b = false



func _o51b65a8f(instance: String, riders: Array) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	_od0b96e3f(game, {"instance": instance, "riders": riders})


func _oe4cc8d9e(instance: String) -> bool:
	for crew in _o5e128806.values():
		if crew.has(instance):
			return true

	return false


func _o113c0d02(instance: String) -> String:
	for hull in _o5e128806:
		if _o5e128806[hull].has(instance):
			return hull

	return ""





func _od0b96e3f(game: GameBase, info: Dictionary) -> void :
	var previous: Dictionary = _o5e128806.get(info.instance, {})
	var current: Dictionary = {}
	var deck: Boat = game.entities.find(info.instance) as Boat


	var hidden: bool = deck != null and deck.piloted

	for rider in info.riders:
		current[rider.instance] = true

		var joined: Character = game.entities.find(rider.instance) as Character

		if joined:
			joined.visible = not hidden
			joined.animation._o527ac7e0(true)



			if joined.movement_controller and rider.instance != Modules.INSTANCE:
				joined.movement_controller._of58a443f(true)

	for instance in previous:
		if current.has(instance):
			continue

		var left: Character = game.entities.find(instance) as Character

		if left:
			left.visible = true
			left.animation._o527ac7e0(false)

			if left.movement_controller:
				left.movement_controller._of58a443f(false)

	_o5e128806[info.instance] = current



func _o37e01c24(game: GameBase, instance: String) -> void :
	for rider_instance in _o5e128806.get(instance, {}):
		var rider: Character = game.entities.find(rider_instance) as Character

		if rider:
			rider.visible = true
			rider.animation._o527ac7e0(false)

			if rider.movement_controller:
				rider.movement_controller._of58a443f(false)

	_o5e128806.erase(instance)



func _o269bfe9a(info: Dictionary) -> void :
	var was_on_floor: bool = colosseum._o6f7eabf6()


	colosseum.apply(info)


	if was_on_floor and not colosseum._o6f7eabf6():
		clear_floor_telegraphs()
		_occa8b972()


func clear_floor_telegraphs() -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null or game._oa536d1bc == null:
		return

	game._oa536d1bc.clear_all()



func _occa8b972() -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null or game.map == null:
		return

	game.map._oeed732a0()




func _o578739bb(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.LootBag.Open:




			game.interface.hide_all(["inventory", "loot_bag"])


			game.interface.loot_bag.display(info.items)

		Opcodes.LootBag.Take:

			game.interface.loot_bag._o3be3e8a5(info.index)

		Opcodes.LootBag.Close:
			game.interface.loot_bag.close()


func _o9c88c5d7(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return




	game.interface.prompt.reset()



	if game.interface._occcf7c12():
		game.interface._obf97d10e(info)

		return



	if _o68e60377(info):
		route_roommate_invite(game, info)

		return


	game.interface.hide_all()

	game.interface.prompt.display(info)




func _o68e60377(info: Dictionary) -> bool:
	return int(info.get("type", 0)) == Modules.PromptType.Housing and str(info.get("text", "")).begins_with(_ocf99907c)






func route_roommate_invite(game: GameBase, info: Dictionary) -> void :
	var panel: Object = _o20dfec9b()

	if panel == null or not panel.has_method("show_roommate_invite"):
		game.interface.prompt.display(info)

		return

	var owner_name: String = str(Utils._o56132f10(str(info.text)).get("username", ""))
	var invite: Dictionary = {"instance": str(info.key), "name": owner_name}
	var owner: Player = _o30cb0b11(game, owner_name)

	if owner != null:
		invite.appearance = owner._oa562541a()
		invite.equipment = owner._o6787fa8e()

	panel.show_roommate_invite(invite)





func _o30cb0b11(game: GameBase, display_name: String) -> Player:
	for entity in game.entities.entity_list:
		if entity.is_player() and str(entity.display_name).to_lower() == display_name.to_lower():
			return entity as Player

	return null



func _odd0158df(info: Dictionary) -> void :

	if info.opcode == Opcodes.Party.Invite:
		show_party_invite(info)
		return

	party.apply(info)


	if info.opcode == Opcodes.Party.Loot:
		emit_party_loot_chat(info)


	if info.opcode == Opcodes.Party.Ready:
		route_ready_check(info)





func route_ready_check(info: Dictionary) -> void :
	var panel: Object = _o20dfec9b()


	if panel == null or not panel.has_method("show_ready_check"):
		return

	var member_id: String = str(info.get("member_id", ""))


	if int(info.get("state", Modules.PartyReadyState.Start)) == Modules.PartyReadyState.Start:
		if member_id != Modules.USERNAME:
			panel.show_ready_check({
				"instance": member_id, 
				"name": str(party._o52722c65(member_id).get("name", "")), 
				"expires_in_ms": int(info.get("expires_in_ms", 0))
			})

		return


	if member_id == Modules.USERNAME:
		panel._ocdfb1bde()



func show_party_invite(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	var panel: Object = game.interface.get("party_invite")


	if panel == null or not panel.has_method("show_invite"):
		return

	panel.show_invite(info)



func _ob48983a0(info: Dictionary) -> void :
	var panel: Object = _o20dfec9b()


	if panel == null:
		return

	match info.opcode:
		Opcodes.Request.Show:
			panel.show_request(info)

		Opcodes.Request.Cancel:
			panel._o6dd25483(info)







func _o20dfec9b() -> Object:
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return null

	var panel: Object = game.interface.get("request_prompt")

	if panel == null or not panel.has_method("show_request"):
		return null

	return panel



func emit_party_loot_chat(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	var recipient: String = str(party._o52722c65(str(info.get("recipient_id", ""))).get("name", ""))
	var mob_name: String = str(Utils._o70ed786d(str(info.get("mob_key", ""))).get("name", ""))



	if recipient.is_empty():
		return

	_ocf208ba4(game, tr("P_LOOT_LINE") % [recipient, mob_name])

	for item in info.get("items", []):
		var definition: Dictionary = Utils._o18db31c8(str(item.get("key", "")))


		if int(definition.get("rarity", Modules.ItemRarity.Common)) < Modules.ItemRarity.Rare:
			continue

		_ocf208ba4(game, tr("P_LOOT_ITEM_LINE") % [recipient, _obc59eb86(definition, int(item.get("count", 1)))])



func _obc59eb86(definition: Dictionary, count: int) -> String:
	var item_name: String = str(definition.get("name", ""))


	if count <= 1:
		return item_name

	return tr("ENTITY_ITEM_COUNT") % [item_name, Utils._o1d4231fd(count)]


func _ocf208ba4(game: GameBase, message: String) -> void :
	game.interface.chatbox._o469bd163({
		"source": "SERVER", 
		"message": message, 
		"colour": PARTY_CHAT_COLOUR, 
		"chat_type": Modules.ChatType.Party, 
		"target": ""
	})


func _o6479eedd(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Tasks.Sync:
			game.interface.tasks._o6501f302(info)


func _oed965459(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Hotbar.Update:
			game.interface.hotbar.handle_update(info.slot)

		Opcodes.Hotbar.Sync:
			game.interface.hotbar._o4d545da6(info.slots)


func _ode3b0ece(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Billboard.Open:
			game.interface.billboard.display(info.titles)

		Opcodes.Billboard.Select:
			game.interface.billboard.select(info)



func _o41164bac(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.WishingWell.Open:
			game.interface.hide_all()
			game.interface.wishing_well.display(info)

		Opcodes.WishingWell.Update:
			game.interface.wishing_well._oe6213f85(info)



func _oab123773(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.ATM.Select:
			game.interface.atm.handle_select(info)

		Opcodes.ATM.Undo:
			game.interface.atm._o9f6bdf37()



func _oced12922(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	game._o67bce6a1(info.progress)





func _o86e2bab3(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Crafting.Open:

			if not "type" in info or not "previews" in info:
				return Log.error("Received invalid crafting packet.", "State")


			game.interface.crafting._o9921f526 = game.interface._o15869abc(info.type)


			game.interface.hide_all()

			game.interface.crafting.display(info.type, info.previews)


		Opcodes.Crafting.Select:
			game.interface.crafting.handle_select(info)

		Opcodes.Crafting.Craft:

			if not "instance" in info or not "key" in info or not "count" in info or not "total" in info or not "duration" in info or not "type" in info:
				return


			if Modules.GameSettings.hide_others_crafting and info.instance != Modules.INSTANCE:
				return



			if info.instance == Modules.INSTANCE and info.count > 0 and info.type not in [Modules.Skills.Mining, Modules.Skills.Lumberjacking, Modules.Skills.Fishing, Modules.Skills.Foraging]:
				game.audio._o52df62b6(Modules.Skills.keys()[info.type].to_lower(), game.player.position)


			var entity = game.entities.find(info.instance)

			if entity:
				entity.entity_info._oecc1abbe(info.key, int(info.count), int(info.total), int(info.duration), info.type)




func _o609afae1(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Divinity.Toggle:
			game.interface.divinity._oec91322d(info)
			game.interface.hotbar._od042b162(info)


			if game.player:
				var key: String
				if info.get("depleted", false): key = "misc/divinity_depleted"
				elif info.get("status", false): key = "misc/divinity_on"
				else: key = "misc/divinity_off"

				game.audio.play_ui_sfx(key)

		Opcodes.Divinity.Select:
			if "index" in info:
				game.interface.divinity_altar.handle_select(info.index)




func _o72a83ce3(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Appearance.Update:
			game.player.animation.update_appearance(info)
			game.player._o32aef861(info.get("nightcap", ""))



	player.apply({"appearance": game.player._oa562541a()})


	game.interface._o672a5163(game.player._o6787fa8e(), game.player._oa562541a())





func _o43e36672(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Exchange.Open:
			game.interface.hide_all(["inventory"])


			game.interface.exchange._oed13398f(info.token_cost)


			game.interface.exchange._o7af29edc(info.max_offers)

			game.interface.exchange.set_tax_rate(info.tax_basis_points)

			if "offers" in info:
				game.interface.exchange.display(info.offers)

		Opcodes.Exchange.Depth:
			game.interface.exchange._ob4c4c596(info)

		Opcodes.Exchange.Update:
			game.interface.exchange.handle_update(info)

		Opcodes.Exchange.Token:
			game.interface.exchange._oed13398f(info.token_cost)


			game.interface.exchange._o7af29edc(info.max_offers)

		Opcodes.Exchange.Browse:
			game.interface.exchange._oa434955b(info.listings)

		Opcodes.Exchange.Orders:
			game.interface.exchange._o336676b4(info)

		Opcodes.Exchange.Trades:
			game.interface.exchange._oe3624e76(info)

		Opcodes.Exchange.Stats:
			game.interface.exchange._o64210a80(info)

		Opcodes.Exchange.Chart:
			game.interface.exchange._o4ed292e7(info)



func _od7b178a3(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	if not "type" in info:
		return


	game.interface.hide_all()

	game.interface.experience_lamp.display(info.type)



func _o8f927236(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.SpellBook.Select:

			if info.key.is_empty():
				game.interface.abilities._o4cfd0005()
			else:
				game.interface.abilities._od5b8e042(info.key)

		Opcodes.SpellBook.Deselect:
			game.interface.abilities._o4cfd0005()

		Opcodes.SpellBook.Cooldown:
			game.interface.abilities._od1b0062b(info)
			game.interface.hotbar._od1b0062b(info)


func _o905bbb52(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.GlobalChat.Sync:
			game.interface.chatbox._o2eb6659e(info.time)



func _o64cf75dd(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	game.player.rank = info.rank
	game.interface.chatbox._o41d01876(game.player._o7cca90d3())
	game.interface.chatbox._o8415d3d8(info.emojis)



func _o1dfc6ce9(info: Dictionary) -> void :
	player.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	game.interface.profile.equipment_page._o58010f6b(info.total_weight)


func _o647b6a9c(_info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	game.interface.dice.show()




func _occ050942(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	if not game.interface._o1083f69a(info.identifier):
		return Log.error("Interface packet has provided an invalid identifier.", "State")

	match info.opcode:
		Opcodes.Interface.Open:
			var ignores: Array[String] = []
			var interface: Node = game.interface.interfaces[info.identifier]




			if interface.visible:
				Network.send(Packets.Interface, Opcodes.Interface.Open, {"key_string" = info.identifier})

				return



			if interface.has_method("is_menu") and interface._o67871f8a():
				ignores.append("inventory")

			game.interface.hide_all(ignores)

			game.interface.toggle(info.identifier)

		Opcodes.Interface.Close:
			game.interface.hide_interface(info.identifier)




func _o59491a6c(info: Dictionary) -> void :

	if info.reason == Enums.ProfileRefusal.None:
		viewed_profile = info

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return



	if info.reason == Enums.ProfileRefusal.None and not info.own:
		game.interface.profile._o2b2ab286 = _ofcb0617f(game, info.display_name)

	game.interface._o24b6273e(info)






func _ofcb0617f(game: GameBase, display_name: String) -> String:
	for entity in game.entities.entity_list:

		if entity.is_player() and entity.display_name == display_name:
			return entity.instance

	return ""



func _ofb8fc0fe(info: Dictionary) -> void :
	profile.apply(info)




func _oe26e8fd2(info: Dictionary) -> void :
	profile.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	game.interface._od532e393(info)



func _o6f38244b(info: Dictionary) -> void :
	var definitions: Dictionary = info.get("definitions", {})


	if definitions.is_empty():
		return

	Utils._o69bab479(definitions)

	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	game.interface.profile._o57a69efe()






func _oe7cb99de(info: Dictionary) -> void :
	pets.clear()

	for entry in info.get("pets", []):
		pets[int(entry.id)] = entry

	_o1b5342b0 = int(info.get("summon_cap", _o8159f5ee))
	_o76d6ef83 = str(info.get("formation", PetFormation.TRAIL))
	_od650a7c6.assign(info.get("formations", []))
	_ob54e031b = bool(info.get("formation_random", false))

	pets_changed.emit()





func _ob04466aa(info: Dictionary) -> void :
	var entry: Dictionary = info.get("pet", {})
	var id: int = int(entry.get("id", PetHandler._o45c397c3))


	if id == PetHandler._o45c397c3:
		return

	var joined: bool = not pets.has(id)

	pets[id] = entry

	pet_changed.emit(id)


	if joined:
		pets_changed.emit()




func _o06cb034b(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	var pet: Pet = game.entities.find(str(info.get("instance", ""))) as Pet


	if pet == null:
		return

	pet.set_identity(str(info.get("name", "")), int(info.get("level", pet.level)))
	pet._oc6866f4a(int(info.get("slot", pet.formation_slot)), str(info.get("formation", pet.formation)))





func _oc5b44ac5(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null:
		return

	game.interface._o96b5375f(int(info.get("view", Enums.PetKeeperView.Register)))



func _ofd2de010(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Enchant.Select:
			game.interface.enchanter.handle_select(info.index, info.is_shard, info.is_disenchant)

		Opcodes.Enchant.Odds:
			game.interface.enchanter._o0d457cef(info)

		Opcodes.Enchant.AutoPreview:
			game.interface.enchanter._obe3c0b9f(info)

		Opcodes.Enchant.AutoProgress:
			game.interface.enchanter._oecc1abbe(info)

		Opcodes.Enchant.AutoEnd:
			game.interface.enchanter._oa8f0c1f2(info)




func _oe0036ecd(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.CollectionLog.List:
			game.interface.collection_log.handle_list(info.entries)

		Opcodes.CollectionLog.Statistics:
			game.interface.collection_log._o3dce6ff2(info)


			game.interface.profile._o3dce6ff2(info)

		Opcodes.CollectionLog.Completed:
			game.interface.collection_log._od2ed71ab(info.entry)

		Opcodes.CollectionLog.Rarity:
			game.interface.collection_log._oc57b4b72(info)

		Opcodes.CollectionLog.Unlock:
			game.interface.collection_log._offaca9fd(info)

		Opcodes.CollectionLog.Catchup:
			game.interface.collection_log._o7a0f3999(info)

		Opcodes.CollectionLog.Fish:
			game.interface.collection_log._ofb0bf12b(info.entry)

		Opcodes.CollectionLog.Colosseum:
			game.interface.collection_log._o04c696e9(info.colosseum)



func _o611ca5f7(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return



	var username: String = info.username


	if social._o8c85bb01(username):
		return


	if info.chat_type == Modules.ChatType.PrivateMessage and username != Modules.USERNAME:
		game.audio.play_ui_sfx("misc/private_message")


	game.interface.chatbox._o469bd163(info)






func _oac2e30ea(info: Dictionary) -> void :
	store.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	var store_interface = game.interface.store




	if info.opcode == Opcodes.Store.Global:
		store_interface._o56995e5a(info)
		return


	var currency: String = info.get("currency", store.currency)


	if currency == "token":
		store_interface = game.interface.in_app_store
	elif currency == "adventuringtoken":
		store_interface = game.interface.adventuring_store
	elif currency == "trophytoken":
		store_interface = game.interface.trophy_store
	elif info.get("virtual", store._o330ba77a):
		store_interface = game.interface.token_store


	if store_interface == game.interface.in_app_store and info.opcode in [Opcodes.Store.Buy, Opcodes.Store.Select, Opcodes.Store.Undo]:
		return

	match info.opcode:
		Opcodes.Store.Open:

			if not store_interface.visible:
				game.interface.hide_all(["inventory"])
				store_interface.display()

			store_interface._o420b3907(info)

		Opcodes.Store.Buy:
			store_interface._ob2ca23ae(info)

		Opcodes.Store.Update:
			store_interface.handle_update(info)

		Opcodes.Store.Select:
			store_interface.handle_select(info)

		Opcodes.Store.Undo:
			store_interface._o9f6bdf37()


		Opcodes.Store.Restrictions:
			game.interface.in_app_store._o5c8d8ee2(info)


		Opcodes.Store.Featured:
			game.interface.in_app_store._o4e04b863(info)



func _oea45f630(info: Dictionary) -> void :
	guild.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return



	match info.opcode:
		Opcodes.Guild.Login:
			game.interface.guilds._o2fb03648()


			game.player.entity_info._oe15ef717(info)


			game.entities._o3dd3d308()

		Opcodes.Guild.Leave:

			if not "username" in info or info.username == Modules.USERNAME:
				game.interface.guilds._o56fc8f7f()

			if "username" in info and info.username == Modules.USERNAME:
				game.player.entity_info._oe15ef717({})

				game.entities._o3dd3d308()

		Opcodes.Guild.Area:


			if info.get("open", false):
				game.interface.hide_all(["guild_housing"])
				game.interface.guild_housing.open()

		Opcodes.Guild.BankState:


			if info.get("open", false):
				game.interface.hide_all(["guild_bank"])
				game.interface.guild_bank.open()

		Opcodes.Guild.Error:



			if game.interface.guild_bank.visible:
				game.interface.guild_bank.show_notification(Utils._o21becd7d(info.get("message", "")))
			elif game.interface.guild_housing.visible:
				game.interface.guild_housing.show_notification(Utils._o21becd7d(info.get("message", "")))
			elif game.interface.guild_war.visible:
				game.interface.guild_war.show_notification(Utils._o21becd7d(info.get("message", "")))
			else:
				game.interface.guilds.handle_error(info)

		Opcodes.Guild.Permissions:

			game.interface.guilds._o2a80be20()

		Opcodes.Guild.Chat:

			if int(info.get("channel", Modules.GuildChatChannel.Guild)) == Modules.GuildChatChannel.Officer:
				info.colour = Modules._od49123a8



			game.interface.guilds._o469bd163(info.duplicate())
			game.interface.chatbox._o469bd163(info)



func _o1eb59209(info: Dictionary) -> void :
	guild._obcf934ff(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.GuildWar.Open:
			game.interface.hide_all(["guild_war"])
			game.interface.guild_war.open()

		Opcodes.GuildWar.Portal:



			if not game.interface.guild_war_portal.visible:
				game.interface.hide_all(["guild_war_portal"])
				game.interface.guild_war_portal.open()

		Opcodes.GuildWar.Challenge:
			game.interface.guild_war._oe034e242()

		Opcodes.GuildWar.End:
			game.interface.guild_war._o1493f442()



func _ob0743c9a(info: Dictionary) -> void :

	auto_loot.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Settings.Batch:
			sync_checkmark(game.interface.settings.guild_invites, info.guild_invites)
			sync_checkmark(game.interface.settings.party_invites, info.party_invites)
			sync_checkmark(game.interface.settings.server_messages, info.server_messages)
			game.interface.action_buttons._od48491fd(info.auto_retaliate)
			sync_checkmark(game.interface.settings.show_objective_tracker, info.objective_tracker)
			game.interface.quest_tracker._o4bb1408c(info.objective_tracker)
			sync_checkmark(game.interface.settings.friend_requests, info.friend_requests)
			sync_checkmark(game.interface.crafting.lectern_toggle, info.lectern_to_map)


			game.interface.quest_tracker._o2d8a275c()



			game.interface.skill_tracker._o57c8b62b(info.get("skill_tracker_pins", []))

		Opcodes.Settings.SkillTrackerPins:
			game.interface.skill_tracker._o57c8b62b(info.get("pins", []))

		Opcodes.Settings.ObjectiveTracker:
			sync_checkmark(game.interface.settings.show_objective_tracker, info.state)
			game.interface.quest_tracker._o4bb1408c(info.state)

		Opcodes.Settings.GuildInvites:
			sync_checkmark(game.interface.settings.guild_invites, info.state)

		Opcodes.Settings.PartyInvites:
			sync_checkmark(game.interface.settings.party_invites, info.state)

		Opcodes.Settings.FriendRequests:
			sync_checkmark(game.interface.settings.friend_requests, info.state)

		Opcodes.Settings.LecternToMap:
			sync_checkmark(game.interface.crafting.lectern_toggle, info.state)

		Opcodes.Settings.ServerMessages:
			sync_checkmark(game.interface.settings.server_messages, info.state)

		Opcodes.Settings.AutoRetaliate:
			game.interface.action_buttons._od48491fd(info.state)

		Opcodes.Settings.TaskNotifications:
			game.interface.tasks._oec91322d(info.state)









func sync_checkmark(checkmark: Checkmark, state: bool) -> void :
	checkmark.set_pressed_no_signal(state)
	checkmark.refresh_texture()




func _o2e338516(info: Dictionary) -> void :
	adventuring.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return



	match info.opcode:
		Opcodes.Adventuring.Open:

			game.interface.hide_all()
			game.interface.adventuring.open()

		Opcodes.Adventuring.Complete:

			game.interface.adventuring.handle_complete(info)

		Opcodes.Adventuring.Timer:

			game.interface.adventuring._ofc845a1a(info)

		Opcodes.Adventuring.ToggleGroup:

			if not info.get("success", false):
				game.interface.adventuring._od7073b89(info)

		Opcodes.Adventuring.DailyLimit:

			game.interface.adventuring._o3e0250e0()

		Opcodes.Adventuring.GroupInvite:

			route_group_task_invite(info)






func route_group_task_invite(info: Dictionary) -> void :
	var panel: Object = _o20dfec9b()


	if panel == null or not panel.has_method("show_group_task_invite"):
		return

	var game: GameBase = get_tree().current_scene as GameBase
	var board: Object = game.interface.adventuring
	var target_name: String = board._odd1b320c(str(info.get("target_key", "")))

	panel.show_group_task_invite({
		"instance": str(info.get("instance", "")), 
		"name": str(info.get("name", "")), 
		"details": board._od7516c17(int(info.get("category", 0)), int(info.get("required_count", 0)), target_name), 
		"expires_in_ms": int(info.get("expires_in_ms", 0))
	})





func _o5725ef3c(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Housing.Enter:

			game.map._oac8cb5ee = true


			game.interface.hide_all()
			game.interface.handle_housing_skill_level_update()

			game.interface.housing._o1505f0a4(info)
			game.interface.housing_hud._obb288dc1(info.comfort)
			game.build_controller.wreath_layer._o17d1c1ec(info.decorated)

		Opcodes.Housing.HouseStats:
			game.interface.housing_hud._obb288dc1(info.comfort)
			game.build_controller.wreath_layer._o17d1c1ec(info.decorated)

		Opcodes.Housing.Privacy:
			game.interface.housing._of2eda2ad(info.privacy)

		Opcodes.Housing.BlueprintList:
			game.interface.housing_hud._oc6a44ed7(info.blueprints)

		Opcodes.Housing.BlueprintCost:
			game.interface.housing_hud._o05bd950a(info)

		Opcodes.Housing.Portal:

			if not game.interface.house_portal.visible:
				game.interface.hide_all(["house_portal"])

			game.interface.house_portal.display(info)

		Opcodes.Housing.PortalRename:
			game.interface.house_portal._o7eb75bae(info.refusal)

		Opcodes.Housing.Leave:

			game.interface.housing._o7bdd5628()

		Opcodes.Housing.SpawnPoint:

			game.interface.housing.spawn_position = Vector2i(info.x, info.y)
			game.build_controller._o2bfab3e8(Vector2i(info.x, info.y))

		Opcodes.Housing.Update:

			game.interface.housing._o40de09fd(info)

		Opcodes.Housing.Batch:

			game.interface.housing._odd985a65(info)

			if info.has_result:
				game.build_controller._o8e06a24d(info)

		Opcodes.Housing.Error:

			if "message" in info:
				game.interface.handle_banner(Utils._o21becd7d(info.message), "#ff4444", 5)

		Opcodes.Housing.VisitorUpdate:
			game.interface.housing._ob42a797b(info)

		Opcodes.Housing.RoommateUpdate:

			game.interface.housing._od82b5f91(info)

		Opcodes.Housing.PortalInfo:

			game.interface.housing._oe353ea05(info.roommate_owner, info.get("roommate_owner_display_name", ""))
			game.interface.housing._o461852a8(info.unlocked_recipes, info.built_unique_decorations)

			if info.open_interface:
				game.interface.housing.open()


		Opcodes.Housing.FavoriteList:

			game.interface.housing._o5e97dcca(info)

		Opcodes.Housing.PublicHousesList:

			game.interface.housing._o2877ee51(info)

		Opcodes.Housing.RecentVisits:

			game.interface.housing._oad96bb38(info)

		Opcodes.Housing.SearchHouses:

			game.interface.housing._oe7f9edb0(info)

		Opcodes.Housing.RateHouse:

			game.interface.housing._o979b2f2f(info)

		Opcodes.Housing.LockDeposit:

			game.interface.decoration_storage._o3905cecf(info.access_level, info.can_toggle, info.allowed_players)

		Opcodes.Housing.LockWithdraw:

			game.interface.decoration_storage._o61614909(info.access_level, info.can_toggle, info.allowed_players)



func _o3e810b68(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Achievement.Batch:
			game.interface.achievements._od2f5c703(info.achievements)

		Opcodes.Achievement.Progress:
			game.interface.achievements._oecc1abbe(info)









func _o3e723b1d(info: Dictionary) -> void :
	quest_stages.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Quest.Batch:
			game.interface.quests._od2f5c703(info.quests)

		Opcodes.Quest.Progress:
			game.interface.quests._o5bd42967(info.quest)

		Opcodes.Quest.Track:
			NetEvents.quest_tracked.emit(info.keys)

		Opcodes.Quest.Definition:
			game.interface.quests._o62c9ea2b(info.key, quest_stages._o709c30f0(info.key))




func _oae6e9000(info: Dictionary) -> void :
	player.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	Modules.ADMIN = info.rank == Modules.Ranks.Admin
	Modules.RANK = info.rank
	Modules._o2344158c = info.active_subscription

	game.player.rank = info.rank
	game.player.membership_expiration_time = info.membership_expiration


	game.player.entity_info._o56d99039(info.rank)




func _o1a43180e(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Effect.Add:
			game.player._oe69c2c5c(info.type)


			game.interface.bars.add_effect_element(info.type)


			if info.type == Modules.Effects.Running:
				game.interface.athletics._o65889b77(true)

		Opcodes.Effect.Remove:
			game.player._o90cd75b7(info.type)


			if info.type == Modules.Effects.Running:
				game.interface.athletics._o65889b77(false)


			game.interface.bars._oc3ffd809(info.type)

		Opcodes.Effect.Update:

			if not "effects" in info:
				return Log.error("Received invalid effect packet batch information.", "State")


			game.interface.bars._o73459fff(info.effects)


			for effect in info.effects:
				game.player._oc5716182(effect.type, effect.remaining_time, effect.total_time)



func _o99213700(info: Dictionary) -> void :


	if info.opcode == Opcodes.Command.List:
		Modules._o3921a4bc = info.commands
		return

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Command.Close:
			get_tree().quit()




func _o1eb1d897(_info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	Network.close(false)



func _o0bde752f(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	var dialogue: Control = game.interface.dialogue_choice

	match info.opcode:
		Opcodes.Dialogue.Open:

			var entity = game.entities.find(info.source)


			if entity:
				game.player.set_orientation(Utils.get_orientation(game.player.grid_position, entity.grid_position))

			dialogue._o84622311(info, entity)

		Opcodes.Dialogue.Continue, Opcodes.Dialogue.Choice:
			dialogue._oe638f84c(info)

		Opcodes.Dialogue.Close:
			dialogue.handle_close()





func _o5fbecbf2(info: Dictionary) -> void :


	var previous_experience: int = 0

	if info.opcode == Opcodes.Skill.Update and "type" in info:
		previous_experience = skills._oc82a004c(info.type).get("experience", 0)

	skills.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Skill.Batch:



			game.interface.profile._oaa186ab5(info.combat_level)


			for skill in info.skills:
				if skill.type == Modules.Skills.Divinity:
					game.interface.divinity._o582d7c4e(skill)

		Opcodes.Skill.Update:

			if info.with_hitsplat:
				var experience_diff: int = skills._oc82a004c(info.type).get("experience", 0) - previous_experience
				game.player._o4dc1c826("experience", info.type, experience_diff)


			if info.type == Modules.Skills.Divinity:
				game.interface.divinity._o582d7c4e(info)



func _occ55dec3(info: Dictionary) -> void :

	if info.get("opcode", -1) == Opcodes.Warp.Sync:
		return




func _od1a1141e(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Sound.Play:

			var is_local: bool = info.instance.is_empty() or info.instance == Modules.INSTANCE


			if not is_local and not Modules.GameSettings.hear_other_combat:
				return


			var sound_position: Vector2 = game.player.position if game.player else Vector2.ZERO

			if not info.instance.is_empty():
				var entity: EntityBase = game.entities.find(info.instance)
				if entity:
					sound_position = entity.position

			game.audio._o935eda86(info.key, sound_position)









func _ob566aeff(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:

		equipment.apply(info)
		return

	match info.opcode:
		Opcodes.Equipment.Equip:

			game.player.animation.equip(info.type, info)


			if info.type == Modules.Equipment.Mount:
				game.interface.action_buttons._o365b98ee(true)

		Opcodes.Equipment.Unequip:

			game.player.animation.unequip(info.type, info.count)


			if info.type == Modules.Equipment.Mount:
				game.interface.action_buttons._o365b98ee(false)

		Opcodes.Equipment.Style:

			game.player.attack_range = info.attack_range


			game.player.attack_speed = info.get("attack_speed", game.player.attack_speed)


			game.player.animation._oa5a863da(info.attack_style)


			game.interface.action_buttons._oa5a863da(info.attack_style)
			return

		Opcodes.Equipment.Mount:

			if not "state" in info or not "instance" in info:
				return

			var entity: EntityBase = game.entities.find(info.instance)


			if entity and entity.instance == Modules.INSTANCE:
				game.audio._o6654c614()
				game.interface.action_buttons._o365b98ee(info.state)


			entity.animation._o752eeb3b(info.state)
			return

		Opcodes.Equipment.Durability:
			game.player.animation._o2b5a44c7(info.type, info.durability)

		Opcodes.Equipment.SetBonus:

			equipment.apply(info)
			return

		Opcodes.Equipment.Hold:

			var holder: Player = game.entities.find(info.instance) as Player


			if holder:
				holder.animation._ob6d7ccbb(info.key)

			return


	var equipments: Array[Dictionary] = game.player._o6787fa8e()

	equipment.apply({"equipments": equipments})



	if (info.opcode == Opcodes.Equipment.Equip or info.opcode == Opcodes.Equipment.Unequip) and info.get("type", -1) != Modules.Equipment.Arrows:
		game.audio._o98c73443(info.type, info.opcode == Opcodes.Equipment.Equip)


	game.interface._o672a5163(equipments, game.player._oa562541a())


	game._o99b8dd69()






func _oe06144a2(info: Dictionary) -> void :
	inventory.apply(info)
	tablets.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	var container_node: Control = game.interface._od50a7dd2(info.type)

	match info.opcode:

		Opcodes.ContainerOpcode.Load:
			match info.type:
				Modules.ContainerType.Bank:
					container_node.load(info.size, info.tab_count)
				Modules.ContainerType.Decoration:
					container_node.load(info.size, info.tab_count, info.max_stack_size)
				Modules.ContainerType.BoatHold:
					container_node.load(info.size, info.tab_count, info.max_stack_size)
				Modules.ContainerType.PetPack:
					container_node.load(info.size, info.tab_count)


		Opcodes.ContainerOpcode.Batch:

			if info.type == Modules.ContainerType.Bank:
				game.interface.hide_all(["inventory"], true)
				game.interface.bank.display()


			elif info.type == Modules.ContainerType.Decoration:
				game.interface.hide_all(["inventory"], true)
				game.interface.decoration_storage.display()



			elif info.type == Modules.ContainerType.BoatHold:
				game.interface.hide_all(["inventory"], true)
				game.interface.boat_hold.display()


			elif info.type == Modules.ContainerType.PetPack:
				game.interface.pet_pack.display()


			container_node._obb391281(info.slots)


			container_node.updated.emit(info.type, "")

		Opcodes.ContainerOpcode.SlotLock:
			if info.type != Modules.ContainerType.Inventory:
				return Log.error("Received invalid slot lock packet type.", "State")

			container_node._o0a9639d3(info.index, info.locked)

		Opcodes.ContainerOpcode.Token:
			if info.type != Modules.ContainerType.Bank:
				return Log.error("Received invalid token packet type.", "State")


			game.interface.bank._o74a644c6(info.gold_cost, info.token_cost)

		Opcodes.ContainerOpcode.Resize:
			if info.type != Modules.ContainerType.Bank:
				return Log.error("Received invalid resize packet type.", "State")

			game.interface.bank._ofe8506a9(info.size)

		Opcodes.ContainerOpcode.Update:

			if info.type in Enums._o4c906f8f:
				var catalog: Control = _od2b9e867(game, info.type)


				if catalog:
					catalog._o057c20dd(info.item_key, info.quantity)
			else:

				for update_info in info.updates:

					if update_info.flag == Modules.ContainerUpdateFlag.Purge:
						container_node.clear()
						continue


					if update_info.flag == Modules.ContainerUpdateFlag.Shift:
						container_node.shift_slot(update_info.from, update_info.to)
						continue


					if info.type == Modules.ContainerType.Bank:
						container_node.set_slot(update_info.slot)
					elif info.type == Modules.ContainerType.Inventory:
						container_node.set_slot(update_info.slot)
					elif info.type == Modules.ContainerType.Decoration:
						container_node.set_slot(update_info.slot)
					elif info.type == Modules.ContainerType.BoatHold:
						container_node.set_slot(update_info.slot)
					elif info.type == Modules.ContainerType.PetPack:
						container_node.set_slot(update_info.slot)

		Opcodes.ContainerOpcode.Open:
			var catalog: Control = _od2b9e867(game, info.type)

			if catalog:

				game.interface.hide_all([], true)


				catalog.display()
				catalog._of1748c7c(info.ownership)


	if info.type == Modules.ContainerType.Inventory:
		game.interface._o24d39a55()

		game.interface._od6b454d1(game.interface.inventory._oc4ad1091())






func _od2b9e867(game: GameBase, type: int) -> Control:
	var panel: String = _o10e60675.get(type, "")


	if panel.is_empty():
		return null

	return game.interface.get(panel) as Control




func _o8fe2e441(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Trade.Open:
			var other_player: EntityBase = game.entities.find(info.instance)


			if not other_player:
				return Log.error("Received invalid trade packet, player not found.", "State")


			game.interface.hide_all(["inventory"])

			game.interface.trade.display(other_player.display_name)

		Opcodes.Trade.Close:
			game.interface.trade.close(false)

		Opcodes.Trade.Select:

			game.interface.trade.handle_select(info.index, info.count)

		Opcodes.Trade.Add:

			game.interface.trade.add_item(info)

		Opcodes.Trade.Remove:

			game.interface.trade.remove_item(info.instance, info.index)

		Opcodes.Trade.Accept:

			game.interface.trade._oca2c9af9(info.message)

		Opcodes.Trade.Stage:

			game.interface.trade._o5ee0127f(info.stage)






func _o5fee8a58(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return



	if info.opcode != Opcodes.Pointer.Relative:
		game.pointers.clean()


	match info.opcode:
		Opcodes.Pointer.Entity:
			var entity = game.entities._o87f4fcb8(info)


			if entity:
				game.pointers.add_pointer(entity.instance, entity.global_position, entity)
			else:
				game.pointers.add_pointer(info.instance, MapParser._o66ae2dbe(Vector2i(info.x, info.y)))

		Opcodes.Pointer.Location:

			game.pointers.add_pointer(str(info.x) + "-" + str(info.y), MapParser._o66ae2dbe(Vector2i(info.x, info.y)))

		Opcodes.Pointer.List:

			for coordinate in info.list:
				game.pointers.add_pointer(str(coordinate.x) + "-" + str(coordinate.y), MapParser._o66ae2dbe(Vector2i(coordinate.x, coordinate.y)))

		Opcodes.Pointer.Relative:
			game.interface._of093bd8a(info.key)

		Opcodes.Pointer.Mobs:
			game.pointers._o2c818f59(info.key, _ob02dc455(info))

		Opcodes.Pointer.Resources:
			game.pointers._ob96693af(info.key, _ob02dc455(info))

		Opcodes.Pointer.Clear:
			game.pointers.clean()






static func _ob02dc455(info: Dictionary) -> Rect2i:
	return Rect2i(Vector2i(info.x1, info.y1), Vector2i(info.x2 - info.x1 + 1, info.y2 - info.y1 + 1))




func _o98c2185d(_info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	game.interface.hide_all([])
	game.interface.hide_interface("inventory")



	game.interface.guild_housing._o3ea2ed09()


	game.entities.hide()
	game.entities._o549582a1(false)


	game.interface.death.show()


	Modules.DEAD = true
	game.player.dead = true
	game.player._of2ca9b23()
	game.interface.bars._of2ca9b23()





func _o8e333833(_info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	await get_tree().create_timer(_od15629ba).timeout


	game.entities.show()
	game.entities._o549582a1(true)



	player._ocaa6dcdb(Modules.PointsType.Health, player.max_health, player.max_health)
	player._ocaa6dcdb(Modules.PointsType.Mana, player.max_mana, player.max_mana)
	player._ocaa6dcdb(Modules.PointsType.Divinity, player.max_divinity, player.max_divinity)


	game.interface.bars.reset()


	Modules.DEAD = false
	game.player.dead = false
	game.player._of2ca9b23()

	game.player.entity_info._o70de402a()

	game.interface.bars._of2ca9b23()




func _oad914253(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Bubble.Entity:
			var entity: EntityBase = game.entities.find(info.instance)

			if entity:


				if entity.is_player() and social._o74c9f20e(entity.display_name):
					return



				entity._o07268b42(info.message)

		Opcodes.Bubble.Position:
			game._o156bc363(info)




func _o78a25992(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	var entity = game.entities._o87f4fcb8(info)


	if entity:
		game.player.set_orientation(Utils.get_orientation(game.player.grid_position, entity.grid_position))


	if not "instance" in info:
		return Log.error("Received invalid NPC packet.", "State")


	if info.text == "":
		game.interface.npc_dialogue.close()
		return


	if not entity:
		return Log.error("Could not find entity to talk to given instance.", "State")


	if entity.is_npc():
		game.interface.npc_dialogue._o4d8626ae(entity._o1767e437())


	game.interface.npc_dialogue._od86f5164(info)



func _od9167af7(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	var entity = game.entities._o87f4fcb8(info)


	if not entity:
		return Log.error("Received invalid heal packet.", "State")


	if not "type" in info or not "amount" in info:
		return Log.error("Heal packet does not contain the necessary information.", "State")


	if info.type == Modules.PointsType.Stamina:
		return


	match info.type:
		Modules.PointsType.Health:

			entity._o4dc1c826("healing", Modules.Hits.Heal, info.amount, ["health"])

		Modules.PointsType.Mana:

			entity._o4dc1c826("healing", Modules.Hits.Mana, info.amount, ["mana"])

		Modules.PointsType.Divinity:

			entity._o4dc1c826("healing", Modules.Hits.Divinity, info.amount, ["divinity"])


	entity._oddc1c760()






func _o4c1cdefa(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null or info.opcode != Opcodes.Target.None:
		return


	if game.target == null or game.target.instance != info.instance:
		return

	game.clear_target()



func _oa61de479(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	game.interface.bars._o2e7d955f(info.type != Modules.PoisonType.None)






func _o51f08849(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Ability.Add:

			game.interface._o4036abd1(info.key, info.slot)

		Opcodes.Ability.Cooldown:
			game.interface.abilities._o7f820a83(info)
			game.interface.hotbar._o7f820a83(info)

		Opcodes.Ability.Active:

			game.interface.hotbar._ocdc1dac4(info)

		Opcodes.Ability.Channel:

			handle_ability_channel(info)

		Opcodes.Ability.Vfx:

			handle_ability_vfx(info)

		Opcodes.Ability.Telegraph:

			handle_ability_telegraph(info)

		Opcodes.Ability.TelegraphClear:

			game._oa536d1bc._ob5497c6f(info.get("owner_instance", ""))

		Opcodes.Ability.Dash:

			handle_ability_dash(info)

		Opcodes.Ability.Lunge:

			handle_ability_lunge(info)

		Opcodes.Ability.TalentState:



			game.interface.ability_workbench._o075fa9b9(info)
			game.interface.abilities._o075fa9b9(AbilityCatalog._o1227e79c(info.get("allocations", {}), info.get("free", true)))

		Opcodes.Ability.TalentUpdate:


			game.interface.ability_workbench._o03acdfe5(info)
			game.interface.abilities._o03acdfe5(info.get("key", ""), game.interface.ability_workbench._o5ecb88e5(info.get("key", "")))

		Opcodes.Ability.PointEarned:

			game.interface.ability_workbench._o6dbaeedd(info)

		Opcodes.Ability.WorkbenchOpen:



			game.interface.ability_workbench._o34acd417(info)
			game.interface.abilities._o075fa9b9(AbilityCatalog._o1227e79c(info.get("allocations", {}), info.get("free", true)))


func _o324b8905(path: String) -> PackedScene:
	if path in _od14b0115:
		return _od14b0115[path]

	var scene: PackedScene = load(path)

	_od14b0115[path] = scene

	return scene



func handle_ability_channel(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	var entity = game.entities.find(info.get("instance", ""))

	if entity == null:
		return


	var existing = entity.get_node_or_null("ChargeRing")

	if existing:
		existing.cancel()


	time_channel_sheets(entity, int(info.get("duration", 0)) / 1000.0)


	if int(info.get("duration", 0)) <= 0:
		return

	var ring: Node2D = _o324b8905("res://scenes/entities/charge_ring.tscn").instantiate()

	ring.name = "ChargeRing"
	entity.add_child(ring)
	ring.start(int(info.duration))





func handle_ability_dash(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	var entity = game.entities.find(info.get("instance", ""))

	if entity == null or not entity.has_method("set_grid_position"):
		return

	var dest_grid: Vector2i = Vector2i(int(info.get("x", 0)), int(info.get("y", 0)))
	var duration_ms: int = int(info.get("duration_ms", 150))






	var controller = entity.movement_controller

	if controller:


		controller._o5325b021()

		controller.stop()
		controller.dashing = true




		if controller.main_player:
			if game.has_combat_target():
				game.clear_target()

			if game._oc172f174 != Vector2i.ZERO:
				game.click_marker.dismiss()
				game._oc172f174 = Vector2i.ZERO




	var start_pos: Vector2 = entity.position
	entity.set_grid_position(dest_grid)
	var dest_pos: Vector2 = entity.position
	entity.position = start_pos

	var duration: float = max(0.05, duration_ms / 1000.0)
	var slide: Tween = entity.create_tween()
	slide.tween_property(entity, "position", dest_pos, duration).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)



	if controller:
		controller.dash_tween = slide
		slide.tween_callback(_ob75f514a.bind(controller, int(info.get("dash_sequence", -1))))


	var thrown: bool = entity is Character and Time.get_ticks_msec() - (entity as Character)._obbb36eea <= _o1d17c563

	_o640ec88c(entity, duration_ms, dest_pos - start_pos, thrown)













func _o640ec88c(entity: Node2D, duration_ms: int, travel: Vector2, thrown: bool = false) -> void :

	if travel.is_zero_approx():
		return

	var angle: float = travel.angle()
	var duration: float = maxf(0.05, duration_ms / 1000.0)
	var start: Vector2 = entity.position
	var existing: Node = _o23d8ff80(entity, _ob2e5d8e1)


	if existing:
		existing.queue_free()

	play_ability_sheet(_o0cbf7535, angle, null, start)


	if not thrown:
		var streak: AbilitySheet = play_ability_sheet(_ob2e5d8e1, angle, entity, start)

		if streak:
			streak._o7d50260b(duration)


	if _ob4e37d0b(start + travel, travel):
		return


	var skid: SceneTreeTimer = get_tree().create_timer(duration)

	skid.timeout.connect(play_ability_sheet.bind(_od6a36664, angle, null, start + travel))





func _ob4e37d0b(end: Vector2, travel: Vector2) -> bool:
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null or game.map == null:
		return false

	var ahead: Vector2 = end + travel.normalized() * MapParser.tile_size

	return game.map.is_colliding(MapParser._o459270e2(Vector2i(ahead.round())))








func play_ability_sheet(style: String, angle: float, host: Node2D, world_position: Vector2) -> AbilitySheet:
	var game: GameBase = get_tree().current_scene as GameBase

	if not AbilitySheets.has(style):
		return null


	if game == null and not is_instance_valid(host):
		return null

	var definition: Dictionary = AbilitySheets._o32849a46[style]
	var character: Character = host as Character if is_instance_valid(host) else null


	if "status" in definition and (character == null or _o23d8ff80(character, style) != null):
		return null


	if definition.get("release", false):
		time_channel_sheets(character, 0.0)

	var sheet: AbilitySheet = _o324b8905(_oe91b690f).instantiate() as AbilitySheet
	var offset: Vector2 = AbilitySheet._o4a776e69(definition, character)

	sheet.name = style

	if is_instance_valid(host):


		host.add_child(sheet, true)
		sheet.position = offset
	else:
		game.entities.add_child(sheet, true)
		sheet.position = world_position + offset

	sheet.play(style, angle, character)


	if definition.get("impact", false) and is_instance_valid(host):
		HitEffects._oda37dd8e(host)

	return sheet






func _o23d8ff80(host: Node2D, style: String) -> AbilitySheet:
	if not is_instance_valid(host):
		return null

	var sheet: AbilitySheet = host.get_node_or_null(style) as AbilitySheet

	return sheet if sheet != null and not sheet.is_queued_for_deletion() else null





func _ob884373c(target: Node2D) -> bool:
	for child in target.get_children():
		var sheet: AbilitySheet = child as AbilitySheet

		if sheet != null and sheet._o5410c888():
			return true

	return false






func _odf61ec7c(target: Node2D, hit_type: int) -> bool:
	for child in target.get_children():
		var sheet: AbilitySheet = child as AbilitySheet

		if sheet != null and sheet.definition.get("replaces_hit", -1) == hit_type:
			return true

	return false





func time_channel_sheets(host: Node2D, seconds: float) -> void :
	if not is_instance_valid(host):
		return

	for child in host.get_children():
		var sheet: AbilitySheet = child as AbilitySheet

		if sheet == null or not sheet.definition.get("channel", false):
			continue


		if seconds <= 0.0:
			sheet.stop()
		else:
			sheet._o7d50260b(seconds + _oab2f3d76)









func handle_ability_lunge(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	var entity = game.entities.find(info.get("instance", ""))

	if entity == null or not entity.has_method("handle_lunge"):
		return




	var nominal: float = info.get("windup_ms", 0) / 1000.0
	var impact_time: int = info.get("impact_time", 0)
	var windup: float = nominal

	if Modules._oa0f5cfbb != -1 and impact_time > 0:
		var remaining: float = Network._o8b3f8ebb(impact_time) - Time.get_ticks_msec() / 1000.0
		windup = clampf(remaining, _o708ab3e1, nominal)

	entity.handle_lunge(
		Orientation._o124704dc(int(info.get("orientation", 0))), 
		Vector2i(int(info.get("x", 0)), int(info.get("y", 0))), 
		windup, 
		info.get("vanish_ms", 0) / 1000.0
	)



func _ob75f514a(controller: RefCounted, dash_sequence: int = -1) -> void :



	controller._o8394cad4()




	if controller.main_player:
		if dash_sequence >= 0:
			Network.send(Packets.Movement, Opcodes.Movement.DashAck, {"sequence_short": dash_sequence})
		else:
			Network.send(Packets.Movement, Opcodes.Movement.DashAck)








func handle_ability_vfx(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return



	var host: Node2D = game.entities.find(info.get("instance", "")) if info.get("instance", "") != "" else null


	if AbilitySheets.has(info.get("style", "")):
		play_ability_sheet(info.style, info.get("rotation_milli", 0) / 1000.0, host, 
			Vector2((info.x / 100.0) * MapParser.tile_size, (info.y / 100.0) * MapParser.tile_size))

		return


	if Modules.GameSettings.reduced_effects:
		return

	var vfx: Node2D = _o324b8905("res://scenes/entities/ability_vfx.tscn").instantiate()

	if host != null:
		host.add_child(vfx)



		vfx.position = Vector2.ZERO
	else:
		game.entities.add_child(vfx)








		vfx.position = Vector2((info.x / 100.0) * MapParser.tile_size, (info.y / 100.0) * MapParser.tile_size)


	var diameter: float = maxi(1, int(info.radius)) * 2.0 * MapParser.tile_size

	vfx.trigger(diameter, Color(info.color), info.get("style", "default"), 
		info.get("rotation_milli", 0) / 1000.0)



func handle_ability_telegraph(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	var shape: Modules.TelegraphShape = info.shape


	var world_position: Vector2 = Vector2(
		(info.x_centi / 100.0) * MapParser.tile_size, 
		(info.y_centi / 100.0) * MapParser.tile_size
	)





	var nominal: float = info.duration_ms / 1000.0
	var impact_time: int = info.get("impact_time", 0)
	var duration: float = nominal

	if Modules._oa0f5cfbb != -1 and impact_time > 0:
		var remaining: float = Network._o8b3f8ebb(impact_time) - Time.get_ticks_msec() / 1000.0
		duration = clampf(remaining, _o708ab3e1, nominal)


	var size_a: float = info.size_a_centi / 100.0
	var size_b: float = info.size_b_centi / 100.0
	var rotation: float = info.rotation_milli / 1000.0
	var half_angle: float = info.half_angle_milli / 1000.0

	var params: Dictionary = {}

	match shape:
		Modules.TelegraphShape.Circle:
			params = {"radius": size_a}
		Modules.TelegraphShape.Ring:
			params = {"outer_radius": size_a, "inner_radius": size_b}
		Modules.TelegraphShape.Line:
			params = {"length": size_a, "width": size_b, "rotation": rotation}
		Modules.TelegraphShape.Cone:
			params = {"radius": size_a, "half_angle": half_angle, "rotation": rotation}
		Modules.TelegraphShape.Hemisphere:
			params = {"radius": size_a, "rotation": rotation}


	var color_hex: String = info.get("color", "")

	if color_hex != "":
		params["color"] = Color.html(color_hex)


	params["friendly"] = info.get("friendly", false)



	params["hold"] = info.get("hold", false)




	var attach_instance: String = info.get("attach_instance", "")

	if attach_instance != "":
		var host: Node2D = game.entities.find(attach_instance)

		if host != null:
			params["follow"] = host


	params["owner"] = info.get("owner_instance", "")

	game._oa536d1bc.play(shape, world_position, params, duration)






func _o30ca6abe(info: Dictionary) -> void :

	if info.opcode == Opcodes.Area.Location:
		handle_area_location(info)
		return

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Area.Music:
			game.audio._o2d816d79(info.song)

		Opcodes.Area.Overlay:
			handle_area_overlay(game, info)

		Opcodes.Area.PVP:
			handle_area_pvp(game, info)

		Opcodes.Area.Indoor:
			game._o1a881dda(info.state)

		Opcodes.Area.Dock:
			vehicle._o54048e7c(info.state)
		Opcodes.Area.WildFishing:
			fishing._o72c034a1(info.state)

		Opcodes.Area.Caves:
			handle_area_caves(info)

		Opcodes.Area.Wastelands:
			Modules._o31473863 = info.level

			game.interface.bars._of61537f3(info.level)

			game.entities._o3dd3d308()

		Opcodes.Area.Minigame:
			Modules._oa94db18d = info.minigame

		Opcodes.Area.Soundscape:
			game.audio._o748b3c22(info)



func handle_area_pvp(game: Node, info: Dictionary) -> void :
	var entity = game.entities.find(info.instance)


	if not entity:
		return


	if info.instance == Modules.INSTANCE:
		Modules.PVP = info.state


	entity.animation.pvp = info.state


	entity.animation.update_equipment_appearance()




func handle_area_overlay(game: Node, info: Dictionary) -> void :
	game._o75afa74b(info)



func handle_area_location(info: Dictionary) -> void :
	if info.name == Modules._od8714015:
		return

	Modules._od8714015 = info.name

	GameplayEvents.location_changed.emit(info.name)



func handle_area_caves(info: Dictionary) -> void :

	await get_tree().create_timer(_o217210d0).timeout


	var walking_bus: int = AudioServer.get_bus_index("Walking")
	var combat_bus: int = AudioServer.get_bus_index("Combat")
	var gathering_bus: int = AudioServer.get_bus_index("Gathering")
	var crafting_bus: int = AudioServer.get_bus_index("Crafting")

	AudioServer.set_bus_effect_enabled(walking_bus, 0, info.state)
	AudioServer.set_bus_effect_enabled(combat_bus, 0, info.state)
	AudioServer.set_bus_effect_enabled(gathering_bus, 0, info.state)
	AudioServer.set_bus_effect_enabled(crafting_bus, 0, info.state)







func _o73b20b27(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	match info.opcode:
		Opcodes.Duel.Open:
			var other_player: EntityBase = game.entities.find(info.instance)


			if not other_player:
				return Log.error("Received invalid duel packet, player not found.", "State")


			game.interface.hide_all(["inventory"])

			game.interface.duel.display(info.instance, other_player.display_name)

		Opcodes.Duel.Close:
			game.interface.duel.close(false)

		Opcodes.Duel.Select:

			game.interface.duel.handle_select(info.index, info.count)

		Opcodes.Duel.Add:

			game.interface.duel.add_item(info)

		Opcodes.Duel.Remove:

			game.interface.duel.remove_item(info.instance, info.index)

		Opcodes.Duel.Accept:

			game.interface.duel._oca2c9af9(info.instance)

		Opcodes.Duel.Restriction:

			game.interface.duel._o5c8d8ee2(info.rules)

		Opcodes.Duel.Stage:

			game.interface.duel._o5ee0127f(info.stage)


			_obb20cd71()


			if info.stage != Modules.DuelStage.InProgress:
				game.interface.duel._o6feb1c42()

		Opcodes.Duel.Result:

			game.interface.duel._o73b996e0(info.stage, info.opponent_name)


			Modules._oa9bec664 = false
			Modules._o55012eb6 = false
			_obb20cd71()


			game.interface.duel._o6feb1c42()



func _obb20cd71() -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	game.player.animation.update_equipment_appearance()


	var opponent_instance: String = game.interface.duel.fight_opponent_instance

	if not opponent_instance.is_empty():
		var opponent: EntityBase = game.entities.find(opponent_instance)

		if opponent and opponent.animation:
			opponent.animation.update_equipment_appearance()




func _obb338848(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	var attacker: EntityBase = game.entities.find(info.instance)
	var target: EntityBase = game.entities.find(info.target_instance)


	var is_attacker_main_player: bool = info.instance == Modules.INSTANCE
	var is_target_main_player: bool = info.target_instance == Modules.INSTANCE
	var is_attacker_target: bool = info.instance == info.target_instance

	if target and attacker:
		if attacker.dead or target.dead:

			if is_attacker_main_player:
				game.interface.hover_info._off93953d(target.display_name, 0, target.max_health, target.instance)
			elif is_target_main_player:
				game.interface.hover_info._off93953d(attacker.display_name, 0, attacker.max_health, attacker.instance)

			return


		if info.instance != info.target_instance:
			if is_attacker_main_player:
				game.interface.hover_info._off93953d(target.display_name, target.health, target.max_health, target.instance)
			elif is_target_main_player:
				game.interface.hover_info._off93953d(attacker.display_name, attacker.health, attacker.max_health, attacker.instance)


		if game.interface.hover_info._o5f5e1b69(attacker.display_name):
			game.interface.hover_info.update_hover(attacker.display_name, attacker.health, attacker.max_health)
		elif game.interface.hover_info._o5f5e1b69(target.display_name):
			game.interface.hover_info.update_hover(target.display_name, target.health, target.max_health)



		if info.instance != info.target_instance and not info.effect_hit:
			var is_free_move_player: bool = attacker.instance == Modules.INSTANCE and game.player.movement_mode == Modules.MovementMode.Free



			var is_moving_main_player: bool = attacker.instance == Modules.INSTANCE and game.player.movement_controller.is_moving()

			if not is_free_move_player and not is_moving_main_player:
				attacker._ob0064c54(target)


	if target:

		target._o4b3f3e42()


		target.health = info.health
		target.update_health(info.health)


		if is_attacker_main_player and not is_attacker_target and info.is_aoe and game.target == null:
			game.set_target(target)


		target._o4dc1c826("damage", info.type, info.damage, info.skills, info.is_aoe)




		if target._ofe167e56():
			HitEffects._o940da029(target, attacker, info, game.camera, is_attacker_main_player or is_target_main_player, 
				_ob884373c(target))



		if info.type in Modules._ob3bd3650 and not info.effect_hit and not _odf61ec7c(target, info.type):
			target._oe69c2c5c(Modules._ob3bd3650[info.type])

		target._oddc1c760()


		if is_attacker_main_player and not info.effect_hit and info.combat_style != Modules.CombatStyle.Magic:
			if info.type == Modules.Hits.Miss:
				game.audio._ofd3e1f75(target.position)
			elif info.type == Modules.Hits.Block:
				var target_has_shield: bool = target.is_player() and not target.animation.equipments[Modules.Equipment.Shield].is_empty()
				game.audio._o7fe27ec2(target.position, target_has_shield)
			elif info.damage > 0:


				if info.combat_style == Modules.CombatStyle.Archery:
					if not info.projectile:
						game.audio._o0ceab374(target.position)
				else:
					game.audio._o8235e2bb(target.position)


		if target._o13ebea56() and is_attacker_main_player:
			if info.damage > 0 and target.health < 1:
				game.interface.hover_info._off93953d(target.display_name, 0, target.max_health, target.instance)
			else:
				game.interface.hover_info._off93953d(target.display_name, target.health, target.max_health, target.instance)

	if attacker:

		if is_attacker_main_player and not is_attacker_target and game.target and attacker.movement_controller.has_path():
			attacker.movement_controller.stop_gracefully()


		if info.target_instance != info.instance and not info.projectile and not info.effect_hit:
			attacker.attack()


		attacker._oddc1c760()


		if info.damage > 0 and info.target_instance == Modules.INSTANCE:
			game.audio._o04296adc(info.combat_style, attacker.position)


		if is_target_main_player and not info.effect_hit and not is_attacker_main_player:
			if info.type == Modules.Hits.Miss:
				game.audio._ofd3e1f75(attacker.position)
			elif info.type == Modules.Hits.Block:
				var has_shield: bool = game.player and not game.player.animation.equipments[Modules.Equipment.Shield].is_empty()
				game.audio._o7fe27ec2(attacker.position, has_shield)


		if attacker._o13ebea56() and is_target_main_player:
			game.interface.hover_info._off93953d(attacker.display_name, attacker.health, attacker.max_health, attacker.instance)





func _oac5b4111(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	if not "action" in info:
		return Log.error("Received invalid animation packet.", "State")

	var entity = game.entities._o87f4fcb8(info)



	if not entity:
		return


	if info.action == Modules.Actions.Clip:
		if entity.has_method("play_clip"):
			entity.play_clip(info.get("item_key", ""))

		return

	var resource: EntityBase = game.entities._o87f4fcb8(info, "other_instance") as EntityBase


	if info.action == Modules.Actions.Activate and resource and info.get("item_key", "") != "":
		play_resource_obtain_effect(entity, resource, info.item_key)


		var is_local: bool = entity.instance == Modules.INSTANCE

		if resource._obf8e9984() and (is_local or Modules.GameSettings.hear_other_gathering):
			game.audio.play_fishing_sfx(resource.position, not is_local)

		return




	if resource and resource._obf8e9984():
		entity.fishing = true
		entity.fishing_spot = resource.instance


	entity._o66642375(info.action)


	if resource:

		entity.set_orientation(Utils.get_orientation(entity.grid_position, resource.grid_position))

		if resource._obf8e9984():

			if info.action == Modules.Actions.Attack:
				resource.shake()
		else:
			resource.shake()



		var is_local: bool = entity.instance == Modules.INSTANCE
		if is_local or Modules.GameSettings.hear_other_gathering:
			if resource._o1dc65a33():
				game.audio._o79333b95(resource.position, not is_local)
			elif resource._o21e1cdbe():
				game.audio._od11c5736(resource.position, not is_local)
			elif resource._obf8e9984():
				if info.action == Modules.Actions.Attack:
					game.audio.play_fishing_attempt_sfx(resource.position, not is_local)
			elif resource._o24c482ab():
				game.audio._ob5f77680(resource.position, not is_local)



func play_resource_obtain_effect(entity: EntityBase, resource: EntityBase, item_key: String) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	Utils._oba56cef8(resource, {
		"position": resource.get_particle_offset(), 
		"amount": 8, 
		"lifetime": 0.5, 
		"direction": Vector2(0, -1), 
		"spread": 160.0, 
		"gravity": Vector2(0, 120), 
		"velocity_min": 15.0, 
		"velocity_max": 40.0, 
		"scale_min": 1.0, 
		"scale_max": 2.5, 
		"color": resource.get_particle_color()
	})


	var texture: Texture = Resources.get_item_icon(item_key)

	if not texture:
		return

	var sprite: Sprite2D = Sprite2D.new()

	sprite.texture = texture
	sprite.position = resource.position
	sprite.z_index = 10

	game.entities.add_child(sprite)


	var tween: Tween = sprite.create_tween()
	var target_position: Vector2 = entity.position + Vector2(0, -8)

	tween.set_parallel(true)
	tween.tween_property(sprite, "position", target_position, 0.6).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(sprite, "scale", Vector2(0.3, 0.3), 0.6).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(sprite, "modulate:a", 0.0, 0.6).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)


	tween.chain().tween_callback(sprite.queue_free)



func _o903918a4(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	var entity = game.entities.find(info.instance)


	if not entity:
		return Log.error("Received invalid teleport packet.", "State")


	var is_main_player = entity.instance == game.player.instance


	if is_main_player and game._oe10d4152:
		game._oe10d4152 = false
		game.map._o9de08553(Vector2i(info.x, info.y))


	if is_main_player and game.map._oac8cb5ee:
		game.map._oac8cb5ee = false
		game.map._o8319f059()


	if is_main_player:

		if game.transition._o06894d28():
			game._oa0b3a2c5 = Vector2i(info.x, info.y)
			game.transition.toggle()
			return

		game.camera.position_smoothing_enabled = false

	var coordinate: Vector2i = Vector2i(info.x, info.y)


	if entity._odcfc6ae2(coordinate):
		return

	entity._o5d1bae37(coordinate)


	if is_main_player:
		game._o94710937()



		entity.movement_controller.sent_position_history.clear()
		entity.movement_controller.send_position_immediately()





func _o8f8f8281(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return

	game.interface.debugging._oe256d0c5(info.teleports, info.categories)




func _oba980118(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	for despawn_info in info.despawns:


		vehicle._o4c47dd50(despawn_info.instance)
		_o37e01c24(game, despawn_info.instance)

		game.entities._o414cf57c(despawn_info)




	for index in info.spawns.size():
		info.spawns[index]["leads_batch"] = index == 0

		game.entities._od375ac2d(info.spawns[index])


	for enter_info in info.interact_enters:
		game.interaction._o096d9e20(enter_info.id, enter_info.x, enter_info.y, enter_info.width, enter_info.height, enter_info.type)


	for exit_info in info.interact_exits:
		game.interaction._oa3249b1b(exit_info.id)







func _o53175e65(info: Dictionary) -> void :
	fishing.apply(info)


	if info.opcode != Opcodes.Fishing.Aim and info.opcode != Opcodes.Fishing.Catch and info.opcode != Opcodes.Fishing.Snap:
		return

	var game: GameBase = get_tree().current_scene as GameBase


	if game == null or game.fishing_cast == null:
		return

	if info.opcode == Opcodes.Fishing.Aim:
		game.fishing_cast._o8646988e(info.caster, info.raised)
	elif info.opcode == Opcodes.Fishing.Catch:
		game.fishing_cast._o0327dcb4(info.caster, info.key)
	else:
		game.fishing_cast._o921ef6d5(info.caster)



func _o4f7dd8c3(info: Dictionary) -> void :
	vehicle.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase

	if game == null:
		return


	if info.opcode == Opcodes.Vehicle.Catalogue:
		if not game.interface.boat_catalogue.visible:
			game.interface.hide_all([])
			game.interface.boat_catalogue.open()

		game.interface.boat_catalogue._obe9a1c0e(info)
		return



	if info.opcode == Opcodes.Vehicle.Settings:
		game.interface.boat_settings._o8da5ae30(info)

		if not game.interface.boat_settings.visible:
			game.interface.boat_settings.open()

		return


	if info.opcode == Opcodes.Vehicle.Seat:
		if info.instance == vehicle.boarded and game.player.movement_controller:
			game.player.movement_controller._o9338f17a(info.sequence, info.offset)

		return


	if info.opcode == Opcodes.Vehicle.Overboard:
		play_overboard(game, info)

		return


	if info.opcode == Opcodes.Vehicle.Riders:
		var deck: Boat = game.entities.find(info.instance) as Boat

		if deck == null:
			return

		_od0b96e3f(game, info)


		deck._ofe0f309c(info.riders, info.get("time", -1))

		for rider in info.riders:
			if rider.instance != Modules.INSTANCE:
				continue

			var entity: Entity = game.entities.find(rider.instance)

			if entity == null:
				continue



			var seat: Vector2 = deck.position + deck._o151cd096(rider.offset * MapParser.tile_size)

			if entity.position.distance_to(seat) > _o97cda69b * MapParser.tile_size:
				entity.position = seat

		return



	if info.opcode != Opcodes.Vehicle.State and info.opcode != Opcodes.Vehicle.Correction:
		return

	var boat: Boat = game.entities.find(info.instance) as Boat

	if boat == null:
		return


	if info.opcode == Opcodes.Vehicle.State:


		if info.instance == vehicle.boarded and vehicle._o4ece8aea(Modules.INSTANCE):
			return


		boat._ocb611a90(Vector2(info.x, info.y) * MapParser.tile_size, info.heading, info.get("time", -1))
		return



	boat.velocity = Vector2.ZERO
	boat.position = Vector2(info.x, info.y) * MapParser.tile_size







func play_overboard(game: GameBase, info: Dictionary) -> void :
	var thrower: Node2D = game.entities.find(info.instance)


	if thrower == null:
		return

	var overboard: Node2D = _o324b8905("res://scenes/entities/overboard_item.tscn").instantiate()
	var remote: bool = info.instance != Modules.INSTANCE

	game.entities.add_child(overboard)


	overboard.splashed.connect(game.audio._od4fb9a90.bind(remote))
	overboard.shattered.connect(game.audio._o087425a3.bind(remote))
	overboard._oa283e566(info.key, thrower, Vector2(info.x, info.y), info.shatter)



func _o579768bb(info: Dictionary) -> void :
	markers.apply(info)



func _o4a7cbebe(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null or info.opcode != Opcodes.Repair.List:
		return

	game.interface.colosseum_repair.handle_list(info.tokens, info.pieces)



func _ob73c281d(info: Dictionary) -> void :
	var game: GameBase = get_tree().current_scene as GameBase


	if game == null or info.opcode != Opcodes.GiftExchange.State:
		return

	game.interface.gift_exchange._o3285d6ae(info)


func _ob67201f9(info: Dictionary) -> void :
	lessons.apply(info)



func _o960ba753(info: Dictionary) -> void :
	event.apply(info)

	var game: GameBase = get_tree().current_scene as GameBase


	if game == null or info.opcode != Opcodes.Event.Open:
		return

	game.interface._o67c9ed32()



func _o3705f2e4(info: Dictionary) -> void :
	if info.opcode != Opcodes.Camera.Path:
		return

	var bounds: Rect2i = info.get("bounds", Rect2i())


	if bounds.has_area():
		camera_path_bounds[info.key] = bounds
	else:
		camera_path_bounds.erase(info.key)

	camera_path_requested.emit(info.key)



func _exit_tree() -> void :
	if NetEvents.points_changed.is_connected(_o23420ca9):
		NetEvents.points_changed.disconnect(_o23420ca9)

	if NetEvents.social_updated.is_connected(_oaa7f190e):
		NetEvents.social_updated.disconnect(_oaa7f190e)

	if NetEvents.notification_received.is_connected(_o2fc84c8c):
		NetEvents.notification_received.disconnect(_o2fc84c8c)

	if NetEvents.minigame_received.is_connected(_o269bfe9a):
		NetEvents.minigame_received.disconnect(_o269bfe9a)

	if NetEvents.lootbag_received.is_connected(_o578739bb):
		NetEvents.lootbag_received.disconnect(_o578739bb)

	if NetEvents.prompt_received.is_connected(_o9c88c5d7):
		NetEvents.prompt_received.disconnect(_o9c88c5d7)

	if NetEvents.party_updated.is_connected(_odd0158df):
		NetEvents.party_updated.disconnect(_odd0158df)

	if NetEvents.request_received.is_connected(_ob48983a0):
		NetEvents.request_received.disconnect(_ob48983a0)

	if NetEvents.tasks_received.is_connected(_o6479eedd):
		NetEvents.tasks_received.disconnect(_o6479eedd)

	if NetEvents.hotbar_received.is_connected(_oed965459):
		NetEvents.hotbar_received.disconnect(_oed965459)

	if NetEvents.billboard_received.is_connected(_ode3b0ece):
		NetEvents.billboard_received.disconnect(_ode3b0ece)

	if NetEvents.wishingwell_received.is_connected(_o41164bac):
		NetEvents.wishingwell_received.disconnect(_o41164bac)

	if NetEvents.atm_received.is_connected(_oab123773):
		NetEvents.atm_received.disconnect(_oab123773)

	if NetEvents.diurnal_received.is_connected(_oced12922):
		NetEvents.diurnal_received.disconnect(_oced12922)
	if NetEvents.crafting_received.is_connected(_o86e2bab3):
		NetEvents.crafting_received.disconnect(_o86e2bab3)

	if NetEvents.divinity_received.is_connected(_o609afae1):
		NetEvents.divinity_received.disconnect(_o609afae1)

	if NetEvents.appearance_received.is_connected(_o72a83ce3):
		NetEvents.appearance_received.disconnect(_o72a83ce3)

	if NetEvents.exchange_received.is_connected(_o43e36672):
		NetEvents.exchange_received.disconnect(_o43e36672)

	if NetEvents.experiencelamp_received.is_connected(_od7b178a3):
		NetEvents.experiencelamp_received.disconnect(_od7b178a3)

	if NetEvents.spellbook_received.is_connected(_o8f927236):
		NetEvents.spellbook_received.disconnect(_o8f927236)

	if NetEvents.globalchat_received.is_connected(_o905bbb52):
		NetEvents.globalchat_received.disconnect(_o905bbb52)

	if NetEvents.emoji_received.is_connected(_o64cf75dd):
		NetEvents.emoji_received.disconnect(_o64cf75dd)

	if NetEvents.totalweight_received.is_connected(_o1dfc6ce9):
		NetEvents.totalweight_received.disconnect(_o1dfc6ce9)

	if NetEvents.dice_received.is_connected(_o647b6a9c):
		NetEvents.dice_received.disconnect(_o647b6a9c)

	if NetEvents.interface_received.is_connected(_occ050942):
		NetEvents.interface_received.disconnect(_occ050942)

	if NetEvents.profile_view_received.is_connected(_o59491a6c):
		NetEvents.profile_view_received.disconnect(_o59491a6c)

	if NetEvents.profile_state_received.is_connected(_ofb8fc0fe):
		NetEvents.profile_state_received.disconnect(_ofb8fc0fe)

	if NetEvents.profile_unlocked.is_connected(_oe26e8fd2):
		NetEvents.profile_unlocked.disconnect(_oe26e8fd2)

	if NetEvents.profile_definitions_received.is_connected(_o6f38244b):
		NetEvents.profile_definitions_received.disconnect(_o6f38244b)

	if NetEvents.pet_state_received.is_connected(_oe7cb99de):
		NetEvents.pet_state_received.disconnect(_oe7cb99de)

	if NetEvents.pet_updated.is_connected(_ob04466aa):
		NetEvents.pet_updated.disconnect(_ob04466aa)

	if NetEvents.pet_info_received.is_connected(_o06cb034b):
		NetEvents.pet_info_received.disconnect(_o06cb034b)

	if NetEvents.pet_keeper_received.is_connected(_oc5b44ac5):
		NetEvents.pet_keeper_received.disconnect(_oc5b44ac5)

	if NetEvents.enchant_received.is_connected(_ofd2de010):
		NetEvents.enchant_received.disconnect(_ofd2de010)

	if NetEvents.collectionlog_received.is_connected(_oe0036ecd):
		NetEvents.collectionlog_received.disconnect(_oe0036ecd)

	if NetEvents.chat_received.is_connected(_o611ca5f7):
		NetEvents.chat_received.disconnect(_o611ca5f7)

	if NetEvents.store_updated.is_connected(_oac2e30ea):
		NetEvents.store_updated.disconnect(_oac2e30ea)

	if NetEvents.guild_updated.is_connected(_oea45f630):
		NetEvents.guild_updated.disconnect(_oea45f630)

	if NetEvents.guild_war_updated.is_connected(_o1eb59209):
		NetEvents.guild_war_updated.disconnect(_o1eb59209)

	if NetEvents.settings_received.is_connected(_ob0743c9a):
		NetEvents.settings_received.disconnect(_ob0743c9a)

	if NetEvents.adventuring_updated.is_connected(_o2e338516):
		NetEvents.adventuring_updated.disconnect(_o2e338516)

	if NetEvents.housing_updated.is_connected(_o5725ef3c):
		NetEvents.housing_updated.disconnect(_o5725ef3c)

	if NetEvents.progression_updated.is_connected(_o3e810b68):
		NetEvents.progression_updated.disconnect(_o3e810b68)

	if NetEvents.quest_received.is_connected(_o3e723b1d):
		NetEvents.quest_received.disconnect(_o3e723b1d)

	if NetEvents.player_updated.is_connected(_oae6e9000):
		NetEvents.player_updated.disconnect(_oae6e9000)

	if NetEvents.effect_received.is_connected(_o1a43180e):
		NetEvents.effect_received.disconnect(_o1a43180e)

	if NetEvents.command_received.is_connected(_o99213700):
		NetEvents.command_received.disconnect(_o99213700)

	if NetEvents.logout_received.is_connected(_o1eb1d897):
		NetEvents.logout_received.disconnect(_o1eb1d897)

	if NetEvents.dialogue_received.is_connected(_o0bde752f):
		NetEvents.dialogue_received.disconnect(_o0bde752f)

	if NetEvents.skill_updated.is_connected(_o5fbecbf2):
		NetEvents.skill_updated.disconnect(_o5fbecbf2)

	if NetEvents.warp_received.is_connected(_occ55dec3):
		NetEvents.warp_received.disconnect(_occ55dec3)

	if NetEvents.sound_received.is_connected(_od1a1141e):
		NetEvents.sound_received.disconnect(_od1a1141e)

	if NetEvents.equipment_updated.is_connected(_ob566aeff):
		NetEvents.equipment_updated.disconnect(_ob566aeff)

	if NetEvents.containerpacket_received.is_connected(_oe06144a2):
		NetEvents.containerpacket_received.disconnect(_oe06144a2)

	if NetEvents.trade_updated.is_connected(_o8fe2e441):
		NetEvents.trade_updated.disconnect(_o8fe2e441)

	if NetEvents.pointer_received.is_connected(_o5fee8a58):
		NetEvents.pointer_received.disconnect(_o5fee8a58)

	if NetEvents.death_received.is_connected(_o98c2185d):
		NetEvents.death_received.disconnect(_o98c2185d)

	if NetEvents.respawn_received.is_connected(_o8e333833):
		NetEvents.respawn_received.disconnect(_o8e333833)

	if NetEvents.bubble_received.is_connected(_oad914253):
		NetEvents.bubble_received.disconnect(_oad914253)

	if NetEvents.npc_received.is_connected(_o78a25992):
		NetEvents.npc_received.disconnect(_o78a25992)

	if NetEvents.heal_received.is_connected(_od9167af7):
		NetEvents.heal_received.disconnect(_od9167af7)

	if NetEvents.target_received.is_connected(_o4c1cdefa):
		NetEvents.target_received.disconnect(_o4c1cdefa)

	if NetEvents.poison_received.is_connected(_oa61de479):
		NetEvents.poison_received.disconnect(_oa61de479)

	if NetEvents.ability_received.is_connected(_o51f08849):
		NetEvents.ability_received.disconnect(_o51f08849)

	if NetEvents.area_received.is_connected(_o30ca6abe):
		NetEvents.area_received.disconnect(_o30ca6abe)

	if NetEvents.duel_received.is_connected(_o73b20b27):
		NetEvents.duel_received.disconnect(_o73b20b27)

	if NetEvents.hit_received.is_connected(_obb338848):
		NetEvents.hit_received.disconnect(_obb338848)

	if NetEvents.animationpacket_received.is_connected(_oac5b4111):
		NetEvents.animationpacket_received.disconnect(_oac5b4111)

	if NetEvents.teleport_received.is_connected(_o903918a4):
		NetEvents.teleport_received.disconnect(_o903918a4)

	if NetEvents.teleporter_received.is_connected(_o8f8f8281):
		NetEvents.teleporter_received.disconnect(_o8f8f8281)

	if NetEvents.entity_received.is_connected(_oba980118):
		NetEvents.entity_received.disconnect(_oba980118)

	if NetEvents.fishing_received.is_connected(_o53175e65):
		NetEvents.fishing_received.disconnect(_o53175e65)

	if NetEvents.vehicle_received.is_connected(_o4f7dd8c3):
		NetEvents.vehicle_received.disconnect(_o4f7dd8c3)

	if NetEvents.marker_received.is_connected(_o579768bb):
		NetEvents.marker_received.disconnect(_o579768bb)

	if NetEvents.repair_received.is_connected(_o4a7cbebe):
		NetEvents.repair_received.disconnect(_o4a7cbebe)

	if NetEvents.gift_exchange_received.is_connected(_ob73c281d):
		NetEvents.gift_exchange_received.disconnect(_ob73c281d)

	if NetEvents.lesson_received.is_connected(_ob67201f9):
		NetEvents.lesson_received.disconnect(_ob67201f9)

	if NetEvents.event_received.is_connected(_o960ba753):
		NetEvents.event_received.disconnect(_o960ba753)

	if NetEvents.camera_received.is_connected(_o3705f2e4):
		NetEvents.camera_received.disconnect(_o3705f2e4)
