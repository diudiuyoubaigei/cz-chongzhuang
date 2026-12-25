extends GutTest


















var gui: GUI


var saved_packer: RefCounted








const _oc8e37bbb: Array[Vector2] = [Vector2(800, 450), Vector2(800, 500), Vector2(941, 529)]


const _o3cb23907: String = "Bienvenue dans la maison de Qahouse3, une maison très confortable et bien notée par ses visiteurs.\n★★★★☆"






func _o7594f807() -> void :
	saved_packer = Network.packer
	Network.packer = EchoPacker.new()

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	gui.housing.is_inside_house = true


func _o8d502f94() -> void :
	Network.send_queue.clear()
	Network.packer = saved_packer




func _o0c55f921(screen: Vector2) -> void :
	gui.control.anchor_right = 0.0
	gui.control.anchor_bottom = 0.0
	gui.control.size = screen

	await wait_process_frames(2)


func _o87913d03() -> Rect2:
	var width: float = gui.banner_container.size.x

	return Rect2(gui.banner_container.position, Vector2(width, gui._o410f4579(width)))


func _oa75ed323() -> IncomingPacket:
	assert_false(Network.send_queue.is_empty(), "a packet was queued")

	return IncomingPacket.new(Network.send_queue[0]) if not Network.send_queue.is_empty() else null


func _oa17e7480() -> CosmeticBank:
	var bank: CosmeticBank = gui.cosmetic_bank

	bank.catalog_definition = {"categories": {CosmeticBank._o61ee59d9: {"items": ["nightcap_lilac"], "subcategories": {"pairs": {"items": ["nightcap_royal_a"]}}}}}
	bank.ownership = {"nightcap_lilac": 1}
	bank.show()


	Network.send_queue.clear()

	return bank




func _o57c7c8a5(preview: BedPreview) -> Array:
	return preview.sleeper_layer.get_children().map( func(strip: Node) -> String: return String(strip.name))




func _oe10de26b(preview: BedPreview) -> Rect2:
	var drawn: Rect2 = preview._od662ac58()

	return Rect2(preview.art.position + drawn.position * preview.art.scale, drawn.size * preview.art.scale)



func _oc41d4e60() -> void :
	gui.housing_hud.show()

	for screen in _oc8e37bbb:
		await _o0c55f921(screen)

		gui.handle_banner(_o3cb23907, "#f5d536", 4, true)

		var banner: Rect2 = _o87913d03()
		var hud: Rect2 = gui._o48a75c98(gui.housing_hud.frame)

		assert_false(banner.intersects(hud), "clear of the HUD at %s" % screen)
		assert_true(banner.position.x >= 0.0, "on screen at %s" % screen)

func _o8ca5b6ac() -> void :
	gui.housing_hud.show()
	gui.housing.show()

	assert_false(gui.housing_hud.visible, "the HUD steps aside for the panel")

	for screen in _oc8e37bbb:
		await _o0c55f921(screen)

		gui.handle_banner(_o3cb23907, "#f5d536", 4, true)

		var banner: Rect2 = _o87913d03()

		assert_false(banner.intersects(gui._o48a75c98(gui.housing.frame)), "clear of the panel at %s" % screen)
		assert_true(banner.position.y >= 0.0, "on screen at %s" % screen)

func _o0a064118() -> void :
	await _o0c55f921(_oc8e37bbb[0])

	gui.handle_banner("housing:ROOMMATE_MOVED_IN;username=Bramble", "#f5d536", 4)

	assert_eq(gui.banner_container.size.x, gui._ob81d90ab)
	assert_eq(gui.banner_container.position.y, gui._o53fa3890)
	assert_almost_eq(gui.banner_container.position.x + gui._ob81d90ab / 2.0, _oc8e37bbb[0].x / 2.0, 0.5, "centred")

func _o4773bf19() -> void :
	var room: Rect2 = Rect2(Vector2.ZERO, Vector2(800, 450))
	var home: Rect2 = Rect2(0, 48, 350, 0)
	var hud: Rect2 = Rect2(484, 36, 240, 175)
	var panel: Rect2 = Rect2(149, 70, 502, 351)
	var lines: Callable = func(width: float) -> float: return ceilf(700.0 / width) * 20.0

	var beside: Rect2 = GUI._o3f245ab4(room, home, hud, Rect2(), Rect2(), lines)
	var above: Rect2 = GUI._o3f245ab4(room, home, hud, panel, Rect2(), lines)

	assert_false(beside.intersects(hud))
	assert_eq(beside.size.x, 350.0, "the authored width fits left of the HUD")
	assert_false(above.intersects(hud))
	assert_false(above.intersects(panel))
	assert_eq(GUI._o3f245ab4(room, home, Rect2(), Rect2(), Rect2(), lines).position.x, 225.0, "centred with nothing in the way")


func _o6d4d8bf2() -> void :
	var room: Rect2 = Rect2(Vector2.ZERO, Vector2(800, 450))
	var home: Rect2 = Rect2(0, 48, 350, 0)
	var hud: Rect2 = Rect2(484, 36, 240, 175)
	var chat: Rect2 = Rect2(0, 9, 292, 181)
	var lines: Callable = func(width: float) -> float: return ceilf(700.0 / width) * 20.0

	var spot: Rect2 = GUI._o3f245ab4(room, home, hud, Rect2(), chat, lines)

	assert_false(spot.intersects(chat), "clear of the chat")
	assert_false(spot.intersects(hud), "and of the HUD")
	assert_eq(spot.position.y, 48.0, "at its authored top")


func _oabef4f6f() -> void :
	var room: Rect2 = Rect2(Vector2.ZERO, Vector2(800, 450))
	var home: Rect2 = Rect2(0, 48, 350, 0)
	var chat: Rect2 = Rect2(0, 260, 292, 181)
	var lines: Callable = func(width: float) -> float: return ceilf(700.0 / width) * 20.0

	assert_eq(GUI._o3f245ab4(room, home, Rect2(), Rect2(), chat, lines), GUI._o3f245ab4(room, home, Rect2(), Rect2(), Rect2(), lines))


func _o2a34d8fd() -> void :
	var room: Rect2 = Rect2(Vector2.ZERO, Vector2(640, 360))
	var home: Rect2 = Rect2(0, 48, 350, 0)
	var hud: Rect2 = Rect2(420, 36, 210, 120)
	var chat: Rect2 = Rect2(0, 9, 292, 181)
	var lines: Callable = func(width: float) -> float: return ceilf(700.0 / width) * 20.0

	var spot: Rect2 = GUI._o3f245ab4(room, home, hud, Rect2(), chat, lines)

	assert_false(spot.intersects(chat), "clear of the chat")
	assert_gt(spot.size.x, 175.0, "at more than half its width")


func _oe8f8de7b() -> void :
	gui.housing_hud.show()


	gui.chatbox.background.show()

	for screen in _oc8e37bbb:
		await _o0c55f921(screen)

		gui.handle_banner(_o3cb23907, "#f5d536", 4, true)

		var banner: Rect2 = _o87913d03()

		assert_true(gui.is_open("chatbox"), "the chat is open")
		assert_false(banner.intersects(gui._o48a75c98(gui.chatbox.frame)), "clear of the chat at %s" % screen)
		assert_false(banner.intersects(gui._o48a75c98(gui.housing_hud.frame)), "clear of the HUD at %s" % screen)



func _o43545e47() -> void :
	gui.housing.handle_nightcap_pressed()

	var packet: IncomingPacket = _oa75ed323()

	assert_eq(packet.id, Packets.ContainerPacket)
	assert_eq(packet.read_byte(), Opcodes.ContainerOpcode.Open)
	assert_eq(packet.read_byte(), Modules.ContainerType.CosmeticBank)
	assert_eq(gui.cosmetic_bank.pending_category, CosmeticBank._o61ee59d9)
	assert_false(gui.housing.visible, "the panel steps aside")

func _o155ab3c2() -> void :
	var bank: CosmeticBank = _oa17e7480()
	var confirm: NightcapConfirm = bank.nightcap_confirm

	assert_true(bank._o673ff695("nightcap_royal_a"), "a matching pair is a cap too")
	assert_false(bank._o673ff695("raccoon_hat"))

	bank.handle_slot_pressed("nightcap_royal_a")

	assert_true(Network.send_queue.is_empty(), "a cap not owned asks nothing")
	assert_false(confirm.visible, "and opens no confirm")

	bank.handle_slot_pressed("nightcap_lilac")

	assert_true(confirm.visible, "an owned cap opens its confirm")
	assert_true(Network.send_queue.is_empty(), "and nothing is sent until Wear")
	assert_eq(confirm.title_label.text, Utils._o18db31c8("nightcap_lilac").get("name", ""), "titled with the cap")
	assert_eq(_o57c7c8a5(confirm.preview), ["sleeper", "nightcap_lilac", "sleeper_z"], "a sleeper in bed wearing the cap, as the world draws one")
	assert_not_null(confirm.preview._ocf9c4337.texture, "in a real bed")

	await wait_process_frames(2)

	var zoom: float = confirm.preview.art.scale.x

	assert_gte(zoom, 3.0, "drawn large enough for the cap to read")
	assert_eq(zoom, roundf(zoom), "at a whole-number scale")
	assert_true(Rect2(Vector2.ZERO, confirm.preview.stage.size).encloses(_oe10de26b(confirm.preview)), "and nothing drawn is cut off")
	assert_true(confirm.buttons.decline_button.visible, "Cancel is offered")
	assert_false(confirm._o1004eaff.visible, "a cap not worn says nothing about wearing it")
	assert_eq(bank._o068b0d11.get(confirm), confirm.buttons.accept_button, "a pad lands on Wear")

	confirm.buttons.accept_button.pressed.emit()

	assert_false(confirm.visible, "Wear closes the confirm")

	var packet: IncomingPacket = _oa75ed323()

	assert_eq(packet.id, Packets.Appearance)
	assert_eq(packet.read_byte(), Opcodes.Appearance.Nightcap)
	assert_eq(packet.read_string(), "nightcap_lilac")

func _o4f1fee01() -> void :
	var bank: CosmeticBank = _oa17e7480()
	var confirm: NightcapConfirm = bank.nightcap_confirm

	bank.handle_slot_pressed("nightcap_lilac")
	confirm.buttons.decline_button.pressed.emit()

	assert_false(confirm.visible, "Cancel closes it")

	bank.handle_slot_pressed("nightcap_lilac")

	var escape: InputEventAction = InputEventAction.new()

	escape.action = "close"
	escape.pressed = true

	confirm._input(escape)

	assert_false(confirm.visible, "Escape closes it")
	assert_true(MenuPopup._ob6e169ca(), "and the bank behind keeps the press from closing it too")
	assert_true(Network.send_queue.is_empty(), "nothing was sent")

func _o777b5b6c() -> void :
	var bank: CosmeticBank = _oa17e7480()
	var confirm: NightcapConfirm = bank.nightcap_confirm

	confirm._oabc4109e("nightcap_lilac", true)

	assert_true(confirm._o1004eaff.visible, "it says the cap is on")
	assert_false(confirm.buttons.decline_button.visible, "OK alone")
	assert_eq(confirm.buttons.accept_button.text, "OK")

	confirm.buttons.accept_button.pressed.emit()

	assert_false(confirm.visible, "OK closes it")
	assert_true(Network.send_queue.is_empty(), "and asks the server nothing, which drops the same cap anyway")

	confirm._oabc4109e("nightcap_lilac", false)

	assert_false(confirm._o1004eaff.visible, "another open forgets the worn line")
	assert_true(confirm.buttons.decline_button.visible, "and offers Cancel again")

	bank.close()

	assert_false(confirm.visible, "closing the bank takes the confirm down too")








class EchoPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
