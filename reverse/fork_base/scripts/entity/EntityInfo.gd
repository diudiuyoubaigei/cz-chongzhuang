class_name EntityInfo

extends Control









@onready var container: Control = $"Container"




@onready var icons_row: NameIconRow = $"Container/Icons"


@onready var name_label: Label = $"Container/Name"


@onready var level_label: Label = $"Container/Level"


@onready var guild_label: Label = $"Container/Control/HBoxContainer/Guild Name"





@onready var health_frame: PanelContainer = $"Container/Health Frame"
@onready var health_bar: ProgressBar = $"Container/Health Frame/Health"


@onready var element_statuses: ElementStatusRow = $"Container/Element Statuses"







@onready var _o09fabfc1: HBoxContainer = $"Container/Progress"
@onready var progress_frame: PanelContainer = $"Container/Progress Frame"
@onready var progress_bar: ProgressBar = $"Container/Progress Frame/Progress Bar"
@onready var progress_skill_icon: TextureRect = $"Container/Progress/Icon"
@onready var _o6afcbde5: Label = $"Container/Progress/Action"
@onready var _of75c605f: TextureRect = $"Container/Progress/Item"
@onready var _oc33440cf: Label = $"Container/Progress/Remaining"


@onready var dock_notice_label: Label = $"Container/Dock Notice"




@onready var tier: HBoxContainer = $"Container/Tier"




@onready var guild_control: Control = $"Container/Control"
@onready var guild_banner: TextureRect = $"Container/Control/HBoxContainer/Flag/Banner"
@onready var guild_outline: TextureRect = $"Container/Control/HBoxContainer/Flag/Outline"




@onready var health_timer: Timer = $"Timer"






var exclamation: Sprite2D


var exclamation_wanted: bool = false


var exclamation_covers: int = 0


var animation: AnimationPlayer


var display_name: String = ""
var level: int = -1
var guild_name: String = ""
var rank: Modules.Ranks = Modules.Ranks.None



var _o7d65c121: String = ""
var guild_type: Modules.GuildType = Modules.GuildType.Social



var _o23a86178: int = -1


var levels_visible: bool = false


var _oe61b0ca8: bool = false


var has_icons: bool = false


var _o22468d68: float = position.x
var _o23468efb: float = position.y


var applied_self: bool = false
var _o8988f052: bool = false


var name_font_colour: Color = Color(1, 1, 1, 1)


var _oc9e909cc: Dictionary = {
	0: {size = 16, outline = 4, separation = 4}, 
	1: {size = 24, outline = 6, separation = 2}, 
	2: {size = 32, outline = 8, separation = 0}, 
}


var progress_tween: Tween



var progress_lifted: bool = false
var hang_depth: float = 0.0


var _od1ad3b33: Texture = preload("res://images/sprites/exclamation.png")
var _o35830130: Texture = preload("res://images/sprites/exclamationblue.png")


var stars: Dictionary = {
	1: preload("res://resources/stars/star_blue.tres"), 
	2: preload("res://resources/stars/star_green.tres"), 
	3: preload("res://resources/stars/star_yellow.tres"), 
	4: preload("res://resources/stars/star_red.tres")
}






const _of95d5c25: float = 24.0



const _o014499ab: Color = ClickMarker._o4a613463






func _o48c699f4() -> void :

	if exclamation:
		return

	exclamation = Sprite2D.new()

	exclamation.name = "Exclamation"

	exclamation.texture = _od1ad3b33
	exclamation.hframes = 2

	exclamation.position = Vector2(88, 16)

	container.add_child(exclamation)

	exclamation.visible = false

	animation = Utils._o440f7e31()

	add_child(animation)

	animation.play("exclamation")


func _oecc1abbe(key: String, count: int, total: int, duration: int, type: int) -> void :
	progress_frame.show()
	_o09fabfc1.show()

	if progress_tween != null:
		progress_tween.kill()

	if count <= 0:
		hide_progress()
		return
	else:
		progress_skill_icon.texture = Resources._o85e94027[type] if type in Resources._o85e94027 else Resources._o85e94027[Modules.Skills.Crafting]
		_o6afcbde5.text = Utils._oc5cdc485(type, key)
		_of75c605f.texture = Resources.get_item_icon(key, int(total))

		_oc33440cf.visible = total > 0
		_oc33440cf.text = str(total - count) + "/" + str(total)

	progress_bar.value = 0

	var time = float(duration - Modules._oa9e2aebe) / 1000


	if time < 0:
		time = 500

	progress_tween = get_tree().create_tween()
	progress_tween.tween_property(progress_bar, "value", 100, time)
	progress_tween.tween_callback(_oadc2dd5d)


func _oadc2dd5d() -> void :
	if progress_tween != null:
		progress_tween.kill()

	progress_bar.value = 0


func toggle_name(toggled_on: bool) -> void :
	if _oe61b0ca8:
		name_label.hide()
		return

	name_label.visible = true if _o8988f052 else toggled_on

	_o07ee5b90(toggled_on)

	if toggled_on and guild_name != "":
		guild_control.show()
	else:
		guild_control.hide()


func _ob4e5e9f3(toggled_on: bool) -> void :
	levels_visible = toggled_on

	if toggled_on and level > 0:
		name_label.text = tr("ENTITY_NAME_LEVEL") % [display_name, level]
	else:
		name_label.text = display_name


func _oddc1c760() -> void :
	health_timer.start(5)

	health_frame.show()


func hide_health_bar() -> void :
	health_frame.hide()


func _o783649b7(health: int, max_health: int = -1) -> void :
	if max_health > 0:
		health_bar.max_value = max_health

	health_bar.value = health


func _o08683018(colour: String = "white") -> void :
	name_font_colour = Utils._o6ba3064c(colour)

	name_label.add_theme_color_override("font_color", name_font_colour)
	guild_label.add_theme_color_override("font_color", name_font_colour)


func set_tier(tier_level: int = 0) -> void :
	for child in tier.get_children():
		child.queue_free()

	tier.visible = tier_level > 0

	if tier_level > 0:
		for i in range(tier_level):
			var rect: TextureRect = TextureRect.new()

			rect.texture = stars[tier_level]

			tier.add_child(rect)


func _o143b5b3b() -> void :
	tier.visible = false

	for child in tier.get_children():
		child.queue_free()


func _o70de402a() -> void :
	health_bar.value = health_bar.max_value





func _o3a058654(statuses: Array) -> void :
	element_statuses._ob263a7c9(statuses)


func _obf551629() -> void :
	applied_self = true
	name_font_colour = Color("#e0e000")

	name_label.add_theme_color_override("font_color", name_font_colour)
	guild_label.add_theme_color_override("font_color", name_font_colour)



	toggle_name(_o6de1f5cd())


func set_display_name(new_display_name: String, new_level: int = -1, new_display_count: int = -1) -> void :
	display_name = new_display_name if new_display_count < 2 else Utils._o1d4231fd(new_display_count)
	level = new_level

	name_label.text = display_name

	_o569e8b1c(Modules.GameSettings.name_size)

	if _oe61b0ca8:
		name_label.hide()
		return


	if applied_self:
		toggle_name( not Modules.GameSettings.hide_own_name)
	else:
		toggle_name( not Modules.GameSettings.hide_other_names)

	_ob4e5e9f3(Modules.GameSettings.show_levels)


func _oe15ef717(info: Dictionary) -> void :

	if not info or not "identifier" in info or info.identifier == "":
		guild_name = ""
		_o7d65c121 = ""
		guild_control.hide()
		return

	guild_name = info.name
	guild_label.text = info.name

	_o7d65c121 = info.identifier
	guild_type = info.get("type", Modules.GuildType.Social)

	_of42ee5ab()

	if "decoration" in info and "banner" in info.decoration and "outline" in info.decoration and "outline_colour" in info.decoration:
		guild_banner.texture = Resources._o7c6e8c7a
		Utils._o163fc5af(guild_banner, info.decoration.banner)

		var outline_style: int = int(info.decoration.outline)

		if Resources._odb473437.has(outline_style):
			guild_outline.texture = Resources._odb473437[outline_style]
			Utils._o163fc5af(guild_outline, info.decoration.outline_colour)

	var names_visible = not Modules.GameSettings.hide_own_name if applied_self else not Modules.GameSettings.hide_other_names
	if names_visible:
		guild_control.show()

	_o569e8b1c(Modules.GameSettings.name_size)









func _of42ee5ab() -> void :
	if not is_node_ready():
		return

	if _o703b2f9d():
		guild_label.add_theme_color_override("font_color", _o014499ab)
		return

	guild_label.add_theme_color_override("font_color", name_font_colour)


func _o703b2f9d() -> bool:
	if applied_self or _o7d65c121 == "" or Modules._o31473863 == 0:
		return false

	if guild_type != Modules.GuildType.Competitive:
		return false

	var state: GuildState = StateHub.guild

	if not state.in_guild or state.type != Modules.GuildType.Competitive:
		return false

	return _o7d65c121.to_lower() != state.identifier.to_lower()


func _o7c861d3c(type: String = "achievement") -> void :
	if not exclamation:
		return Log.error("Exclamation sprite not loaded for entity info.", "Entity")

	if type == "achievement":
		exclamation.texture = _od1ad3b33
	elif type == "blue":
		exclamation.texture = _o35830130

	exclamation_wanted = true
	exclamation.visible = exclamation_covers == 0

	name_label.hide()




func _o308976ef(covered: bool) -> void :
	exclamation_covers = maxi(exclamation_covers + (1 if covered else -1), 0)

	if exclamation:
		exclamation.visible = exclamation_wanted and exclamation_covers == 0


func _o56d99039(new_rank: Modules.Ranks) -> void :
	rank = new_rank


	if not applied_self and rank in Modules._oddc84e95:
		name_font_colour = Color(Modules._oddc84e95[new_rank])

		name_label.add_theme_color_override("font_color", name_font_colour)
		guild_label.add_theme_color_override("font_color", name_font_colour)


		_of42ee5ab()






func _oa9061ff9(icons: Array) -> void :
	has_icons = icons_row.set_textures(Utils._o51c6e871(icons)) > 0

	_o07ee5b90(_o6de1f5cd())





func _o07ee5b90(names_up: bool) -> void :
	icons_row.visible = names_up and has_icons and Modules.GameSettings.show_name_icons


func _o6de1f5cd() -> bool:
	return not Modules.GameSettings.hide_own_name if applied_self else not Modules.GameSettings.hide_other_names


func _o569e8b1c(index: int) -> void :

	if _o23a86178 == index:
		return

	_o23a86178 = index

	container.add_theme_constant_override("separation", _oc9e909cc[index].separation)

	name_label.add_theme_font_size_override("font_size", _oc9e909cc[index].size)
	name_label.add_theme_constant_override("outline_size", _oc9e909cc[index].outline)

	guild_label.add_theme_font_size_override("font_size", _oc9e909cc[index].size)
	guild_label.add_theme_constant_override("outline_size", _oc9e909cc[index].outline)


func _o7ca48434() -> void :
	exclamation_wanted = false

	if exclamation:
		exclamation.visible = false

	var names_visible = not Modules.GameSettings.hide_own_name if applied_self else not Modules.GameSettings.hide_other_names
	if names_visible:
		name_label.show()


func hide_progress() -> void :
	progress_bar.value = 0

	progress_frame.hide()
	_o09fabfc1.hide()






func _o993e02fb(lifted: bool) -> void :
	progress_lifted = lifted

	_o486bb381()





func _o7253aea8(depth: float) -> void :
	hang_depth = depth

	_o486bb381()


func _o486bb381() -> void :
	var bottom: float = 0.0


	if hang_depth > 0.0:
		bottom = hang_depth + container.get_combined_minimum_size().y
	elif progress_lifted:
		bottom = - name_label.get_combined_minimum_size().y


	container.offset_bottom = bottom
	container.offset_top = bottom - _of95d5c25


func handle_health_timeout() -> void :
	hide_health_bar()


func _o7dd17552() -> int:
	return _o23a86178


func _obba0c7b5() -> bool:
	return name_label.visible


func _o9a435cac() -> bool:
	return icons_row.visible


func _o9d74d819() -> bool:
	if not exclamation:
		return false

	return exclamation.visible








func _oc484855d(showing: bool) -> void :
	if showing:
		dock_notice_label.text = tr("NEAR_A_DOCK")

	dock_notice_label.visible = showing
