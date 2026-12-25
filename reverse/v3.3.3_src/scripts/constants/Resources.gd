extends Node








var resource_cache: Dictionary = {}














var missing_resources: Dictionary = {}




var _o8eeb8d0b = {
	Modules.Equipment.Weapon: preload("res://images/interface/equipment/weapon.png"), 
	Modules.Equipment.Shield: preload("res://images/interface/equipment/shield.png"), 
	Modules.Equipment.Helmet: preload("res://images/interface/equipment/helmet.png"), 
	Modules.Equipment.Chestplate: preload("res://images/interface/equipment/chestplate.png"), 
	Modules.Equipment.Legplates: preload("res://images/interface/equipment/legplates.png"), 
	Modules.Equipment.Boots: preload("res://images/interface/equipment/boots.png"), 
	Modules.Equipment.Cape: preload("res://images/interface/equipment/cape.png"), 
	Modules.Equipment.Pendant: preload("res://images/interface/equipment/pendant.png"), 
	Modules.Equipment.Ring: preload("res://images/interface/equipment/ring.png"), 
	Modules.Equipment.Arrows: preload("res://images/interface/equipment/arrows.png"), 
	Modules.Equipment.Skin: preload("res://images/interface/equipment/skin.png"), 
	Modules.Equipment.WeaponSkin: preload("res://images/interface/equipment/weaponskin.png"), 
	Modules.Equipment.CapeSkin: preload("res://images/interface/equipment/capeskin.png"), 
	Modules.Equipment.HelmetSkin: preload("res://images/interface/equipment/helmetskin.png"), 
	Modules.Equipment.ShieldSkin: preload("res://images/interface/equipment/shieldskin.png"), 
	Modules.Equipment.Mount: preload("res://images/interface/equipment/mount.png"), 
	Modules.Equipment.ToolAxe: preload("res://images/interface/equipment/axe.png"), 
	Modules.Equipment.ToolPickaxe: preload("res://images/interface/equipment/pickaxe.png"), 
	Modules.Equipment.ToolFishingRod: preload("res://images/interface/equipment/fishing_rod.png"), 
	Modules.Equipment.ToolScythe: preload("res://images/interface/equipment/scythe.png")
}


var _o85e94027: Dictionary = {
	Modules.Skills.Lumberjacking: preload("res://images/sprites/skills/lumberjacking.png"), 
	Modules.Skills.Accuracy: preload("res://images/sprites/skills/accuracy.png"), 
	Modules.Skills.Archery: preload("res://images/sprites/skills/archery.png"), 
	Modules.Skills.Health: preload("res://images/sprites/skills/health.png"), 
	Modules.Skills.Magic: preload("res://images/sprites/skills/magic.png"), 
	Modules.Skills.Mining: preload("res://images/sprites/skills/mining.png"), 
	Modules.Skills.Strength: preload("res://images/sprites/skills/strength.png"), 
	Modules.Skills.Defense: preload("res://images/sprites/skills/defense.png"), 
	Modules.Skills.Fishing: preload("res://images/sprites/skills/fishing.png"), 
	Modules.Skills.Cooking: preload("res://images/sprites/skills/cooking.png"), 
	Modules.Skills.Smithing: preload("res://images/sprites/skills/smithing.png"), 
	Modules.Skills.Crafting: preload("res://images/sprites/skills/crafting.png"), 
	Modules.Skills.Chiseling: preload("res://images/sprites/skills/chiseling.png"), 
	Modules.Skills.Fletching: preload("res://images/sprites/skills/fletching.png"), 
	Modules.Skills.Smelting: preload("res://images/sprites/skills/smelting.png"), 
	Modules.Skills.Foraging: preload("res://images/sprites/skills/foraging.png"), 
	Modules.Skills.Eating: preload("res://images/sprites/skills/eating.png"), 
	Modules.Skills.Loitering: preload("res://images/sprites/skills/loitering.png"), 
	Modules.Skills.Alchemy: preload("res://images/sprites/skills/alchemy.png"), 
	Modules.Skills.Divinity: preload("res://images/sprites/skills/divinity.png"), 
	Modules.Skills.Athletics: preload("res://images/sprites/skills/athletics.png"), 
	Modules.Skills.Milling: preload("res://images/sprites/skills/milling.png"), 
	Modules.Skills.Architecture: preload("res://images/sprites/skills/architecture.png"), 
	Modules.Skills.Adventuring: preload("res://images/sprites/skills/adventuring.png")
}


var _o288e26dc: Dictionary = {
	Modules._oa5ebe96e.Attack: {
		normal = preload("res://resources/actions/attack.tres"), 
		hover = preload("res://resources/actions/attack_hover.tres"), 
		pressed = preload("res://resources/actions/attack_pressed.tres")
	}, 

	Modules._oa5ebe96e.Equip: {
		normal = preload("res://resources/actions/equip.tres"), 
		hover = preload("res://resources/actions/equip_hover.tres"), 
		pressed = preload("res://resources/actions/equip_pressed.tres")
	}, 

	Modules._oa5ebe96e.DropOne: {
		normal = preload("res://resources/actions/drop_one.tres"), 
		hover = preload("res://resources/actions/drop_one_hover.tres"), 
		pressed = preload("res://resources/actions/drop_one_pressed.tres")
	}, 

	Modules._oa5ebe96e.DropMany: {
		normal = preload("res://resources/actions/drop_many.tres"), 
		hover = preload("res://resources/actions/drop_many_hover.tres"), 
		pressed = preload("res://resources/actions/drop_many_pressed.tres")
	}, 

	Modules._oa5ebe96e.Eat: {
		normal = preload("res://resources/actions/eat.tres"), 
		hover = preload("res://resources/actions/eat_hover.tres"), 
		pressed = preload("res://resources/actions/eat_pressed.tres")
	}, 

	Modules._oa5ebe96e.Summon: {
		normal = preload("res://resources/actions/summon.tres"), 
		hover = preload("res://resources/actions/summon_hover.tres"), 
		pressed = preload("res://resources/actions/summon_pressed.tres")
	}, 

	Modules._oa5ebe96e.Interact: {
		normal = preload("res://resources/actions/interact.tres"), 
		hover = preload("res://resources/actions/interact_hover.tres"), 
		pressed = preload("res://resources/actions/interact_pressed.tres")
	}, 

	Modules._oa5ebe96e.Trade: {
		normal = preload("res://resources/actions/trade.tres"), 
		hover = preload("res://resources/actions/trade_hover.tres"), 
		pressed = preload("res://resources/actions/trade_pressed.tres")
	}, 

	Modules._oa5ebe96e.Potion: {
		normal = preload("res://resources/actions/potion.tres"), 
		hover = preload("res://resources/actions/potion_hover.tres"), 
		pressed = preload("res://resources/actions/potion_pressed.tres")
	}, 

	Modules._oa5ebe96e.Follow: {
		normal = preload("res://resources/actions/follow.tres"), 
		hover = preload("res://resources/actions/follow_hover.tres"), 
		pressed = preload("res://resources/actions/follow_pressed.tres")
	}, 

	Modules._oa5ebe96e.Examine: {
		normal = preload("res://resources/actions/examine.tres"), 
		hover = preload("res://resources/actions/examine_hover.tres"), 
		pressed = preload("res://resources/actions/examine_pressed.tres")
	}, 

	Modules._oa5ebe96e.AddFriend: {
		normal = preload("res://resources/actions/addfriend.tres"), 
		hover = preload("res://resources/actions/addfriend_hover.tres"), 
		pressed = preload("res://resources/actions/addfriend_pressed.tres")
	}, 

	Modules._oa5ebe96e.Bait: {
		normal = preload("res://resources/actions/interact.tres"), 
		hover = preload("res://resources/actions/interact_hover.tres"), 
		pressed = preload("res://resources/actions/interact_pressed.tres")
	}, 

	Modules._oa5ebe96e.CheckTask: {
		normal = preload("res://resources/actions/interact.tres"), 
		hover = preload("res://resources/actions/interact_hover.tres"), 
		pressed = preload("res://resources/actions/interact_pressed.tres")
	}, 

	Modules._oa5ebe96e.CheckClue: {
		normal = preload("res://resources/actions/follow.tres"), 
		hover = preload("res://resources/actions/follow_hover.tres"), 
		pressed = preload("res://resources/actions/follow_pressed.tres")
	}, 

	Modules._oa5ebe96e.CheckTime: {
		normal = preload("res://resources/actions/examine.tres"), 
		hover = preload("res://resources/actions/examine_hover.tres"), 
		pressed = preload("res://resources/actions/examine_pressed.tres")
	}, 

	Modules._oa5ebe96e.Wield: {
		normal = preload("res://resources/actions/equip.tres"), 
		hover = preload("res://resources/actions/equip_hover.tres"), 
		pressed = preload("res://resources/actions/equip_pressed.tres")
	}
}



var _o7298761d: Dictionary = {
	normal = preload("res://resources/actions/store.tres"), 
	hover = preload("res://resources/actions/store_hover.tres"), 
	pressed = preload("res://resources/actions/store_pressed.tres")
}


var _o31a0d6d3: Dictionary = {
	normal = preload("res://resources/actions/toolbelt.tres"), 
	hover = preload("res://resources/actions/toolbelt_hover.tres"), 
	pressed = preload("res://resources/actions/toolbelt_pressed.tres")
}



var _off9c1d52: Dictionary = {
	Modules.ItemRarity.Common: {
		normal = preload("res://resources/slots/slot_common.tres"), 
		hover = preload("res://resources/slots/slot_common_hover.tres"), 
		pressed = preload("res://resources/slots/slot_common_pressed.tres")
	}, 
	Modules.ItemRarity.CommonPet: {
		normal = preload("res://resources/slots/slot_common_pet.tres"), 
		hover = preload("res://resources/slots/slot_common_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_common_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Uncommon: {
		normal = preload("res://resources/slots/slot_uncommon.tres"), 
		hover = preload("res://resources/slots/slot_uncommon_hover.tres"), 
		pressed = preload("res://resources/slots/slot_uncommon_pressed.tres")
	}, 
	Modules.ItemRarity.UncommonPet: {
		normal = preload("res://resources/slots/slot_uncommon_pet.tres"), 
		hover = preload("res://resources/slots/slot_uncommon_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_uncommon_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Rare: {
		normal = preload("res://resources/slots/slot_rare.tres"), 
		hover = preload("res://resources/slots/slot_rare_hover.tres"), 
		pressed = preload("res://resources/slots/slot_rare_pressed.tres")
	}, 
	Modules.ItemRarity.RarePet: {
		normal = preload("res://resources/slots/slot_rare_pet.tres"), 
		hover = preload("res://resources/slots/slot_rare_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_rare_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Epic: {
		normal = preload("res://resources/slots/slot_epic.tres"), 
		hover = preload("res://resources/slots/slot_epic_hover.tres"), 
		pressed = preload("res://resources/slots/slot_epic_pressed.tres")
	}, 
	Modules.ItemRarity.EpicPet: {
		normal = preload("res://resources/slots/slot_epic_pet.tres"), 
		hover = preload("res://resources/slots/slot_epic_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_epic_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Legendary: {
		normal = preload("res://resources/slots/slot_legendary.tres"), 
		hover = preload("res://resources/slots/slot_legendary_hover.tres"), 
		pressed = preload("res://resources/slots/slot_legendary_pressed.tres")
	}, 
	Modules.ItemRarity.LegendaryPet: {
		normal = preload("res://resources/slots/slot_legendary_pet.tres"), 
		hover = preload("res://resources/slots/slot_legendary_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_legendary_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Mythical: {
		normal = preload("res://resources/slots/slot_mythical.tres"), 
		hover = preload("res://resources/slots/slot_mythical_hover.tres"), 
		pressed = preload("res://resources/slots/slot_mythical_pressed.tres")
	}, 
	Modules.ItemRarity.MythicalPet: {
		normal = preload("res://resources/slots/slot_mythical_pet.tres"), 
		hover = preload("res://resources/slots/slot_mythical_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_mythical_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Divine: {
		normal = preload("res://resources/slots/slot_divine.tres"), 
		hover = preload("res://resources/slots/slot_divine_hover.tres"), 
		pressed = preload("res://resources/slots/slot_divine_pressed.tres")
	}, 
	Modules.ItemRarity.DivinePet: {
		normal = preload("res://resources/slots/slot_divine_pet.tres"), 
		hover = preload("res://resources/slots/slot_divine_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_divine_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Halloween: {
		normal = preload("res://resources/slots/slot_halloween.tres"), 
		hover = preload("res://resources/slots/slot_halloween_hover.tres"), 
		pressed = preload("res://resources/slots/slot_halloween_pressed.tres")
	}, 
	Modules.ItemRarity.HalloweenPet: {
		normal = preload("res://resources/slots/slot_halloween_pet.tres"), 
		hover = preload("res://resources/slots/slot_halloween_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_halloween_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Christmas: {
		normal = preload("res://resources/slots/slot_christmas.tres"), 
		hover = preload("res://resources/slots/slot_christmas_hover.tres"), 
		pressed = preload("res://resources/slots/slot_christmas_pressed.tres")
	}, 
	Modules.ItemRarity.ChristmasPet: {
		normal = preload("res://resources/slots/slot_christmas_pet.tres"), 
		hover = preload("res://resources/slots/slot_christmas_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_christmas_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Valentines: {
		normal = preload("res://resources/slots/slot_valentines.tres"), 
		hover = preload("res://resources/slots/slot_valentines_hover.tres"), 
		pressed = preload("res://resources/slots/slot_valentines_pressed.tres")
	}, 
	Modules.ItemRarity.ValentinesPet: {
		normal = preload("res://resources/slots/slot_valentines_pet.tres"), 
		hover = preload("res://resources/slots/slot_valentines_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_valentines_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Quest: {
		normal = preload("res://resources/slots/slot_quest.tres"), 
		hover = preload("res://resources/slots/slot_quest_hover.tres"), 
		pressed = preload("res://resources/slots/slot_quest_pressed.tres")
	}, 
	Modules.ItemRarity.QuestPet: {
		normal = preload("res://resources/slots/slot_quest_pet.tres"), 
		hover = preload("res://resources/slots/slot_quest_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_quest_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Special: {
		normal = preload("res://resources/slots/slot_special.tres"), 
		hover = preload("res://resources/slots/slot_special_hover.tres"), 
		pressed = preload("res://resources/slots/slot_special_pressed.tres")
	}, 
	Modules.ItemRarity.SpecialPet: {
		normal = preload("res://resources/slots/slot_special_pet.tres"), 
		hover = preload("res://resources/slots/slot_special_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_special_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Patreon: {
		normal = preload("res://resources/slots/slot_patreon.tres"), 
		hover = preload("res://resources/slots/slot_patreon_hover.tres"), 
		pressed = preload("res://resources/slots/slot_patreon_pressed.tres")
	}, 
	Modules.ItemRarity.PatreonPet: {
		normal = preload("res://resources/slots/slot_patreon_pet.tres"), 
		hover = preload("res://resources/slots/slot_patreon_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_patreon_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Antique: {
		normal = preload("res://resources/slots/slot_antique.tres"), 
		hover = preload("res://resources/slots/slot_antique_hover.tres"), 
		pressed = preload("res://resources/slots/slot_antique_pressed.tres")
	}, 
	Modules.ItemRarity.AntiquePet: {
		normal = preload("res://resources/slots/slot_antique_pet.tres"), 
		hover = preload("res://resources/slots/slot_antique_pet_hover.tres"), 
		pressed = preload("res://resources/slots/slot_antique_pet_pressed.tres")
	}, 
	Modules.ItemRarity.Cosmetic: {
		normal = preload("res://resources/slots/slot_cosmetic.tres"), 
		hover = preload("res://resources/slots/slot_cosmetic_hover.tres"), 
		pressed = preload("res://resources/slots/slot_cosmetic_pressed.tres")
	}
}



var _o2710ce1c: Dictionary = {
	Modules.ItemRarity.Common: {
		normal = preload("res://resources/slots/slot_common_trophy.tres"), 
		hover = preload("res://resources/slots/slot_common_trophy_hover.tres"), 
		pressed = preload("res://resources/slots/slot_common_trophy_pressed.tres")
	}, 
	Modules.ItemRarity.Uncommon: {
		normal = preload("res://resources/slots/slot_uncommon_trophy.tres"), 
		hover = preload("res://resources/slots/slot_uncommon_trophy_hover.tres"), 
		pressed = preload("res://resources/slots/slot_uncommon_trophy_pressed.tres")
	}, 
	Modules.ItemRarity.Rare: {
		normal = preload("res://resources/slots/slot_rare_trophy.tres"), 
		hover = preload("res://resources/slots/slot_rare_trophy_hover.tres"), 
		pressed = preload("res://resources/slots/slot_rare_trophy_pressed.tres")
	}, 
	Modules.ItemRarity.Epic: {
		normal = preload("res://resources/slots/slot_epic_trophy.tres"), 
		hover = preload("res://resources/slots/slot_epic_trophy_hover.tres"), 
		pressed = preload("res://resources/slots/slot_epic_trophy_pressed.tres")
	}, 
	Modules.ItemRarity.Legendary: {
		normal = preload("res://resources/slots/slot_legendary_trophy.tres"), 
		hover = preload("res://resources/slots/slot_legendary_trophy_hover.tres"), 
		pressed = preload("res://resources/slots/slot_legendary_trophy_pressed.tres")
	}, 
	Modules.ItemRarity.Mythical: {
		normal = preload("res://resources/slots/slot_mythical_trophy.tres"), 
		hover = preload("res://resources/slots/slot_mythical_trophy_hover.tres"), 
		pressed = preload("res://resources/slots/slot_mythical_trophy_pressed.tres")
	}, 
	Modules.ItemRarity.Divine: {
		normal = preload("res://resources/slots/slot_divine_trophy.tres"), 
		hover = preload("res://resources/slots/slot_divine_trophy_hover.tres"), 
		pressed = preload("res://resources/slots/slot_divine_trophy_pressed.tres")
	}
}


var _ocd899892: Dictionary = {
	Modules.Effects.AccuracyBoost: {
		normal = preload("res://resources/divinity/accuracyboost.tres"), 
		hover = preload("res://resources/divinity/accuracyboost_hover.tres"), 
		pressed = preload("res://resources/divinity/accuracyboost_pressed.tres"), 
		disabled = preload("res://resources/divinity/accuracyboost_disabled.tres")
	}, 
	Modules.Effects.StrengthBoost: {
		normal = preload("res://resources/divinity/strengthboost.tres"), 
		hover = preload("res://resources/divinity/strengthboost_hover.tres"), 
		pressed = preload("res://resources/divinity/strengthboost_pressed.tres"), 
		disabled = preload("res://resources/divinity/strengthboost_disabled.tres")
	}, 
	Modules.Effects.DefenseBoost: {
		normal = preload("res://resources/divinity/defenseboost.tres"), 
		hover = preload("res://resources/divinity/defenseboost_hover.tres"), 
		pressed = preload("res://resources/divinity/defenseboost_pressed.tres"), 
		disabled = preload("res://resources/divinity/defenseboost_disabled.tres")
	}, 
	Modules.Effects.ArcheryBoost: {
		normal = preload("res://resources/divinity/archeryboost.tres"), 
		hover = preload("res://resources/divinity/archeryboost_hover.tres"), 
		pressed = preload("res://resources/divinity/archeryboost_pressed.tres"), 
		disabled = preload("res://resources/divinity/archeryboost_disabled.tres")
	}, 
	Modules.Effects.MagicBoost: {
		normal = preload("res://resources/divinity/magicboost.tres"), 
		hover = preload("res://resources/divinity/magicboost_hover.tres"), 
		pressed = preload("res://resources/divinity/magicboost_pressed.tres"), 
		disabled = preload("res://resources/divinity/magicboost_disabled.tres")
	}, 
	Modules.Effects.AccuracySuperBoost: {
		normal = preload("res://resources/divinity/accuracysuperboost.tres"), 
		hover = preload("res://resources/divinity/accuracysuperboost_hover.tres"), 
		pressed = preload("res://resources/divinity/accuracysuperboost_pressed.tres"), 
		disabled = preload("res://resources/divinity/accuracysuperboost_disabled.tres")
	}, 
	Modules.Effects.StrengthSuperBoost: {
		normal = preload("res://resources/divinity/strengthsuperboost.tres"), 
		hover = preload("res://resources/divinity/strengthsuperboost_hover.tres"), 
		pressed = preload("res://resources/divinity/strengthsuperboost_pressed.tres"), 
		disabled = preload("res://resources/divinity/strengthsuperboost_disabled.tres")
	}, 
	Modules.Effects.DefenseSuperBoost: {
		normal = preload("res://resources/divinity/defensesuperboost.tres"), 
		hover = preload("res://resources/divinity/defensesuperboost_hover.tres"), 
		pressed = preload("res://resources/divinity/defensesuperboost_pressed.tres"), 
		disabled = preload("res://resources/divinity/defensesuperboost_disabled.tres")
	}, 
	Modules.Effects.ArcherySuperBoost: {
		normal = preload("res://resources/divinity/archerysuperboost.tres"), 
		hover = preload("res://resources/divinity/archerysuperboost_hover.tres"), 
		pressed = preload("res://resources/divinity/archerysuperboost_pressed.tres"), 
		disabled = preload("res://resources/divinity/archerysuperboost_disabled.tres")
	}, 
	Modules.Effects.MagicSuperBoost: {
		normal = preload("res://resources/divinity/magicsuperboost.tres"), 
		hover = preload("res://resources/divinity/magicsuperboost_hover.tres"), 
		pressed = preload("res://resources/divinity/magicsuperboost_pressed.tres"), 
		disabled = preload("res://resources/divinity/magicsuperboost_disabled.tres")
	}, 
	Modules.Effects.ProtectFromMelee: {
		normal = preload("res://resources/divinity/protectfrommelee.tres"), 
		hover = preload("res://resources/divinity/protectfrommelee_hover.tres"), 
		pressed = preload("res://resources/divinity/protectfrommelee_pressed.tres"), 
		disabled = preload("res://resources/divinity/protectfrommelee_disabled.tres")
	}, 
	Modules.Effects.ProtectFromArchery: {
		normal = preload("res://resources/divinity/protectfromarchery.tres"), 
		hover = preload("res://resources/divinity/protectfromarchery_hover.tres"), 
		pressed = preload("res://resources/divinity/protectfromarchery_pressed.tres"), 
		disabled = preload("res://resources/divinity/protectfromarchery_disabled.tres")
	}, 
	Modules.Effects.ProtectFromMagic: {
		normal = preload("res://resources/divinity/protectfrommagic.tres"), 
		hover = preload("res://resources/divinity/protectfrommagic_hover.tres"), 
		pressed = preload("res://resources/divinity/protectfrommagic_pressed.tres"), 
		disabled = preload("res://resources/divinity/protectfrommagic_disabled.tres")
	}, 
	Modules.Effects.BoostRegeneration: {
		normal = preload("res://resources/divinity/boostregeneration.tres"), 
		hover = preload("res://resources/divinity/boostregeneration_hover.tres"), 
		pressed = preload("res://resources/divinity/boostregeneration_pressed.tres"), 
		disabled = preload("res://resources/divinity/boostregeneration_disabled.tres")
	}, 
	Modules.Effects.DeathsGrace: {
		normal = preload("res://resources/divinity/deathsgrace.tres"), 
		hover = preload("res://resources/divinity/deathsgrace_hover.tres"), 
		pressed = preload("res://resources/divinity/deathsgrace_pressed.tres"), 
		disabled = preload("res://resources/divinity/deathsgrace_disabled.tres")
	}, 
	Modules.Effects.SuperBoostRegeneration: {
		normal = preload("res://resources/divinity/superboostregeneration.tres"), 
		hover = preload("res://resources/divinity/superboostregeneration_hover.tres"), 
		pressed = preload("res://resources/divinity/superboostregeneration_pressed.tres"), 
		disabled = preload("res://resources/divinity/superboostregeneration_disabled.tres")
	}, 
	Modules.Effects.WarriorsBlessing: {
		normal = preload("res://resources/divinity/warriorsblessing.tres"), 
		hover = preload("res://resources/divinity/warriorsblessing_hover.tres"), 
		pressed = preload("res://resources/divinity/warriorsblessing_pressed.tres"), 
		disabled = preload("res://resources/divinity/warriorsblessing_disabled.tres")
	}, 
	Modules.Effects.RangersBlessing: {
		normal = preload("res://resources/divinity/rangersblessing.tres"), 
		hover = preload("res://resources/divinity/rangersblessing_hover.tres"), 
		pressed = preload("res://resources/divinity/rangersblessing_pressed.tres"), 
		disabled = preload("res://resources/divinity/rangersblessing_disabled.tres")
	}, 
	Modules.Effects.SorcerersBlessing: {
		normal = preload("res://resources/divinity/sorcerersblessing.tres"), 
		hover = preload("res://resources/divinity/sorcerersblessing_hover.tres"), 
		pressed = preload("res://resources/divinity/sorcerersblessing_pressed.tres"), 
		disabled = preload("res://resources/divinity/sorcerersblessing_disabled.tres")
	}
}


var _of5e38aab: Dictionary = {
	Modules.AttackStyle.None: null, 
	Modules.AttackStyle.Stab: preload("res://resources/styles/stab.tres"), 
	Modules.AttackStyle.Slash: preload("res://resources/styles/slash.tres"), 
	Modules.AttackStyle.Defensive: preload("res://resources/styles/defensive.tres"), 
	Modules.AttackStyle.Crush: preload("res://resources/styles/crush.tres"), 
	Modules.AttackStyle.Shared: preload("res://resources/styles/shared.tres"), 
	Modules.AttackStyle.Hack: preload("res://resources/styles/hack.tres"), 
	Modules.AttackStyle.Chop: preload("res://resources/styles/chop.tres"), 
	Modules.AttackStyle.Accurate: preload("res://resources/styles/accurate.tres"), 
	Modules.AttackStyle.Fast: preload("res://resources/styles/fast.tres"), 
	Modules.AttackStyle.Focused: preload("res://resources/styles/focused.tres"), 
	Modules.AttackStyle.LongRange: preload("res://resources/styles/longrange.tres")
}


var _obb4d8b63: Dictionary = {
	Modules.GuildRank.Fledgling: preload("res://resources/guilds/ranks/fledgling.tres"), 
	Modules.GuildRank.Emergent: preload("res://resources/guilds/ranks/emergent.tres"), 
	Modules.GuildRank.Established: preload("res://resources/guilds/ranks/established.tres"), 
	Modules.GuildRank.Adept: preload("res://resources/guilds/ranks/adept.tres"), 
	Modules.GuildRank.Veteran: preload("res://resources/guilds/ranks/veteran.tres"), 
	Modules.GuildRank.Elite: preload("res://resources/guilds/ranks/elite.tres"), 
	Modules.GuildRank.Master: preload("res://resources/guilds/ranks/master.tres"), 
	Modules.GuildRank.Landlord: preload("res://resources/guilds/ranks/landlord.tres")
}



var _oe4aaab5f: Texture2D = preload("res://images/interface/guilds/banners.png")


var _o7c6e8c7a: Texture2D = preload("res://resources/guilds/banners_small/banner.tres")


var _o02eef470: Dictionary = {
	Modules.GuildOutline.StyleOne: preload("res://images/interface/guilds/outline1.png"), 
	Modules.GuildOutline.StyleTwo: preload("res://images/interface/guilds/outline2.png"), 
	Modules.GuildOutline.StyleThree: preload("res://images/interface/guilds/outline3.png"), 
	Modules.GuildOutline.StyleFour: preload("res://images/interface/guilds/outline4.png"), 
	Modules.GuildOutline.StyleFive: preload("res://images/interface/guilds/outline5.png")
}



var _odb473437: Dictionary = {
	Modules.GuildOutline.StyleOne: preload("res://resources/guilds/outline_small/outline_1.tres"), 
	Modules.GuildOutline.StyleTwo: preload("res://resources/guilds/outline_small/outline_2.tres"), 
	Modules.GuildOutline.StyleThree: preload("res://resources/guilds/outline_small/outline_3.tres"), 
	Modules.GuildOutline.StyleFour: preload("res://resources/guilds/outline_small/outline_4.tres"), 
	Modules.GuildOutline.StyleFive: preload("res://resources/guilds/outline_small/outline_5.tres")
}



var _o69ea3cd4: Texture2D = preload("res://resources/guilds/colours/swatch.tres")



var _o3ef4f22c: ShaderMaterial = preload("res://shaders/banner_tint.tres")



var _o951f8d99: ShaderMaterial = preload("res://shaders/palette_tint.tres")




var _o4c1805c1: Dictionary = {
	Modules.GuildOutline.StyleOne: preload("res://resources/guilds/selection/outline_1.tres"), 
	Modules.GuildOutline.StyleTwo: preload("res://resources/guilds/selection/outline_2.tres"), 
	Modules.GuildOutline.StyleThree: preload("res://resources/guilds/selection/outline_3.tres"), 
	Modules.GuildOutline.StyleFour: preload("res://resources/guilds/selection/outline_4.tres"), 
	Modules.GuildOutline.StyleFive: preload("res://resources/guilds/selection/outline_5.tres")
}




var _oe2a22489: Dictionary = {
	Modules.BannerCrests.Star: preload("res://resources/guilds/decorations/golden_seal.tres"), 
	Modules.BannerCrests.Hawk: preload("res://resources/guilds/decorations/black_raven.tres"), 
	Modules.BannerCrests.Phoenix: preload("res://resources/guilds/decorations/phoenix.tres"), 
	Modules.BannerCrests.WishingGod: preload("res://resources/guilds/decorations/wishing_god.tres"), 
	Modules.BannerCrests.AbilityGod: preload("res://resources/guilds/decorations/ability_god.tres"), 
	Modules.BannerCrests.EldenFesh: preload("res://resources/guilds/decorations/elden_fesh.tres")
}




var _of6c1980c: Dictionary = {
	Modules.BannerCrests.Star: preload("res://resources/guilds/selection/crest_star.tres"), 
	Modules.BannerCrests.Hawk: preload("res://resources/guilds/selection/crest_hawk.tres"), 
	Modules.BannerCrests.Phoenix: preload("res://resources/guilds/selection/crest_phoenix.tres"), 
	Modules.BannerCrests.WishingGod: preload("res://resources/guilds/selection/crest_wishing_god.tres"), 
	Modules.BannerCrests.AbilityGod: preload("res://resources/guilds/selection/crest_ability_god.tres"), 
	Modules.BannerCrests.EldenFesh: preload("res://resources/guilds/selection/crest_elden_fesh.tres")
}



var _o9bb94a34: Texture2D = preload("res://resources/guilds/selection/banner.tres")



var _o27af2ef2: Texture2D = preload("res://images/interface/checkmarks/checkmark_yes.png")
var _o5fc7a1f6: Texture2D = preload("res://images/interface/checkmarks/checkmark_no.png")




var _ob7017254: Dictionary = {
	normal = preload("res://resources/guilds/buttons/selection_button.tres"), 
	hover = preload("res://resources/guilds/buttons/selection_button_hover.tres"), 
	pressed = preload("res://resources/guilds/buttons/selection_button_pressed.tres"), 
	disabled = preload("res://resources/guilds/buttons/selection_button_disabled.tres")
}


var _of340d444: Dictionary = {
	Modules.Warps.Mudwich: {
		normal = preload("res://resources/warps/mudwich.tres"), 
		hover = preload("res://resources/warps/mudwich_hover.tres"), 
		pressed = preload("res://resources/warps/mudwich_pressed.tres")
	}, 
	Modules.Warps.Duhvic: {
		normal = preload("res://resources/warps/duhvic.tres"), 
		hover = preload("res://resources/warps/duhvic_hover.tres"), 
		pressed = preload("res://resources/warps/duhvic_pressed.tres")
	}, 
	Modules.Warps.Lakesworld: {
		normal = preload("res://resources/warps/lakesworld.tres"), 
		hover = preload("res://resources/warps/lakesworld_hover.tres"), 
		pressed = preload("res://resources/warps/lakesworld_pressed.tres")
	}, 
	Modules.Warps.Patsow: {
		normal = preload("res://resources/warps/patsow.tres"), 
		hover = preload("res://resources/warps/patsow_hover.tres"), 
		pressed = preload("res://resources/warps/patsow_pressed.tres")
	}, 
	Modules.Warps.Crullfield: {
		normal = preload("res://resources/warps/crullfield.tres"), 
		hover = preload("res://resources/warps/crullfield_hover.tres"), 
		pressed = preload("res://resources/warps/crullfield_pressed.tres")
	}, 
	Modules.Warps.Undersea: {
		normal = preload("res://resources/warps/undersea.tres"), 
		hover = preload("res://resources/warps/undersea_hover.tres"), 
		pressed = preload("res://resources/warps/undersea_pressed.tres")
	}, 
	Modules.Warps.Chymos: {
		normal = preload("res://resources/warps/chymos.tres"), 
		hover = preload("res://resources/warps/chymos_hover.tres"), 
		pressed = preload("res://resources/warps/chymos_pressed.tres")
	}, 
	Modules.Warps.Aynor: {
		normal = preload("res://resources/warps/aynor.tres"), 
		hover = preload("res://resources/warps/aynor_hover.tres"), 
		pressed = preload("res://resources/warps/aynor_pressed.tres")
	}, 
	Modules.Warps.KingdomOfKaetram: {
		normal = preload("res://resources/warps/kingdomofkaetram.tres"), 
		hover = preload("res://resources/warps/kingdomofkaetram_hover.tres"), 
		pressed = preload("res://resources/warps/kingdomofkaetram_pressed.tres")
	}, 
	Modules.Warps.YontilPass: {
		normal = preload("res://resources/warps/yontilpass.tres"), 
		hover = preload("res://resources/warps/yontilpass_hover.tres"), 
		pressed = preload("res://resources/warps/yontilpass_pressed.tres")
	}
}


var _o10e43e7c: Dictionary = {
	"alchemy": preload("res://resources/warps/alchemy.tres"), 
	"cooking": preload("res://resources/warps/cooking.tres"), 
	"crafting": preload("res://resources/warps/crafting.tres"), 
	"smelting": preload("res://resources/warps/smelting.tres"), 
	"smithing": preload("res://resources/warps/smithing.tres")
}





var _o5b52624a: Dictionary = {
	"tablet_mudwich": {
		normal = preload("res://resources/tablets/tablet_mudwich.tres"), 
		hover = preload("res://resources/tablets/tablet_mudwich_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_mudwich_pressed.tres")
	}, 
	"tablet_party_room": {
		normal = preload("res://resources/tablets/tablet_party_room.tres"), 
		hover = preload("res://resources/tablets/tablet_party_room_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_party_room_pressed.tres")
	}, 
	"tablet_colosseum": {
		normal = preload("res://resources/tablets/tablet_colosseum.tres"), 
		hover = preload("res://resources/tablets/tablet_colosseum_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_colosseum_pressed.tres")
	}, 
	"tablet_miners_cave": {
		normal = preload("res://resources/tablets/tablet_miners_cave.tres"), 
		hover = preload("res://resources/tablets/tablet_miners_cave_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_miners_cave_pressed.tres")
	}, 
	"tablet_undersea": {
		normal = preload("res://resources/tablets/tablet_undersea.tres"), 
		hover = preload("res://resources/tablets/tablet_undersea_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_undersea_pressed.tres")
	}, 
	"tablet_kingdom": {
		normal = preload("res://resources/tablets/tablet_kingdom.tres"), 
		hover = preload("res://resources/tablets/tablet_kingdom_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_kingdom_pressed.tres")
	}, 
	"tablet_fishing_island": {
		normal = preload("res://resources/tablets/tablet_fishing_island.tres"), 
		hover = preload("res://resources/tablets/tablet_fishing_island_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_fishing_island_pressed.tres")
	}, 
	"tablet_swamp": {
		normal = preload("res://resources/tablets/tablet_swamp.tres"), 
		hover = preload("res://resources/tablets/tablet_swamp_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_swamp_pressed.tres")
	}, 
	"tablet_lighthouse_dungeon": {
		normal = preload("res://resources/tablets/tablet_lighthouse_dungeon.tres"), 
		hover = preload("res://resources/tablets/tablet_lighthouse_dungeon_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_lighthouse_dungeon_pressed.tres")
	}, 
	"tablet_yontil_pass": {
		normal = preload("res://resources/tablets/tablet_yontil_pass.tres"), 
		hover = preload("res://resources/tablets/tablet_yontil_pass_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_yontil_pass_pressed.tres")
	}, 
	"tablet_duhvic": {
		normal = preload("res://resources/tablets/tablet_duhvic.tres"), 
		hover = preload("res://resources/tablets/tablet_duhvic_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_duhvic_pressed.tres")
	}, 
	"tablet_chymos": {
		normal = preload("res://resources/tablets/tablet_chymos.tres"), 
		hover = preload("res://resources/tablets/tablet_chymos_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_chymos_pressed.tres")
	}, 
	"tablet_wastelands_escape": {
		normal = preload("res://resources/tablets/tablet_wastelands_escape.tres"), 
		hover = preload("res://resources/tablets/tablet_wastelands_escape_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_wastelands_escape_pressed.tres")
	}, 
	"tablet_meteorite_golem": {
		normal = preload("res://resources/tablets/tablet_meteorite_golem.tres"), 
		hover = preload("res://resources/tablets/tablet_meteorite_golem_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_meteorite_golem_pressed.tres")
	}, 
	"tablet_shade_mother": {
		normal = preload("res://resources/tablets/tablet_shade_mother.tres"), 
		hover = preload("res://resources/tablets/tablet_shade_mother_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_shade_mother_pressed.tres")
	}, 
	"tablet_soul_dragon": {
		normal = preload("res://resources/tablets/tablet_soul_dragon.tres"), 
		hover = preload("res://resources/tablets/tablet_soul_dragon_hover.tres"), 
		pressed = preload("res://resources/tablets/tablet_soul_dragon_pressed.tres")
	}
}


var _o16b9db80: Dictionary = {
	normal = preload("res://resources/warps/achievement.tres"), 
	hover = preload("res://resources/warps/achievement_hover.tres"), 
	pressed = preload("res://resources/warps/achievement_pressed.tres")
}


var _o3a2c95be: Dictionary = {
	Modules.Ranks.Admin: preload("res://images/sprites/crowns/admin.png"), 
	Modules.Ranks.HollowAdmin: preload("res://images/sprites/crowns/admin.png"), 
	Modules.Ranks.Moderator: preload("res://images/sprites/crowns/moderator.png"), 
	Modules.Ranks.Artist: preload("res://images/sprites/crowns/artist.png"), 
	Modules.Ranks.TierOne: preload("res://images/sprites/crowns/tier1.png"), 
	Modules.Ranks.TierTwo: preload("res://images/sprites/crowns/tier2.png"), 
	Modules.Ranks.TierThree: preload("res://images/sprites/crowns/tier3.png"), 
	Modules.Ranks.TierFour: preload("res://images/sprites/crowns/unused_crown_1.png"), 
	Modules.Ranks.TierFive: preload("res://images/sprites/crowns/unused_crown_2.png"), 
	Modules.Ranks.TierSix: preload("res://images/sprites/crowns/unused_crown_3.png"), 
	Modules.Ranks.TierSeven: preload("res://images/sprites/crowns/unused_crown_4.png")
}


var _oecb7688d: Dictionary = {
	Modules.AccountType.Ironman: preload("res://images/sprites/crowns/ironman.png"), 
	Modules.AccountType.HardcoreIronman: preload("res://images/sprites/crowns/hardcore_ironman.png"), 
	Modules.AccountType.UltimateIronman: preload("res://images/sprites/crowns/ultimate_ironman.png"), 
	Modules.AccountType.PacifistIronman: preload("res://images/sprites/crowns/pacifist_ironman.png"), 
	Modules.AccountType.UltimatePacifistIronman: preload("res://images/sprites/crowns/ultimate_pacifist_ironman.png"), 
	Modules.AccountType.GroupIronman: preload("res://images/sprites/crowns/group_ironman.png"), 
	Modules.AccountType.HardcoreUltimateIronman: preload("res://images/sprites/crowns/hardcore_ultimate_ironman.png"), 
	Modules.AccountType.HardcorePacifistIronman: preload("res://images/sprites/crowns/hardcore_pacifist_ironman.png"), 
	Modules.AccountType.HardcoreUltimatePacifistIronman: preload("res://images/sprites/crowns/hardcore_ultimate_pacifist_ironman.png"), 
	Modules.AccountType.HardcoreGroupIronman: preload("res://images/sprites/crowns/hardcore_group_ironman.png")
}


var _obe1ded85 = {
	"au": preload("res://images/interface/flags/australia.png"), 
	"br": preload("res://images/interface/flags/brazil.png"), 
	"ca": preload("res://images/interface/flags/canada.png"), 
	"de": preload("res://images/interface/flags/germany.png"), 
	"sg": preload("res://images/interface/flags/singapore.png"), 
	"us": preload("res://images/interface/flags/usa.png"), 
	"uae": preload("res://images/interface/flags/uae.png")
}


var _o7f13c891 = {
	Modules.AdventuringTaskCategory.Killing: preload("res://images/interface/adventuring/killing.png"), 
	Modules.AdventuringTaskCategory.Processing: preload("res://images/interface/adventuring/processing.png"), 
	Modules.AdventuringTaskCategory.Gathering: preload("res://images/interface/adventuring/gathering.png"), 
	Modules.AdventuringTaskCategory.Fetch: preload("res://images/interface/adventuring/fetch.png"), 
	Modules.AdventuringTaskCategory.Retrieval: preload("res://images/interface/adventuring/retrieval.png")
}










var skin_store: Dictionary = {}
var _oddb1b394: bool = false

var skin_headless_store: Dictionary = {}
var _oc7f536f0: bool = false

var hair_store: Dictionary = {}
var _o97f22d19: bool = false

var eyes_store: Dictionary = {}
var _o052fbaef: bool = false

var chest_store: Dictionary = {}
var _ob350ec78: bool = false

var legs_store: Dictionary = {}
var _o99d064c4: bool = false


var _o4d5f6938: Dictionary:
	get:
		ensure_skin_types()

		return skin_store



var _o13860ab5: Dictionary:
	get:
		ensure_skin_headless_types()

		return skin_headless_store


var _o50284d46: Dictionary:
	get:
		ensure_hair_textures()

		return hair_store


var _offdc30a4: Dictionary:
	get:
		ensure_eyes_textures()

		return eyes_store


var _o761a1d5f: Dictionary:
	get:
		ensure_chest_textures()

		return chest_store


var _o5aa8c843: Dictionary:
	get:
		ensure_legs_textures()

		return legs_store












var appearance_textures: Dictionary = {}





var _o754c3e84: Dictionary = {}
var _o21a1d3df: Dictionary = {}
var _o197c99c4: Dictionary = {}
var _o6e29f4f4: Dictionary = {}
var _o49fd35ff: Dictionary = {}
var _of54b9cd7: Dictionary = {}
var _o7f20cc8f: Dictionary = {}
var _o5b851ce3: Dictionary = {}
var _o83448d5f: Dictionary = {}
var _o18d29e7e: Dictionary = {}
var _o132d7ebf: Dictionary = {}
var _o821fb6fb: Dictionary = {}
var _oe618347e: Dictionary = {}
var _o970f7961: Dictionary = {}
var _o5c92e854: Dictionary = {}
var _o3f1d9bcc: Dictionary = {}
var _o14fd4b55: Dictionary = {}
var _o00f8748b: Dictionary = {}
var _o4cdcda40: Dictionary = {}



var _o3e338663: Dictionary = {}


var _o23418237: Dictionary = {}


var SpriteOverrides: Dictionary = {}
var _o8e869c8a: Dictionary = {}




var InterfaceOverrides: Dictionary = {}


var Mobs: Dictionary = {}
var Items: Dictionary = {}
var Decorations: Dictionary = {}
var Pieces: Dictionary = {}
var Projectiles: Dictionary = {}
var Music: Dictionary = {}
var Sounds: Dictionary = {}
var StatusEffects: Dictionary = {}
var Objects: Dictionary = {}
var EffectIcons: Dictionary = {}
var AbilityIcons: Dictionary = {}
var SpellIcons: Dictionary = {}
var Trees: Dictionary = {}
var _oe50d6ca5: Dictionary = {}
var _ob4da0c63: Dictionary = {}
var Rocks: Dictionary = {}
var FishSpots: Dictionary = {}
var _o0d4cae57: Dictionary = {}
var Bushes: Dictionary = {}
var _o8f5cb98f: Dictionary = {}
var Pets: Dictionary = {}
var NPCs: Dictionary = {}
var EffectEntities: Dictionary = {}



var _o9bdac6f8: Dictionary = {}







var badge_icons: Dictionary = {}












const _o049bbd2f: Array[Texture2D] = [
	preload("res://images/interface/abilities/border_wooden.png"), 
	preload("res://images/interface/abilities/border_bronze.png"), 
	preload("res://images/interface/abilities/border_silver.png"), 
	preload("res://images/interface/abilities/border_gold.png"), 
	preload("res://images/interface/abilities/border_ultimate.png")
]


const _of1627e6f: Array[Texture2D] = [
	preload("res://images/interface/abilities/border_wooden_hover.png"), 
	preload("res://images/interface/abilities/border_bronze_hover.png"), 
	preload("res://images/interface/abilities/border_silver_hover.png"), 
	preload("res://images/interface/abilities/border_gold_hover.png"), 
	preload("res://images/interface/abilities/border_ultimate_hover.png")
]


const _o1f4d0987: Array[Texture2D] = [
	preload("res://images/interface/abilities/border_wooden_pressed.png"), 
	preload("res://images/interface/abilities/border_bronze_pressed.png"), 
	preload("res://images/interface/abilities/border_silver_pressed.png"), 
	preload("res://images/interface/abilities/border_gold_pressed.png"), 
	preload("res://images/interface/abilities/border_ultimate_pressed.png")
]













const _odde272d3: Dictionary = {
	0: "skin", 1: "black", 2: "blue", 3: "green", 4: "mint", 
	5: "moss", 6: "purple", 7: "red", 8: "stone", 9: "teal", 
	10: "wood", 11: "yellow"
}


const _o2d64ed4f: int = 15


const _o39bd2cdc: Dictionary = {
	0: "normal", 1: "teal", 2: "pink", 3: "red", 4: "green", 
	5: "white", 6: "grey", 7: "dark", 8: "blonde", 9: "blue", 10: "purple"
}


const _o508915ac: int = 35


const _ofb06d458: Dictionary = {
	0: "normal", 1: "teal", 2: "pink", 3: "red", 4: "green", 
	5: "grey", 6: "dark", 7: "blue", 8: "purple", 9: "orange", 10: "yellow"
}


const _o94896ee9: int = 20


const _o3303cbc0: Dictionary = {
	0: "brown", 1: "teal", 2: "pink", 3: "red", 4: "green", 
	5: "grey", 6: "dark", 7: "blue", 8: "purple", 9: "white", 10: "yellow", 11: "black"
}


const _o4523b8ad: int = 30


const _o098b310b: int = 25







const _o86180dbd: int = 192




const _o4ee5c4bd: String = "res://images/interface/"


const _o7855dec5: String = "decoration_icons/"



const _o2c58133a: String = "kit/"





const _o77ffb9e2: String = "interface"
const _o53c3b9d0: String = "sprites"



const _o621314c5: float = 0.25


const _o83e635bb: String = "res://images/sprites/"





func _ready() -> void :


	if ProjectSettings.has_signal("runtime_patch_refreshed"):
		ProjectSettings.runtime_patch_refreshed.connect(_o7204d91b)





	_o33b793c3(_o754c3e84, "res://images/sprites/mobs/")
	_o33b793c3(_o21a1d3df, "res://images/sprites/items/")


	_o33b793c3(_o21a1d3df, "res://images/interface/icons/nightcaps/")
	_o33b793c3(_o197c99c4, "res://images/sprites/decorations/")
	_o33b793c3(_o6e29f4f4, "res://images/sprites/pieces/")
	_o33b793c3(_o49fd35ff, "res://images/sprites/projectiles/")
	_o33b793c3(_of54b9cd7, "res://audio/music/", ".mp3")
	_o33b793c3(_o7f20cc8f, "res://audio/sounds/", ".mp3")
	_o33b793c3(_o7f20cc8f, "res://audio/sounds_ogg/", ".ogg")
	_o33b793c3(_o5b851ce3, "res://images/sprites/effects/")
	_o33b793c3(_o83448d5f, "res://images/sprites/objects/")
	_o33b793c3(_o18d29e7e, "res://images/interface/effecticons/")
	_o33b793c3(_o132d7ebf, "res://images/interface/abilities/icons/", ".png", "", true)
	_o33b793c3(_o821fb6fb, "res://images/interface/spells/")
	_o33b793c3(_oe618347e, "res://images/sprites/trees/")
	_o33b793c3(_o970f7961, "res://images/sprites/rocks/")
	_o33b793c3(_o5c92e854, "res://images/sprites/fishspots/")
	_o33b793c3(_o3f1d9bcc, "res://images/sprites/bushes/")
	_o33b793c3(_o14fd4b55, "res://images/sprites/pets/")
	_o33b793c3(_o00f8748b, "res://images/sprites/npcs/")
	_o33b793c3(_o4cdcda40, "res://images/sprites/effectentities/")
	_o33b793c3(_o3e338663, "res://images/sprites/bosses/")
	_o33b793c3(_o23418237, "res://images/interface/map/markers/")


	if "undefined" in _o21a1d3df:
		Items["undefined"] = _o0c3a47ce(_o21a1d3df["undefined"])




func _o0c3a47ce(path: String) -> Resource:

	if path in resource_cache:
		return resource_cache[path]

	if path in missing_resources:
		return null


	if not ResourceLoader.exists(path):
		missing_resources[path] = true
		return null


	var resource = load(path)
	if resource:
		resource_cache[path] = resource
		return resource



	missing_resources[path] = true

	return null





func _o7204d91b() -> void :
	missing_resources.clear()
	_o9bdac6f8.clear()

	_od2a96712()



























func _o3b24dc59(paths: Dictionary, id: int, sub_id: int = -1) -> Texture2D:
	if not id in paths:
		return null

	var entry: Variant = paths[id]
	var path: Variant = entry

	if sub_id != -1:
		if not entry is Dictionary or not sub_id in entry:
			return null

		path = entry[sub_id]

	if not path is String:
		return null

	return _o122c3a96(path)



func _o122c3a96(path: String) -> Texture2D:

	var simplified_path: String = path.trim_prefix("res://images/sprites/")

	if simplified_path in SpriteOverrides:
		return SpriteOverrides[simplified_path]

	if path in appearance_textures:
		return appearance_textures[path]

	var texture: Texture2D = load(path)



	appearance_textures[path] = texture



	while appearance_textures.size() > _o86180dbd:
		appearance_textures.erase(appearance_textures.keys()[0])

	return texture



func _o7846d097() -> void :
	appearance_textures.clear()

	_od2a96712()






func _o5d04769d(path: String, texture: Texture2D) -> void :
	SpriteOverrides[path] = texture


	_od2a96712()








func _oa1313b57(path: String, texture: Texture2D) -> void :
	var key: PackedStringArray = _oda771540(path)

	if not key[0] in InterfaceOverrides:
		InterfaceOverrides[key[0]] = {}

	InterfaceOverrides[key[0]][key[1]] = texture


	_od2a96712()






func _o005afcda(path: String) -> Texture2D:

	if path.is_empty():
		return null

	var key: PackedStringArray = _oda771540(path)
	var sent: Dictionary = InterfaceOverrides.get(key[0], {})

	if key[1] in sent:
		return sent[key[1]]



	return _o0c3a47ce(_o4ee5c4bd + path) as Texture2D





func _oda771540(path: String) -> PackedStringArray:
	var slash: int = path.find("/")


	if slash < 0:
		return PackedStringArray(["", path])

	return PackedStringArray([path.left(slash), path.substr(slash + 1)])

















func _o6ab17fca(icon: String, frames: int = 1) -> Texture2D:

	if icon in badge_icons:
		return badge_icons[icon]

	var texture: Texture2D = _ob8d11dde(icon)


	if texture != null and frames > 1:
		texture = _o0d2b51c1(texture, frames)

	badge_icons[icon] = texture

	return texture










func _o0d2b51c1(strip: Texture2D, frames: int) -> Texture2D:
	var side: int = strip.get_height()
	var count: int = mini(frames, floori(float(strip.get_width()) / side))


	if count < 2:
		return strip

	var image: Image = strip.get_image()


	if image == null or image.is_empty() or image.is_compressed():
		var still: AtlasTexture = AtlasTexture.new()

		still.atlas = strip
		still.region = Rect2(0, 0, side, side)

		return still

	var animation: AnimatedTexture = AnimatedTexture.new()


	animation.resource_name = strip.resource_path
	animation.frames = count

	for frame in count:
		var cut: Image = image.get_region(Rect2i(frame * side, 0, side, side))

		animation.set_frame_texture(frame, ImageTexture.create_from_image(cut))
		animation.set_frame_duration(frame, _o621314c5)

	return animation





func _ob8d11dde(icon: String) -> Texture2D:

	if icon.is_empty():
		return null

	var key: PackedStringArray = _oda771540(icon)


	if key[0] == _o77ffb9e2:
		return _o005afcda(key[1] + ".png")

	var sprite: String = (key[1] if key[0] == _o53c3b9d0 else icon) + ".png"



	if not sprite in SpriteOverrides and not ResourceLoader.exists(_o83e635bb + sprite):
		return null

	return _o122c3a96(_o83e635bb + sprite)


func _od2a96712() -> void :
	badge_icons.clear()






func _o629aa63a() -> void :
	ensure_skin_types()
	ensure_skin_headless_types()
	ensure_hair_textures()
	ensure_eyes_textures()
	ensure_chest_textures()
	ensure_legs_textures()


func ensure_skin_types() -> void :
	if _oddb1b394:
		return



	_oddb1b394 = true

	var paths: Dictionary = {}

	_o33b793c3(paths, "res://images/sprites/player/bases/")




	for skin_type in _odde272d3.keys():
		skin_store[skin_type] = {}

		var type_name: String = _odde272d3[skin_type]

		for variant in range(_o2d64ed4f):
			var key: String = "%s_%d" % [type_name, variant + 1]

			if key in paths:
				skin_store[skin_type][variant] = paths[key]


func ensure_skin_headless_types() -> void :
	if _oc7f536f0:
		return

	_oc7f536f0 = true

	var paths: Dictionary = {}

	_o33b793c3(paths, "res://images/sprites/player/bases_headless/")

	for skin_type in _odde272d3.keys():
		skin_headless_store[skin_type] = {}

		var type_name: String = _odde272d3[skin_type]

		for variant in range(_o2d64ed4f):
			var key: String = "%s_%d" % [type_name, variant + 1]

			if key in paths:
				skin_headless_store[skin_type][variant] = paths[key]


func ensure_hair_textures() -> void :
	if _o97f22d19:
		return

	_o97f22d19 = true

	var paths: Dictionary = {}

	_o33b793c3(paths, "res://images/sprites/player/hair/")

	for style in range(_o508915ac):
		var has_any: bool = false

		for hair_type in _o39bd2cdc.keys():
			var key: String = "hair_%d_%s" % [style + 1, _o39bd2cdc[hair_type]]

			if key in paths:
				if not style in hair_store:
					hair_store[style] = {}

				hair_store[style][hair_type] = paths[key]
				has_any = true




		var colourless_key: String = "hair_%d" % [style + 1]

		if colourless_key in paths and not has_any:
			hair_store[style] = {}

			var texture_path: String = paths[colourless_key]

			for hair_type in _o39bd2cdc.keys():
				hair_store[style][hair_type] = texture_path


func ensure_eyes_textures() -> void :
	if _o052fbaef:
		return

	_o052fbaef = true

	var paths: Dictionary = {}

	_o33b793c3(paths, "res://images/sprites/player/eyes/")

	for style in range(_o94896ee9):
		for eye_colour in _ofb06d458.keys():
			var key: String = "eyes_%d_%s" % [style + 1, _ofb06d458[eye_colour]]

			if key in paths:
				if not style in eyes_store:
					eyes_store[style] = {}

				eyes_store[style][eye_colour] = paths[key]


func ensure_chest_textures() -> void :
	if _ob350ec78:
		return

	_ob350ec78 = true

	var paths: Dictionary = {}

	_o33b793c3(paths, "res://images/sprites/player/chest/")

	for style in range(_o4523b8ad):
		for chest_colour in _o3303cbc0.keys():
			var key: String = "chest_%d_%s" % [style + 1, _o3303cbc0[chest_colour]]

			if key in paths:
				if not style in chest_store:
					chest_store[style] = {}

				chest_store[style][chest_colour] = paths[key]


func ensure_legs_textures() -> void :
	if _o99d064c4:
		return

	_o99d064c4 = true

	var paths: Dictionary = {}

	_o33b793c3(paths, "res://images/sprites/player/legs/")

	for style in range(_o098b310b):
		var key: String = "legs_%d" % [style + 1]

		if key in paths:
			legs_store[style] = paths[key]












func _o33b793c3(location: Dictionary, path: String, file_type: String = ".png", key_prefix: String = "", flatten_subdirs: bool = false) -> void :
	var directory = DirAccess.open(path)

	if not directory:
		return

	var files: Array[String] = []
	var subdirs: Array[String] = []

	directory.list_dir_begin()

	var file_name: String = directory.get_next()

	while file_name != "":
		if directory.current_is_dir():
			subdirs.append(file_name)
		elif file_name.ends_with(file_type + ".import"):
			files.append(file_name)

		file_name = directory.get_next()


	for fn in files:
		var key: String = key_prefix + fn.replace(file_type + ".import", "")

		location[key] = path + fn.replace(".import", "")



	for sd in subdirs:
		var subdir_prefix: String = key_prefix if flatten_subdirs else (key_prefix + sd + "/")

		_o33b793c3(location, path + sd + "/", file_type, subdir_prefix, flatten_subdirs)




func _o992c0b9f(key: String) -> Texture:

	if key in Mobs:
		return Mobs[key]

	if key in _o754c3e84:
		var texture = _o0c3a47ce(_o754c3e84[key])
		if texture:
			Mobs[key] = texture
		return texture

	return null










func _o2f5f2a1b(rarity: int, key: String = "") -> Texture2D:
	return _oa6534d5c(rarity, key).normal







func _oa6534d5c(rarity: int, key: String = "") -> Dictionary:
	if not key.is_empty() and rarity in _o2710ce1c and Utils._o91e35d40(Utils._o18db31c8(key)):
		return _o2710ce1c[rarity]

	return _off9c1d52.get(rarity, _off9c1d52[Modules.ItemRarity.Common])


func _o091e1dfc(key: String) -> Texture:

	if key in Items:
		return Items[key]

	if key in _o21a1d3df:
		var texture = _o0c3a47ce(_o21a1d3df[key])
		if texture:
			Items[key] = texture
		return texture

	return Items.get("undefined", null)


func _o7fa4534d(key: String) -> Texture:
	if key in Decorations:
		return Decorations[key]

	if key in _o197c99c4:
		var texture = _o0c3a47ce(_o197c99c4[key])
		if texture:
			Decorations[key] = texture
		return texture

	return Items.get("undefined", null)


func get_piece_texture(key: String) -> Texture:
	if key in Pieces:
		return Pieces[key]

	var path_key: String = _o7ced2977(key)

	if path_key in _o6e29f4f4:
		var texture = _o0c3a47ce(_o6e29f4f4[path_key])
		if texture:
			Pieces[key] = texture
		return texture

	return Items.get("undefined", null)





func _o7ced2977(key: String) -> String:
	var material: String = str(Utils.piece_definitions.get(key, {}).get("material", ""))

	return key if material.is_empty() else _o2c58133a + material


func _o25c49788(key: String) -> Texture:
	if key in Projectiles:
		return Projectiles[key]

	if key in _o49fd35ff:
		var texture = _o0c3a47ce(_o49fd35ff[key])
		if texture:
			Projectiles[key] = texture
		return texture

	return null


func _o21fcd6fa(key: String) -> AudioStream:
	if key in Music:
		return Music[key]

	if key in _of54b9cd7:
		var stream = _o0c3a47ce(_of54b9cd7[key])
		if stream:
			Music[key] = stream
		return stream

	return null


func get_sound(key: String) -> AudioStream:
	if key in Sounds:
		return Sounds[key]

	if key in _o7f20cc8f:
		var stream = _o0c3a47ce(_o7f20cc8f[key])
		if stream:
			Sounds[key] = stream
		return stream

	return null








func _o0ffa3c53(key: String) -> Texture:
	if key in StatusEffects:
		return StatusEffects[key]

	if key in _o5b851ce3:
		var texture = _o0c3a47ce(_o5b851ce3[key])
		if texture:
			StatusEffects[key] = texture
		return texture


	for path_key in _o5b851ce3:
		if path_key.replace("_", "") != key.replace("_", ""):
			continue

		var grouped: Texture = _o0c3a47ce(_o5b851ce3[path_key])

		if grouped:
			StatusEffects[key] = grouped

		return grouped

	return null


func _obb3a6450(key: String) -> Texture:
	if key in Objects:
		return Objects[key]

	if key in _o83448d5f:
		var texture = _o0c3a47ce(_o83448d5f[key])
		if texture:
			Objects[key] = texture
		return texture

	return null


func _oa1d66526(key: String) -> Texture:
	if key in EffectIcons:
		return EffectIcons[key]

	if key in _o18d29e7e:
		var texture = _o0c3a47ce(_o18d29e7e[key])
		if texture:
			EffectIcons[key] = texture
		return texture

	return null



func _o3d2e505f(tier: int) -> Texture2D:
	var idx: int = clamp(tier - 1, 0, _o049bbd2f.size() - 1)

	return _o049bbd2f[idx]


func _o2c2736d2(tier: int) -> Texture2D:
	var idx: int = clamp(tier - 1, 0, _of1627e6f.size() - 1)

	return _of1627e6f[idx]



func _o6b4626d6(tier: int) -> Texture2D:
	var idx: int = clamp(tier - 1, 0, _o1f4d0987.size() - 1)

	return _o1f4d0987[idx]



func _o4dc705bd(key: String) -> Texture:
	if key in AbilityIcons:
		return AbilityIcons[key]

	if key in _o132d7ebf:
		var texture = _o0c3a47ce(_o132d7ebf[key])
		if texture:
			AbilityIcons[key] = texture
		return texture

	return null







func _ofda864d3(key: String) -> Texture:
	if _o132d7ebf.is_empty():
		return null

	var paths: Array = _o132d7ebf.values()

	return _o0c3a47ce(paths[abs(key.hash()) % paths.size()])



func _o51070885(key: String) -> Texture:
	if key in SpellIcons:
		return SpellIcons[key]

	if key in _o821fb6fb:
		var texture = _o0c3a47ce(_o821fb6fb[key])
		if texture:
			SpellIcons[key] = texture
		return texture

	return null




func _o59395aa5(key, state: String = "normal") -> Texture:
	var int_key: int

	if key is int:
		int_key = key
	elif key is String:
		if key.is_valid_int():
			int_key = int(key)
		else:
			int_key = Utils._o71fb74ae(key)
	else:
		return null

	if int_key in _ocd899892:
		if state in _ocd899892[int_key]:
			return _ocd899892[int_key][state]

	return null


func _odcd1b677(key: String) -> Texture:
	if key in Trees:
		return Trees[key]

	if key in _oe618347e:
		var texture = _o0c3a47ce(_oe618347e[key])
		if texture:
			Trees[key] = texture
		return texture


	var path: String = "res://images/sprites/trees/" + key + ".png"
	return _o0c3a47ce(path)


func _o46899434(key: String) -> Texture:
	var shadow_key: String = key + "_shadow"

	if shadow_key in Trees:
		return Trees[shadow_key]

	if shadow_key in _oe618347e:
		var texture = _o0c3a47ce(_oe618347e[shadow_key])
		if texture:
			Trees[shadow_key] = texture
		return texture

	var path: String = "res://images/sprites/trees/" + key + "_shadow.png"
	return _o0c3a47ce(path)


func _o8f01d27a(key: String) -> Texture:
	if key in Rocks:
		return Rocks[key]

	if key in _o970f7961:
		var texture = _o0c3a47ce(_o970f7961[key])
		if texture:
			Rocks[key] = texture
		return texture

	var path: String = "res://images/sprites/rocks/" + key + ".png"
	return _o0c3a47ce(path)


func _o65d4b31a(key: String) -> Texture:
	if key in FishSpots:
		return FishSpots[key]

	if key in _o5c92e854:
		var texture = _o0c3a47ce(_o5c92e854[key])
		if texture:
			FishSpots[key] = texture
		return texture

	return null


func _o9e3e1171(key: String) -> Texture:
	return _o65d4b31a(key)




func _oc3880461(key: String, part: String) -> Texture:
	return _o0c3a47ce("res://images/sprites/vehicles/boats/%s_%s.png" % [key, part])


func _o819229f9(key: String) -> Texture:
	if key in Bushes:
		return Bushes[key]

	if key in _o3f1d9bcc:
		var texture = _o0c3a47ce(_o3f1d9bcc[key])
		if texture:
			Bushes[key] = texture
		return texture

	return null


func _o54e57178(key: String) -> Texture:
	if key in Pets:
		return Pets[key]

	if key in _o14fd4b55:
		var texture = _o0c3a47ce(_o14fd4b55[key])
		if texture:
			Pets[key] = texture
		return texture

	return null


func _oa60df22a(key: String) -> Texture:
	if key in NPCs:
		return NPCs[key]

	if key in _o00f8748b:
		var texture = _o0c3a47ce(_o00f8748b[key])
		if texture:
			NPCs[key] = texture
		return texture

	return null


func _o73b4469c(key: String) -> Texture:
	if key in EffectEntities:
		return EffectEntities[key]

	if key in _o4cdcda40:
		var texture = _o0c3a47ce(_o4cdcda40[key])
		if texture:
			EffectEntities[key] = texture
		return texture

	return null






func get_item_icon(key: String, count: int = 1, increments: int = 1) -> Texture:

	if key.ends_with("_noted"):
		key = key.replace("_noted", "")

	var texture: Texture = _o091e1dfc(key)

	if texture:

		if texture.get_width() / 16 <= 1:
			return texture


		var textures: Array = _o8b2f62fc(texture)


		if count < increments:
			return textures[0]
		elif ceil(count / increments) > textures.size() - 1:
			return textures[-1]

		return textures[ceil(count / increments) - 1]

	return Items.get("undefined", null)




func _oa4eb3ce0(key: String) -> Dictionary:
	return _o5b52624a.get(key, _o16b9db80)


func _o8b2f62fc(texture: Texture2D) -> Array:
	var multiples: int = int(texture.get_width() / 16)
	var textures: Array = []


	for i in range(multiples):
		var atlas: AtlasTexture = AtlasTexture.new()

		atlas.set_atlas(texture)
		atlas.region = Rect2(16 * i, 0, 16, 16)

		textures.append(atlas)

	return textures








func _of15086a3(key: String, icon: String = "") -> Texture:
	var own: Texture = get_item_icon(key)


	if own != Items.get("undefined", null):
		return own


	return get_item_icon(icon)


func _ob2d73ee5(key: String) -> Texture:
	var icon_key: String = key + "_icon"


	var piece_icon = get_piece_texture(icon_key)
	if piece_icon and piece_icon != Items.get("undefined", null):
		return piece_icon

	var piece = get_piece_texture(key)
	if piece and piece != Items.get("undefined", null):
		return piece


	var catalog_icon: Texture2D = _o0a392ddf(key)
	if catalog_icon:
		return catalog_icon


	var decoration_icon = _o7fa4534d(icon_key)
	if decoration_icon and decoration_icon != Items.get("undefined", null):
		return decoration_icon

	var decoration = _od1004651(key)
	if decoration and decoration != Items.get("undefined", null):
		return decoration

	return Items.get("undefined", null)





func _o29985ca7(key: String) -> String:
	return _o7855dec5 + key + ".png"





func _o0a392ddf(key: String) -> Texture2D:
	return _o005afcda(_o29985ca7(key))




func _oe69a7ab3(key: String) -> Texture:
	var icon_key: String = key + "_icon"

	var icon = _o7fa4534d(icon_key)
	if icon and icon != Items.get("undefined", null):
		return icon


	return _od1004651(key)



func _od1004651(key: String) -> Texture:
	var texture = _o7fa4534d(key)
	if texture and texture != Items.get("undefined", null):
		return texture


	for suffix in ["_down", "_right", "_up"]:
		texture = _o7fa4534d(key + suffix)
		if texture and texture != Items.get("undefined", null):
			return texture

	return Items.get("undefined", null)






func _of1e534e9(rank: int) -> Texture:
	return _obb4d8b63.get(rank, _obb4d8b63[Modules.GuildRank.Fledgling])













func _of790dd8f(key: String) -> Texture2D:
	if key in _o9bdac6f8:
		return _o9bdac6f8[key]

	var portrait: Texture2D = _o8bbe1965(key)

	if portrait == null:
		portrait = _o785b280b(key)

	_o9bdac6f8[key] = portrait

	return portrait






func _o8bbe1965(key: String) -> Texture2D:
	var icon_key: String = key + "_icon"

	if icon_key in _o3e338663:
		return _o0c3a47ce(_o3e338663[icon_key]) as Texture2D

	return _o992c0b9f(icon_key) as Texture2D





func _o785b280b(key: String) -> Texture2D:
	var definition: Dictionary = Utils._o70ed786d(key)
	var sheet: Texture2D = _o56a647d7(key, definition)

	if sheet == null:
		return null



	var info: Dictionary = Utils._oeca0ba78("mobs", definition.get("animation", ""))

	var frame_width: int = int(sheet.get_width() / int(info.horizontal_frames))
	var frame_height: int = int(sheet.get_height() / int(info.vertical_frames))
	var idle_row: int = 0


	for index in range(info.animations.size()):
		if info.animations[index].keys()[0] in ["idle_right", "idle_down"]:
			idle_row = index
			break

	var atlas: AtlasTexture = AtlasTexture.new()

	atlas.atlas = sheet
	atlas.region = Rect2(0, idle_row * frame_height, frame_width, frame_height)

	return atlas








func _o56a647d7(key: String, definition: Dictionary) -> Texture2D:
	var sheet: Texture2D = _o992c0b9f(key) as Texture2D

	if sheet == null and definition.get("variety", 1) > 1:
		sheet = _o992c0b9f(key + "1") as Texture2D

	return sheet






func _od60713cb(reference: String) -> Texture2D:

	if reference.begins_with(MarkerConstants._o7ece6108):
		var item_key: String = reference.trim_prefix(MarkerConstants._o7ece6108)


		if not item_key in _o21a1d3df:
			return null

		return get_item_icon(item_key) as Texture2D


	if reference.begins_with(MarkerConstants._oa12ec983):
		var mob_key: String = reference.trim_prefix(MarkerConstants._oa12ec983)



		if mob_key in _o23418237:
			return _o0c3a47ce(_o23418237[mob_key]) as Texture2D

		return _of790dd8f(mob_key)


	if reference in _o23418237:
		return _o0c3a47ce(_o23418237[reference]) as Texture2D

	return _o10e43e7c.get(reference) as Texture2D
