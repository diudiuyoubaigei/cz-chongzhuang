extends GutTest


















var host: Control


var popup: AdriftConfirm


var runs: int = 0


var saved_warning: bool = true






const HULL_INSTANCE: String = "boat-7"





func _o7594f807() -> void :
	saved_warning = Modules.GameSettings.boat_adrift_warning
	Modules.GameSettings.boat_adrift_warning = true

	runs = 0

	host = Control.new()
	add_child_autofree(host)

	var _0: PackedScene = load("res://scenes/gui/popups/boat/adrift_confirm.tscn") as PackedScene
	popup = _0.instantiate() as AdriftConfirm


	host.add_child(popup)

func _o8d502f94() -> void :
	Modules.GameSettings.boat_adrift_warning = saved_warning

	StateHub.vehicle.clear()


func _of0f747b1() -> void :
	runs += 1




func board_own_hull(_1: bool) -> void :
	StateHub.vehicle.apply({"opcode": Opcodes.Vehicle.Owned, "instance": HULL_INSTANCE, "moored": _1})
	StateHub.vehicle.apply({"opcode": Opcodes.Vehicle.Boarded, "instance": HULL_INSTANCE})


func _o0076b3c2() -> void :
	board_own_hull(true)

	popup._o13be6234(_of0f747b1)

	assert_eq(runs, 1, "a moored hull stows for free, so the teleport should run at once")
	assert_false(popup.visible, "with nothing to warn about, the popup should stay down")


func _o686081b0() -> void :
	board_own_hull(false)

	popup._o13be6234(_of0f747b1)

	assert_true(popup.visible, "leaving the hull adrift should raise the warning")
	assert_eq(runs, 0, "the teleport should wait for an answer")

	popup.buttons.accept_button.pressed.emit()

	assert_eq(runs, 1, "confirming should run the teleport exactly once")
	assert_false(popup.visible, "the popup should be down by the time the teleport runs")


func _o57e34c93() -> void :
	board_own_hull(false)

	popup._o13be6234(_of0f747b1)
	popup.buttons.decline_button.pressed.emit()

	assert_false(popup.visible, "cancelling should close the warning")
	assert_eq(runs, 0, "a cancelled teleport should never be sent")
	assert_false(popup.pending_action.is_valid(), "nothing should be left to fire later")


func _o8563d599() -> void :
	board_own_hull(false)

	popup._o13be6234(_of0f747b1)
	host.hide()

	assert_false(popup.visible, "the popup should close with its panel")
	assert_false(popup.pending_action.is_valid(), "the held teleport should be dropped")

	host.show()

	assert_false(popup.visible, "the panel should reopen without the old question")
	assert_eq(runs, 0, "the dropped teleport should never run")


func _o8b922189() -> void :
	StateHub.vehicle.apply({"opcode": Opcodes.Vehicle.Owned, "instance": HULL_INSTANCE, "moored": false})

	popup._o13be6234(_of0f747b1)

	assert_eq(runs, 1, "a teleport from ashore leaves the hull alone, so it should run at once")
	assert_false(popup.visible, "nothing is lost, so nothing should be asked")


func _o59cc2ed1() -> void :
	board_own_hull(false)

	Modules.GameSettings.boat_adrift_warning = false

	popup._o13be6234(_of0f747b1)

	assert_eq(runs, 1, "with the warning off, the teleport should run at once")
	assert_false(popup.visible, "and the popup should stay down")
