class_name GuildHousing

extends Menu



















@onready var frame: NinePatchRect = $"Frame"


@onready var _o0d77299a: Label = $"Frame/Container/Header/Elements/Compound"


@onready var level_label: Label = $"Frame/Container/Header/Elements/Level"




@onready var area_list: VBoxContainer = $"Frame/Container/Content/Panes/Areas/Body/Scroll/List"


@onready var _o998c4875: Label = $"Frame/Container/Content/Panes/Areas/Body/Empty"




@onready var unlock_list: VBoxContainer = $"Frame/Container/Content/Panes/Unlocks/Body/Scroll/List"


@onready var _o351a7034: Label = $"Frame/Container/Content/Panes/Unlocks/Body/Empty"


@onready var _odf5ca980: Label = $"Frame/Container/Content/Panes/Unlocks/Body/No Area"




@onready var build_button: Button = $"Frame/Container/Content/Actions/Build"




@onready var purchase_confirm: MenuPopup = $"Purchase Confirm"


@onready var purchase_confirm_info: Label = $"Purchase Confirm/Frame/Container/Content/Body/Info/Label"






var guild_tier_element: PackedScene = preload("res://resources/guilds/guild_tier_element.tscn")


var guild_area_element: PackedScene = preload("res://resources/guilds/guild_area_element.tscn")


var guild_unlock_element: PackedScene = preload("res://resources/guilds/guild_unlock_element.tscn")



var selected_area_key: String = ""



var pending_purchase_key: String = ""
var _oecc0dd67: bool = true



var _oe8d44c8b: int = 0






const _o3aa735a9: int = 0
const _o9e4258ac: int = 1
const _o2096c54f: int = 2



const _oad72be7b: Array[String] = ["GUILD_AREA_TIER_STARTER"]







func _ready() -> void :

	register_popups([purchase_confirm])

	purchase_confirm.accepted.connect(_oab8d8003)
	purchase_confirm.declined.connect(_o1f2fa8af)

	StateHub.guild.changed.connect(render)



	StateHub.guild.changed.connect(handle_guild_state_changed)



func open() -> void :
	super.open()

	render()

	_oa9fd862d()



func close(_unused = null) -> void :
	super.close()

	_o3ea2ed09()



func _oa9fd862d() -> void :
	if not StateHub.guild.in_guild:
		return

	Network.send(Packets.Guild, Opcodes.Guild.Area)




func render() -> void :
	if not visible:
		return

	var state: GuildState = StateHub.guild


	if not state.in_guild:
		selected_area_key = ""

	var areas: Array = state.area.get("areas", [])



	var guild_level: int = int(state.area.get("guild_level", state.level))
	var actionable: bool = state._oddb622ac(Modules.GuildPermission.PurchaseArea)


	var owned_level: int = int(state._oe1ee5529().get("level", -1))



	if selected_area_key == "" or state.get_area(selected_area_key).is_empty():
		selected_area_key = state.current_area_key()

	if selected_area_key == "" and not areas.is_empty():
		selected_area_key = areas[0].get("key", "")

	_ob7abf1c3(areas, guild_level, owned_level, actionable)
	_o0228855c(state, guild_level, actionable)
	_o11115233(state, guild_level)
	_of1508d18(state)


	UIManager._ocede837d(self)








func _ob7abf1c3(areas: Array, guild_level: int, owned_level: int, actionable: bool) -> void :
	for child in area_list.get_children():
		area_list.remove_child(child)
		child.queue_free()


	var drawn_tier: int = -1

	for entry in areas:
		var tier: int = int(entry.get("tier", Enums.GuildAreaTier.Starter))



		if tier != drawn_tier:
			drawn_tier = tier

			var caption: GuildTierElement = guild_tier_element.instantiate() as GuildTierElement

			area_list.add_child(caption)

			caption.update(tier)

		var row: GuildAreaElement = guild_area_element.instantiate() as GuildAreaElement

		area_list.add_child(row)

		row.update(entry, guild_level, owned_level, actionable)
		row.set_selected(entry.get("key", "") == selected_area_key)

		row.area_selected.connect(_o78dbdfe8)
		row.purchase_pressed.connect(_o54344cf3)

	_o998c4875.visible = areas.is_empty()







func _o0228855c(state: GuildState, guild_level: int, actionable: bool) -> void :
	for child in unlock_list.get_children():
		unlock_list.remove_child(child)
		child.queue_free()

	var selected: Dictionary = state.get_area(selected_area_key)
	var unlockables: Array = selected.get("unlockables", [])


	var purchasable: bool = actionable and selected.get("owned", false)
	var competitive: bool = state.type == Modules.GuildType.Competitive

	for unlock in unlockables:
		var row: GuildUnlockElement = guild_unlock_element.instantiate() as GuildUnlockElement

		unlock_list.add_child(row)

		row.update(unlock, guild_level, purchasable, competitive)
		row.purchase_pressed.connect(_oe2a34c4c)




	var empty: bool = unlockables.is_empty()
	var ownerless: bool = state.current_area_key() == ""

	_odf5ca980.visible = empty and ownerless
	_o351a7034.visible = empty and not ownerless






func _o11115233(state: GuildState, guild_level: int) -> void :
	var current: String = state.current_area_key()

	_o0d77299a.text = tr(current) if current != "" else tr("GUILD_AREA_EMPTY")
	level_label.text = tr("GUILD_LEVEL") % guild_level







func _of1508d18(state: GuildState) -> void :
	build_button.visible = state._oddb622ac(Modules.GuildPermission.Decorate)\
	and state.current_area_key() != ""




func _o78dbdfe8(area_key: String) -> void :
	selected_area_key = area_key

	render()





func _o54344cf3(area_key: String) -> void :
	open_purchase_confirm(area_key, true)




func _oe2a34c4c(unlock_key: String) -> void :
	open_purchase_confirm(unlock_key, false)





func open_purchase_confirm(purchase_key: String, is_area: bool) -> void :
	var state: GuildState = StateHub.guild
	var entry: Dictionary = state.get_area(purchase_key) if is_area else _oea496b0a(purchase_key)

	if entry.is_empty():
		return

	pending_purchase_key = purchase_key
	_oecc0dd67 = is_area

	var currency_key: String = entry.get("currency_key", "")
	var definition: Dictionary = Utils._o18db31c8(currency_key)

	purchase_confirm_info.text = tr("GUILD_AREA_PURCHASE_CONFIRM") % [
		tr(purchase_key), 
		Utils._odaa9ab7d(int(entry.get("currency_amount", 0))), 
		definition.get("name", currency_key)
	]


	if is_area and not state.current_area_key().is_empty():
		purchase_confirm_info.text += "\n" + tr("GUILD_AREA_UPGRADE_WARNING")

	purchase_confirm.open()

	focus_overlay(purchase_confirm)





func _oea496b0a(unlock_key: String) -> Dictionary:
	for unlock in StateHub.guild.get_area(selected_area_key).get("unlockables", []):
		if unlock.get("key", "") == unlock_key:
			return unlock

	return {}



func _oab8d8003() -> void :
	purchase_confirm.close()

	if pending_purchase_key == "":
		return

	Network.send(Packets.Guild, Opcodes.Guild.Area, {
		"action_byte" = _o3aa735a9 if _oecc0dd67 else _o9e4258ac, 
		"key_string" = pending_purchase_key
	})

	pending_purchase_key = ""


func _o1f2fa8af() -> void :
	pending_purchase_key = ""

	purchase_confirm.close()




func handle_build_pressed() -> void :
	Network.send(Packets.Guild, Opcodes.Guild.Area, {
		"action_byte" = _o2096c54f
	})

	_o9542601f()




func _o9542601f() -> void :
	var controller: BuildController = _o912bd3e6()

	if controller == null:
		return

	controller.build_source = BuildController._o9a74d666

	Modules._o5e6ea8bc = true



	controller._o4131fced(true)

	GameplayEvents.build_mode_changed.emit(true)



	_obba48211()._o408c1333(StateHub.guild.name)

	_oe8dd6f9a()


	super.close()




func _o3ea2ed09() -> void :
	var controller: BuildController = _o912bd3e6()



	_o426980ed()



	if controller == null or controller.build_source != BuildController._o9a74d666:
		return

	controller.build_source = BuildController._odfc5c39e



	_obba48211()._o321f65f9()

	_oe8d44c8b = 0

	if not Modules._o5e6ea8bc:
		return

	Modules._o5e6ea8bc = false

	controller._o4131fced(false)

	GameplayEvents.build_mode_changed.emit(false)


func _o912bd3e6() -> BuildController:
	var game: Game = get_tree().current_scene as Game

	return game.build_controller if game else null


func _obba48211() -> HousingHUD:
	var game: Game = get_tree().current_scene as Game

	return game.interface.housing_hud if game else null



func _o3c6b2a4a() -> Player:
	var game: Game = get_tree().current_scene as Game

	return game.player if game else null




func _oe8dd6f9a() -> void :
	var player: Player = _o3c6b2a4a()

	if player == null or player.region_changed.is_connected(_oa84d47aa):
		return

	player.region_changed.connect(_oa84d47aa)


func _o426980ed() -> void :
	var player: Player = _o3c6b2a4a()

	if player == null or not player.region_changed.is_connected(_oa84d47aa):
		return

	player.region_changed.disconnect(_oa84d47aa)





func _oa84d47aa(new_region: int) -> void :
	Log.info("Ending the guild build, the player moved to region %d." % new_region, "GuildHousing")

	_o3ea2ed09()




func handle_guild_state_changed() -> void :
	var state: GuildState = StateHub.guild

	if state.in_guild and not state.current_area_key().is_empty():
		return

	_o3ea2ed09()









func _oa1a893c6(key: String, grid_position: Vector2i, flipped: bool = false, placement_rotation: int = 0) -> void :
	if key.is_empty():
		return

	Network.send(Packets.Guild, Opcodes.Guild.Decorate, {
		"key_string" = key, 
		"pos_x_short" = grid_position.x, 
		"pos_y_short" = grid_position.y, 
		"flipped_bool" = flipped, 
		"rotation_short" = placement_rotation
	})






func _ofa1ff6d6(decoration: Decoration) -> void :
	if decoration == null or not StateHub.guild._o2ce34c8e(decoration.grid_position):
		return

	var id: int = StateHub.guild._o158960e0(decoration.grid_position)

	if id == 0:
		return

	_o9542601f()

	var controller: BuildController = _o912bd3e6()


	if controller == null or not Modules._o5e6ea8bc:
		return

	_oe8d44c8b = id

	controller.start_decoration_placement(decoration.decoration_key)



func _of2044c1b() -> bool:
	return _oe8d44c8b != 0





func _od6e782a6(grid_position: Vector2i) -> void :
	var id: int = _oe8d44c8b

	_oe8d44c8b = 0

	if id == 0:
		return

	Network.send(Packets.Guild, Opcodes.Guild.RelocateDecoration, {
		"id_long" = id, 
		"pos_x_short" = grid_position.x, 
		"pos_y_short" = grid_position.y
	})

	_o3ea2ed09()





func _ob2d483e7(decoration: Decoration) -> void :
	if decoration == null:
		return

	var id: int = _od4ba251c(decoration)

	if id == 0:
		return

	Network.send(Packets.Guild, Opcodes.Guild.RemoveDecoration, {
		"id_long" = id
	})






func _od4ba251c(decoration: Decoration) -> int:
	return StateHub.guild._oba8d3938(decoration.grid_position)




static func _oacab218a(tier: int) -> String:
	if tier < 0 or tier >= _oad72be7b.size():
		return "GUILD_AREA_TIER_STARTER"

	return _oad72be7b[tier]
