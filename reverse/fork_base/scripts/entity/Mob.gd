class_name Mob

extends Character









var _o8303b595: String = ""






func _o97410544(info: Dictionary, sync: bool = false) -> void :
	var definition: Dictionary = Utils._o70ed786d(info.key)

	_o8303b595 = info.key
	display_name = definition.get("name", "")
	name = display_name + ";" + info.instance
	boss = definition.get("boss", false)
	variety = definition.get("variety", 1)
	variety_index = info.get("variety_index", 1)
	_offa15941 = definition.get("projectileDelay", 0)
	_o81d16e28 = definition.get("particles", true)
	_o8c57f2e8 = definition.get("particleColour", "")
	flying = definition.get("flying", false)


	activated = info.get("activated", false)
	interactable = info.get("interactable", false)
	level = info.get("level", -1)

	entity_info._oe61b0ca8 = "hiddenName" in definition

	set_sprite("mobs", _o8303b595, definition.get("animation", ""))


	super._o97410544(info, sync)

	if "tier" in info:
		entity_info.set_tier(int(info.tier))



func _o4dc1c826(splat_type: String, sub_type: int, amount: int, skills = [], is_aoe: bool = false) -> void :
	super._o4dc1c826(splat_type, sub_type, amount, skills, is_aoe)


	if splat_type == "damage" and amount > 0:
		flinch()



func flinch() -> void :

	if dead or _obfc5c6d1():
		return

	animation.play("hit")



func _obfc5c6d1() -> bool:
	return super._obfc5c6d1() or ( not _o078f9cec and animation.current_animation == "hit")








func set_on_field(on_field: bool) -> void :
	if animation:
		animation.visible = on_field

	if status_effects:
		status_effects.visible = on_field

	if status_aura:
		status_aura.visible = on_field


	if entity_info:
		entity_info.visible = on_field and not Modules.DEAD

	if on_field:
		enable_interaction()
		return

	disable_interaction()
	hide_health_bar()



func _o8eaabafe(index: int) -> void :

	if dead or index == variety_index:
		return

	variety_index = index


	if animation is BossAnimationBase:
		(animation as BossAnimationBase)._o38ba9f31()

	elif variety > 1:
		redraw_sheet()



func redraw_sheet() -> void :
	var clip: StringName = animation.animation.current_animation
	var speed: float = animation.animation.speed_scale

	set_sprite("mobs", _o8303b595, Utils._o70ed786d(_o8303b595).get("animation", ""))


	if not animation.animation.has_animation(clip):
		return


	animation.animation.speed_scale = speed
	animation.change_animation(clip, false)
