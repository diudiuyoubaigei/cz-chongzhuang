class_name AdriftConfirm

extends MenuPopup



















@onready var _o070ad7bf: ListStaticCheckboxElement = $"Frame/Container/Content/Body/Dont Show"


@onready var buttons: PopupButtons = $"Frame/Container/Content/Body/Buttons"






var pending_action: Callable = Callable()






func _ready() -> void :
	super._ready()

	visibility_changed.connect(handle_visibility_changed)




func _o13be6234(_0: Callable) -> void :
	confirm(_0, StateHub.vehicle._of5aa1897())





func confirm(_1: Callable, _2: bool) -> void :

	if not _oda351273(_2):
		_1.call()

		return

	pending_action = _1


	_o070ad7bf._ob046165a(false)

	open()





func _oda351273(_3: bool) -> bool:
	return _3 and Modules.GameSettings.boat_adrift_warning


func handle_accepted() -> void :
	var _4: Callable = pending_action


	if _o070ad7bf._o976519b6():
		stop_warning()

	super.handle_accepted()

	close()


	if _4.is_valid():
		_4.call()


func stop_warning() -> void :
	Modules.GameSettings.boat_adrift_warning = false

	Storage.save(Modules.GameSettings, true)

	UIEvents.boat_adrift_warning_changed.emit(false)





func handle_visibility_changed() -> void :

	if is_visible_in_tree():
		return

	pending_action = Callable()


	if visible:
		close()
