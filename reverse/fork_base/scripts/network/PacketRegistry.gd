class_name PacketRegistry

extends RefCounted























var _o7419956e: Dictionary = {}


var _ob17efc5f: Dictionary = {}











func register(_0: int, _1: Callable, _2: Callable) -> void :

	if _o7419956e.has(_0):
		Log.error("PacketRegistry: packet id %d is already registered." % _0, "Network")
		return

	_o7419956e[_0] = _1
	_ob17efc5f[_0] = _2








func _oea6071cb(_3: int, _4: Callable, _5: Signal) -> void :
	register(_3, _4, func(_7: Dictionary) -> void : _5.emit(_7))



func _o49b9d163() -> void :


	register(Packets.Points, PointsHandler.read, PointsHandler.handle)


	register(Packets.Profile, ProfileHandler.read, ProfileHandler.handle)


	register(Packets.Pet, PetHandler.read, PetHandler.handle)

	_oea6071cb(Packets.Ability, AbilityHandler.read, NetEvents.ability_received)
	_oea6071cb(Packets.Achievement, AchievementHandler.read, NetEvents.progression_updated)
	_oea6071cb(Packets.Adventuring, AdventuringHandler.read, NetEvents.adventuring_updated)
	_oea6071cb(Packets.AnimationPacket, AnimationPacketHandler.read, NetEvents.animationpacket_received)
	_oea6071cb(Packets.Appearance, AppearanceHandler.read, NetEvents.appearance_received)
	_oea6071cb(Packets.Area, AreaHandler.read, NetEvents.area_received)
	_oea6071cb(Packets.ATM, ATMHandler.read, NetEvents.atm_received)
	_oea6071cb(Packets.Billboard, BillboardHandler.read, NetEvents.billboard_received)
	_oea6071cb(Packets.Bubble, BubbleHandler.read, NetEvents.bubble_received)
	_oea6071cb(Packets.Chat, ChatHandler.read, NetEvents.chat_received)
	_oea6071cb(Packets.CollectionLog, CollectionLogHandler.read, NetEvents.collectionlog_received)
	_oea6071cb(Packets.Command, CommandHandler.read, NetEvents.command_received)
	_oea6071cb(Packets.ContainerPacket, ContainerPacketHandler.read, NetEvents.containerpacket_received)
	_oea6071cb(Packets.Crafting, CraftingHandler.read, NetEvents.crafting_received)
	_oea6071cb(Packets.Death, DeathHandler.read, NetEvents.death_received)
	_oea6071cb(Packets.Dialogue, DialogueHandler.read, NetEvents.dialogue_received)
	_oea6071cb(Packets.Dice, DiceHandler.read, NetEvents.dice_received)
	_oea6071cb(Packets.Diurnal, DiurnalHandler.read, NetEvents.diurnal_received)
	_oea6071cb(Packets.Divinity, DivinityHandler.read, NetEvents.divinity_received)
	_oea6071cb(Packets.Duel, DuelHandler.read, NetEvents.duel_received)
	_oea6071cb(Packets.Effect, EffectHandler.read, NetEvents.effect_received)
	_oea6071cb(Packets.Emoji, EmojiHandler.read, NetEvents.emoji_received)
	_oea6071cb(Packets.Enchant, EnchantHandler.read, NetEvents.enchant_received)
	_oea6071cb(Packets.Entity, EntityHandler.read, NetEvents.entity_received)
	_oea6071cb(Packets.Equipment, EquipmentHandler.read, NetEvents.equipment_updated)
	_oea6071cb(Packets.Exchange, ExchangeHandler.read, NetEvents.exchange_received)
	_oea6071cb(Packets.ExperienceLamp, ExperienceLampHandler.read, NetEvents.experiencelamp_received)
	_oea6071cb(Packets.Fishing, FishingHandler.read, NetEvents.fishing_received)
	_oea6071cb(Packets.GlobalChat, GlobalChatHandler.read, NetEvents.globalchat_received)
	_oea6071cb(Packets.Guild, GuildHandler.read, NetEvents.guild_updated)
	_oea6071cb(Packets.GuildWar, GuildWarHandler.read, NetEvents.guild_war_updated)
	_oea6071cb(Packets.Heal, HealHandler.read, NetEvents.heal_received)
	_oea6071cb(Packets.Hit, HitHandler.read, NetEvents.hit_received)
	_oea6071cb(Packets.Hotbar, HotbarHandler.read, NetEvents.hotbar_received)
	_oea6071cb(Packets.Housing, HousingHandler.read, NetEvents.housing_updated)
	_oea6071cb(Packets.Interface, InterfaceHandler.read, NetEvents.interface_received)
	_oea6071cb(Packets.Logout, LogoutHandler.read, NetEvents.logout_received)
	_oea6071cb(Packets.LootBag, LootBagHandler.read, NetEvents.lootbag_received)
	_oea6071cb(Packets.Marker, MarkerHandler.read, NetEvents.marker_received)
	_oea6071cb(Packets.Minigame, MinigameHandler.read, NetEvents.minigame_received)
	_oea6071cb(Packets.Notification, NotificationHandler.read, NetEvents.notification_received)
	_oea6071cb(Packets.NPC, NPCHandler.read, NetEvents.npc_received)
	_oea6071cb(Packets.Party, PartyHandler.read, NetEvents.party_updated)
	_oea6071cb(Packets.Pointer, PointerHandler.read, NetEvents.pointer_received)
	_oea6071cb(Packets.Poison, PoisonHandler.read, NetEvents.poison_received)
	_oea6071cb(Packets.Prompt, PromptHandler.read, NetEvents.prompt_received)
	_oea6071cb(Packets.Quest, QuestHandler.read, NetEvents.quest_received)
	_oea6071cb(Packets.Rank, RankHandler.read, NetEvents.player_updated)
	_oea6071cb(Packets.Request, RequestHandler.read, NetEvents.request_received)
	_oea6071cb(Packets.Repair, RepairHandler.read, NetEvents.repair_received)
	_oea6071cb(Packets.GiftExchange, GiftExchangeHandler.read, NetEvents.gift_exchange_received)
	_oea6071cb(Packets.Event, EventHandler.read, NetEvents.event_received)
	_oea6071cb(Packets.Lesson, LessonHandler.read, NetEvents.lesson_received)
	_oea6071cb(Packets.Camera, CameraHandler.read, NetEvents.camera_received)
	_oea6071cb(Packets.Respawn, RespawnHandler.read, NetEvents.respawn_received)
	_oea6071cb(Packets.Settings, SettingsHandler.read, NetEvents.settings_received)
	_oea6071cb(Packets.Skill, SkillHandler.read, NetEvents.skill_updated)
	_oea6071cb(Packets.Social, SocialHandler.read, NetEvents.social_updated)
	_oea6071cb(Packets.Sound, SoundHandler.read, NetEvents.sound_received)
	_oea6071cb(Packets.SpellBook, SpellBookHandler.read, NetEvents.spellbook_received)
	_oea6071cb(Packets.Store, StoreHandler.read, NetEvents.store_updated)
	_oea6071cb(Packets.Target, TargetHandler.read, NetEvents.target_received)
	_oea6071cb(Packets.Tasks, TasksHandler.read, NetEvents.tasks_received)
	_oea6071cb(Packets.Teleport, TeleportHandler.read, NetEvents.teleport_received)
	_oea6071cb(Packets.Teleporter, TeleporterHandler.read, NetEvents.teleporter_received)
	_oea6071cb(Packets.TotalWeight, TotalWeightHandler.read, NetEvents.totalweight_received)
	_oea6071cb(Packets.Trade, TradeHandler.read, NetEvents.trade_updated)
	_oea6071cb(Packets.Vehicle, VehicleHandler.read, NetEvents.vehicle_received)
	_oea6071cb(Packets.Warp, WarpHandler.read, NetEvents.warp_received)
	_oea6071cb(Packets.WishingWell, WishingWellHandler.read, NetEvents.wishingwell_received)


func _o700b9953(_8: int) -> bool:
	return _o7419956e.has(_8)










func _o4a24df70(_9: IncomingPacket) -> bool:
	if not _o7419956e.has(_9.id):
		return false

	var _10: Callable = _o7419956e[_9.id]
	var _11: Callable = _ob17efc5f[_9.id]



	var _12: Dictionary = _10.call(_9)

	_11.call(_12)



	if NetEvents.packet_received.has_connections():
		NetEvents.packet_received.emit(_9.id, _12)

	return true
