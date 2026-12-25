extends GutTest























var gui: GUI


var colosseum: Colosseum


var saved_fade_duration: float = 0.0
var saved_packer: RefCounted
var saved_device: InputDeviceManager.Device = InputDeviceManager.Device.KEYBOARD_MOUSE
var _o2d7600b3: int = Modules.MovementMode.Hybrid








func before_all() -> void :
	saved_fade_duration = Modules.GameSettings.fade_duration
	Modules.GameSettings.fade_duration = 0.0


func after_all() -> void :
	Modules.GameSettings.fade_duration = saved_fade_duration



func _o7594f807() -> void :
	saved_packer = Network.packer
	saved_device = InputDeviceManager.device
	_o2d7600b3 = Modules.GameSettings.movement_mode

	Network.packer = IdentityPacker.new()
	InputDeviceManager.device = InputDeviceManager.Device.KEYBOARD_MOUSE

	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)

	colosseum = gui.colosseum
	colosseum.open()
	colosseum.selected_class = Modules.ColosseumClass.Mage

	Network.send_queue.clear()



func _o8d502f94() -> void :
	UIManager.end_focus_session()

	StateHub.colosseum.clear()

	Modules.GameSettings.movement_mode = _o2d7600b3
	Storage.save(Modules.GameSettings, true)

	Network.send_queue.clear()
	Network.packer = saved_packer
	InputDeviceManager.device = saved_device

	await wait_process_frames(2)




func _o1d5b0441() -> Array:
	var sent: Array = []

	for sealed in Network.send_queue:
		var packet: IncomingPacket = IncomingPacket.new(sealed)

		sent.append([packet.id, packet.read_byte()])

	return sent


func _od04ff581() -> int:
	return _o1d5b0441().count([Packets.Minigame, Opcodes.Minigame.Select])


func _ob4d6c933() -> MenuNotification:
	return colosseum.notification_popup




func _ob78b403b() -> void :
	Modules.GameSettings.movement_mode = Modules.MovementMode.Hybrid

	colosseum._o060841a9.pressed.emit()

	assert_true(_ob4d6c933().visible, "the question is up")
	assert_true(_ob4d6c933().buttons.alternate_button.visible, "with a third answer")
	assert_eq(_od04ff581(), 0, "and nothing was sent")


func _o6b34e356() -> void :
	Modules.GameSettings.movement_mode = Modules.MovementMode.Hybrid

	colosseum._o6eeeac20.pressed.emit()

	assert_true(_ob4d6c933().visible, "the question is up")
	assert_eq(_od04ff581(), 0, "and nothing was sent")


func _ob152c2ac() -> void :
	Modules.GameSettings.movement_mode = Modules.MovementMode.Hybrid

	colosseum._o060841a9.pressed.emit()
	_ob4d6c933().buttons.alternate_button.pressed.emit()

	assert_false(_ob4d6c933().visible, "the question came down")
	assert_eq(_od04ff581(), 1, "the selection went once")
	assert_eq(Modules.GameSettings.movement_mode, Modules.MovementMode.Hybrid, "still hybrid")


func _o0f2f83a1() -> void :
	Modules.GameSettings.movement_mode = Modules.MovementMode.Hybrid

	colosseum._o060841a9.pressed.emit()
	_ob4d6c933().buttons.accept_button.pressed.emit()

	var sent: Array = _o1d5b0441()
	var switched: int = sent.find([Packets.Settings, Opcodes.Settings.MovementMode])
	var selected: int = sent.find([Packets.Minigame, Opcodes.Minigame.Select])

	assert_eq(Modules.GameSettings.movement_mode, Modules.MovementMode.Free, "the mode is free")
	assert_true(switched >= 0, "the server was told of the switch")
	assert_true(selected > switched, "and the selection followed it")
	assert_eq(_od04ff581(), 1, "once")


func _oe7391967() -> void :
	Modules.GameSettings.movement_mode = Modules.MovementMode.Hybrid

	colosseum._o060841a9.pressed.emit()
	_ob4d6c933().buttons.decline_button.pressed.emit()

	assert_false(_ob4d6c933().visible, "the question came down")
	assert_eq(_od04ff581(), 0, "nothing was sent")
	assert_eq(Modules.GameSettings.movement_mode, Modules.MovementMode.Hybrid, "still hybrid")


func _od69a2329() -> void :
	Modules.GameSettings.movement_mode = Modules.MovementMode.Free

	colosseum._o060841a9.pressed.emit()

	assert_false(_ob4d6c933().visible, "no question")
	assert_eq(_od04ff581(), 1, "the selection went at once")


func _od6e48f51() -> void :
	Modules.GameSettings.movement_mode = Modules.MovementMode.Hybrid

	colosseum._o060841a9.pressed.emit()
	_ob4d6c933().buttons.decline_button.pressed.emit()
	colosseum.show_notification("COLOSSEUM")

	assert_false(_ob4d6c933().buttons.alternate_button.visible, "the third answer is gone")





func apply_profile(runs_left: int = 2) -> void :
	StateHub.colosseum.apply({
		"opcode": Opcodes.Minigame.Profile, "completions": 3, "best_laurels": 0, "best_party_laurels": 0, 
		"best_wave": 0, "best_peril": 0, "fastest_clear": 0, "veteran_required": 1, "champion_required": 5, 
		"warrior_completions": 1, "mage_completions": 2, "ranger_completions": 0, "class": Modules.ColosseumClass.Mage, 
		"runs_left": runs_left, "daily_runs": 3, "learner": false, "best_act": 2
	})






func _o0599fc48(list: VBoxContainer, index: int, line: NodePath) -> String:
	return (list.get_child(index).get_node(line) as Label).text



func _o0371092b() -> void :
	StateHub.party.in_party = true

	colosseum.open()
	colosseum.selected_class = Modules.ColosseumClass.Mage
	apply_profile()

	assert_eq(colosseum.page, Colosseum._ofd34e222, "the party page")
	assert_false(colosseum._o060841a9.disabled, "the party can enter")

	colosseum.select_page(Colosseum.PAGE_SOLO)

	assert_true(colosseum._o060841a9.disabled, "no solo entry from a party")
	assert_string_contains(colosseum.door_label.text, tr("COLOSSEUM_SOLO_IN_PARTY"), "the door says why")

	StateHub.party.clear_party()


func _o945dce68() -> void :
	apply_profile(0)
	colosseum.select_page(Colosseum.PAGE_SOLO)

	assert_string_contains(colosseum.door_label.text, tr("COLOSSEUM_DOOR_SPENT") % [3], "the day is spent")
	assert_true(colosseum._o060841a9.disabled, "with the button greyed")


func _o7d6fac54() -> void :
	apply_profile()
	colosseum.select_page(Colosseum.PAGE_SOLO)

	assert_eq(_o0599fc48(colosseum._ocd18c623, 0, Colosseum._od7ab00fe), tr("COLOSSEUM_CLASS_WARRIOR_KIT"), "the kit alone")
	assert_eq(_o0599fc48(colosseum._ocd18c623, 0, Colosseum._ocf8ad846), tr("COLOSSEUM_CLASS_CLEARS_ONE") % [1], "one clear")
	assert_eq(_o0599fc48(colosseum._ocd18c623, 1, Colosseum._ocf8ad846), tr("COLOSSEUM_CLASS_CLEARS_MANY") % [2], "two clears")
	assert_eq(_o0599fc48(colosseum._ocd18c623, 2, Colosseum._ocf8ad846), tr("COLOSSEUM_CLASS_CLEARS_MANY") % [0], "none")


func _oe19850e3() -> void :
	apply_profile()
	colosseum.select_page(Colosseum.PAGE_SOLO)

	assert_eq(_o0599fc48(colosseum._o9cb9f834, 2, Colosseum._od7ab00fe), tr("COLOSSEUM_DIFFICULTY_DETAIL_CHAMPION"), "the description stays")
	assert_eq(_o0599fc48(colosseum._o9cb9f834, 2, Colosseum._ocf8ad846), tr("COLOSSEUM_LOCKED_CLEARS") % [5], "the clears it needs")
	assert_eq(_o0599fc48(colosseum._o9cb9f834, 1, Colosseum._ocf8ad846), tr("COLOSSEUM_UNLOCKED"), "open")


func _odcdf03b2() -> void :
	apply_profile()
	colosseum.select_page(Colosseum._o2e3cdb43)

	assert_eq(_o0599fc48(colosseum._o3ea6f07f, 0, Colosseum._of0d02bdc), tr("COLOSSEUM_ACT") % [1], "the name")
	assert_eq(_o0599fc48(colosseum._o3ea6f07f, 1, Colosseum._ocf8ad846), tr("COLOSSEUM_UNLOCKED"), "reached")
	assert_eq(_o0599fc48(colosseum._o3ea6f07f, 2, Colosseum._ocf8ad846), tr("COLOSSEUM_PRACTICE_LOCKED"), "not reached")


func _o741b4688() -> void :
	InputDeviceManager.device = InputDeviceManager.Device.PAD
	Modules.GameSettings.movement_mode = Modules.MovementMode.Hybrid

	colosseum._o060841a9.pressed.emit()

	await wait_process_frames(3)

	assert_eq(gui.get_viewport().gui_get_focus_owner(), _ob4d6c933().buttons.accept_button, "on Switch to free movement")






class IdentityPacker extends RefCounted:



	func pack(buffer: PackedByteArray) -> PackedByteArray:
		return buffer
