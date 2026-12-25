class_name Game

extends GameBase











@onready var audio: Audio = $"Audio"


@onready var map: Map = $"Map"
@onready var _o2c8f8ab3: TileMap = $"Interaction Map"


@onready var entities: EntityController = $"Entities"
@onready var player: Player = $"Entities/Player"


@onready var camera: Camera2D = $"Entities/Player/Camera2D"


@onready var interface: GUI = $"GUI"


@onready var overlay: CanvasModulate = $"Overlay"


@onready var _o64126a06: OverlayEffect = $"Overlay Effect"


@onready var clouds: CanvasLayer = $"Clouds"


@onready var lights: Lights = $"Lights"


@onready var shadows: ShadowController = $"Shadows"


@onready var transition: Transition = $"Transition"


@onready var pointers: PointerController = $"Pointers"






var build_controller: BuildController


var handler: Handler


var interaction: InteractionHandler



var targeting: TargetingSystem



var target: Entity



var last_selected_entity: Entity


var _o20ccf7aa: float = 0




var _o93370dab: Vector2 = Vector2.ZERO
var _oe3bd2c94: bool = false



var _o053c99ae: float = 0


var last_duel_movement_notice: int = 0


var _o12a04c99: Vector2 = Vector2.ZERO


var _o25f1d453: Vector2 = Vector2.ZERO



var pursuit_settled: bool = false


var _o2a452f01: int = 0


var _o7b511b26: Vector2i = Vector2i(0, 0)
var _oc172f174: Vector2i = Vector2i(0, 0)
var _o826ba997: Vector2i = Vector2i(0, 0)


var ability_telegraph: AbilityTelegraph


var _oa536d1bc: BossTelegraph


var stage_guide: StageGuide


var _o4ef15ed6: LessonTriggers


var ambient: AmbientController


var camera_path: CameraPathPlayer


var click_marker: ClickMarker


var aim_reticle: AimReticle



var fishing_cast: FishingCast



var _o8d3bebdd: BoatHelm



var free_attack_held: bool = false


var _od6e2c79d: float = 0.0


var hover_cursor: HoverCursor


var _o0b928265: float = 0.0


var _o44d1cac0: bool = false
var _od2e3af58: BossTelegraph.Shape = BossTelegraph.Shape.Circle


var teleport_camera_timer: Timer = Timer.new()


var is_ready: bool = false


var is_indoor: bool = false


var diurnal_cycle: Modules.DiurnalCycles = Modules.DiurnalCycles.Day
var _od4abb02e: Modules.DiurnalCycles = Modules.DiurnalCycles.Unset
var diurnal_tween: Tween



var diurnal_progress: float = 0.0


var has_overlay: bool = false


var overlay_tween: Tween




var overlay_queue: Array[Dictionary] = []


var armour_type: String = ""


var _oe5d62eab: bool = false
var _o4e1c5a70: Vector2i = Vector2i.ZERO




var transition_queue: bool = false


var focused: bool = true


var walk_here: bool = false


var _oa0b3a2c5: Vector2i = Vector2i.ZERO


var _obc41e946: int = 0



var teleport_reveal_pending: bool = false



var region_gated_transition: bool = false



var _oe10d4152: bool = false



var _o8d7a3298: bool = false


var _od9b62354: Vector2i = Vector2i.ZERO



var static_bubble: Bubble


var zooming_in: bool = false
var zooming_out: bool = false


var build_pan: Vector2 = Vector2.ZERO


var camera_base_offset: Vector2 = Vector2.ZERO


var bubble: PackedScene = preload("res://scenes/game/bubble.tscn")



var outdoor_position: Vector2i = _o64782100






const _o64782100: Vector2i = Vector2i(-1, -1)


const _o6b5ee132: float = 4
const _o3952ee98: float = 1.1


const _o0ade182d: float = 0.5



const _o2937d8dd: float = 0.1




const _obd46e8e5: float = 0.05
const _oc2e77d1b: int = 3000


const _o88244b69: float = 120.0


const _oc632fdab: float = 8.0


const _oab89a81b: float = 3.0


const _oed9482ff: float = 500.0








const _o246d5b4f: float = 0.4




const _obb652010: float = 2.0


const _o199c8479: float = 256.0


const _o40cfc67a: float = 0.75






const _o570159a3: float = 1.5



const _ob66407f6: String = "#7ec8f0"
const _o88b6e077: int = 3




const _odfaad0be: String = "#e83c88"
const _o373c6ebf: int = 3
const _oc4f0883f: int = 6000







func _ready() -> void :
	release_frame_uncap_when_settled()

	CrashReporter.set_boot_phase("world_loading", true)

	player.main_player = true

	_o3a3b82a4()
	_oee063c07()
	_oeda4bd14()
	_od093f6c7()

	_o74ab17bc()
	_oc628467c()
	_o0fa5c220()

	player.instance = Modules.INSTANCE
	entities.entities[player.instance] = player

	_o2a76a9de()
	_oec889fe3()

	player.set_map(map)

	Network._o39fd4773()


	get_tree().set_auto_accept_quit(false)



	Utils._oba56cef8(self, {"position": Vector2(-9999, -9999), "lifetime": 0.05})

	CrashReporter.set_boot_phase("in_game", true)
	CrashReporter._od6174743("lifecycle", "game_ready")






func release_frame_uncap_when_settled() -> void :
	if not Platform._odd9925e1:
		return

	await get_tree().create_timer(_o570159a3).timeout

	Platform._o52b10a3b()



func _o3a3b82a4() -> void :
	handler = Handler.new(self)

	interaction = InteractionHandler.new(self)
	add_child(interaction)

	build_controller = BuildController.new(self)

	add_child(handler)
	add_child(build_controller)
	add_child(teleport_camera_timer)


	teleport_camera_timer.timeout.connect(_o88d7c06b)

	OmniaCompat.set_process_unhandled_picking_input(self)



func _oee063c07() -> void :
	Network._on_connection_failed.connect(handle_connection_failed)


	map.load_regions_begin.connect(_ocf1153d0)
	map.load_regions_end.connect(_of27b867c)

	player.region_changed.connect(map._oc9fb0d76)


	GameplayEvents.wild_water_changed.connect(_oc7d18f5e)


	transition.transition_finished.connect(handle_transition_finished)


	transition.blacked_out.connect(player._o8c27f448)



	Cursor.on_entity_click.connect(interaction._of1cf2899)
	Cursor.on_entity_right_click.connect(interaction._o9c35301c)
	Cursor.on_entity_walk_here.connect(_oc939bcab)



func _oeda4bd14() -> void :


	map._oe772ecb8 = player


	_o64126a06.anchor = player

	var saved_mode: int = Modules.GameSettings.movement_mode
	player._o6271739c(saved_mode, map, true)




	var targeting_indicator: TargetingIndicator = TargetingIndicator.new()
	player.add_child(targeting_indicator)

	targeting = TargetingSystem.new()
	targeting.initialize(player, targeting_indicator)


	player.has_died.connect(targeting.deactivate)

	player.movement_controller.movement_step.connect(_o5192a8d7)
	player.movement_controller.movement_started.connect(_o9f085d96)
	player.movement_controller.movement_finished.connect(_off0efd6b)

	player.animation.animation_sound.connect(_o9c211aac)



func _od093f6c7() -> void :

	click_marker = preload("res://scenes/entities/click_marker.tscn").instantiate() as ClickMarker
	add_child(click_marker)
	click_marker._ofa254454(Color.html(Modules.GameSettings.path_cursor_color))


	hover_cursor = preload("res://scenes/entities/hover_cursor.tscn").instantiate() as HoverCursor
	add_child(hover_cursor)
	hover_cursor._oca6ed6db(Color.html(Modules.GameSettings.path_cursor_color))


	aim_reticle = preload("res://scenes/game/aim_reticle.tscn").instantiate() as AimReticle
	add_child(aim_reticle)
	aim_reticle.initialize(player)


	fishing_cast = (load("res://scenes/fishing/fishing_cast.tscn") as PackedScene).instantiate() as FishingCast
	add_child(fishing_cast)
	fishing_cast.initialize(self, player)
	fishing_cast.cast_released.connect(_o867cb03a)
	fishing_cast.reel_requested.connect(_oec648306)



	_o8d3bebdd = BoatHelm.new()
	_o8d3bebdd.name = "Boat Helm"
	add_child(_o8d3bebdd)
	_o8d3bebdd.initialize(self, player)


	ability_telegraph = AbilityTelegraph.new()
	add_child(ability_telegraph)


	_oa536d1bc = BossTelegraph.new()
	add_child(_oa536d1bc)

	stage_guide = StageGuide.new()
	add_child(stage_guide)
	stage_guide.initialize(self, StateHub.quest_stages)

	_o4ef15ed6 = LessonTriggers.new()
	add_child(_o4ef15ed6)
	_o4ef15ed6.initialize(self, interface.lesson_runner)


	ambient = AmbientController.create(self)
	camera_path = CameraPathPlayer.create(self)

	add_child(ambient)
	add_child(camera_path)


	camera_path._o612f6ec2()


func _o74ab17bc() -> void :
	interface.settings.visibility_changed.connect(_oec413fac)
	interface.settings.hide_other_names_toggled.connect(entities._ofcf10533)
	interface.settings.hide_own_name_toggled.connect(_oe739ee1d)
	interface.settings.show_name_icons_toggled.connect(entities._o96383d98.unbind(1))
	interface.settings.hover_info_toggled.connect(interface.hover_info._o4bb1408c)
	interface.settings.clouds_toggled.connect(_o5365ae02)
	interface.settings.show_fps_toggled.connect(interface.fps_counter.set_shown)
	interface.settings.lights_toggled.connect(_oeb5a9609)
	interface.settings.bloom_changed.connect(_o5a50bc51)
	interface.settings.shadows_toggled.connect(_o49eba7a7)
	interface.settings.environment_effects_toggled.connect(_o64126a06.set_enabled)
	interface.settings.day_night_toggled.connect(_od03551bd)
	interface.settings.name_size_toggled.connect(_o4696521b)
	interface.settings.hide_equipment_toggled.connect(_oa4b0720f)
	interface.settings.disable_camera_smoothing_toggled.connect(_o7c80e86f)
	interface.settings.chatbox_position_changed.connect(interface.apply_chatbox_position)
	interface.settings.hide_others_crafting_toggled.connect(entities._ob0e2d903)
	interface.settings.system_cursor_toggled.connect(_oa927f248)
	interface.settings.action_buttons_toggled.connect(interface.action_buttons._o39128401)
	interface.settings.skill_tracker_toggled.connect(interface.skill_tracker._o4bb1408c)
	interface.settings.movement_mode_changed.connect(_o82862adb)
	interface.settings.targeting_sensitivity_changed.connect(targeting._ob07b8b1e)
	interface.settings.hover_cursor_toggled.connect(handle_hover_cursor_toggled)
	interface.settings.path_cursor_color_changed.connect(_o48f24e72)


	interface.settings.logout.connect(handle_connection_failed.bind(false))



func _oc628467c() -> void :
	interface.world_map.visibility_changed.connect(_o31840623)
	interface.world_map.zoom_changed.connect(handle_world_map_update.bind(false))
	interface.movement_mode_selection.mode_selected.connect(handle_movement_mode_selected)

	interface.action_buttons.interact_pressed.connect(interaction._oae9851ec)
	interface.action_buttons.fishing_pressed.connect(handle_fishing_input)
	interface.action_buttons.cycle_pressed.connect(player._o488926e1)
	interface.action_buttons.astern_pressed.connect(_o8d3bebdd._of23a39dc)
	player.selection_changed.connect(interface.action_buttons._o37796f4e)

	interface.zoom_in.button_down.connect(_oedda212f.bind(true, true))
	interface.zoom_in.button_up.connect(_oedda212f.bind(true))
	interface.zoom_out.button_down.connect(_oedda212f.bind(false, true))
	interface.zoom_out.button_up.connect(_oedda212f)


	interface.profile.request_update.connect(_oe6be7c1e)

	interface.offset_camera.connect(_o30236d98)


func _o0fa5c220() -> void :
	interface.housing.build_mode_notify.connect(build_controller._o4131fced)


	interface.housing.build_mode_notify.connect(_o8ead8f22.unbind(1))
	interface.housing.cancel_placement_requested.connect(build_controller.cancel_placement)
	interface.housing.pieces_changed.connect(build_controller._oce8f3b67)
	interface.housing.pieces_changed.connect(build_controller.refresh_placement_validity)
	interface.housing.pieces_changed.connect(build_controller._o99998734)
	interface.housing.pieces_changed.connect(build_controller._o6fba89fa)
	interface.housing.house_exited.connect(build_controller.wreath_layer.clear)
	interface.housing.house_exited.connect(build_controller._o7359de2f)
	interface.housing.house_exited.connect(build_controller.reveal_layer.flush)
	interface.housing.house_entered.connect(build_controller.reveal_layer._o0712def3.unbind(3))
	interface.housing.house_entered.connect(_o31e5a888)
	interface.housing.notice_heard.connect(build_controller._o8e58bf3d)


	map.reveal = build_controller.reveal_layer
	build_controller.reveal_layer.map = map

	build_controller.tools_changed.connect(interface.housing_hud._o9d3e5b83)
	interface.housing_hud.tool_requested.connect(build_controller.handle_tool_requested)
	interface.housing_hud.blueprint_save_requested.connect(build_controller._odfd08440)
	interface.housing_hud.blueprint_paste_requested.connect(build_controller._obbbb6130)

	interface.housing_hud.decoration_placement_requested.connect(build_controller.start_decoration_placement)
	interface.housing_hud.piece_placement_requested.connect(build_controller.start_piece_placement)
	interface.housing_hud.cancel_mode_requested.connect(build_controller.cancel_placement)
	interface.housing_hud.flip_requested.connect(build_controller.toggle_placement_flip)
	interface.housing_hud.rotate_requested.connect(build_controller.toggle_placement_rotation)
	interface.housing_hud.pivot_requested.connect(build_controller.toggle_placement_pivot)
	interface.housing_hud.place_requested.connect(build_controller._o7db2b342)
	interface.housing_hud.layer_cycle_requested.connect(build_controller.cycle_build_layer)







func _o31e5a888(owner_display_name: String, is_owner: bool, is_roommate: bool) -> void :
	if _o8d7a3298:
		transition.blacked_out.connect(_o31e5a888.bind(owner_display_name, is_owner, is_roommate), CONNECT_ONE_SHOT)
		return

	interface._o1abd56e3(owner_display_name, is_owner, is_roommate)


func _o2a76a9de() -> void :
	set_camera_zoom(Vector2(Modules.GameSettings.camera_zoom, Modules.GameSettings.camera_zoom))
	camera.position_smoothing_enabled = not Modules.GameSettings.disable_camera_smoothing

	_o5365ae02(Modules.GameSettings.clouds)
	lights.visible = Modules.GameSettings.dynamic_lights



func _oec889fe3() -> void :

	map.emission = $"Emission"



	map.emission.glow = $"Glow"



	map.emission.glow.set_enabled(Modules.GameSettings.dynamic_lights)
	MapParser._o09fe5b1f(Modules.GameSettings.dynamic_lights)

	map.emission.glow._o4e298964(Modules.GameSettings.bloom_intensity)



func close(reason: String) -> void :
	CrashReporter.set_boot_phase("logout", true)
	CrashReporter._od6174743("network", "world_closed")
	Storage.save(Modules.GameSettings, true)


	map._o040e114b()

	Network.unhandled_reason = reason


	Network.unhandled_queue = []

	if not get_tree():
		return

	get_tree().change_scene_to_file("res://scenes/main.tscn")



func set_target(entity: Entity) -> void :

	if last_selected_entity and last_selected_entity != entity and not last_selected_entity.is_queued_for_deletion():
		last_selected_entity.combat_outlined = false
		last_selected_entity.hide_outline()

	target = entity
	last_selected_entity = entity



	pursuit_settled = false
	_o25f1d453 = entity._o6e04ede5()


	var is_combat: bool = entity.is_mob() or (entity.is_player() and Modules.PVP)

	if is_combat:
		entity.show_combat_outline()
	elif Modules._o8fc0f70e:
		entity.show_outline()


	if entity.is_mob():
		StateHub.lessons.report(LessonTriggers._o8463e6a8)


func set_camera_zoom(value: Vector2) -> void :
	camera.zoom = value

	Modules.GameSettings.camera_zoom = value.x


func _o5365ae02(status: bool) -> void :
	if status and is_indoor:
		return

	clouds.visible = status


func clear_target() -> void :

	if last_selected_entity and is_instance_valid(last_selected_entity):
		last_selected_entity.combat_outlined = false
		last_selected_entity.hide_outline()

	last_selected_entity = null
	target = null


	if player != null and player.movement_controller != null\
	and player.movement_controller._od48d3dbd() == Enums.MovementOrigin.Pursuit:
		stop_pursuit()

	pursuit_settled = false


	if click_marker.follow_target != null:
		click_marker.dismiss()








func _ofa99bc67() -> bool:
	if not target or target._o1ac1d2bd() or not (target.is_mob() or (target.is_player() and Modules.PVP)):
		return false

	return _oc8f7fc08() <= _o54bd9fd6()



func _oc8f7fc08() -> float:
	return player.position.distance_to(target._o6e04ede5()) / MapParser.tile_size




func _o54bd9fd6() -> float:
	return max(1.0, player.attack_range - 0.5) if player.is_ranged() else 1.0







func _o8041d49f() -> float:
	if not player.is_ranged():
		return _o54bd9fd6() + _o246d5b4f

	return max(_o54bd9fd6(), player.attack_range - _o246d5b4f)


func stop_pursuit() -> void :
	pursuit_settled = false

	if not player.movement_controller._o00de4a96():
		return

	player.movement_controller.stop()


	if not player._obfc5c6d1():
		player.animation.play("idle")


func has_combat_target() -> bool:
	return target != null and not target._o1ac1d2bd() and (target.is_mob() or (target.is_player() and Modules.PVP))


func _ofa172135() -> bool:
	if not has_combat_target():
		return false

	return _oc8f7fc08() <= maxf(player.attack_range, _obb652010)







func _o4b116ac0() -> void :
	if not has_combat_target() or player.movement_mode != Modules.MovementMode.Hybrid:
		return


	if player._of3af46f2():
		return



	if _ofa99bc67():
		return




	var stop_distance: float = _o54bd9fd6() * MapParser.tile_size

	var target_position: Vector2 = target._o6e04ede5()
	var to_player: Vector2 = player.position - target_position
	var approach_direction: Vector2 = to_player.normalized() if to_player.length() > 0.01 else Vector2(0, -1)

	var destination: Vector2 = target_position + approach_direction * stop_distance

	var target_grid: Vector2i = MapParser._o459270e2(Vector2i(target_position))




	var path: Array[Vector2i] = map._o787554f5(player.grid_position, target_grid, true)

	player._o2dfba0f7 = false
	player.move(path, destination, Enums.MovementOrigin.Pursuit)


	_o053c99ae = Time.get_ticks_msec()
	_o12a04c99 = target_position




func _o1befdf25() -> void :
	if player.movement_mode != Modules.MovementMode.Hybrid:
		return





	if target != null and target._o1ac1d2bd():
		stop_pursuit()
		return

	if not has_combat_target():
		return

	var synced_position: Vector2 = target._o6e04ede5()
	var frame_jump: float = synced_position.distance_to(_o25f1d453)

	_o25f1d453 = synced_position



	if player._o2dfba0f7:
		return





	if player._od03f9126() or player._of3af46f2():
		return


	if Modules._o55012eb6:
		return







	if target.has_method("is_lunging") and target.is_lunging():
		stop_pursuit()
		return


	if frame_jump > _oab89a81b * MapParser.tile_size:
		stop_pursuit()

		_o053c99ae = Time.get_ticks_msec() + _oed9482ff
		_o12a04c99 = synced_position

		return




	var hold_range: float = _o8041d49f() if pursuit_settled else _o54bd9fd6()



	if _oc8f7fc08() <= hold_range:
		pursuit_settled = true

		if player.movement_controller._o00de4a96():
			player.movement_controller.stop()


			if not player._obfc5c6d1():
				player.animation.play("idle")

		return


	pursuit_settled = false

	var now: float = Time.get_ticks_msec()



	var moved: float = target._o6e04ede5().distance_to(_o12a04c99)


	if now - _o053c99ae < _o88244b69 and moved < _oc632fdab:
		return

	_o4b116ac0()


func _o5192a8d7() -> void :
	if player.queue_teleport or player._od03f9126():
		return


	if _ofa99bc67() and player.movement_controller.is_moving() and not player._o2dfba0f7:
		player.movement_controller.stop()


		if not player._obfc5c6d1():
			player.animation.play("idle")


	if not interface.housing.is_inside_house:
		outdoor_position = player.grid_position


	if interface.world_map.visible:
		handle_world_map_update()


	interface._o523024be()




func _o9f085d96() -> void :
	interface._odeb06c4e()


func _off0efd6b() -> void :


	click_marker.dismiss()

	if not is_ready or player.queue_teleport or player._od03f9126():
		return

	_oc172f174 = Vector2i.ZERO


func _o9c211aac() -> void :
	var mounted: bool = player.animation.equipments[Modules.Equipment.Mount]._o911ab359()

	audio._ocaa034dc(map.get_sound_effect(player.grid_position), player.position, player._o89b31401, armour_type, mounted)



func _o99b8dd69() -> void :
	var chestplate: Equipment = player.animation.equipments[Modules.Equipment.Chestplate]
	var legplates: Equipment = player.animation.equipments[Modules.Equipment.Legplates]

	if chestplate.is_empty() and legplates.is_empty():
		armour_type = ""
		return

	var bonuses: Dictionary = interface.profile.equipment_page.bonuses

	var strength_val: int = bonuses.get("strength", 0)
	var archery_val: int = bonuses.get("archery", 0)
	var magic_val: int = bonuses.get("magic", 0)


	if strength_val > archery_val and strength_val > magic_val:
		armour_type = "heavy"
	elif archery_val > strength_val and archery_val > magic_val:
		armour_type = "medium"
	elif magic_val > strength_val and magic_val > archery_val:
		armour_type = "light"
	else:
		armour_type = ""



func handle_target_died() -> void :
	click_marker.dismiss()

	clear_target()




func handle_attack_input() -> void :
	if player.movement_mode != Modules.MovementMode.Free:
		return



	if targeting and targeting.is_active():
		targeting.fire()
		return


	if _ob2bed9b8():
		send_free_attack(_oe99c4a46())
		return




	send_free_attack()










func _o4bfc6ca2(grid_position: Vector2i) -> bool:
	if map._o79947f6d(grid_position) or map.get_object(grid_position) == null:
		return false

	var bounds: Rect2i = map._o243b6984(grid_position)

	var nearest: Vector2i = Vector2i(
		clampi(player.grid_position.x, bounds.position.x, bounds.end.x - 1), 
		clampi(player.grid_position.y, bounds.position.y, bounds.end.y - 1)
	)

	if interaction._oa28e2368(nearest) >= InteractionHandler._o01f20b22:
		return false

	Network.send(Packets.Interact, Opcodes.Interact.Proximity, {
		"instance_string": "", 
		"x_short": grid_position.x, 
		"y_short": grid_position.y
	})

	return true









func send_free_attack(target_position: Vector2 = Vector2.ZERO, aim_entity: Entity = null) -> void :

	if _ob2bed9b8():
		aim_reticle._oad9280a5()



	if target_position != Vector2.ZERO:
		click_marker._o331d5f5c(target_position)


	if aim_entity == null:
		aim_entity = _o3495211e(target_position)

	if player.is_ranged():


		if aim_entity != null:
			target_position = aim_entity._o6e04ede5()



		if target_position == Vector2.ZERO:
			var dir: Vector2i = player._o9e6690fc()

			if dir == Vector2i.ZERO:
				dir = Orientation._o498becdb(player.animation.orientation)

			target_position = Vector2(player.grid_position + dir * 7) * MapParser.tile_size

		var opcode: int = Opcodes.Combat.Magic if player.is_magic() else Opcodes.Combat.Archery

		Network.send(Packets.Combat, opcode, {
			"x_int": int(target_position.x / MapParser.tile_size * 100), 
			"y_int": int(target_position.y / MapParser.tile_size * 100)
		})
	else:
		var orientation: int = player.animation.orientation



		if aim_entity == null and target_position == Vector2.ZERO and _ofa172135():
			aim_entity = target



		if aim_entity != null:
			orientation = player._od930c0f5(aim_entity)
		elif target_position != Vector2.ZERO:
			var to_target: Vector2 = target_position - player._oa3c5df1c()


			if not to_target.is_zero_approx():
				orientation = Utils._o67e1afee(to_target)

		Network.send(Packets.Combat, Opcodes.Combat.Melee, {
			"orientation_byte": Orientation._o24ec3cef(orientation)
		})







	if not free_attack_held:
		free_attack_held = true
		_od6e2c79d = 0.0






func _o3495211e(aim_position: Vector2) -> Entity:

	if aim_position == Vector2.ZERO or EntityInputRouter.active == null:
		return null

	return EntityInputRouter.active._o7d4a5bde(aim_position, EntityInputRouter.active._o6f782666())




func _o156bc363(info: Dictionary) -> void :

	if static_bubble != null:
		static_bubble.queue_free()


		if info.message.is_empty():
			return


	static_bubble = bubble.instantiate() as Bubble


	static_bubble.position = MapParser._o66ae2dbe(Vector2i(info.x, info.y)) - Vector2i(0, 24)


	static_bubble.text = info.message


	add_child(static_bubble)



func _oc939bcab(grid_position: Vector2i) -> void :
	walk_here = true

	handle_left_click(grid_position)


	await get_tree().process_frame

	walk_here = false



func _of8ec1fcc(event: InputEvent) -> bool:
	if not is_ready or not (event is InputEventScreenTouch or event is InputEventScreenDrag):
		return false

	if not interface._obf1dc0e8() or event.get_index() == interface._o4bb0d4b6():
		return false

	return not interface._oa1cf4922(event.position)





func _oe99c4a46() -> Vector2:
	if _oe3bd2c94 and interface._obf1dc0e8():
		return _o93370dab

	if _ob2bed9b8():
		return aim_reticle._o64c6567d()

	return get_global_mouse_position()


func _ob2bed9b8() -> bool:
	return is_instance_valid(aim_reticle) and aim_reticle.visible



func _o4d003056(delta: float) -> void :
	if not is_instance_valid(aim_reticle):
		return


	var wanted: bool = InputDeviceManager._ode4fd6e0() and not UIManager._o7e35155a()\
	and (Modules._o5e6ea8bc or not Cursor.armed_ability.is_empty() or Input.is_action_pressed("target_mode"))

	if not wanted:


		if aim_reticle.visible:
			aim_reticle._o4f448301()
			aim_reticle._ob500b3fe(delta)

		return


	if Modules._o5e6ea8bc and Input.is_action_pressed("target_mode"):
		build_controller._o0c89bded(InputDeviceManager._o316e6abe() * BuildController._o1545030b * delta / maxf(camera.zoom.x, 0.001))
		return


	if not aim_reticle.visible:
		aim_reticle._o592b0368()
		aim_reticle._o134868f5()
		aim_reticle.show()


	var reach: float = AbilityCatalog._o0f8693a4(Cursor.armed_ability) if not Cursor.armed_ability.is_empty() else 0.0

	aim_reticle._oe5168750(delta, reach, _o6d89f2a6())





func _o6d89f2a6() -> int:
	if Modules._o5e6ea8bc:
		return AimReticle.SnapPolicy.NONE

	if Cursor.armed_ability.is_empty():
		return AimReticle.SnapPolicy.COMBAT

	return AbilityCatalog._o4813fc0a(Cursor.armed_ability)






func _o1c551757() -> bool:
	if not Modules._o5e6ea8bc or not InputDeviceManager._ode4fd6e0():
		return false

	return build_controller.is_placing or build_controller.is_removing_piece



func _o63dd6e3e() -> void :
	if not Modules._o5e6ea8bc or not _ob2bed9b8():
		return

	var grid_position: Vector2i = MapParser._o459270e2(aim_reticle._o64c6567d())

	if Input.is_action_just_pressed("ui_accept"):
		build_controller._of9330617(grid_position)
	elif Input.is_action_just_released("ui_accept"):
		build_controller._o1f832d3c()
	elif build_controller._o8b139fc2:
		build_controller._o3ac92689(grid_position)







func _o1ee4e889() -> bool:
	if Cursor.armed_ability.is_empty() or not InputDeviceManager._ode4fd6e0():
		return false

	if Input.is_action_just_pressed("ui_accept"):
		var tile: float = float(MapParser.tile_size)



		cast_armed_ability(AbilityCatalog._o53a079af(Cursor.armed_ability, 
			player.global_position / tile, _oe99c4a46() / tile))
		return true

	return false







func _o5d6769af() -> bool:
	if not InputDeviceManager._ode4fd6e0() or not _ob2bed9b8():
		return false

	if not Input.is_action_pressed("target_mode") or not player.is_ranged():
		return false

	if not Input.is_action_just_pressed("ui_accept"):
		return false



	send_free_attack(_oe99c4a46())

	return true




func _o10ec8518() -> void :
	if not Input.is_action_just_pressed("attack_hold"):
		return

	if player.movement_mode == Modules.MovementMode.Free:
		handle_attack_input()
	else:
		interface.handle_attack_last_pressed()






func _ob7d078b7() -> bool:
	return Input.is_action_pressed("left_click") or Input.is_action_pressed("attack_hold")










func process_held_attack(delta: float) -> void :
	var attack_interval: float = player.attack_speed / 1000.0

	if attack_interval <= 0.0:
		return

	_od6e2c79d += delta


	_od6e2c79d = minf(_od6e2c79d, attack_interval * 2.0)

	if _od6e2c79d < attack_interval:
		return



	_od6e2c79d -= attack_interval

	send_free_attack(_oe99c4a46())





func cast_armed_ability(cast_target: Vector2) -> void :






	player.movement_controller.send_position_immediately(true)

	Network.send(Packets.Ability, Opcodes.Ability.Use, {
		"key_string" = Cursor.armed_ability, 
		"target_x_double" = cast_target.x, 
		"target_y_double" = cast_target.y
	})

	Cursor._oea6bfba3()
	ability_telegraph.hide_all()








func _o867cb03a(point: Vector2) -> void :
	var tiles: Vector2 = point / float(MapParser.tile_size)


	StateHub.lessons.report(LessonTriggers._oc2e319c5)

	Network.send(Packets.Fishing, Opcodes.Fishing.Cast, {
		"x_int": roundi(tiles.x * FishingConstants._ofedc1270), 
		"y_int": roundi(tiles.y * FishingConstants._ofedc1270)
	})







func _o8e8a1037(raised: bool) -> void :
	Network.send(Packets.Fishing, Opcodes.Fishing.Aim, {
		"raised_boolean": raised
	})



func send_fishing_cancel() -> void :
	Network.send(Packets.Fishing, Opcodes.Fishing.Cancel)





func _oec648306() -> bool:
	match StateHub.fishing.phase:
		FishingState._o0e1135df:
			send_hook()
			return true
		FishingState._o308855c8:
			send_reel_tap()
			return true

	return false




func send_hook() -> void :
	var now: float = Time.get_ticks_msec() / 1000.0


	if now - _o0b928265 < FishingConstants._o220417cf:
		return


	_o0b928265 = now

	Network.send(Packets.Fishing, Opcodes.Fishing.Hook)



func send_reel_tap() -> void :
	var now: float = Time.get_ticks_msec() / 1000.0

	if now - _o0b928265 < FishingConstants._o220417cf:
		return

	_o0b928265 = now

	Network.send(Packets.Fishing, Opcodes.Fishing.Reel)





func _o6cc9e080(instance: String) -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Board, {
		"instance_string": instance
	})


func _o53215610() -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Disembark)



func _obfa38ecd() -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Hold)


func _o400bcd94(take: bool) -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Helm, {
		"take_boolean": take
	})



func _o49633b51(destination: Vector2, bearing: float = 0.0) -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Steer, {
		"x_int": int(round(destination.x * 100.0)), 
		"y_int": int(round(destination.y * 100.0)), 
		"sequence_int": StateHub.vehicle._o0e277177(), 
		"heading_unsigned_byte": wrapi(roundi(bearing / TAU * _o199c8479), 0, int(_o199c8479))
	})






func _oa7afd5fb(tier: String, price: int) -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Purchase, {
		"tier_string": tier, 
		"price_int": price
	})


func _oae756684(tier: String) -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Recover, {
		"tier_string": tier
	})


func _o1c47b148(tier: String) -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Select, {
		"tier_string": tier
	})








func _o54d4b8cc(tier: String, upgrade: int) -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Upgrade, {
		"tier_string": tier, 
		"upgrade_byte": upgrade
	})









func _oeeb8318b(tier: String, livery: Dictionary) -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Livery, {
		"tier_string": tier, 
		"hull_string": str(livery.get("hull", "")), 
		"trim_string": str(livery.get("trim", "")), 
		"sail_string": str(livery.get("sail", "")), 
		"accent_string": str(livery.get("accent", "")), 
		"sailPattern_byte": int(livery.get(BoatLivery._oba96718a, Modules.SailPattern.Plain)), 
		"hullPattern_byte": int(livery.get(BoatLivery._o8fe164c4, Modules.HullPattern.None))
	})



func _o3140e54d() -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Settings)






func _o262525d2(permission: int, level: int) -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Access, {
		"permission_byte": permission, 
		"level_byte": level
	})






func _oc4b84f39(permission: int, add: bool, name_or_id: String) -> void :
	Network.send(Packets.Vehicle, Opcodes.Vehicle.Allow, {
		"permission_byte": permission, 
		"isAdd_bool": add, 
		"name_string": name_or_id
	})







func _oe2d0ed00() -> bool:
	if not focused or player == null or player.dead:
		return true

	return interface._o8521b0e5() or UIManager._o7e35155a()





func is_screen_taken() -> bool:
	return transition._o06894d28() or CameraPathPlayer.is_holding(self)







func _oc7d18f5e(inside: bool) -> void :
	var key: String = "misc:ENTERED_WILD_FISHING_WATERS" if inside else "misc:LEFT_WILD_FISHING_WATERS"

	interface.handle_volatile_banner(tr(key), _ob66407f6, _o88b6e077)





func _o6dd0a82b() -> void :
	if Cursor.armed_ability.is_empty():
		ability_telegraph.hide_all()
		return



	ability_telegraph._o5e753381(player.global_position, AbilityCatalog._o4be20cc2(Cursor.armed_ability))



	var cursor_world: Vector2 = _oe99c4a46()
	var cursor_sub: Vector2 = cursor_world / float(MapParser.tile_size)




	var direction_only: bool = AbilityCatalog._o926c6b47(Cursor.armed_ability)
	var in_range: bool = direction_only or _od9631294(cursor_sub)

	Cursor._o1b6a16d3(in_range)



	var reticle_shape: Dictionary = AbilityCatalog._oce655e83(Cursor.armed_ability)





	if reticle_shape.is_empty():
		ability_telegraph._od921bd44()

		if in_range and Cursor.entities_hovered.is_empty():
			ability_telegraph._o7785f77f(cursor_world)
		else:
			ability_telegraph._od16e0d49()

		return

	ability_telegraph._od16e0d49()

	if in_range:
		update_armed_shape(reticle_shape, cursor_world)
	else:
		ability_telegraph._od921bd44()




func update_armed_shape(reticle_shape: Dictionary, cursor_world: Vector2) -> void :
	var tile: float = float(MapParser.tile_size)
	var facing: float = (cursor_world - player.global_position).angle()




	var color: Color = AbilityColors._o9b0e30f6(AbilityCatalog.get_branch(Cursor.armed_ability))
	color.a = 0.3

	if reticle_shape.shape == "cone":
		ability_telegraph._o3cfdfbc7(player.global_position, facing, 
			AbilityCatalog._obcb0082a(Cursor.armed_ability), reticle_shape.half_angle, color)
	else:



		var length_px: float = player.global_position.distance_to(cursor_world)

		if reticle_shape.get("length_mode", "cursor") == "fixed":
			length_px = AbilityCatalog._obcb0082a(Cursor.armed_ability) * tile

		ability_telegraph.show_line(player.global_position, facing, length_px, reticle_shape.width, color)




func _od9631294(cast_target: Vector2) -> bool:
	var player_tile: Vector2 = player.global_position / float(MapParser.tile_size)

	return AbilityCatalog._o58006fea(Cursor.armed_ability, player_tile, cast_target)



func handle_left_click(grid_position: Vector2i, mouse_position: Vector2 = Vector2.ZERO) -> void :
	interface.hide_all(["debugging", "prompt", "hover_info", "dialogue_choice"])


	if map._o79947f6d(grid_position):
		return



	if fishing_cast.aiming:
		fishing_cast._o670314e9(_oe99c4a46())

		return



	if fishing_cast._o91133e04(_oe99c4a46()):
		fishing_cast._od26c0f57()

		return


	if StateHub.vehicle._oc2444c2a() and _o8d3bebdd._of9330617():
		return



	if not Cursor.armed_ability.is_empty():
		cast_armed_ability(_oe99c4a46() / float(MapParser.tile_size))
		return


	if Modules._o5e6ea8bc and build_controller._of9330617(grid_position):
		return


	if Modules._o5e6ea8bc and build_controller.is_placing:
		return



	if mouse_position != Vector2.ZERO and fishing_cast._oa7c2a713(_oe99c4a46()):
		return





	if player.movement_mode == Modules.MovementMode.Free and (player.is_ranged() or mouse_position != Vector2.ZERO):
		if mouse_position != Vector2.ZERO and _o4bfc6ca2(grid_position):
			return

		send_free_attack(mouse_position)
		return

	var object = map.get_object(grid_position)


	if map.is_colliding(grid_position) and not object:
		return






	if has_combat_target():
		Network.send(Packets.Combat, Opcodes.Combat.Disengage)

	clear_target()



	if Modules.ADMIN and Input.is_key_pressed(KEY_ALT):
		Log.debug("Cell %s | path-solid=%s | %s" % [grid_position, map.is_colliding(grid_position), map._oebb7fd3b(grid_position)], "Game")
		return


	if Modules.ADMIN and (Input.is_action_pressed("ctrl")):
		return Network.send(Packets.Command, Opcodes.Command.CtrlClick, {
			"gridX_short": grid_position.x, 
			"gridY_short": grid_position.y
		})


	if player.movement_mode == Modules.MovementMode.Free:
		return



	var path_target: Vector2i = grid_position

	if object != null:
		var bounds: Rect2i = map._o243b6984(grid_position)

		var nearest: Vector2i = Vector2i(
			clampi(player.grid_position.x, bounds.position.x, bounds.end.x - 1), 
			clampi(player.grid_position.y, bounds.position.y, bounds.end.y - 1)
		)




		path_target = map._o5a184bed(grid_position, player.grid_position)





		if interaction._oa28e2368(nearest) < InteractionHandler._o01f20b22:
			path_target = player.grid_position




	var path: Array[Vector2i] = []
	var subtile_waypoints: Array[Vector2] = []
	var will_move: bool = player.grid_position != path_target

	if will_move:
		path = map._o787554f5(player.grid_position, path_target)




		if object != null:
			for index in path.size():
				if Vector2(path[index]).distance_to(Vector2(path_target)) >= InteractionHandler._o01f20b22:
					continue

				path.resize(index + 1)
				break





		if path.size() <= 1 and player.movement_mode == Modules.MovementMode.Hybrid and not map.is_colliding(path_target):
			subtile_waypoints = map._o916bb307(player.position, MapParser._od3833b97(path_target))

		will_move = path.size() > 1 or subtile_waypoints.size() > 1





	if mouse_position != Vector2.ZERO and (will_move or object != null):
		ClickTelemetry.record_target_click(mouse_position, Vector2(MapParser._o66ae2dbe(grid_position)), MapParser._o9a6d76b2)



	if will_move and refuse_duel_movement():
		will_move = false


	if will_move and player._of3af46f2():
		will_move = false


	if will_move and _ofecceb4c(Vector2(MapParser._o66ae2dbe(grid_position))):
		will_move = false

	if will_move:
		player._o2dfba0f7 = false

		if subtile_waypoints.size() > 1:
			player.movement_controller.move_subtile(subtile_waypoints, Enums.MovementOrigin.Click)
		else:
			player.move(path, mouse_position, Enums.MovementOrigin.Click)

		Cursor._od2ff3339()


	if object != null:
		Network.send(Packets.Interact, Opcodes.Interact.Proximity, {
			"instance_string": "", 
			"x_short": grid_position.x, 
			"y_short": grid_position.y
		})


	if will_move:
		process_cursor_click(grid_position, false, false, mouse_position)


	_o20ccf7aa = Time.get_ticks_msec()


func _o31840623() -> void :
	handle_world_map_update()

	interface.world_map.set_map_position(get_map_position())



func get_map_position() -> Vector2i:
	if interface.housing.is_inside_house and outdoor_position != _o64782100:
		return outdoor_position

	return player.grid_position


func handle_world_map_update(position_update: bool = true) -> void :
	interface.world_map._o4fed0705(player._o010af6be(), get_map_position(), position_update)


	interface.update_button("world_map")


func _oec413fac() -> void :
	interface.update_button("settings")


func _oeb5a9609(status: bool) -> void :
	lights.visible = status

	entities._oeb5a9609(status)



	map.emission.glow.set_enabled(status)
	MapParser._o09fe5b1f(status)


func _o5a50bc51(value: float) -> void :
	map.emission.glow._o4e298964(value)



func _o49eba7a7(status: bool) -> void :
	shadows.set_enabled(status)


func _od03551bd(_status: bool) -> void :
	handle_indoor_overlay()


func _o4696521b(value: int) -> void :
	entities._o482e183d(value)


func _oa4b0720f(status: bool) -> void :
	player.animation._o76b0e78d(status)


func _oe739ee1d(status: bool) -> void :
	var info: EntityInfo = player._o70ed819d()
	if info:
		info.toggle_name( not status)


func _o7c80e86f(status: bool) -> void :
	camera.position_smoothing_enabled = not status



func _o82862adb(mode: int) -> void :

	player.movement_controller.movement_step.disconnect(_o5192a8d7)
	player.movement_controller.movement_started.disconnect(_o9f085d96)
	player.movement_controller.movement_finished.disconnect(_off0efd6b)



	if targeting:
		targeting.deactivate()


	player._o6271739c(mode, map, true)


	player.movement_controller.movement_step.connect(_o5192a8d7)
	player.movement_controller.movement_started.connect(_o9f085d96)
	player.movement_controller.movement_finished.connect(_off0efd6b)


	interface.action_buttons._o7679cb4e()



func handle_movement_mode_selected(mode: int) -> void :
	interface.settings.apply_movement_mode(mode)


func _oa927f248(enabled: bool) -> void :
	if enabled:
		Cursor.apply_texture()
	else:
		Cursor.update(Cursor._ode739e02)



func handle_hover_cursor_toggled(enabled: bool) -> void :
	if not enabled:
		hover_cursor.visible = false


func _o48f24e72(color: Color) -> void :
	click_marker._ofa254454(color)
	hover_cursor._oca6ed6db(color)







func _o1a881dda(state: bool) -> void :
	is_indoor = state

	handle_indoor_overlay()


func handle_indoor_overlay() -> void :
	if is_indoor:

		clouds.hide()


		if not has_overlay:
			overlay.hide()
	else:


		if has_overlay:
			overlay.visible = true
		else:
			overlay.visible = Modules.GameSettings.day_night


		if Modules.GameSettings.clouds and not is_indoor:
			clouds.show()


func _o67bce6a1(progress: float) -> void :


	diurnal_progress = progress


	var cycle: Modules.DiurnalCycles = Utils._o7a69e673(progress)


	if cycle == diurnal_cycle:
		return

	_od4abb02e = diurnal_cycle
	diurnal_cycle = cycle


	audio._off3dd26f(cycle)


	if has_overlay or is_indoor:
		return


	if Modules.GameSettings.day_night:
		handle_diurnal_overlay()


func handle_diurnal_overlay() -> void :

	if not diurnal_cycle in Modules._o1fcdefa2:
		return Log.error("Invalid diurnal cycle: " + str(diurnal_cycle), "Game")


	overlay.visible = Modules.GameSettings.day_night


	kill_overlay_tweens()


	if not _od4abb02e in Modules._o1fcdefa2:
		overlay.color = Modules._o1fcdefa2[diurnal_cycle]
		return



	diurnal_tween = create_tween()
	diurnal_tween.tween_property(overlay, "color", Modules._o1fcdefa2[diurnal_cycle], 15)
	diurnal_tween.tween_callback(_o47f49d2e)


func _o47f49d2e() -> void :
	diurnal_tween.kill()


	if diurnal_cycle == Modules.DiurnalCycles.Day:
		overlay.hide()


func _oedda212f(out: bool = false, status: bool = false) -> void :
	if out:
		zooming_in = status
	else:
		zooming_out = status



func handle_zoom_in() -> void :
	if camera.zoom.x + 0.02 >= _o6b5ee132:
		set_camera_zoom(Vector2(_o6b5ee132, _o6b5ee132))
	else:
		set_camera_zoom(camera.zoom + Vector2(0.02, 0.02))



func handle_zoom_out() -> void :
	if camera.zoom.x - 0.02 <= _o690a58e1():
		set_camera_zoom(Vector2(_o690a58e1(), _o690a58e1()))
	else:
		set_camera_zoom(camera.zoom - Vector2(0.02, 0.02))


func _oe6be7c1e() -> void :
	interface.profile.equipment_page.update(player._o6787fa8e(), player._oa562541a())


func _o30236d98(offset: Vector2) -> void :
	camera_base_offset = offset
	camera.offset = camera_base_offset + build_pan




func _o964ebcf1(offset: Vector2) -> void :
	var area: Rect2 = Rect2(Vector2(BuildController._ob37571df.position * MapParser.tile_size), Vector2(BuildController._ob37571df.size * MapParser.tile_size))
	var target: Vector2 = (player.global_position + offset).clamp(area.position, area.end)

	build_pan = target - player.global_position
	camera.offset = camera_base_offset + build_pan


func _o690a58e1() -> float:
	return _o0ade182d if Modules._o5e6ea8bc else _o3952ee98


func _o8ead8f22() -> void :
	if Modules._o5e6ea8bc:
		return

	if build_pan != Vector2.ZERO:
		build_pan = Vector2.ZERO
		camera.offset = camera_base_offset

	if camera.zoom.x < _o3952ee98:
		set_camera_zoom(Vector2(_o3952ee98, _o3952ee98))



func _of7cb4cad(world_position: Vector2) -> void :
	handle_left_click(MapParser._o459270e2(world_position), world_position)










func _o75afa74b(info: Dictionary) -> void :
	if _o4610398e():
		overlay_queue.append(info)
		return

	apply_overlay(info)






func _o4610398e() -> bool:
	return transition._offc6b028() and not teleport_reveal_pending



func _oac432fab() -> void :
	for info in overlay_queue:
		apply_overlay(info)

	overlay_queue.clear()


func apply_overlay(info: Dictionary) -> void :
	match info.type:
		Opcodes.Overlay.Set:

			if info.darkness == 0.0 and info.filter.is_empty() and str(info.get("shader", "")).is_empty():
				return


			var brightness: Color = Color(0.7, 0.7, 0.7, 1)

			brightness -= Color(info.darkness / 2, info.darkness / 2, info.darkness / 2, 0)

			if not info.filter.is_empty():
				var offset_colour: Color = Utils._o6ba3064c(info.filter)

				offset_colour.a = 0

				brightness += offset_colour

			_od545c5a4(brightness)



			_o64126a06.apply(info.get("shader", ""), info.filter, info.get("sub_type", ""), _o40cfc67a)

		Opcodes.Overlay.Clear:



			hide_overlay()

			_o64126a06.clear(_o40cfc67a)

		Opcodes.Overlay.Lamp:
			lights._of9afbf81(str(info.id), MapParser._o66ae2dbe(Vector2i(info.x, info.y)), Utils._o6ba3064c(info.colour), info.distance, info.flicker_speed, info.get("cone", false), info.get("height", 0))

		Opcodes.Overlay.Remove:
			lights._oaccc6456(info.ids)



func _od545c5a4(colour: Color) -> void :

	has_overlay = true


	if Modules.GameSettings.clouds:
		clouds.hide()


	_o6b424da5(colour)



func hide_overlay() -> void :
	map.material = null


	has_overlay = false


	if Modules.GameSettings.clouds and not is_indoor:
		clouds.show()


	var overlay_target: Color = Color(1, 1, 1, 1)

	if Modules.GameSettings.day_night and not is_indoor and diurnal_cycle in Modules._o1fcdefa2:
		overlay_target = Modules._o1fcdefa2[diurnal_cycle]

	_o6b424da5(overlay_target, _obcf57e28)





func _o6b424da5(overlay_target: Color, on_finished: Callable = Callable()) -> void :
	kill_overlay_tweens()


	if not overlay.visible:
		overlay.color = Color(1, 1, 1, 1)
		overlay.visible = true

	overlay_tween = create_tween()
	overlay_tween.tween_property(overlay, "color", overlay_target, _o40cfc67a)

	if on_finished.is_valid():
		overlay_tween.tween_callback(on_finished)



func _obcf57e28() -> void :
	if is_indoor or not Modules.GameSettings.day_night or diurnal_cycle == Modules.DiurnalCycles.Day:
		overlay.hide()



func kill_overlay_tweens() -> void :
	if diurnal_tween != null and diurnal_tween.is_valid():
		diurnal_tween.kill()

	if overlay_tween != null and overlay_tween.is_valid():
		overlay_tween.kill()



func handle_connection_failed(is_clean: bool) -> void :

	if is_clean:
		return close(Network.unhandled_reason)


	is_ready = false


	player.movement_controller.stop(false)



	interface._oa83e2b69.show()


	if not Network._o9b638ad9():
		close("reconnect-failed")






func _o94710937() -> void :
	map._o21be6f53()

	_obc41e946 = Time.get_ticks_msec() + _oc2e77d1b

	teleport_camera_timer.start(_o2937d8dd)



func _o88d7c06b() -> void :
	teleport_camera_timer.stop()


	var drawn: bool = _o22655c89() if teleport_reveal_pending else map.is_area_ready(player.grid_position)





	if not drawn and Time.get_ticks_msec() < _obc41e946:
		teleport_camera_timer.start(_obd46e8e5)
		return


	if not drawn:
		Log.warning("The ground in view was not drawn within %d ms of landing, revealing anyway." % _oc2e77d1b, "Game")


	player.queue_teleport = false
	camera.position_smoothing_enabled = not Modules.GameSettings.disable_camera_smoothing


	if transition._o06894d28():
		transition.toggle()


	if teleport_reveal_pending:
		lift_black()





func _o22655c89() -> bool:
	var size: Vector2 = camera.get_viewport_rect().size / camera.zoom
	var drawn: bool = map._o2d27632e(Rect2(camera.global_position - size / 2.0, size))

	var playing: CameraPathPlayer = CameraPathPlayer._o46a4116b(self)


	if drawn and playing != null:
		drawn = map._o2d27632e(playing._od7317ae9())

	return drawn





func _o264cef1c() -> bool:
	return interface != null and interface.quests != null and interface.quests._of20ccf65()



func lift_black() -> void :
	teleport_reveal_pending = false


	player._odba6b1b3()


	if not camera_path._o8280e77b():
		transition.start(false, true)




func handle_transition_finished() -> void :

	region_gated_transition = false


	map._o040e114b()


	entities._o3a4bd31c()


	handle_indoor_overlay()


	interface.hover_info.clear()


	if _oa0b3a2c5 != Vector2i.ZERO:
		camera.position_smoothing_enabled = false


		player.movement_controller.stop(false)


		player.set_grid_position(_oa0b3a2c5)
		player._o9205be2e(_oa0b3a2c5)


		teleport_reveal_pending = _o264cef1c()

		_o94710937()


		_oa0b3a2c5 = Vector2i.ZERO
	else:

		player.queue_teleport = false


	_oac432fab()


	if not teleport_reveal_pending:
		lift_black()


	interface.world_map.set_map_position(player.grid_position)


	Cursor.update()



func _ocf1153d0() -> void :
	if map._oedea1f9f.size() > 1:
		interface._obedba92e.show()


func _of27b867c() -> void :
	interface._obedba92e.hide()









	if _o22655c89():
		transition._o4009ba10()


	if region_gated_transition and transition._o06894d28():
		region_gated_transition = false
		transition.toggle()



func _o7efd7418() -> void :

	if Modules._o84ccface or Modules.ADMIN:

		if Input.is_action_just_pressed("logout"):
			Network.close()

		if Input.is_action_just_pressed("debug"):
			interface.debugging.toggle()
			return





		var debug_telegraph_combo: bool = Input.is_key_pressed(KEY_SHIFT) and Input.is_key_pressed(KEY_B)

		if debug_telegraph_combo and not _o44d1cac0:
			spawn_debug_telegraph()

		_o44d1cac0 = debug_telegraph_combo


	process_zoom_buttons()


	if interface._o9ca3c693() and not Modules._o8fc0f70e:
		return


	if Input.is_key_pressed(KEY_0):
		set_camera_zoom(Vector2(2, 2))


	if Input.is_action_pressed("zoom_in") or Input.is_action_just_released("zoom_in"):
		handle_zoom_in()


	if Input.is_action_pressed("zoom_out") or Input.is_action_just_released("zoom_out"):
		handle_zoom_out()



func process_zoom_buttons() -> void :

	if zooming_in:
		handle_zoom_in()


	if zooming_out:
		handle_zoom_out()





func spawn_debug_telegraph() -> void :
	var world_position: Vector2 = get_global_mouse_position()
	var duration: float = 1.2
	var params: Dictionary = {}


	match _od2e3af58:
		BossTelegraph.Shape.Circle:
			params = {"radius": 3.0}
		BossTelegraph.Shape.Ring:
			params = {"inner_radius": 1.5, "outer_radius": 3.0}
		BossTelegraph.Shape.Line:

			params = {"length": 6.0, "width": 1.0, "rotation": (world_position - player.global_position).angle()}
		BossTelegraph.Shape.Cone:
			params = {"radius": 4.0, "half_angle": 0.6, "rotation": (world_position - player.global_position).angle()}

	_oa536d1bc.play(_od2e3af58, world_position, params, duration)


	_od2e3af58 = _o1d7feb8e(_od2e3af58)



func _o1d7feb8e(shape: BossTelegraph.Shape) -> BossTelegraph.Shape:
	match shape:
		BossTelegraph.Shape.Circle:
			return BossTelegraph.Shape.Ring
		BossTelegraph.Shape.Ring:
			return BossTelegraph.Shape.Line
		BossTelegraph.Shape.Line:
			return BossTelegraph.Shape.Cone

	return BossTelegraph.Shape.Circle


func process_cursor(grid_position: Vector2i, mouse_position: Vector2) -> void :


	if player.movement_mode == Modules.MovementMode.Free or is_screen_taken():
		hover_cursor.visible = false
		return




	if Cursor.entity_instance != "" or build_controller.is_placing or build_controller.is_removing_piece:
		hover_cursor.visible = false
		return

	var object = map.get_object(grid_position)
	var mouse_cursor = "hand" if not object else ("talk" if not "cursor" in object else object.cursor)

	Cursor.update(mouse_cursor)




	if Modules.GameSettings.hover_cursor:
		hover_cursor._obf609102(map.is_colliding(grid_position) or not map.has_tile(grid_position))
		hover_cursor.move_to(mouse_position)
		hover_cursor.visible = true
	else:
		hover_cursor.visible = false




func process_cursor_click(grid_position: Vector2i, bypass: bool = false, is_target: bool = false, world_position: Vector2 = Vector2.ZERO, follow_entity: Entity = null) -> void :

	if player.movement_mode == Modules.MovementMode.Free:
		return



	interface.hide_all(["debugging", "prompt", "hover_info"])


	if grid_position == _oc172f174 and not is_target:
		return


	if not player.movement_controller.is_moving():
		player.set_orientation(Utils.get_orientation(player.grid_position, grid_position))


	if map.is_colliding(grid_position) and not bypass:
		return




	var marker_position: Vector2 = world_position if world_position != Vector2.ZERO else Vector2(MapParser._o66ae2dbe(grid_position))
	var follow: Node2D = follow_entity if (follow_entity and follow_entity._o20b391c1()) else null


	var intent: ClickMarker.Intent = ClickMarker.Intent.WALK
	if is_target:
		intent = ClickMarker.Intent.NPC if (follow_entity and follow_entity.is_npc()) else ClickMarker.Intent.TARGET

	click_marker._obd28a209(marker_position, intent, follow)

	_o7b511b26 = Vector2i.ZERO


	_oc172f174 = grid_position






func _ofecceb4c(toward: Vector2) -> bool:
	if not player.movement_controller._o2f6fb371():
		return false

	player.set_orientation(Utils._o67e1afee(toward - player.position, player.animation.orientation, player.animation._o9dc30467))
	player.movement_controller.send_position_immediately(true)

	StageHold._o41c36ecf()

	return true









func refuse_duel_movement() -> bool:
	if not Modules._o55012eb6:
		return false

	var now: int = Time.get_ticks_msec()


	if now - last_duel_movement_notice >= _oc4f0883f:
		last_duel_movement_notice = now

		interface.handle_volatile_banner(tr("DUEL_MOVEMENT_LOCKED"), _odfaad0be, _o373c6ebf)

	return true





func clear_continuous_input() -> void :
	if not player:
		return

	if not player.movement_controller:
		return

	player.movement_controller.set_movement_vector(Vector2.ZERO)





func handle_fishing_input() -> void :


	if player.dead or player._od03f9126() or interface._ob6d9c446():
		return



	if StateHub.fishing._of1e79e38() and _oec648306():
		return



	if StateHub.fishing.phase == FishingState._oa942541d:
		send_fishing_cancel()

		return

	fishing_cast._o02331350()






func _o5bb28b50(point: Vector2) -> bool:

	if fishing_cast.aiming:
		fishing_cast._o670314e9(point)

		return true


	if not fishing_cast._o91133e04(point):
		return false

	_oec648306()

	return true




func _unhandled_picking_input(event: InputEvent) -> void :

	if not is_ready:
		return


	var is_mouse_motion: bool = event is InputEventMouseMotion
	var is_left_click: bool = event.is_action_pressed("left_click")
	var is_left_release: bool = event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed
	var is_right_click: bool = event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.pressed


	if not is_mouse_motion and not is_left_click and not is_left_release and not is_right_click:
		return


	if (player.dead or player._od03f9126()) and not is_right_click:
		return





	if is_left_click and event is InputEventMouse and interface._oa1cf4922(event.position):
		return


	if is_right_click and not Cursor.armed_ability.is_empty():
		Cursor._oea6bfba3()
		return




	var offset = get_viewport().get_mouse_position() - event.global_position


	var mouse_position = get_global_mouse_position() - (offset * (1 / camera.zoom.x))
	var grid_position = MapParser._o459270e2(mouse_position)


	if interface.is_open("debugging"):
		interface.debugging._o1710c725(grid_position, map.width)


	if is_left_release and Modules._o5e6ea8bc:
		build_controller._o1f832d3c()
		return


	if is_right_click and Modules._o5e6ea8bc:
		if build_controller._o50c62ff6(grid_position):
			return


	if is_left_click and not is_screen_taken():
		handle_left_click(grid_position, mouse_position)


	if is_mouse_motion and Modules._o5e6ea8bc and build_controller._o8b139fc2:
		build_controller._o3ac92689(grid_position)
		return


	if is_mouse_motion:
		process_cursor(grid_position, mouse_position)


func _unhandled_input(event: InputEvent) -> void :

	# Stock Godot 4.6 has no `_unhandled_picking_input` virtual; that is an
	# addition of the patched "Omnia" engine.  Route the mouse picking events
	# that the viewport would have delivered to that virtual.
	if event is InputEventMouse or event is InputEventMouseMotion:
		_unhandled_picking_input(event)

	if Modules._o5e6ea8bc and build_controller._ocd3b2f17(event):
		return





	if not _of8ec1fcc(event):
		return


	_o93370dab = get_canvas_transform().affine_inverse() * event.position
	_oe3bd2c94 = true


	if not event is InputEventScreenTouch or not event.is_pressed() or (event as InputEventScreenTouch).long_press:
		return

	get_viewport().set_input_as_handled()

	if player.dead or player._od03f9126() or is_screen_taken() or interface._o8521b0e5():
		return


	if _o5bb28b50(_o93370dab):
		return


	if not Cursor.armed_ability.is_empty():
		cast_armed_ability(_o93370dab / float(MapParser.tile_size))

		return



	if not Modules._o5e6ea8bc and fishing_cast._oa7c2a713(_o93370dab):
		return


	if player.movement_mode == Modules.MovementMode.Free:
		if _o4bfc6ca2(MapParser._o459270e2(_o93370dab)):
			return

		send_free_attack(_o93370dab)



func _notification(what: int) -> void :
	match what:
		NOTIFICATION_APPLICATION_FOCUS_OUT:
			focused = false
		NOTIFICATION_APPLICATION_FOCUS_IN:
			focused = true
		NOTIFICATION_APPLICATION_PAUSED, NOTIFICATION_APPLICATION_RESUMED:

			if Network._o202f864b():
				Network.send(Packets.Network, Opcodes.Network.Pause, {"state_boolean" = what == NOTIFICATION_APPLICATION_PAUSED, "timestamp_long" = Time.get_ticks_msec() - Modules._oa0f5cfbb})
		NOTIFICATION_WM_CLOSE_REQUEST:
			Storage.save(Modules.GameSettings, true)


			map._o040e114b()

			get_tree().quit()


func _exit_tree() -> void :
	get_tree().set_auto_accept_quit(true)



func _physics_process(delta: float) -> void :

	if Network.connecting and not Network._o202f864b():
		handle_connection_failed(false)


	if not is_ready:
		return


	if not focused:
		clear_continuous_input()
		return


	if player.dead:
		clear_continuous_input()
		return



	interaction._obf57527b()


	if build_controller._o510208df():
		clear_continuous_input()
		return


	if CameraPathPlayer.is_holding(self):

		hover_cursor.visible = false

		clear_continuous_input()
		return


	if interface._o9ae183e4():
		clear_continuous_input()
		return


	if UIManager._o7e35155a():
		clear_continuous_input()
		return


	if interface._o8521b0e5() or is_screen_taken():



		if not is_screen_taken() and interface.is_open("chatbox") and interface._obf1dc0e8():
			player.movement_controller.set_movement_vector(interface._o3160c16a())
		else:
			clear_continuous_input()


		if not is_screen_taken() and not interface._ob6d9c446():
			process_zoom_buttons()

		return

	_o7efd7418()


	if player._od03f9126():
		clear_continuous_input()
		return


	if _o1ee4e889():
		return


	if _o5d6769af():
		return


	if not Modules._o5e6ea8bc:

		if Input.is_action_just_pressed("attack"):
			handle_attack_input()

		_o10ec8518()

	_o63dd6e3e()




	if free_attack_held:



		if not _ob7d078b7() or player.movement_mode != Modules.MovementMode.Free\
		or interface._obf1dc0e8():
			free_attack_held = false
		else:
			process_held_attack(delta)






	if InputDeviceManager._ode4fd6e0():
		if targeting.is_active():
			targeting.set_active(false)
	elif Input.is_action_just_pressed("target_mode"):
		targeting.toggle()



	if Input.is_action_just_pressed("recenter_camera") and not Modules._o5e6ea8bc:
		clear_target()
		player.clear_tab_selection()



	targeting.process(delta)


	var raw_direction: Vector2 = Vector2.ZERO

	if targeting.is_active():


		raw_direction = Utils._o4b4ff343()
	else:





		raw_direction = interface._o3160c16a()

		if raw_direction == Vector2.ZERO and not interface._obf1dc0e8():
			raw_direction = player._oadbe42d0()


	if interface.hotbar_chords.is_holding():
		raw_direction = Vector2.ZERO


	if raw_direction != Vector2.ZERO:
		refuse_duel_movement()

	player.movement_controller.set_movement_vector(raw_direction)






	if raw_direction != Vector2.ZERO:
		player._o2dfba0f7 = true


		player._o57c9702f()




		if has_combat_target():
			clear_target()


		if _oc172f174 != Vector2i.ZERO:
			click_marker.dismiss()
			_oc172f174 = Vector2i.ZERO





	_o1befdf25()




	if Input.is_action_just_pressed("cycle_target") and not _o1c551757():
		if interface.option_menu.visible:
			interface.option_menu._o34bd7185()
		else:
			player._o488926e1()

	if Input.is_action_just_pressed("cycle_target_previous"):
		if interface.option_menu.visible:
			interface.option_menu._o34bd7185(-1)
		else:
			player._o488926e1(-1)


	if Input.is_action_just_pressed("ui_accept") and interface.option_menu.visible:
		interface.option_menu._o4b37ff5f()




	if Input.is_action_just_pressed("interact") and not _o1c551757():
		interaction._oae9851ec()



	if Input.is_action_just_pressed("fishing") and not _o1c551757() and not Modules._o5e6ea8bc:
		handle_fishing_input()


func _process(delta: float) -> void :


	audio._o4708123f(player.position)







	_o4d003056(delta)



	var at_helm: bool = StateHub.vehicle._o77d30a25(Modules.INSTANCE) and not StateHub.vehicle._ob05aa1ec

	interface.action_buttons._o6c1f298a(at_helm, _o8d3bebdd._o5f12c041)






	var line_out: bool = StateHub.fishing._of1e79e38()

	var line_engaged: bool = fishing_cast.aiming or line_out

	interface.action_buttons._o87d1b70b(fishing_cast._o30bb643a() or line_engaged, line_engaged)






	var keyed: bool = Input.is_action_pressed("fishing") and not _oe2d0ed00()
	var reeling: bool = keyed or interface.action_buttons._oe9b84cb3()


	fishing_cast._o72a0b4ef = reeling

	if StateHub.fishing.phase == FishingState._o308855c8 and reeling:
		send_reel_tap()


	_o6dd0a82b()






	if Network.unhandled_queue.size() > 0:
		var drain_start: int = Time.get_ticks_usec()



		while Network.unhandled_queue.size() > 0 and not handler.welcoming:
			handler.handle_data(Network.unhandled_queue.pop_front())

			if Time.get_ticks_usec() - drain_start <= 3000:
				continue



			if Network.unhandled_queue.is_empty() or not (Network.unhandled_queue[0] as IncomingPacket).live:
				break



	if target != null and target.dead:
		handle_target_died()

	if interface.is_open("debugging"):

		interface.debugging._o51d2c43d(player.grid_position, player.position, map.width)


		interface.debugging._o25841773(player.movement_controller.movement_speed, player.attack_speed, player.attack_range)


		if Cursor.entity_instance != "":
			var entity = entities.find(Cursor.entity_instance)

			if entity:
				interface.debugging._o01b26d8f(entity.grid_position, entity.instance)
		else:
			interface.debugging._o072162ae()
