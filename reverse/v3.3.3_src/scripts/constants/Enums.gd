class_name Enums


























enum Cursor{
	None, 
	Alchemy, 
	Axe, 
	Bow, 
	Cooking, 
	Crafting, 
	Divinity, 
	Fishing, 
	Foraging, 
	Hand, 
	Loot, 
	Pickaxe, 
	Points, 
	Mana, 
	Smelting, 
	Smithing, 
	Spell, 
	Sword, 
	Talk, 
	Bank, 
	Kosmetic, 
	Startshop, 
	Task, 
	Billboard, 
	Exchange, 
	Water, 
	Wastelands, 
	Housing, 
	Adventuring, 
	GuildBoard, 
	GuildChest, 
	Tablets
}




enum DiurnalCycles{
	Unset, 
	Night, 
	Dawn, 
	Day, 
	Dusk
}


enum MovementMode{
	Grid, 
	Hybrid, 
	Free
}







enum MovementOrigin{
	Manual, 
	Server, 
	Click, 
	Pursuit
}



enum ControllerMode{
	Off, 
	Disabled, 
	Exclusive
}


enum Minigame{
	None, 
	Colosseum, 
	GuildWar, 
	DuelArena
}


enum Warps{
	None, 
	Mudwich, 
	Crullfield, 
	Patsow, 
	Lakesworld, 
	Undersea, 
	Duhvic, 
	Aynor, 
	KingdomOfKaetram, 
	YontilPass, 
	Chymos
}




enum UpdateFlag{
	Spawn, 
	Despawn, 
	DisplayInfo, 
	Points, 
	Equipment, 
	Appearance, 
	Orientation, 
	Guild, 
	Effect, 
	Blinking, 
	ResourceState, 
	Identity, 
	EffectState, 
	DisplayItem, 
	InteractEnter, 
	InteractExit, 
	ElementStatus, 
	Variety, 
	CombatLevel, 
	Portal
}


enum ContainerUpdateFlag{
	Update, 
	Clear, 
	Purge, 
	Shift
}


enum ContainerSortType{
	Name, 
	Amount, 
	Rarity, 
	Type
}


enum EffectUpdateFlag{
	Add, 
	Remove, 
	Update
}




enum AccountType{
	Normal, 
	Ironman, 
	HardcoreIronman, 
	UltimateIronman, 
	PacifistIronman, 
	UltimatePacifistIronman, 
	GroupIronman, 
	HardcoreUltimateIronman, 
	HardcorePacifistIronman, 
	HardcoreUltimatePacifistIronman, 
	HardcoreGroupIronman
}


enum PointsType{
	Health, 
	Mana, 
	Divinity, 
	Stamina
}


enum PlayerState{
	Idle, 
	Move, 
	Attack
}


enum Ranks{
	None, 
	Moderator, 
	Admin, 
	Veteran, 
	Patron, 
	Artist, 
	Cheater, 
	TierOne, 
	TierTwo, 
	TierThree, 
	TierFour, 
	TierFive, 
	TierSix, 
	TierSeven, 
	HollowAdmin, 
	Booster, 
	Streamer
}



enum HubAuthStatus{
	Success, 
	TwoFactor
}




enum AudioType{
	Master, 
	Music, 
	SFX, 
	Walking, 
	Notification, 
	Ambience
}


enum SidebarMenu{
	Members, 
	Chat, 
	Settings, 
}




enum PoisonType{
	None, 
	Venom, 
	Plague, 
	Persistent, 
	FoodPoison, 
	Radioactive
}


enum AttackStyle{
	None, 


	Stab, 
	Slash, 
	Defensive, 
	Crush, 
	Shared, 
	Hack, 
	Chop, 


	Accurate, 
	Fast, 


	Focused, 


	LongRange
}


enum CombatStyle{
	Melee, 
	Archery, 
	Magic
}



enum BestiaryTask{
	Kills, 
	DamageTaken, 
	Styles, 
	DropsFound, 
	Streak, 
	SwiftKill
}





enum Enchantment{
	LifeSteal, 
	Critical, 
	Evasion, 
	Thorns, 
	Explosive, 
	Stun, 
	AntiStun, 
	Splash, 
	Executioner, 
	MagicQuiver, 
	ManaSteal, 
	NaturesBounty, 
	ForagersWisdom, 
	EarthsRiches, 
	MinersIntuition, 
	ForestEcho, 
	LumberTrove, 
	OceansAbundance, 
	FishersGift, 
	Cleave, 
	FishingRange, 
	BaitSaver, 
	DoubleCatch, 
	TrophyLuck, 
	Bleed, 
	Riposte, 
	Momentum, 
	Crush, 
	Longshot, 
	Quarry, 
	Deadeye, 
	PinningShot, 
	ArcaneThrift, 
	Twincast, 
	Hex, 
	Manaward, 
	Fortitude, 
	Bulwark, 
	Warding, 
	Steadfast, 
	Lantern, 
	Clarity, 
	Swiftness, 
	Devout, 
	Renewal, 
	Mending, 
	Prismatic_1, 
	Prismatic_2, 
	Prismatic_3, 
	MeleeWard, 
	RangedWard, 
	Stonebreaker, 
	CleanCut, 
	QuickReap, 
	QuickBite, 
	DeepVein, 
	DeepRoots, 
	Regrowth, 
	Forgefire, 
	Hearthline, 
	ManaBloom, 
	Barkstrip, 
	Unseen, 
	CompanionsBond, 
	CatchBreath, 
	LongDraught, 
	Prosperity, 
	Reverence
}



enum EnchantCategory{
	None, 
	Melee, 
	Bow, 
	Staff, 
	Rod, 
	Pickaxe, 
	Axe, 
	Scythe, 
	Helmet, 
	Chestplate, 
	Legplates, 
	Boots, 
	Shield, 
	Cape, 
	Pendant, 
	Ring
}


enum AutoEnchantStatus{
	Ready, 
	NotMember, 
	MissingInput, 
	WrongShard, 
	CannotRoll, 
	AlreadyMatches, 
	BadTarget, 
	NeedsConfirm, 
	Busy, 
	Unavailable
}


enum AutoEnchantStop{
	Matched, 
	OutOfShards, 
	OutOfCleansing, 
	Stopped, 
	Closed, 
	Moved, 
	Combat, 
	ItemChanged, 
	Membership, 
	Logout
}


enum Hits{
	Normal, 
	Poison, 
	Heal, 
	Mana, 
	Divinity, 
	Experience, 
	LevelUp, 
	Critical, 
	Stun, 
	Profession, 
	Drowning, 
	Freezing, 
	Burning, 
	Terror, 
	Explosive, 
	Cleave, 
	Thorns, 
	OneShot, 
	Drain, 
	Miss, 
	Block, 
	Bleed, 
	Splash
}



enum Effects{
	None, 
	Critical, 
	Terror, 
	Stun, 
	Teleporting, 
	Healing, 
	FireBall, 
	IceBall, 
	PoisonBall, 
	AdminInvisible, 
	Invisible, 
	LavaBall, 
	Radioactive, 
	Cleave, 
	Boulder, 
	Running, 
	Wastes, 
	HotSauce, 
	DualistsMark, 
	ThickSkin, 
	SnowPotion, 
	FirePotion, 
	Burning, 
	Freezing, 
	Invincible, 
	HealthPassive, 
	ManaPassive, 
	DivinityPassive, 

	AccuracyBuff, 
	StrengthBuff, 
	DefenseBuff, 
	MagicBuff, 
	ArcheryBuff, 
	AccuracySuperBuff, 
	StrengthSuperBuff, 
	DefenseSuperBuff, 
	MagicSuperBuff, 
	ArcherySuperBuff, 

	Bleed, 
	Drowning, 
	SpeedPotion, 
	Drunk, 

	AccuracyBoost, 
	StrengthBoost, 
	DefenseBoost, 
	ArcheryBoost, 
	MagicBoost, 
	AccuracySuperBoost, 
	StrengthSuperBoost, 
	DefenseSuperBoost, 
	ArcherySuperBoost, 
	MagicSuperBoost, 
	ProtectFromMelee, 
	ProtectFromArchery, 
	ProtectFromMagic, 
	BoostRegeneration, 
	DeathsGrace, 
	SuperBoostRegeneration, 
	WarriorsBlessing, 
	SorcerersBlessing, 
	RangersBlessing, 

	Balloon1, 
	Balloon2, 
	Balloon3, 
	Balloon4, 
	Balloon5, 
	AntiPoisonPotion, 
	CouragePotion, 
	StealthPotion, 
	RestorePotion, 
	IronhideBrew, 
	SoulBrew, 
	StormBrew, 
	ViperBrew, 
	WarBrew, 
	WindshotBrew, 



	HuntersMark, 
	PredatorsMark, 
	Knockup, 
	ArmourFrost, 
	ArmourStone, 
	ArmourWind, 
	ArmourFlame, 
	EternalVigil, 
	Taunt, 
	BreakthroughCharge, 
	TurtleMode, 
	Berserk, 
	DefensiveStance, 
	FullSprint, 
	CrippleSlow, 
	Immobilize, 
	ArmourShred, 
	AdrenalineSurge, 
	WarCry, 
	Rally, 
	StunWard, 
	TerrorBurst, 
	Splash, 
	FlameBurst, 
	FrostBurst, 
	WellRested, 
	TeleportOut, 
	TeleportIn, 
	EscapeCharge, 
	EscapeOut, 
	EscapeIn, 
	Resting, 
	Sweethearts, 
	Mired, 
	Holy, 


	Explosive, 
	Crush, 
	Hex, 
	Rooted, 
	Twincast
}



enum Actions{
	Idle, 
	Attack, 
	AttackBow, 
	Walk, 
	Orientate, 
	Summon, 
	Ready, 
	Telegraph, 
	Activate, 
	Death, 
	ActivateMirror, 
	Clip
}






enum AbilityCategory{
	Ability, 
	Spell
}



enum AbilityType{
	Passive, 
	ActiveTargeted, 
	ActiveAoePbaoe, 
	ActiveAoeGround, 
	ActiveChanneled, 
	ActiveToggle, 
	ActiveMobility, 
	ActiveAimed
}








enum TelegraphShape{
	Circle, 
	Ring, 
	Line, 
	Cone, 
	Hemisphere
}




enum AbilityBranch{
	HealthStamina, 
	Melee, 
	Archery, 
	Magic, 
	Wayfarer
}



enum AbilityResource{
	None, 
	Mana, 
	Stamina, 
	Combo
}












enum Element{
	Physical, 
	Water, 
	Earth, 
	Air, 
	Fire, 
	Lightning, 
	Void, 
	Holy
}







enum MobCategory{
	Humanoid, 
	Undead, 
	Demon, 
	Beast, 
	Dragon, 
	Elemental, 
	Construct, 
	Goblinoid, 
	Insect, 
	Aquatic, 
	Plant, 
	Spirit, 
	Giant, 
	Celestial
}


enum HotbarSlotType{
	Item, 
	Divinity, 
	Ability, 
	Spell
}





enum Skills{
	Lumberjacking, 
	Accuracy, 
	Archery, 
	Health, 
	Magic, 
	Mining, 
	Strength, 
	Defense, 
	Fishing, 
	Cooking, 
	Smithing, 
	Crafting, 
	Chiseling, 
	Fletching, 
	Smelting, 
	Foraging, 
	Eating, 
	Loitering, 
	Alchemy, 
	Divinity, 
	Athletics, 
	Milling, 
	Architecture, 
	Adventuring
}




enum QuestStageTask{
	None, 
	Talk, 
	Door, 
	Kill, 
	Lumberjacking, 
	Mining, 
	Fishing, 
	Cooking, 
	Smelting, 
	Foraging, 
	Ironman, 
	Equip, 
	Smithing, 
	Crafting, 
	Chiseling, 
	Fletching, 
	Milling, 
	Alchemy, 
	Chest, 
	Interface, 
	Eat, 
	Trigger, 
	Loot, 
	Spell, 
	Action
}


enum TaskAction{
	Kill, 
	Collect, 
	Craft, 
	Fish, 
	Cook, 
	Smith, 
	Mine, 
	Forage, 
	Enchant
}


enum AdventuringTaskCategory{
	Killing, 
	Processing, 
	Gathering, 
	Fetch, 
	Retrieval
}


enum AdventuringHotCold{
	IceCold, 
	Cold, 
	Warm, 
	Hot, 
	Burning
}


enum AdventuringFavorTier{
	Neutral, 
	Friendly, 
	Respected, 
	Honored, 
	Exalted
}


enum AdventuringDifficulty{
	Comfortable, 
	Balanced, 
	Challenging
}




enum DuelStage{
	None, 
	Request, 
	FirstScreen, 
	SecondScreen, 
	InProgress, 
	Win, 
	Lose, 
	Draw
}


enum DuelRestriction{
	NoFood, 
	NoPotions, 
	NoDivinity, 
	NoMovement, 
	NoWeapon, 
	NoShield, 
	NoHelmet, 
	NoChestplate, 
	NoLegplates, 
	NoBoots, 
	NoCape, 
	NoRing, 
	NoPendant, 
	NoArrows, 
	NoAbilities
}


enum ColosseumGameMode{
	Normal, 
	Spectate, 
	Party, 
	Challenge, 
	Timed
}


enum ColosseumDifficulty{
	Normal, 
	Veteran, 
	Champion
}



enum ColosseumModifier{
	Swift, 
	Relentless, 
	Bloodletting, 
	Brutal, 
	Swarm, 
	Legion, 
	ScorchedEarth, 
	Hourglass, 
	Famine
}


enum ColosseumPhase{
	Combat, 
	Intermission, 
	Ended
}


enum ColosseumOutcome{
	Completed, 
	CashedOut, 
	Defeated, 
	Forfeited
}



enum ColosseumClass{
	None, 
	Warrior, 
	Mage, 
	Ranger
}


enum ColosseumBoonRarity{
	Common, 
	Rare, 
	Legendary, 
	Divine
}


enum ColosseumBoon{
	TokenBounty, 
	TokenHunter, 
	Regeneration, 
	IronSkin, 
	KeenEdge, 
	FlameWard, 
	FrostWard, 
	VenomWard, 
	SwiftFeet, 
	VampireFang, 
	SecondWind, 
	LaurelWreath, 
	Glutton, 
	Bulwark, 
	Berserker, 
	GamblersCurse, 
	BloodPact, 
	StunWard, 
	Vitality, 
	Endurance, 
	TooAngryToDie, 
	Flurry, 
	Quickening, 
	Overcharge, 
	Daredevil, 
	Hawkeye, 
	Momentum, 
	SpikedHide
}


enum ColosseumMutator{
	None, 
	BloodMoon, 
	Fog, 
	Bounty, 
	SupplyDrop, 
	Frenzy, 
	Siege
}


enum ColosseumShop{
	Alchemist, 
	Priest, 
	General
}



enum ColosseumAffix{
	Shielded, 
	Vampiric, 
	Volatile, 
	Splitting, 
	Hasted
}



enum RepairSource{
	Equipment, 
	Inventory
}



enum GiftExchangeStage{
	None, 
	Signup, 
	Signed, 
	Elsewhere, 
	Letter, 
	Wrapped, 
	Reveal, 
	Missed
}



enum GiftExchangeGift{
	None, 
	Gift, 
	Keepsake, 
	Present
}




enum PurchasePlatform{
	None, 
	Google, 
	Apple, 
	Steam, 
	Unused
}


enum PurchaseState{
	UNSPECIFIED_STATE = 0, 
	PURCHASED = 1, 
	PENDING = 2, 
}


enum BillingResponse{
	SERVICE_TIMEOUT = -3, 
	FEATURE_NOT_SUPPORTED = -2, 
	SERVICE_DISCONNECTED = -1, 
	OK = 0, 
	USER_CANCELED = 1, 
	SERVICE_UNAVAILABLE = 2, 
	BILLING_UNAVAILABLE = 3, 
	ITEM_UNAVAILABLE = 4, 
	DEVELOPER_ERROR = 5, 
	ERROR = 6, 
	ITEM_ALREADY_OWNED = 7, 
	ITEM_NOT_OWNED = 8, 
	NETWORK_ERROR = 12
}


enum OfferType{
	Sell, 
	Buy
}


enum ExpLampType{
	Positive, 
	Negative
}





enum ContainerType{
	Bank, 
	Inventory, 
	Trade, 
	LootBag, 
	Hotbar, 
	Spell, 
	Ability, 
	Divinity, 
	Decoration, 
	CosmeticBank, 
	BoatHold, 
	GuildBank, 
	StakeChest, 
	PetPack, 
	TabletStore
}



enum TabletRequirement{
	Quest, 
	Achievement, 
	AnyAchievement
}



const _o4c906f8f: Array[ContainerType] = [ContainerType.CosmeticBank, ContainerType.TabletStore]


enum ContainerAccess{
	Everyone, 
	Roommates, 
	Friends, 
	Whitelist, 
	Owner
}


enum PromptType{
	None, 
	Quest, 
	Party, 
	Guild, 
	Instance, 
	Housing, 
	WishingWell, 
	Portal, 
	Destroy
}


enum ChatType{
	Game, 
	PrivateMessage, 
	Global, 
	Guild, 
	Party
}


enum PartyLootMode{
	Personal, 
	FreeForAll, 
	RoundRobin, 
	RandomShare
}


enum PartyReadyState{
	Start, 
	Ready, 
	NotReady
}


enum PartySetting{
	ExperienceShare, 
	LootMode
}


enum PartyFlag{
	Eligible = 1, 
	InRange = 2, 
	LevelOk = 4, 
	Active = 8, 
	SameInstance = 16, 
	Alive = 32, 
	InRealm = 64, 
	OnGroupTask = 128
}


enum SocialType{
	Friends, 
	Blocked
}



enum RequestDirection{
	Incoming, 
	Outgoing
}



enum RequestAction{
	Accept, 
	Decline, 
	Cancel
}



enum TradeStage{
	None, 
	FirstScreen, 
	SecondScreen
}



enum RequestType{
	Trade, 
	Duel
}



enum InviteAction{
	Accept, 
	Decline, 
	Revoke
}



enum InviteDirection{
	Incoming, 
	Outgoing
}



enum GuildJoinPolicy{
	Everyone, 
	Approval, 
	InviteOnly
}



enum ApplicationAction{
	Approve, 
	Decline, 
	Withdraw
}



enum ApplicationDirection{
	Mine, 
	Guild
}



enum GuildPayoutAction{
	Open, 
	Distribute, 
	Awarded
}


enum HousePrivacy{
	Public, 
	FriendsOnly, 
	Private
}



enum CollectionUnlock{
	Item, 
	Set, 
	Fish
}




enum ItemRarity{
	Common, 
	CommonPet, 
	Uncommon, 
	UncommonPet, 
	Rare, 
	RarePet, 
	Epic, 
	EpicPet, 
	Legendary, 
	LegendaryPet, 
	Mythical, 
	MythicalPet, 
	Divine, 
	DivinePet, 
	Halloween, 
	HalloweenPet, 
	Christmas, 
	ChristmasPet, 
	Valentines, 
	ValentinesPet, 
	Quest, 
	QuestPet, 
	Special, 
	SpecialPet, 
	Patreon, 
	PatreonPet, 
	Antique, 
	AntiquePet, 
	Cosmetic
}



enum Equipment{
	Helmet, 
	Pendant, 
	Arrows, 
	Chestplate, 
	Weapon, 
	Shield, 
	Ring, 
	Skin, 
	WeaponSkin, 
	Legplates, 
	Cape, 
	Boots, 
	CapeSkin, 
	HelmetSkin, 
	ShieldSkin, 
	Mount, 
	ToolAxe, 
	ToolPickaxe, 
	ToolFishingRod, 
	ToolScythe
}


enum Appearance{
	Skin
}


enum ResourceState{
	Default, 
	Depleted
}





enum AutoLootAction{
	Loot, 
	Skip
}



enum AutoLootConditionKind{
	Item, 
	Tag, 
	Rarity, 
	Skill, 
	Value, 
	Odds, 
	Killed, 
	Mob, 
	Roll, 
	Flag
}



enum AutoLootKill{
	Boss, 
	Miniboss, 
	Elite, 
	Regular
}



enum AutoLootRoll{
	Signature, 
	Table, 
	Event
}



enum AutoLootFlag{
	New, 
	Untradeable, 
	Quest, 
	Noted, 
	Announced
}



enum AutoLootRuleStatus{
	Active, 
	NeedsTier, 
	Broken
}



enum AutoLootOutcome{
	Looted, 
	QuestProtected, 
	SkippedByRule, 
	SkippedByDefault, 
	NoSpace, 
	NoAccess, 
	NotYours, 
	OutOfRange, 
	Dead, 
	Elsewhere
}






enum ProfilePage{
	Overview, 
	Badges, 
	Equipment, 
	Customise, 
	Pets
}



enum ProfileBlock{
	TotalLevel, 
	CombatLevel, 
	Quests, 
	Achievements, 
	CollectionLog, 
	Playtime, 
	MemberSince, 
	Guild, 
	PvpRecord, 
	Fishing, 
	ColosseumBestWave, 
	Adventuring
}


enum ProfilePrivacy{
	Everyone, 
	Friends, 
	OnlyMe
}



enum ProfileRefusal{
	None, 
	NotFound, 
	Private, 
	Blocked
}



enum SubscriptionTier{
	None, 
	TierOne, 
	TierTwo, 
	TierThree
}


enum UnlockKind{
	Badge, 
	Frame, 
	Banner, 
	Formation, 
	BoatPaint
}



enum UnlockSource{
	Achievement, 
	AccountType, 
	Rank, 
	Grant, 
	Default, 
	Stat, 
	Purchase, 
	DiscordBoost
}



enum BadgeSlot{
	Chosen, 
	Account, 
	Staff
}




enum MarkerCategory{
	PartyMember, 
	WorldEvent, 
	FishingHotspot, 
	Quest, 
	Tablet
}


enum MarkerScope{
	World, 
	Party, 
	Personal
}


enum MarkerChange{
	Add, 
	Move, 
	Update, 
	Remove
}


enum MarkerFlag{
	Moving = 1, 
	Trackable = 2, 
	Pulse = 4
}




enum EntityType{
	Generic, 
	Player, 
	NPC, 
	Item, 
	Mob, 
	Chest, 
	Projectile, 
	Object, 
	Pet, 
	LootBag, 
	Effect, 
	Tree, 
	Rock, 
	Foraging, 
	FishSpot, 
	Decoration, 
	Boat
}




enum AreaType{
	None, 
	Music, 
	Overlay, 
	SafeZone, 
	Pvp, 
	Door, 
	Minigame, 
	Camera, 
	Indoor, 
	Wastelands, 
	Cave, 
	Dynamic, 
	Instance, 
	Chest, 
	MobChest, 
	Light, 
	Sign, 
	Warp, 
	Tutorial, 
	HousePortal, 
	Piece, 
	PieceUnused1, 
	PieceUnused2, 
	TileAlternative, 
	Retrieval, 
	Soundscape, 
	Object, 
	Dock, 
	Guild, 
	WildFishing
}



enum BoatState{
	Stowed, 
	Deployed, 
	Adrift, 
	Destroyed
}



enum BoatAccess{
	Everyone, 
	Party, 
	Guild, 
	Friends, 
	Whitelist, 
	Private
}



enum BoatPermission{
	Board, 
	Hold, 
	Helm
}




enum BoatUpgrade{
	Speed, 
	Turn, 
	Hold, 
	Crew, 
	Stack
}




enum BoatPart{
	Hull, 
	Trim, 
	Sail, 
	Accent
}


enum SailPattern{
	Plain, 
	Stripes, 
	Band, 
	Emblem
}


enum HullPattern{
	None, 
	Single, 
	Double
}



enum PaintMotion{
	None, 
	Hue, 
	Flow, 
	Aurora, 
	Waves, 
	Shimmer, 
	Sparkle, 
	Pulse, 
	Lava, 
	Storm
}



enum FishingOutcome{
	Missed, 
	Escaped, 
	Snapped, 
	Empty, 
	Cancelled, 
	Interrupted
}




enum BannerCrests{
	None, 
	Star, 
	Hawk, 
	Phoenix, 
	WishingGod, 
	AbilityGod, 
	EldenFesh
}


enum BannerOutline{
	StyleOne, 
	StyleTwo, 
	StyleThree, 
	StyleFour, 
	StyleFive
}


enum GuildRank{
	Fledgling, 
	Emergent, 
	Established, 
	Adept, 
	Veteran, 
	Elite, 
	Master, 
	Landlord
}


enum GuildType{
	Social, 
	Competitive
}



enum GuildPermission{
	Invite, 
	Kick, 
	Promote, 
	Demote, 
	EditBanner, 
	EditRanks, 
	EditSettings, 
	ScheduleEvents, 
	DeclareWar, 
	ConvertType, 
	AcceptGuildTasks, 
	Decorate, 
	RemoveDecoration, 
	PurchaseArea, 
	BankConfigure, 
	SetMotd, 
	OfficerListen, 
	OfficerSpeak, 
	PurchaseTaskSlot, 
	Advertise, 
	PurchaseSeat, 
	ApproveRequests, 
	DistributeFishingRewards
}



enum GuildAreaTier{
	Starter
}



enum GuildChatChannel{
	Guild, 
	Officer
}


enum GuildEventType{
	Event, 
	Announcement
}



enum GuildEventAction{
	Create, 
	Delete, 
	Rsvp
}



enum GuildInfoSection{
	Motd, 
	About, 
	Chronicle
}



enum GuildTextField{
	Motd, 
	Info
}


enum GuildEventRsvp{
	Confirmed, 
	Standby, 
	Out
}



enum GuildChronicleType{
	Join, 
	Leave, 
	Kick, 
	RankChange, 
	OwnershipTransfer, 
	Succession, 
	Conversion, 
	Disband, 
	BannerChange, 
	PermissionChange, 
	RankNameChange, 
	WarDeclared, 
	WarResult, 
	AreaUnlock, 
	AreaPurchase, 
	Advertise, 
	SeatPurchase, 
	JoinPolicyChange, 
	ApplicationDeclined, 
	ApplicationWithdrawn, 
	ApplicationCancelled
}


enum GuildWarMode{
	LastManStanding, 
	CaptureTheFlag, 
	MostKills
}




enum GuildWarJoinRefusal{
	None, 
	NotYourWar, 
	NotStarted, 
	LastMinute, 
	InCombat, 
	AlreadyInside, 
	Dead, 
	Eliminated, 
	OutsidePortal, 
	AnotherMinigame
}


enum GuildWarFlagAction{
	Taken, 
	Dropped, 
	Returned, 
	Scored
}


enum GuildTaskCategory{
	Killing, 
	Gathering, 
	Processing, 
	GuildWar, 
	StoreSell, 
	WorldEvent
}


enum GuildOutline{
	StyleOne, 
	StyleTwo, 
	StyleThree, 
	StyleFour, 
	StyleFive, 
}



enum GuildBankOperation{
	Deposit, 
	Withdraw, 
	Move, 
	GrantClaimed
}




enum GuildBankResult{
	Accepted, 
	Refused, 
	Grant
}




enum Gender{
	Male, 
	Female
}


enum SkinType{
	Normal, 
	Black, 
	Blue, 
	Green, 
	Mint, 
	Moss, 
	Purple, 
	Red, 
	Stone, 
	Teal, 
	Wood, 
	Yellow
}


enum HairType{
	Normal, 
	Teal, 
	Pink, 
	Red, 
	Green, 
	White, 
	Grey, 
	Dark, 
	Blonde, 
	Blue, 
	Purple
}


enum EyesType{
	Normal, 
	Teal, 
	Pink, 
	Red, 
	Green, 
	Grey, 
	Dark, 
	Orange, 
	Yellow, 
	Blue, 
	Purple
}


enum ChestType{
	Blue, 
	Brown, 
	Dark, 
	Green, 
	Grey, 
	Pink, 
	Purple, 
	Red, 
	Teal, 
	White, 
	Yellow
}




enum ShowcaseEventKind{
	Spawn, 
	Look, 
	Despawn, 
	Camera, 
	Sky
}


enum ShowcaseLookKind{
	Player, 
	Npc, 
	Resource, 
	Pet
}


enum ShowcaseSourceState{
	Changed, 
	Ended
}


enum ShowcaseEndReason{
	None, 
	Full, 
	Offline, 
	Disabled, 
	Outdated
}





enum PetPerkEffect{
	CombatExperience, 
	PetExperience, 
	BiteSpeed, 
	DropChance, 
	DivinityExperience, 
	SkillingPetChance, 
	GatherChance, 
	HungerRate, 
	WeightRelief, 
	GoldFind, 
	StaminaRegen, 
	HearthExperience, 
	Durability, 
	WellFedDuration, 
	GatheringExperience, 
	PackLeader, 
	FoodEfficiency, 
	ArtisanExperience, 
	BagSlots, 
	AdventuringTokens
}



enum PetPerkRarity{
	Basic, 
	Rare, 
	Legendary
}



enum PetInteraction{
	Feed, 
	Pickup
}



enum PetKeeperView{
	Register, 
	Adopt
}



enum HousingBatchOp{
	Add, 
	Remove, 
	Replace, 
	Move
}



enum TeleportStyle{
	Plain, 
	Arcane, 
	Escape
}



enum AutotilePlane{
	Ground, 
	Structure
}



enum AutotileKind{
	Floor, 
	Wall, 
	Door, 
	Window
}
