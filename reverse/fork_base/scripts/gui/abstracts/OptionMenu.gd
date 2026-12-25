class_name OptionMenu

extends Menu












@onready var frame: NinePatchRect = $"Frame"


@onready var scroll: ScrollContainer = $"Frame/Scroll"


@onready var action_list: VBoxContainer = $"Frame/Scroll/List"






var _o71c4897a: PackedScene = preload("res://resources/entity_list_element.tscn")


var social: Social


var housing: Housing


var _o0995273c: Array = []


var selected_index: int = 0


var _o447d5bce: Array = []


var _o1f70e056: int = 0


var added_walk_here: bool = false


var _o11a04eb1: int = 0



var return_focus: Control







const _od204563c: Vector2 = Vector2(6.0, 4.0)


const _o91facdf3: float = 96.0


const _occef6fd4: float = 256.0


const _oe48160d9: float = 4.0


const _o61a0b229: int = 500


const _o0c0eb34f: Color = Color(1.0, 1.0, 0.6, 1.0)


const EXAMINE_COLOUR: String = "FFFFFF"






func display(entities: Array, p_level: int, skip_walk_here: bool = false) -> void :
	if Time.get_ticks_msec() - _o11a04eb1 < _o61a0b229:
		return

	_o11a04eb1 = Time.get_ticks_msec()
	_o447d5bce = []
	_o0995273c = []
	return_focus = null





	position = _o2b6532e0()

	clear_actions()



	await get_tree().process_frame

	if skip_walk_here:
		added_walk_here = true

	_o1f70e056 = p_level

	for entity in entities:

		if not is_instance_valid(entity) or entity.is_queued_for_deletion():
			continue

		if _o447d5bce.has(entity.instance):
			continue

		_o0995273c.push_back(entity)


	if _o0995273c.is_empty():
		hide_at_once()
		return




	while not _o0995273c.is_empty():
		var entity: Entity = _o0995273c.pop_front()

		_o48b63af3(entity)


	if _o352e0633() == 0:
		hide_at_once()
		return

	_o2f2ae6c4()

	selected_index = 0
	show()

	_o59e48aea(0, true)










func _o84e36388(subject: String, actions: Array[String], grid_position: Vector2i) -> void :
	if actions.is_empty():
		return

	if Time.get_ticks_msec() - _o11a04eb1 < _o61a0b229:
		return

	_o11a04eb1 = Time.get_ticks_msec()
	_o447d5bce = []
	_o0995273c = []
	return_focus = null



	position = _o2b6532e0()

	clear_actions()



	await get_tree().process_frame

	_o73a45996(grid_position)

	for action in actions:
		add_local_action(action, subject)

	_o2f2ae6c4()

	selected_index = 0
	show()

	_o59e48aea(0, true)















func _o7f7d39a2(subject: String, entries: Array, at: Vector2 = Vector2(-1, -1), raised_from: Control = null) -> void :
	if entries.is_empty():
		return

	if Time.get_ticks_msec() - _o11a04eb1 < _o61a0b229:
		return

	_o11a04eb1 = Time.get_ticks_msec()
	_o447d5bce = []
	_o0995273c = []
	return_focus = raised_from



	position = at if at.x >= 0.0 and at.y >= 0.0 else _o2b6532e0()

	clear_actions()



	await get_tree().process_frame


	added_walk_here = true

	for entry in entries:
		add_option(entry, subject)

	_o2f2ae6c4()

	selected_index = 0
	show()

	_o59e48aea(0, true)


	_o97ea869a(0)



func add_option(entry: Dictionary, subject: String) -> void :
	var element: EntityListElement = _o71c4897a.instantiate() as EntityListElement

	action_list.add_child(element)
	element._o60f5ece9("", subject)

	element.option_label.text = tr(str(entry.get("label", "")))

	_o55823e06(element)

	var callback: Callable = entry.get("callback", Callable())

	if callback.is_valid():
		element.pressed.connect(callback)

	element.pressed.connect(close)


func _o73a45996(grid_position: Vector2i) -> void :
	var element: EntityListElement = _oa58af7e5(Modules._oa5ebe96e.WalkHere, "")

	element.pressed.connect(_oc939bcab.bind(grid_position))

	added_walk_here = true


func add_local_action(action: String, subject: String) -> void :
	var element: EntityListElement = _oa58af7e5(action, subject)

	element.pressed.connect(_o60f37b5a.bind(action))
	element.pressed.connect(close)


func _oa58af7e5(action: String, subject: String) -> EntityListElement:
	var element: EntityListElement = _o71c4897a.instantiate() as EntityListElement

	action_list.add_child(element)
	element._o60f5ece9(action, subject)

	_o55823e06(element)

	return element


func _o2f2ae6c4() -> void :
	var scaling: float = Utils._odd8e7250()
	var content: Vector2 = action_list.get_combined_minimum_size()
	var inset: Vector2 = _o0e663098()


	var limit: Vector2 = get_viewport_rect().size / scaling - Vector2.ONE * _oe48160d9 * 2.0

	var wanted: Vector2 = content + inset
	var height: float = minf(wanted.y, minf(_occef6fd4, limit.y))
	var width: float = wanted.x


	if wanted.y > height:
		width += scroll.get_v_scroll_bar().get_combined_minimum_size().x

	width = minf(maxf(width, _o91facdf3), limit.x)

	frame.custom_minimum_size = Vector2(width, height)
	frame.size = frame.custom_minimum_size

	_o2857aae7()



func _o0e663098() -> Vector2:
	return Vector2(scroll.offset_left - scroll.offset_right, scroll.offset_top - scroll.offset_bottom)


func _o2857aae7() -> void :
	var scaling: float = Utils._odd8e7250()



	var screen: Vector2 = get_viewport_rect().size / scaling
	var local: Vector2 = position / scaling



	local.x = minf(local.x, screen.x - frame.size.x - _oe48160d9)
	local.y = minf(local.y, screen.y - frame.size.y - _oe48160d9)

	local.x = maxf(local.x, _oe48160d9)
	local.y = maxf(local.y, _oe48160d9)

	position = local * scaling


func _o48b63af3(entity: Entity) -> void :
	if not added_walk_here:
		add_action(entity, Modules._oa5ebe96e.WalkHere)
		added_walk_here = true

	var entity_actions: Array[String] = _o4addb0ac(entity)

	set_actions(entity, entity_actions)


func set_actions(entity: Entity, actions: Array[String]) -> void :
	for action in actions:
		add_action(entity, action)


func add_action(entity: Entity, action: String) -> void :
	var element: EntityListElement = _o71c4897a.instantiate() as EntityListElement

	action_list.add_child(element)
	element.update(entity, action, _o1f70e056)
	_o447d5bce.append(entity.instance)

	_o55823e06(element)


	if action != Modules._oa5ebe96e.WalkHere:
		if action == Modules._oa5ebe96e.Examine:
			action_list.move_child(element, action_list.get_child_count() - 1)
		else:
			action_list.move_child(element, 0)

	if action == Modules._oa5ebe96e.WalkHere:
		element.pressed.connect(_oc939bcab.bind(entity.grid_position))
	else:
		element.pressed.connect(handle_button_pressed.bind(entity.instance, action))







func _o55823e06(element: EntityListElement) -> void :
	var container: Control = element.option_label.get_parent()
	var authored_height: float = element.custom_minimum_size.y


	container.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	container.offset_left = _od204563c.x
	container.offset_top = _od204563c.y
	container.offset_right = - _od204563c.x
	container.offset_bottom = - _od204563c.y

	var content: Vector2 = _od2af6581(element, container)

	element.custom_minimum_size = Vector2(
		content.x + _od204563c.x * 2.0, 
		maxf(authored_height, content.y + _od204563c.y * 2.0)
	)





func _od2af6581(element: EntityListElement, container: Control) -> Vector2:
	var option: Vector2 = element.option_label.get_combined_minimum_size()
	var entity_name: Vector2 = _o8664ba89(element.entity_name)


	var separation: float = 0.0

	if entity_name.x > 0.0:
		separation = container.get_theme_constant("separation", "HBoxContainer")

	return Vector2(option.x + separation + entity_name.x, maxf(option.y, entity_name.y))


func _o8664ba89(label: RichTextLabel) -> Vector2:
	var text: String = label.get_parsed_text()
	var font: Font = label.get_theme_font("normal_font")

	if text.is_empty() or font == null:
		return Vector2.ZERO

	return font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, label.get_theme_font_size("normal_font_size"))


func _o352e0633() -> int:
	var count: int = 0

	for row in action_list.get_children():

		if not row.is_queued_for_deletion():
			count += 1

	return count



func hide_at_once() -> void :

	if fade_tween:
		fade_tween.kill()

	fading_out = false
	modulate.a = 1.0

	hide()


func clear_actions() -> void :
	added_walk_here = false

	for action in action_list.get_children():
		action.queue_free()


func _o4addb0ac(entity: Entity) -> Array[String]:
	match entity.type:
		Modules.EntityType.Player:
			var actions: Array[String] = []

			if not social._o49a2be7f(entity.display_name) and not social._o332e831c(entity.display_name):
				actions.append(Modules._oa5ebe96e.AddBlock)
				actions.append(Modules._oa5ebe96e.AddFriend)

			actions.append(Modules._oa5ebe96e.Inspect)
			actions.append(Modules._oa5ebe96e.Trade)

			if Modules._oa94db18d == Modules.Minigame.DuelArena:
				actions.append(Modules._oa5ebe96e.Duel)

			actions.append(Modules._oa5ebe96e.Follow)


			if StateHub.social._o70318c93(entity.display_name):
				actions.append(Modules._oa5ebe96e.RemoveSweetheart)
			else:
				actions.append(Modules._oa5ebe96e.SetSweetheart)



			if StateHub.party.is_leader() or not StateHub.party.in_party:
				actions.append(Modules._oa5ebe96e.Invite)

			if Modules.PVP:
				actions.append(Modules._oa5ebe96e.Attack)

			return actions

		Modules.EntityType.Mob:
			return [Modules._oa5ebe96e.Attack, Modules._oa5ebe96e.Examine]

		Modules.EntityType.Item:
			return [Modules._oa5ebe96e.PickUp, Modules._oa5ebe96e.Examine]

		Modules.EntityType.Boat:
			return _oc8fbb405(entity)

		Modules.EntityType.Pet:
			return _oe2fa70e8(entity as Pet)

		Modules.EntityType.Decoration:

			if StateHub.guild._o158960e0(entity.grid_position) != 0:
				if not StateHub.guild._o2ce34c8e(entity.grid_position):
					return [Modules._oa5ebe96e.Interact, Modules._oa5ebe96e.Examine]

				return [Modules._oa5ebe96e.Interact, Modules._oa5ebe96e.Relocate, Modules._oa5ebe96e.Examine]

			var rows: Array[String] = []
			var guild_placement: bool = StateHub.guild._oba8d3938(entity.grid_position) != 0
			var house_owned: bool = not guild_placement and housing != null and entity is Decoration and housing._of6460134(entity as Decoration)




			if Modules._o5e6ea8bc and house_owned:
				rows.append(Modules._oa5ebe96e.Relocate)


			if house_owned or (guild_placement and StateHub.guild._oddb622ac(Modules.GuildPermission.RemoveDecoration)):
				rows.append(Modules._oa5ebe96e.Remove)



			if entity is Decoration and (entity as Decoration)._oeb3277f4():
				rows.append(Modules._oa5ebe96e.Interact)



			if entity is Decoration and _o75216643(entity as Decoration):
				if not _ob37c4f0d():
					rows.erase(Modules._oa5ebe96e.Interact)

				rows.append(Modules._oa5ebe96e.Travel)

			rows.append(Modules._oa5ebe96e.Examine)

			return rows

		_:
			return [Modules._oa5ebe96e.Interact, Modules._oa5ebe96e.Examine]




func _o75216643(decoration: Decoration) -> bool:
	return decoration._o27655055() and not decoration.portal_destination.is_empty()


func _ob37c4f0d() -> bool:
	return housing != null and housing.is_inside_house and housing.is_owner










func _oc8fbb405(entity: Entity) -> Array[String]:
	var vehicle: VehicleState = StateHub.vehicle



	var owned: bool = vehicle.deployed == entity.instance

	if vehicle.boarded != entity.instance:
		var ashore: Array[String] = [Modules._oa5ebe96e.Interact]

		if owned:
			ashore.append(Modules._oa5ebe96e.Permissions)

		ashore.append(Modules._oa5ebe96e.Examine)

		return ashore

	var actions: Array[String] = [Modules._oa5ebe96e.Disembark]




	var piloted: bool = entity.get("piloted") == true


	if not piloted:
		var driving: bool = vehicle._o77d30a25(Modules.INSTANCE)

		actions.append(Modules._oa5ebe96e.ReleaseHelm if driving else Modules._oa5ebe96e.TakeHelm)




	if not _oc98dbf9d():
		actions.append(Modules._oa5ebe96e.OpenContainer)

	if owned:
		actions.append(Modules._oa5ebe96e.Permissions)

	actions.append(Modules._oa5ebe96e.Examine)

	return actions










func _oe2fa70e8(pet: Pet) -> Array[String]:

	if pet._o34859d9c():
		return []


	if pet._o46ac097a():
		return [Modules._oa5ebe96e.PickUpPet, Modules._oa5ebe96e.FeedPet]


	if pet._odbd8dee1():
		return [Modules._oa5ebe96e.RestPet, Modules._oa5ebe96e.Interact, Modules._oa5ebe96e.Examine]


	if _o46450500(pet) == null:
		return [Modules._oa5ebe96e.Examine]

	return [Modules._oa5ebe96e.ViewOwner, Modules._oa5ebe96e.Examine]





func _o46450500(pet: Pet) -> Player:
	var controller: EntityController = pet.get_parent() as EntityController


	if controller == null:
		return null

	return controller.find(pet.owner_instance) as Player





func _oc98dbf9d() -> bool:
	var game: Game = get_tree().current_scene as Game

	if game == null or game.player == null:
		return false

	return Utils._oc98dbf9d(game.player.account_type)


func _od260b8bc(new_social: Social) -> void :
	social = new_social


func _o761915c6(new_housing: Housing) -> void :
	housing = new_housing


func handle_button_pressed(instance: String, action: String) -> void :

	if _o60f37b5a(action):
		clear_actions()
		hide()
		return


	if _o06752249(instance, action):
		clear_actions()
		hide()
		return





	if action == Modules._oa5ebe96e.Attack and _o2d13c138(instance):
		clear_actions()
		hide()
		return

	if action == Modules._oa5ebe96e.Relocate:
		start_relocation(instance)
	elif action == Modules._oa5ebe96e.Remove:
		send_remove_action(instance)
	else:
		Network.send(Packets.Interact, Opcodes.Interact.OptionMenu, {
			"instance_string" = instance, 
			"menuAction_string" = action
		})


	if action == Modules._oa5ebe96e.Inspect:
		expect_inspected_card(instance)

	_ocb8d2dd2(instance, action)

	clear_actions()
	hide()





func _ocb8d2dd2(instance: String, action: String) -> void :
	var game: Game = get_tree().current_scene as Game


	if game == null or game.player == null:
		return


	if action != Modules._oa5ebe96e.Follow and action != Modules._oa5ebe96e.Trade\
	and action != Modules._oa5ebe96e.Duel:
		game.player._o57c9702f()
		return

	var reach: int = Player._o045e61af if action == Modules._oa5ebe96e.Follow else Player._o564e2b47

	game.player._o617f0b2e(game.entities.find(instance) as Entity, reach)





func expect_inspected_card(instance: String) -> void :
	var game: Game = get_tree().current_scene as Game


	if game == null:
		return

	var entity: Entity = game.entities.find(instance) as Entity


	if entity == null or not entity.is_player():
		return

	game.interface._o7545a011(entity.display_name)





func _o2d13c138(instance: String) -> bool:
	var game: Game = get_tree().current_scene as Game

	if game == null or game.interaction == null:
		return false

	var entity: Entity = game.entities.find(instance) as Entity

	if entity == null:
		return false

	game.interaction.handle_entity_interaction(entity)

	return true









func _o60f37b5a(action: String) -> bool:
	var game: Game = get_tree().current_scene as Game

	if game == null:
		return false

	match action:
		Modules._oa5ebe96e.Disembark:
			game._o53215610()

		Modules._oa5ebe96e.TakeHelm:
			game._o400bcd94(true)

		Modules._oa5ebe96e.ReleaseHelm:
			game._o8d3bebdd._o4f448301()

		Modules._oa5ebe96e.OpenContainer:
			game._obfa38ecd()

		Modules._oa5ebe96e.Permissions:
			game._o3140e54d()

		_:
			return false

	return true








func _o06752249(instance: String, action: String) -> bool:
	var game: Game = get_tree().current_scene as Game


	if game == null:
		return false

	var pet: Pet = game.entities.find(instance) as Pet


	if pet == null:
		return false

	match action:
		Modules._oa5ebe96e.Interact:
			game.interface.open_pets(pet.den_id)

		Modules._oa5ebe96e.RestPet:
			Network.send(Packets.Pet, Opcodes.Pet.Rest, {
				"id_u16" = pet.den_id
			})

		Modules._oa5ebe96e.FeedPet:
			send_pet_interaction(pet, Enums.PetInteraction.Feed)

		Modules._oa5ebe96e.PickUpPet:
			send_pet_interaction(pet, Enums.PetInteraction.Pickup)

		Modules._oa5ebe96e.ViewOwner:
			var pet_owner: Player = _o46450500(pet)


			if pet_owner != null:
				game.interface.view_profile(pet_owner.display_name, "", Enums.ProfilePage.Pets)

		Modules._oa5ebe96e.Examine:
			game.interface.chatbox._o469bd163({
				"source": "SERVER", 
				"message": get_pet_examine_text(pet), 
				"colour": EXAMINE_COLOUR, 
				"chat_type": Modules.ChatType.Game, 
				"target": ""
			})

	return true





func send_pet_interaction(pet: Pet, action: Enums.PetInteraction) -> void :
	Network.send(Packets.Pet, Opcodes.Pet.Interact, {
		"instance_string" = pet.instance, 
		"action_u8" = action
	})





func get_pet_examine_text(pet: Pet) -> String:
	var pet_owner: Player = _o46450500(pet)
	var owner_name: String = Utils._o8a5fe642(pet_owner.display_name) if pet_owner != null else ""


	if pet.level <= 0:
		return tr("PET_EXAMINE_DEFAULT_UNOWNED") % pet.display_name if owner_name.is_empty()\
		else tr("PET_EXAMINE_DEFAULT") % [pet.display_name, owner_name]


	if owner_name.is_empty():
		return tr("PET_EXAMINE_UNOWNED") % [pet.display_name, pet.level, Utils._o3b7d4d2d(pet.key)]

	return tr("PET_EXAMINE") % [pet.display_name, pet.level, Utils._o3b7d4d2d(pet.key), owner_name]







func send_remove_action(instance: String) -> void :
	var game: Game = get_tree().current_scene as Game

	if game != null:
		var decoration: Decoration = game.entities.find(instance) as Decoration

		if decoration != null and StateHub.guild._oba8d3938(decoration.grid_position) != 0:
			game.interface.guild_housing._ob2d483e7(decoration)
			return

	Network.send(Packets.Housing, Opcodes.Housing.Remove, {
		"instance_string" = instance
	})








func start_relocation(instance: String) -> void :
	var game: Game = get_tree().current_scene as Game

	if game == null:
		return

	var decoration: Decoration = game.entities.find(instance) as Decoration

	if decoration == null:
		return

	if StateHub.guild._o158960e0(decoration.grid_position) != 0:
		game.interface.guild_housing._ofa1ff6d6(decoration)
		return

	if game.build_controller != null:
		game.build_controller.begin_move_decoration(decoration)


func _oc939bcab(grid_position: Vector2i) -> void :
	Cursor.on_entity_walk_here.emit(grid_position)



func _o34bd7185(direction: int = 1) -> void :
	var count: int = action_list.get_child_count()

	if count == 0:
		return

	_o59e48aea(selected_index, false)

	selected_index = posmod(selected_index + direction, count)

	_o59e48aea(selected_index, true)


	_o97ea869a(selected_index)





func _o97ea869a(index: int) -> void :
	if not InputDeviceManager._ode4fd6e0():
		return

	if index < 0 or index >= action_list.get_child_count():
		return

	var element: Button = action_list.get_child(index) as Button

	if element == null:
		return

	element.focus_mode = Control.FOCUS_ALL
	element.grab_focus( not InputDeviceManager._ode4fd6e0())


func _o4b37ff5f() -> void :
	var count: int = action_list.get_child_count()

	if selected_index < 0 or selected_index >= count:
		return

	var row: Node = action_list.get_child(selected_index)



	if row.is_queued_for_deletion():
		return

	row.pressed.emit()






func _o2b6532e0() -> Vector2:
	if not InputDeviceManager._ode4fd6e0():
		return get_global_mouse_position()

	return get_viewport_rect().size * 0.5 / Utils._odd8e7250()


func _o59e48aea(index: int, highlighted: bool) -> void :
	var count: int = action_list.get_child_count()

	if index < 0 or index >= count:
		return

	var element: Button = action_list.get_child(index) as Button

	if element == null:
		return

	element.modulate = _o0c0eb34f if highlighted else Color.WHITE



func close(_unused = null) -> void :
	clear_actions()
	hide_at_once()


	super.close()

	_o863d8a2e()


func _o863d8a2e() -> void :

	var target: Variant = return_focus

	return_focus = null


	if not InputDeviceManager._ode4fd6e0() or not is_instance_valid(target) or not UIManager._o505c358b(target):
		return


	target.grab_focus.call_deferred()


func _process(_delta: float) -> void :
	if not visible:
		return

	if Modules._o49c93873:
		close()
