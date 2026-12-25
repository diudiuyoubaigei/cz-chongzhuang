class_name AbilityColors














const HEALTH_STAMINA: Color = Color("#e54e5a")


const MELEE: Color = Color("#d54e3a")


const ARCHERY: Color = Color("#5ab870")


const MAGIC: Color = Color("#9b5ad5")



const LOCKED: Color = Color("#1e1a14")




const _o9f1da56a: Color = Color("#c9a44a")









static func _o9b0e30f6(_0: int) -> Color:
	match _0:
		Modules.AbilityBranch.HealthStamina:
			return HEALTH_STAMINA
		Modules.AbilityBranch.Melee:
			return MELEE
		Modules.AbilityBranch.Archery:
			return ARCHERY
		Modules.AbilityBranch.Magic:
			return MAGIC

	return Color.WHITE
