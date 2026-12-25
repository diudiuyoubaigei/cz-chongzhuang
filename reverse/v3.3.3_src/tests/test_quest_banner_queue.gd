extends GutTest












var gui: GUI





const _ob34b8dc0: String = "Tablets of Travel completed!\nYou've been awarded 10 Mudwich tablets."
const NOTICE: String = "That door is locked."
const COMPLETE: String = "Quest complete: Tablets of Travel"
const PROGRESS: String = "Tablets of Travel: use a teleport tablet."





func _o7594f807() -> void :
	gui = (load("res://scenes/gui/gui.tscn") as PackedScene).instantiate() as GUI

	_o57cdab87(gui)


func _o7edc515c() -> String:
	return str(gui._o43edbfec[0]) if is_instance_valid(gui.active_banner) else ""

func _ofab7afdf() -> void :
	gui.handle_banner(_ob34b8dc0, "#33cc33", 7)
	gui.handle_banner(COMPLETE, "#00a800", 7, true)

	assert_eq(_o7edc515c(), COMPLETE, "the completion takes the screen")
	assert_eq(gui.banner_queue.size(), 1, "the popup waits behind it")

	gui.dismiss_banner()

	assert_eq(_o7edc515c(), _ob34b8dc0, "the popup comes back once the completion goes")

func _o3f849852() -> void :
	gui.handle_banner(PROGRESS, "#e0e000", 7, true)
	gui.handle_banner(COMPLETE, "#00a800", 7, true)

	assert_eq(_o7edc515c(), COMPLETE)
	assert_eq(gui.banner_queue.size(), 0, "stale progress is dropped")

func _o6ff4162d() -> void :
	gui.handle_banner(NOTICE, "#ff4444", 3)
	gui.handle_banner(COMPLETE, "#00a800", 7, true)

	assert_eq(_o7edc515c(), COMPLETE)
	assert_eq(gui.banner_queue.size(), 0, "the lock notice is stale once displaced")

	gui.dismiss_banner()

	assert_ne(_o7edc515c(), NOTICE, "and does not come back")
