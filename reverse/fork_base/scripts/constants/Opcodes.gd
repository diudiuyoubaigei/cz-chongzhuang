class_name Opcodes


enum Login{
	Login, 
	Register, 
	Guest, 
	Apple, 
	Google, 
	Steam, 
	Select, 
	Create, 
	Token
}



enum HubAuth{
	Password, 
	Apple, 
	Google, 
	Steam, 
	Refresh, 
	Logout, 
	Register, 
	TwoFactorSubmit
}


enum Lobby{
	Add, 
	Remove, 
	Select, 
	Load, 
	Message
}

enum EntityOpcode{
	Spawn, 
	Despawn
}

enum List{
	Spawns, 
	Positions
}

enum Equipment{
	Equip, 
	Unequip, 
	Style, 
	Mount, 
	Durability, 
	SetBonus, 
	Hold
}

enum Movement{
	Started, 
	Step, 
	Stop, 
	Move, 
	Follow, 
	Entity, 
	Speed, 
	Teleport, 
	Path, 
	Orientation, 
	Position, 
	Interpolate, 
	Telemetry, 
	DashAck
}

enum Points{
	Batch, 
	Update
}

enum Target{
	Talk, 
	Attack, 
	None, 
	Object, 
	Item, 
	Trade
}

enum Projectile{
	Static, 
	Dynamic, 
	Create, 
	Update, 
	Impact
}

enum Network{
	Ping, 
	Pong, 
	Sync, 
	Pause
}

enum ContainerOpcode{
	Open, 
	Load, 
	Batch, 
	Remove, 
	Select, 
	Swap, 
	Deposit, 
	Update, 
	Tab, 
	AssignHotbar, 
	SlotLock, 
	PurchaseSlots, 
	Token, 
	Resize, 
	Sort, 
	Use, 
	Locks
}

enum Ability{
	Load, 
	Add, 
	Update, 
	Use, 
	Toggle, 
	Cooldown, 
	AllocateTalent, 
	Respec, 
	TalentUpdate, 
	TalentState, 
	PointEarned, 
	WorkbenchOpen, 
	Channel, 
	Vfx, 
	Telegraph, 
	Active, 
	Dash, 
	Lunge, 
	TelegraphClear
}

enum Quest{
	Batch, 
	Progress, 
	Finish, 
	Track, 
	Definition
}

enum Achievement{
	Batch, 
	Progress
}

enum CollectionLog{
	List, 
	Statistics, 
	Completed, 
	Rarity, 
	Unlock, 
	Catchup, 
	Fish, 
	Colosseum
}

enum Payment{
	Request, 
	Validate, 
	Cancel
}

enum Notification{
	Ok, 
	YesNo, 
	Text, 
	Banner, 
	VolatileBanner, 
	Interface
}

enum Experience{
	Sync, 
	Skill
}

enum NPC{
	Talk, 
	Store, 
	Bank, 
	Enchant, 
	Altar, 
	Countdown, 
	Hairdresser
}

enum Trade{
	Request, 
	Add, 
	Remove, 
	Accept, 
	Close, 
	Open, 
	Select, 
	Stage
}

enum Enchant{
	Select, 
	Confirm, 
	Odds, 
	AutoPreview, 
	AutoStart, 
	AutoStop, 
	AutoProgress, 
	AutoEnd
}

enum Guild{
	Create, 
	Login, 
	Join, 
	Status, 
	Leave, 
	Rank, 
	Update, 
	Experience, 
	Banner, 
	List, 
	Error, 
	Chat, 
	Promote, 
	Demote, 
	Kick, 
	ToggleInvite, 
	Invite, 
	Pricing, 
	Convert, 
	Permissions, 
	RankNames, 
	Contribute, 
	TaskBoard, 
	TaskAccept, 
	TaskCancel, 
	WarHistory, 
	Scoreboard, 
	BankOp, 
	BankState, 
	BankConfig, 
	BankLedger, 
	Area, 
	Decorate, 
	RemoveDecoration, 
	Events, 
	Chronicle, 
	Motd, 
	RelocateDecoration, 
	InfoSections, 
	TaskSlot, 
	ChatHistory, 
	Invites, 
	InviteResolve, 
	Advertise, 
	Seat, 
	JoinPolicy, 
	Apply, 
	Applications, 
	ApplicationResolve, 
	TaskPurchase, 
	FishingPayout, 
	FishingContributions, 
	DisbandDate
}

enum GuildWar{
	Open, 
	Challenge, 
	Accept, 
	Decline, 
	Start, 
	End, 
	Update, 
	Kill, 
	Flag, 
	Score, 
	History, 
	Setup, 
	Portal, 
	Join, 
	Leave
}

enum Pointer{
	Location, 
	Entity, 
	Relative, 
	List, 
	Clear, 
	Mobs, 
	Resources
}

enum Warp{
	Sync
}

enum Store{
	Open, 
	Close, 
	Buy, 
	Sell, 
	Update, 
	Select, 
	Undo, 
	Global, 
	Sync, 
	Restrictions, 
	Featured
}

enum Overlay{
	Set, 
	Clear, 
	Lamp, 
	Remove, 
	Darkness
}

enum Camera{
	LockX, 
	LockY, 
	FreeFlow, 
	Player, 
	Path, 
	End
}

enum Command{
	CtrlClick, 
	Close, 
	List
}

enum Skill{
	Batch, 
	Update
}

enum Minigame{
	Select, 
	Update, 
	Spectate, 
	Profile, 
	Draft, 
	Leave, 
	Result, 
	Hub, 
	Boon, 
	LevelUp, 
	Shop, 
	Ready, 
	Revive, 
	Reroll
}

enum Bubble{
	Entity, 
	Position
}

enum Effect{
	Add, 
	Remove, 
	Update
}

enum Social{
	List, 
	Add, 
	Remove, 
	Status, 
	Sync, 
	Rename, 
	Request, 
	Resolve, 
	Requests, 
	Clear, 
	Sweetheart
}

enum Player{
	Login, 
	Logout, 
	LoggedIn
}

enum Crafting{
	Open, 
	Select, 
	Craft
}

enum LootBag{
	Open, 
	Take, 
	TakeAll, 
	Close
}

enum Pet{
	Pickup, 
	Summon, 
	Rest, 
	Lead, 
	Rename, 
	Feed, 
	FeedAll, 
	ApplyPerk, 
	ClearPerk, 
	OpenPack, 
	Return, 
	Bond, 
	State, 
	Update, 
	Info, 
	Definitions, 
	Formation, 
	Register, 
	Adopt, 
	Keeper, 
	Interact, 
	Arrange, 
	UnlockFormation
}

enum Interface{
	Open, 
	Close
}

enum Prompt{
	Accept, 
	Decline, 
	Close, 
	Option
}

enum Party{
	Create, 
	Add, 
	Remove, 
	Leave, 
	Invite, 
	LootShare, 
	ExperienceShare, 
	Roster, 
	Respond, 
	Promote, 
	Settings, 
	Sync, 
	Loot, 
	Ready
}

enum Divinity{
	Toggle, 
	Select, 
	Confirm
}

enum Interact{
	OptionMenu, 
	Proximity
}

enum DespawnMeta{
	None, 
	ImpactPosition, 
	Pickup
}

enum Combat{
	AttackLast, 
	Target, 
	Melee, 
	Archery, 
	Magic, 

	Disengage
}

enum Appearance{
	Update, 
	Nightcap
}

enum Billboard{
	Open, 
	Select
}

enum Athletics{
	Run
}

enum Tasks{
	Sync, 
	Claim
}

enum Hotbar{
	Update, 
	Select, 
	Sync
}

enum Settings{
	Batch, 
	GuildInvites, 
	PartyInvites, 
	ServerMessages, 
	AutoRetaliate, 
	BeginnerAchievements, 
	AutoSwitchTools, 
	TaskNotifications, 
	AutoLoot, 
	AutoLootFilter, 
	MovementMode, 
	ResetRegions, 
	SkillTrackerPins, 
	ObjectiveTracker, 
	FriendRequests, 
	AutoLootPickup, 
	AutoLootRules, 
	AutoLootResult, 
	AutoLootPreview, 
	AutoLootCatalogue, 
	LecternToMap
}

enum Exchange{
	Buy, 
	Sell, 
	Open, 
	Select, 
	Update, 
	Match, 
	Cancel, 
	Claim, 
	Toggle, 
	Token, 

	Browse, 
	Orders, 
	Trades, 
	Stats, 
	Chart, 

	Settle, 
	Depth, 
	ClaimAll
}

enum SpellBook{
	Select, 
	Deselect, 
	Cooldown
}

enum Update{
	Unknown, 
	Version, 
	Complete, 
	ImageData, 
	AnimationData, 
	Items, 
	NPCs, 
	Mobs, 
	Resources, 
	Quests, 
	Achievements, 
	Divinity, 
	Spells, 
	Guides, 
	EffectEntities, 
	Decoration, 
	Pieces, 
	Unused, 
	Catalogs, 
	Abilities, 
	Sets, 
	PackManifest, 
	PackChunk, 
	Fishing, 
	Tables, 
	Profile, 
	Showcase, 
	Pets, 
	Enchantments
}

enum Area{
	PVP, 
	Overlay, 
	Indoor, 
	Caves, 
	Wastelands, 
	Camera, 
	Music, 
	Minigame, 
	Soundscape, 
	Dock, 
	WildFishing, 
	Location
}

enum ATM{
	Select, 
	Undo, 
	Confirm
}

enum Duel{
	Request, 
	Add, 
	Remove, 
	Accept, 
	Close, 
	Open, 
	Select, 
	Restriction, 
	Equipment, 
	Stage, 
	Result, 
	Message
}


enum Housing{
	Enter, 
	Leave, 
	Place, 
	Remove, 
	Update, 
	Error, 
	AddPiece, 
	RemovePiece, 
	SetPrivacy, 
	Kick, 
	VisitorUpdate, 
	SpawnPoint, 


	RoommateInvite, 
	RoommateRemove, 
	RoommateUpdate, 
	PortalInfo, 


	InstanceCreated, 
	InstanceDestroyed, 
	InstanceCheck, 
	InstanceExists, 
	OwnerBlocked, 


	FavoriteAdd, 
	FavoriteRemove, 
	FavoriteList, 
	PublicHousesList, 
	RecentVisits, 
	HouseStats, 
	SearchHouses, 
	RateHouse, 
	GetRating, 


	LockDecoration, 
	WhitelistPlayer, 


	LockDeposit, 
	LockWithdraw, 
	WhitelistDeposit, 
	WhitelistWithdraw, 
	Batch, 
	BlueprintSave, 
	BlueprintList, 
	BlueprintDelete, 
	BlueprintPaste, 
	BlueprintCost, 
	Privacy, 
	InstanceReclaim, 
	Ban, 


	Portal, 
	PortalTravel, 
	PortalAttune, 
	PortalRename
}

enum GlobalChat{
	Sync
}

enum Dialogue{
	Open, 
	Continue, 
	Choice, 
	Close, 
	Select
}


enum Adventuring{
	Open, 
	Accept, 
	Progress, 
	Complete, 
	Claim, 
	Cancel, 
	Refresh, 
	FavourInfo, 
	Store, 
	TurnIn, 
	Dig, 
	Timer, 
	SetDifficulty, 
	Clue, 
	StreakInsurance, 
	ExtraOfferSlot, 
	StorePurchase, 
	ToggleGroup, 
	DailyLimit, 
	GroupInvite, 
	GroupRespond
}

enum WishingWell{
	Open, 
	Contribute, 
	Update, 
	Close, 
	Boost
}

enum Sound{
	Play
}


enum DisplayName{
	Submit, 
	Accepted, 
	Rejected
}

enum InfoDisclaimer{
	Show
}

enum BugReport{
	Submit, 
	Request, 
	List, 
	DetailRequest, 
	Detail, 
	Message, 
	Delete, 
	Intake
}


enum Fishing{
	Cast, 
	Hook, 
	Reel, 
	Cancel, 
	Bite, 
	Fight, 
	Result, 
	Float, 
	Hotspot, 
	Records, 
	Trophies, 
	Aim, 
	Catch, 
	Bait, 
	Strip, 
	Snap, 
	Survey, 
	Claim, 
	Waters
}


enum Vehicle{
	Deploy, 
	Board, 
	Disembark, 
	Helm, 
	Steer, 
	DeckMove, 
	Dock, 
	Hold, 
	State, 
	Riders, 
	Boarded, 
	Ashore, 
	Correction, 
	Catalogue, 
	Purchase, 
	Select, 
	Owned, 
	Recover, 
	Settings, 
	Access, 
	Allow, 
	Seat, 
	Upgrade, 
	Paint, 
	Nearby, 
	Overboard, 
	Livery, 
	UnlockPaint
}


enum Request{
	Show, 
	Respond, 
	Cancel
}


enum Profile{
	View, 
	Request, 
	Loadout, 
	State, 
	Unlock, 
	Definitions
}


enum Marker{
	Snapshot, 
	Delta
}


enum Repair{
	List, 
	Repair
}


enum Showcase{
	Subscribe, 
	Unsubscribe, 
	Snapshot, 
	Chunk, 
	Source, 
	Start, 
	Stop, 
	Limit
}


enum Lesson{
	Play, 
	Seen, 
	List, 
	Definitions
}


enum GiftExchange{
	Open, 
	State, 
	Signup, 
	Wrap, 
	Match, 
	Deliver, 
	Delivered, 
	Return, 
	Login
}


enum Event{
	Info, 
	Open, 
	Request, 
	Store
}
