extends Node2D













































var _o52290692: int = Enums.GuildRank.size() - 1\
if _o37c9d382 != Enums.GuildRank.size() - 1\
else Enums.GuildRank.size() - 2


var loaded_locales: Dictionary = {}




var NAME: String:
	get: return Platform.NAME
	set(value): Platform.NAME = value


var _o84ccface: bool:
	get: return Platform._o84ccface
	set(value): Platform._o84ccface = value


var _odc042c66: String:
	get: return Platform._odc042c66
	set(value): Platform._odc042c66 = value


var _o0118f11d: String:
	get: return Platform._o0118f11d
	set(value): Platform._o0118f11d = value


var _o18dc7635: String:
	get: return Platform._o18dc7635
	set(value): Platform._o18dc7635 = value


var _o8fc0f70e: bool:
	get: return Platform._o8fc0f70e


var _o0f1d47ce: bool:
	get: return Platform._o0f1d47ce


var _o239d60dc: bool:
	get: return Platform._o239d60dc



var Network: Dictionary = Platform._of3cc4304


var _o9e538697: Dictionary = Platform._o72253697


var _o0486adf3: Dictionary = Platform._o6a8cdb14






@warning_ignore("shadowed_global_identifier")
var GameSettings: Dictionary = _o6904713e._o18b4f91c




var INSTANCE: String = ""


var USERNAME: String = ""


var DISPLAY_NAME: String = ""


var _o883cb6b7: int = -1


var _oa0f5cfbb: int = -1


var ADMIN: bool = false


var RANK: int = 0


var ACCOUNT_TYPE: int = AccountType.Normal



var _o3921a4bc: Dictionary = {}


var _o7f1a07bb: bool = false


var BUG_POINTS: int = 0


var _o10b95f47: int = 0


var _o12b35149: int = 0


var _o75319dec: Dictionary = {}


var _o2344158c: bool = false


var PVP: bool = false


var _oa9bec664: bool = false




var _o55012eb6: bool = false


var DEAD: bool = false


var _o5e6ea8bc: bool = false


var _o071b90d0: bool = false


var _o49c93873: bool = false


var _o0dc80715: int = 6


var _oa9e2aebe: int = 0


var _oa94db18d: int = Minigame.None




var _o31473863: int = 0



var _od8714015: String = ""



var _od568bbac: String = ""


var INPUT_REGEX: RegEx = RegEx.new()


var _o5d4807f9: Theme = preload("res://themes/default_theme.tres")







var _ofe7274b5 = {
	"en": "English", 
	"ar": "العربية", 
	"de": "Deutsch", 
	"es": "Español", 
	"fr": "Français", 
	"hi": "हिन्दी", 
	"id": "Bahasa Indonesia", 
	"it": "Italiano", 
	"ja": "日本語", 
	"ko": "한국어", 
	"nb": "Norsk", 
	"nl": "Nederlands", 
	"pl": "Polski", 
	"pt": "Português", 
	"ro": "Română", 
	"ru": "Русский", 
	"tl": "Tagalog", 
	"tr": "Türkçe", 
	"zh": "简体中文"
}

var _oa5ebe96e = {
	None = "none", 
	Attack = "attack", 
	Equip = "equip", 
	DropOne = "drop_one", 
	DropMany = "drop_many", 
	Eat = "eat", 
	Interact = "interact", 
	Bait = "bait", 
	InteractObject = "interact_object", 
	Trade = "trade", 
	Potion = "potion", 
	Follow = "follow", 
	Examine = "examine", 
	AddFriend = "add_friend", 
	PickUp = "pick_up", 
	WalkHere = "walk_here", 
	Invite = "invite", 
	Inspect = "inspect", 
	Duel = "duel", 
	Remove = "remove", 
	Relocate = "relocate", 
	AddBlock = "add_block", 
	CheckTask = "check_task", 
	CheckTime = "check_time", 
	CheckClue = "check_clue", 
	Disembark = "disembark", 
	TakeHelm = "take_helm", 
	ReleaseHelm = "release_helm", 
	OpenContainer = "open_container", 
	Permissions = "permissions", 
	Wield = "wield", 
	RestPet = "rest_pet", 
	ViewOwner = "view_owner", 
	FeedPet = "feed_pet", 
	PickUpPet = "pick_up_pet", 
	SetSweetheart = "set_sweetheart", 
	RemoveSweetheart = "remove_sweetheart", 
	Summon = "summon", 
	Travel = "travel"
}

var _ob4db47ae = {
	Walk = Vector2i(0, 0), 
	Interact = Vector2i(0, 1), 
	Attack = Vector2i(0, 2), 
	Hover = Vector2i(0, 3), 
	HoverColliding = Vector2i(1, 3), 
	HoverInteract = Vector2i(0, 4), 
	HoverAttack = Vector2i(1, 4)
}

var _o1fcdefa2 = {
	DiurnalCycles.Night: Color("#5171d6"), 
	DiurnalCycles.Dawn: Color("#d697a2"), 
	DiurnalCycles.Day: Color("#ffffff"), 
	DiurnalCycles.Dusk: Color("#b5c273")
}

var _o128a04ca = {
	Equipment.Helmet: "Helmet", 
	Equipment.Legplates: "Legplates", 
	Equipment.Chestplate: "Chestplate", 
	Equipment.Skin: "Skin", 
	Equipment.Cape: "Cape", 
	Equipment.CapeSkin: "CapeSkin", 
	Equipment.Shield: "Shield", 
	Equipment.Weapon: "Weapon", 
	Equipment.WeaponSkin: "WeaponSkin", 
	Equipment.Pendant: "Pendant", 
	Equipment.Arrows: "Arrows", 
	Equipment.Ring: "Ring", 
	Equipment.Boots: "Boots", 
	Equipment.HelmetSkin: "HelmetSkin", 
	Equipment.ShieldSkin: "ShieldSkin", 
	Equipment.Mount: "Mount", 
	Equipment.ToolAxe: "ToolAxe", 
	Equipment.ToolPickaxe: "ToolPickaxe", 
	Equipment.ToolFishingRod: "ToolFishingRod", 
	Equipment.ToolScythe: "ToolScythe"
}

var _occbfc01c = {
	Skills.Health: "Health", 
	Skills.Accuracy: "Accuracy", 
	Skills.Strength: "Strength", 
	Skills.Defense: "Defense", 
	Skills.Archery: "Archery", 
	Skills.Magic: "Magic", 
	Skills.Lumberjacking: "Lumberjacking", 
	Skills.Mining: "Mining", 
	Skills.Fishing: "Fishing", 
	Skills.Foraging: "Foraging", 
	Skills.Crafting: "Crafting", 
	Skills.Cooking: "Cooking", 
	Skills.Fletching: "Fletching", 
	Skills.Smithing: "Smithing", 
	Skills.Alchemy: "Alchemy", 
	Skills.Divinity: "Divinity", 
	Skills.Athletics: "Athletics", 
	Skills.Eating: "Eating", 
	Skills.Loitering: "Loitering", 
	Skills.Chiseling: "Chiseling", 
	Skills.Smelting: "Smelting", 
	Skills.Milling: "Milling", 
	Skills.Architecture: "Architecture", 
	Skills.Adventuring: "Adventuring"
}


var _o66a2254a = {
	"helmet": [Equipment.Helmet, Equipment.HelmetSkin], 
	"pendant": [Equipment.Pendant], 
	"arrows": [Equipment.Arrows], 
	"chestplate": [Equipment.Chestplate], 
	"weapon": [Equipment.Weapon, Equipment.WeaponSkin], 
	"shield": [Equipment.Shield, Equipment.ShieldSkin], 
	"ring": [Equipment.Ring], 
	"legplates": [Equipment.Legplates], 
	"cape": [Equipment.Cape, Equipment.CapeSkin], 
	"boots": [Equipment.Boots], 
	"mount": [Equipment.Mount], 
	"skin": [Equipment.Skin, Equipment.WeaponSkin, Equipment.HelmetSkin, Equipment.ShieldSkin, Equipment.CapeSkin], 
	"weaponskin": [Equipment.WeaponSkin], 
	"helmetskin": [Equipment.HelmetSkin], 
	"shieldskin": [Equipment.ShieldSkin], 
	"capeskin": [Equipment.CapeSkin], 
	"armor": [Equipment.Helmet, Equipment.Chestplate, Equipment.Legplates, Equipment.Boots], 
}


var _of2028a43 = {
	"common": [ItemRarity.Common, ItemRarity.CommonPet], 
	"uncommon": [ItemRarity.Uncommon, ItemRarity.UncommonPet], 
	"rare": [ItemRarity.Rare, ItemRarity.RarePet], 
	"epic": [ItemRarity.Epic, ItemRarity.EpicPet], 
	"legendary": [ItemRarity.Legendary, ItemRarity.LegendaryPet], 
	"mythical": [ItemRarity.Mythical, ItemRarity.MythicalPet], 
	"divine": [ItemRarity.Divine, ItemRarity.DivinePet], 
	"halloween": [ItemRarity.Halloween, ItemRarity.HalloweenPet], 
	"christmas": [ItemRarity.Christmas, ItemRarity.ChristmasPet], 
	"valentines": [ItemRarity.Valentines, ItemRarity.ValentinesPet], 
	"quest": [ItemRarity.Quest, ItemRarity.QuestPet], 
	"special": [ItemRarity.Special, ItemRarity.SpecialPet], 
	"patreon": [ItemRarity.Patreon, ItemRarity.PatreonPet], 
	"antique": [ItemRarity.Antique, ItemRarity.AntiquePet], 
	"cosmetic": [ItemRarity.Cosmetic], 
}

var _oe81e8a0e = {
	ItemRarity.Common: "#f2a76d", 
	ItemRarity.CommonPet: "#f2a76d", 
	ItemRarity.Uncommon: "#95eb67", 
	ItemRarity.UncommonPet: "#95eb67", 
	ItemRarity.Rare: "#2bcdff", 
	ItemRarity.RarePet: "#2bcdff", 
	ItemRarity.Epic: "#e300df", 
	ItemRarity.EpicPet: "#e300df", 
	ItemRarity.Legendary: "#f5d536", 
	ItemRarity.LegendaryPet: "#f5d536", 
	ItemRarity.Mythical: "#f27916", 
	ItemRarity.MythicalPet: "#f27916", 
	ItemRarity.Divine: "#34ebc0", 
	ItemRarity.DivinePet: "#34ebc0", 
	ItemRarity.Halloween: "#7a367b", 
	ItemRarity.HalloweenPet: "#7a367b", 
	ItemRarity.Christmas: "#cfc6b8", 
	ItemRarity.ChristmasPet: "#cfc6b8", 
	ItemRarity.Valentines: "#cfc6b8", 
	ItemRarity.ValentinesPet: "#cfc6b8", 
	ItemRarity.Quest: "#a8b5b2", 
	ItemRarity.QuestPet: "#a8b5b2", 
	ItemRarity.Special: "#7a73d3", 
	ItemRarity.SpecialPet: "#7a73d3", 
	ItemRarity.Patreon: "#efc9ac", 
	ItemRarity.PatreonPet: "#efc9ac", 
	ItemRarity.Antique: "#ffa34f", 
	ItemRarity.AntiquePet: "#ffa34f", 
	ItemRarity.Cosmetic: "#ec5a77"
};


var _o37a56d1b = {
	ItemRarity.Common: "RARITY_COMMON", 
	ItemRarity.CommonPet: "RARITY_COMMON_PET", 
	ItemRarity.Uncommon: "RARITY_UNCOMMON", 
	ItemRarity.UncommonPet: "RARITY_UNCOMMON_PET", 
	ItemRarity.Rare: "RARITY_RARE", 
	ItemRarity.RarePet: "RARITY_RARE_PET", 
	ItemRarity.Epic: "RARITY_EPIC", 
	ItemRarity.EpicPet: "RARITY_EPIC_PET", 
	ItemRarity.Legendary: "RARITY_LEGENDARY", 
	ItemRarity.LegendaryPet: "RARITY_LEGENDARY_PET", 
	ItemRarity.Mythical: "RARITY_MYTHICAL", 
	ItemRarity.MythicalPet: "RARITY_MYTHICAL_PET", 
	ItemRarity.Divine: "RARITY_DIVINE", 
	ItemRarity.DivinePet: "RARITY_DIVINE_PET", 
	ItemRarity.Halloween: "RARITY_HALLOWEEN", 
	ItemRarity.HalloweenPet: "RARITY_HALLOWEEN_PET", 
	ItemRarity.Christmas: "RARITY_CHRISTMAS", 
	ItemRarity.ChristmasPet: "RARITY_CHRISTMAS_PET", 
	ItemRarity.Valentines: "RARITY_VALENTINES", 
	ItemRarity.ValentinesPet: "RARITY_VALENTINES_PET", 
	ItemRarity.Quest: "RARITY_QUEST", 
	ItemRarity.QuestPet: "RARITY_QUEST_PET", 
	ItemRarity.Special: "RARITY_SPECIAL", 
	ItemRarity.SpecialPet: "RARITY_SPECIAL_PET", 
	ItemRarity.Patreon: "RARITY_PATREON", 
	ItemRarity.PatreonPet: "RARITY_PATREON_PET", 
	ItemRarity.Antique: "RARITY_ANTIQUE", 
	ItemRarity.AntiquePet: "RARITY_ANTIQUE_PET", 
	ItemRarity.Cosmetic: "RARITY_COSMETIC"
}



var _oeec23d33 = {
	Element.Water: "#2bcdff", 
	Element.Earth: "#95eb67", 
	Element.Air: "#cfe8e0", 
	Element.Fire: "#f27916", 
	Element.Lightning: "#f5d536", 
	Element.Void: "#b552f7", 
	Element.Holy: "#ffeaa8"
}


var _oe3905b8a = {
	Element.Water: "ELEMENT_WATER", 
	Element.Earth: "ELEMENT_EARTH", 
	Element.Air: "ELEMENT_AIR", 
	Element.Fire: "ELEMENT_FIRE", 
	Element.Lightning: "ELEMENT_LIGHTNING", 
	Element.Void: "ELEMENT_VOID", 
	Element.Holy: "ELEMENT_HOLY"
}

var _oddc84e95 = {
	Ranks.Moderator: "#02f070", 
	Ranks.Admin: "#3bbaff", 
	Ranks.Veteran: "#d84343", 
	Ranks.Patron: "#db753c", 
	Ranks.Artist: "#b552f7", 
	Ranks.Cheater: "#ffffff", 
	Ranks.TierOne: "#db963c", 
	Ranks.TierTwo: "#e6c843", 
	Ranks.TierThree: "#d6e34b", 
	Ranks.TierFour: "#a9e03a", 
	Ranks.TierFive: "#4b9c85", 
	Ranks.TierSix: "#5e9c2c", 
	Ranks.TierSeven: "#f0e232", 
	Ranks.HollowAdmin: "#3bbaff", 
	Ranks.Booster: "#f47fff", 
	Ranks.Streamer: "#a6df43"
};



var _o7c2ce4f0 = {
	Hits.Normal: {
		fill = Color("#ff3232"), 
		outline = Color("#ffb4b4"), 
		inflicted = {
			fill = Color("#ffffff"), 
			outline = Color("#373737")
		}
	}, 
	Hits.Explosive: {
		fill = Color("#ff3232"), 
		outline = Color("#ffb4b4"), 
		inflicted = {
			fill = Color("#ffffff"), 
			outline = Color("#373737")
		}
	}, 
	Hits.Critical: {
		fill = Color("#cc00ccd9"), 
		outline = Color("#ffb4b4d9"), 
		inflicted = {
			fill = Color("#FF99CC"), 
			outline = Color("#373737")
		}
	}, 
	Hits.Cleave: {
		fill = Color("#36d13c"), 
		outline = Color("#46eb5f"), 
		inflicted = {
			fill = Color("#74ec86"), 
			outline = Color("#67b273")
		}
	}, 
	Hits.Poison: {
		fill = Color("#42b74d"), 
		outline = Color("#327832")
	}, 
	Hits.Heal: {
		fill = Color("#50ff50"), 
		outline = Color("#327832")
	}, 
	Hits.Mana: {
		fill = Color("#495ee4"), 
		outline = Color("#383f85")
	}, 
	Hits.Divinity: {
		fill = Color("#34ebc0"), 
		outline = Color("#0d869e")
	}, 
	Hits.Experience: {
		fill = Color("#50b4ff"), 
		outline = Color("#0f558a")
	}, 
	Hits.LevelUp: {
		fill = Color("#50b4ff"), 
		outline = Color("#0f558a")
	}, 
	Hits.Profession: {
		fill = Color("#cc0099"), 
		outline = Color("#701170")
	}, 
	Hits.Drowning: {
		fill = Color("#1d91b1ff"), 
		outline = Color("#08568dff")
	}, 
	Hits.Freezing: {
		fill = Color("#34c3eb"), 
		outline = Color("#0e8ae3")
	}, 
	Hits.Burning: {
		fill = Color("#e3aa0e"), 
		outline = Color("#eb8734")
	}, 
	Hits.Terror: {
		fill = Color("#59157d"), 
		outline = Color("#881dc2")
	}, 
	Hits.Miss: {
		fill = Color("#aaaaaa"), 
		outline = Color("#555555")
	}, 
	Hits.Block: {
		fill = Color("#f0a000"), 
		outline = Color("#805000")
	}, 
	Hits.Drain: {
		fill = Color("#b02050"), 
		outline = Color("#701030"), 
		inflicted = {
			fill = Color("#e04080"), 
			outline = Color("#502040")
		}
	}, 
	Hits.Bleed: {
		fill = Color("#c1121f"), 
		outline = Color("#6a040f")
	}, 
	Hits.Splash: {
		fill = Color(_oeec23d33[Element.Water]), 
		outline = Color("#08568d")
	}
}

var _o5557375c = {
	Skills.Lumberjacking: {
		fill = Color("#84392d"), 
		outline = Color("#653023")
	}, 
	Skills.Accuracy: {
		fill = Color("#06bfbc"), 
		outline = Color("#025e5d")
	}, 
	Skills.Archery: {
		fill = Color("#22d682"), 
		outline = Color("#07b865")
	}, 
	Skills.Health: {
		fill = Color("#ef5a5a"), 
		outline = Color("#ff0000")
	}, 
	Skills.Magic: {
		fill = Color("#257cd2"), 
		outline = Color("#0c37d0")
	}, 
	Skills.Mining: {
		fill = Color("#696a6b"), 
		outline = Color("#2d2d2e")
	}, 
	Skills.Strength: {
		fill = Color("#e8d3b9"), 
		outline = Color("#bdac97")
	}, 
	Skills.Defense: {
		fill = Color("#6e9eff"), 
		outline = Color("#073fb0")
	}, 
	Skills.Fishing: {
		fill = Color("#00aae6"), 
		outline = Color("#0064b4")
	}, 
	Skills.Cooking: {
		fill = Color("#ffa500"), 
		outline = Color("#cd8500")
	}, 
	Skills.Smithing: {
		fill = Color("#84392d"), 
		outline = Color("#653023")
	}, 
	Skills.Crafting: {
		fill = Color("#800080"), 
		outline = Color("#550055")
	}, 
	Skills.Chiseling: {
		fill = Color("#bc8f8f"), 
		outline = Color("#8b6464")
	}, 
	Skills.Fletching: {
		fill = Color("#8b4513"), 
		outline = Color("#552800")
	}, 
	Skills.Smelting: {
		fill = Color("#ff6347"), 
		outline = Color("#cd3219")
	}, 
	Skills.Foraging: {
		fill = Color("#7cfc00"), 
		outline = Color("#55b400")
	}, 
	Skills.Eating: {
		fill = Color("#ffe4c4"), 
		outline = Color("#eed5b7")
	}, 
	Skills.Loitering: {
		fill = Color("#dda0dd"), 
		outline = Color("#c778c7")
	}, 
	Skills.Alchemy: {
		fill = Color("#ffd700"), 
		outline = Color("#daa500")
	}, 
	Skills.Divinity: {
		fill = Color("#69c3ff"), 
		outline = Color("#2bbcd6")
	}, 
	Skills.Athletics: {
		fill = Color("#ff6347"), 
		outline = Color("#cd3219")
	}, 
	Skills.Architecture: {
		fill = Color("#c4a26b"), 
		outline = Color("#8b7355")
	}, 
	Skills.Adventuring: {
		fill = Color("#d4a574"), 
		outline = Color("#8b6914")
	}
}











var _o23cccf32: Dictionary = {
	Effects.DefensiveStance: {
		strip = "defensive_stance_guard", 
		columns = 12, 
		phases = [[5, 70], [12, 100], [5, 90]], 
		layered = true
	}, 
	Effects.TurtleMode: {
		strip = "turtle_mode_shell", 
		columns = 8, 
		phases = [[6, 70], [8, 140], [5, 90]], 
		layered = true
	}, 
	Effects.Berserk: {
		strip = "berserk_rage", 
		columns = 8, 
		phases = [[5, 70], [8, 100], [5, 90]], 
		layered = true
	}, 
	Effects.AdrenalineSurge: {
		strip = "adrenaline_surge_pulse", 
		columns = 6, 
		phases = [[5, 70], [6, 100], [4, 100]], 
		mark = 27
	}, 
	Effects.FullSprint: {
		strip = "full_sprint_wings", 
		columns = 8, 
		phases = [[5, 70], [8, 90], [5, 90]], 
		layered = true
	}, 
	Effects.EternalVigil: {
		strip = "eternal_vigil_flame", 
		columns = 12, 
		phases = [[5, 80], [12, 120], [5, 100]], 
		layered = true, 
		mark = 30
	}, 
	Effects.BreakthroughCharge: {
		strip = "breakthrough_charge_break", 
		columns = 8, 
		phases = [[6, 70], [8, 90], [4, 100]], 
		layered = true, 
		mark = 32
	}, 
	Effects.Taunt: {
		strip = "bulwark_taunt", 
		columns = 6, 
		phases = [[4, 70], [6, 110]], 
		mark = 64
	}, 
	Effects.WarCry: {
		strip = "war_cry_rally", 
		columns = 8, 
		phases = [[5, 80], [8, 120]], 
		mark = 64
	}, 
	Effects.Critical: {
		one_shot = true
	}, 
	Effects.Cleave: {
		one_shot = true
	}, 
	Effects.Healing: {
		one_shot = true
	}, 
	Effects.FireBall: {
		one_shot = true
	}, 
	Effects.IceBall: {
		one_shot = true
	}, 
	Effects.PoisonBall: {
		one_shot = true
	}, 
	Effects.LavaBall: {
		one_shot = true
	}, 
	Effects.Boulder: {
		one_shot = true
	}, 
	Effects.TerrorBurst: {
		one_shot = true
	}, 
	Effects.Splash: {
		one_shot = true
	}, 
	Effects.FlameBurst: {
		one_shot = true
	}, 
	Effects.FrostBurst: {
		one_shot = true
	}, 
	Effects.TeleportOut: {
		one_shot = true, 
		layered = true
	}, 
	Effects.TeleportIn: {
		one_shot = true, 
		layered = true
	}, 
	Effects.EscapeCharge: {
		stages = ["escape_charge_1", "escape_charge_2", "escape_charge_3"], 
		stage_seconds = 5, 
		frames = 32, 
		layered = true
	}, 
	Effects.EscapeOut: {
		one_shot = true, 
		layered = true
	}, 
	Effects.EscapeIn: {
		one_shot = true, 
		layered = true
	}, 
	Effects.Balloon1: {
		one_shot = true
	}, 
	Effects.Balloon2: {
		one_shot = true
	}, 
	Effects.Balloon3: {
		one_shot = true
	}, 
	Effects.Balloon4: {
		one_shot = true
	}, 
	Effects.Balloon5: {
		one_shot = true
	}, 
	Effects.Terror: {
		secondary = "terror2"
	}, 
	Effects.Freezing: {
		secondary = "freezing2"
	}, 
	Effects.ProtectFromMelee: {
		secondary = "protectfrommelee2"
	}, 
	Effects.ProtectFromArchery: {
		secondary = "protectfromarchery2"
	}, 
	Effects.ProtectFromMagic: {
		secondary = "protectfrommagic2"
	}, 
	Effects.AccuracySuperBuff: {
		secondary = "accuracysuperbuff2"
	}, 
	Effects.StrengthSuperBuff: {
		secondary = "strengthsuperbuff2"
	}, 
	Effects.DefenseSuperBuff: {
		secondary = "defensesuperbuff2"
	}, 
	Effects.ArcherySuperBuff: {
		secondary = "archerysuperbuff2"
	}, 
	Effects.MagicSuperBuff: {
		secondary = "magicsuperbuff2"
	}, 
	Effects.AccuracySuperBoost: {
		secondary = "accuracysuperboost2"
	}, 
	Effects.StrengthSuperBoost: {
		secondary = "strengthsuperboost2"
	}, 
	Effects.DefenseSuperBoost: {
		secondary = "defensesuperboost2"
	}, 
	Effects.ArcherySuperBoost: {
		secondary = "archerysuperboost2"
	}, 
	Effects.MagicSuperBoost: {
		secondary = "magicsuperboost2"
	}
}



var _ob3bd3650: Dictionary = {
	Hits.Critical: Effects.Critical, 
	Hits.Cleave: Effects.Cleave, 
	Hits.Splash: Effects.Splash, 
	Hits.Burning: Effects.FlameBurst, 
	Hits.Freezing: Effects.FrostBurst
}










const _o6904713e = preload("res://scripts/constants/GameSettings.gd")



const BoatState = Enums.BoatState
const BoatAccess = Enums.BoatAccess
const BoatPermission = Enums.BoatPermission
const BoatUpgrade = Enums.BoatUpgrade
const BoatPart = Enums.BoatPart
const SailPattern = Enums.SailPattern
const HullPattern = Enums.HullPattern
const FishingOutcome = Enums.FishingOutcome
const Cursor = Enums.Cursor
const DiurnalCycles = Enums.DiurnalCycles
const MovementMode = Enums.MovementMode
const MovementOrigin = Enums.MovementOrigin
const ControllerMode = Enums.ControllerMode
const Minigame = Enums.Minigame
const Warps = Enums.Warps
const UpdateFlag = Enums.UpdateFlag
const ContainerUpdateFlag = Enums.ContainerUpdateFlag
const ContainerSortType = Enums.ContainerSortType
const EffectUpdateFlag = Enums.EffectUpdateFlag
const AccountType = Enums.AccountType
const PointsType = Enums.PointsType


@warning_ignore("shadowed_global_identifier")
const PlayerState = Enums.PlayerState

const Ranks = Enums.Ranks
const AudioType = Enums.AudioType
const SidebarMenu = Enums.SidebarMenu
const PoisonType = Enums.PoisonType
const AttackStyle = Enums.AttackStyle
const CombatStyle = Enums.CombatStyle
const BestiaryTask = Enums.BestiaryTask
const Enchantment = Enums.Enchantment


const Enchantments = Enums.Enchantment
const EnchantCategory = Enums.EnchantCategory
const AutoEnchantStatus = Enums.AutoEnchantStatus
const AutoEnchantStop = Enums.AutoEnchantStop
const Hits = Enums.Hits
const Effects = Enums.Effects
const Actions = Enums.Actions
const AbilityCategory = Enums.AbilityCategory
const AbilityType = Enums.AbilityType
const AbilityBranch = Enums.AbilityBranch
const AbilityResource = Enums.AbilityResource
const Element = Enums.Element
const MobCategory = Enums.MobCategory
const HotbarSlotType = Enums.HotbarSlotType


@warning_ignore("shadowed_global_identifier")
const Skills = Enums.Skills

const QuestStageTask = Enums.QuestStageTask
const TaskAction = Enums.TaskAction
const AdventuringTaskCategory = Enums.AdventuringTaskCategory
const AdventuringHotCold = Enums.AdventuringHotCold
const AdventuringFavorTier = Enums.AdventuringFavorTier
const AdventuringDifficulty = Enums.AdventuringDifficulty
const DuelStage = Enums.DuelStage
const DuelRestriction = Enums.DuelRestriction
const ColosseumGameMode = Enums.ColosseumGameMode
const ColosseumDifficulty = Enums.ColosseumDifficulty
const ColosseumModifier = Enums.ColosseumModifier
const ColosseumPhase = Enums.ColosseumPhase
const ColosseumOutcome = Enums.ColosseumOutcome
const ColosseumClass = Enums.ColosseumClass
const ColosseumBoonRarity = Enums.ColosseumBoonRarity
const ColosseumBoon = Enums.ColosseumBoon
const ColosseumMutator = Enums.ColosseumMutator
const ColosseumShop = Enums.ColosseumShop
const ColosseumAffix = Enums.ColosseumAffix
const PurchasePlatform = Enums.PurchasePlatform
const PurchaseState = Enums.PurchaseState
const BillingResponse = Enums.BillingResponse
const OfferType = Enums.OfferType
const ExpLampType = Enums.ExpLampType
const ContainerType = Enums.ContainerType
const ContainerAccess = Enums.ContainerAccess
const TradeStage = Enums.TradeStage
const PromptType = Enums.PromptType
const ChatType = Enums.ChatType
const PartyLootMode = Enums.PartyLootMode
const PartyReadyState = Enums.PartyReadyState
const PartySetting = Enums.PartySetting
const PartyFlag = Enums.PartyFlag
const SocialType = Enums.SocialType
const RequestDirection = Enums.RequestDirection
const RequestAction = Enums.RequestAction
const InviteAction = Enums.InviteAction
const InviteDirection = Enums.InviteDirection
const GuildJoinPolicy = Enums.GuildJoinPolicy
const ApplicationAction = Enums.ApplicationAction
const ApplicationDirection = Enums.ApplicationDirection
const GuildPayoutAction = Enums.GuildPayoutAction
const HousePrivacy = Enums.HousePrivacy
const ItemRarity = Enums.ItemRarity
const CollectionUnlock = Enums.CollectionUnlock


@warning_ignore("shadowed_global_identifier")
const Equipment = Enums.Equipment

const Appearance = Enums.Appearance
const ResourceState = Enums.ResourceState
const EntityType = Enums.EntityType
const AreaType = Enums.AreaType
const TelegraphShape = Enums.TelegraphShape
const BannerCrests = Enums.BannerCrests
const BannerOutline = Enums.BannerOutline
const GuildRank = Enums.GuildRank
const GuildType = Enums.GuildType
const GuildPermission = Enums.GuildPermission
const GuildTaskCategory = Enums.GuildTaskCategory
const GuildWarMode = Enums.GuildWarMode
const GuildWarFlagAction = Enums.GuildWarFlagAction
const GuildWarJoinRefusal = Enums.GuildWarJoinRefusal
const GuildOutline = Enums.GuildOutline
const GuildBankOperation = Enums.GuildBankOperation
const GuildBankResult = Enums.GuildBankResult
const GuildChatChannel = Enums.GuildChatChannel
const GuildEventType = Enums.GuildEventType
const GuildEventAction = Enums.GuildEventAction
const GuildInfoSection = Enums.GuildInfoSection
const GuildTextField = Enums.GuildTextField
const GuildEventRsvp = Enums.GuildEventRsvp
const GuildChronicleType = Enums.GuildChronicleType



const _od49123a8: String = "aqua"



const _o05a76c2f: String = "GUILD"







const _o09c07747: Array[Color] = [
	Color(0.658824, 0.709804, 0.698039), 
	Color(0.443137, 0.666667, 0.203922), 
	Color(0.803922, 0.376471, 0.576471), 
	Color(0.501961, 0.121569, 0.188235), 
	Color(0.74902, 0.47451, 0.345098), 
	Color(0.541176, 0.921569, 0.945098), 
	Color(0.490196, 0.439216, 0.443137), 
	Color(0.066667, 0.721569, 0.67451), 
	Color(0.94902, 0.47451, 0.086275)
]



const _oe86a8e83: Color = _o09c07747[0]


const _oe4a1bf7f: Color = _o09c07747[8]



const _o0545b3d8: Color = Color(0.6, 1, 0.6, 1)


const _od5da519b: int = (1 << Enums.GuildPermission.Promote)\
| (1 << Enums.GuildPermission.EditRanks)\
| (1 << Enums.GuildPermission.ConvertType)\
| (1 << Enums.GuildPermission.BankConfigure)




const _o77f4ced7: int = (1 << Enums.GuildPermission.DeclareWar)\
| (1 << Enums.GuildPermission.AcceptGuildTasks)\
| (1 << Enums.GuildPermission.BankConfigure)\
| (1 << Enums.GuildPermission.DistributeFishingRewards)






const _o37c9d382: int = Enums.GuildRank.Landlord

const Gender = Enums.Gender
const SkinType = Enums.SkinType
const HairType = Enums.HairType
const EyesType = Enums.EyesType
const ChestType = Enums.ChestType


const _o06f7312f: Array[String] = [
	"achievements", "crafting", "descriptions", "housing_names", "misc", "npcs", "quests", "translations"
]


const _ob68cdc0b: String = "en"






func _enter_tree() -> void :

	INPUT_REGEX.compile("^[0-9kKmM]*$")


	if Platform._o8fc0f70e:
		return





	var window: Window = get_window()

	window.size = Vector2i(1280, 720)
	window.move_to_center()

	DisplayServer.window_set_min_size(Vector2(960, 540))



func _ready() -> void :
	var build: Dictionary = ClientEnvironment._ofdb7b04d()


	Network.PRODUCTION = ClientEnvironment._oa9e1f100()

	Platform.NAME = str(ProjectSettings.get_setting("application/config/name", "Kaetram"))
	Platform._o84ccface = bool(ClientEnvironment.get_value(ClientEnvironment._oeaf8ec69, false))
	Platform._o627fa6f2 = bool(ClientEnvironment.get_value(ClientEnvironment._o8b8cafbd, false))
	Platform._odc042c66 = str(ClientEnvironment.get_value(ClientEnvironment._o407178d1, ""))
	Platform._o0118f11d = str(ClientEnvironment.get_value(ClientEnvironment._oc2476c52, ""))
	Platform._o18dc7635 = str(ClientEnvironment.get_value(ClientEnvironment._o72d4635a, ""))

	Network.DIRECT_CONNECTION = bool(ClientEnvironment.get_value(ClientEnvironment._o7ac8cfcb, false))
	Network.BUILD_NUMBER = int(build["build_number"])
	Network.MINOR_VERSION = str(build["minor_version"])



	Network.MINOR_VERSION_BASE = Network.MINOR_VERSION
	Network.SERVER_API_ENDPOINT = str(ClientEnvironment.get_value(ClientEnvironment._o5a84fe93, ""))


	if not str(build["game_version"]).is_empty():
		Network.GAME_VERSION = str(build["game_version"])
	else:
		Network.GAME_VERSION = str(ClientEnvironment.get_value(ClientEnvironment._of6b00b60, ""))

	Network.HUB_HOST = str(ClientEnvironment.get_value(ClientEnvironment._oe8a60513, ""))
	Network.HUB_PORT = int(ClientEnvironment.get_value(ClientEnvironment._oca6fc746, 0))

	Network.SHOWCASE_HOST = Network.HUB_HOST
	Network.SHOWCASE_PORT = int(ClientEnvironment.get_value(ClientEnvironment._o93753da0, Network.SHOWCASE_PORT))
	Network.HUB_ENABLED = not Network.HUB_HOST.is_empty()
	Network.BYPASS_UPDATER = bool(ClientEnvironment.get_value(ClientEnvironment._oa1735c7f, false))


	if ClientEnvironment.get_error().is_empty():
		Log.info("%s, hub %s:%d, api %s" % [ClientEnvironment._ob007bd6e(), Network.HUB_HOST, Network.HUB_PORT, Network.SERVER_API_ENDPOINT], "Modules")
	else:
		Log.error("No environment: " + ClientEnvironment.get_error(), "Modules")

	_o9f133297()


func _o9f133297() -> void :

	var game_settings: Dictionary = Storage.load(true)
	var invalid_version: bool = not "game_version" in game_settings or game_settings.game_version != Network.GAME_VERSION


	if not game_settings:
		GameSettings.game_version = Network.GAME_VERSION
		GameSettings.reset_cache = true
		Storage.save(GameSettings, true)
		Utils._o4653ba36()
		return

	_o5d7d3aa2(game_settings)






	var sanitized: bool = false

	for key in GameSettings.keys():
		if not key in game_settings:
			continue

		var saved: Variant = game_settings[key]
		var default: Variant = GameSettings[key]

		match typeof(default):
			TYPE_INT, TYPE_FLOAT:
				if typeof(saved) == TYPE_INT or typeof(saved) == TYPE_FLOAT:


					@warning_ignore("incompatible_ternary")
					GameSettings[key] = int(saved) if typeof(default) == TYPE_INT else float(saved)
				else:
					sanitized = true
			_:
				if typeof(saved) == typeof(default):
					GameSettings[key] = saved
				else:
					sanitized = true


	if invalid_version:
		GameSettings.game_version = Network.GAME_VERSION
		GameSettings.reset_cache = true



	if invalid_version or sanitized or game_settings.keys().size() != GameSettings.keys().size():
		Storage.save(GameSettings, true)



	Utils._o4653ba36()

	_oc184d265()







func _o5d7d3aa2(game_settings: Dictionary) -> void :
	if not "disable_controller" in game_settings or not game_settings.disable_controller is bool:
		return

	game_settings.disable_controller = ControllerMode.Disabled if game_settings.disable_controller else ControllerMode.Off












func _oc184d265() -> void :
	if GameSettings.locale.is_empty():
		return

	var saved: String = GameSettings.locale

	_o702d64c5(saved)


	if GameSettings.locale != saved:
		Storage.save(GameSettings, true)









func _o9d367a98(locale: String) -> String:
	match locale:
		"no":
			return "nb"
		"in":
			return "id"
		_:
			return locale















func _o702d64c5(locale: String) -> void :
	var normalized: String = _o9d367a98(locale)

	ensure_locale_loaded(normalized)

	TranslationServer.set_locale(normalized)

	GameSettings.locale = normalized

	Utils.apply_font_size()












func ensure_locale_loaded(locale: String) -> void :
	if locale.is_empty():
		return


	var standardized: String = TranslationServer.standardize_locale(locale)

	if standardized == _ob68cdc0b or loaded_locales.has(standardized):
		return

	var loaded: int = 0

	for domain in _o06f7312f:
		var path: String = "res://translations/%s.%s.translation" % [domain, standardized]

		if not ResourceLoader.exists(path):
			push_warning("Locale %s has no %s translations." % [standardized, domain])
			continue

		var translation: Translation = load(path) as Translation

		if translation != null:
			TranslationServer.add_translation(translation)
			loaded += 1


	if loaded > 0:
		loaded_locales[standardized] = true
