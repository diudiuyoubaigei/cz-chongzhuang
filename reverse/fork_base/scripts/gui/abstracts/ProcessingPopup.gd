class_name ProcessingPopup

extends MenuPopup













const _o7567df24: float = 0.4


const _oabdf6ae9: int = 3






signal timed_out






@onready var info: PopupRow = $"Frame/Container/Content/Body/Info"






@export var timeout: float = 20.0


var message: String = ""


var elapsed: float = 0.0


var _od94577d4: int = -1






func _ready() -> void :
	super._ready()

	message = info.text

	set_process(false)


func open() -> void :
	elapsed = 0.0
	_od94577d4 = -1

	_o18a3540a()
	super.open()


func _o18a3540a() -> void :
	var _0: int = int(elapsed / _o7567df24) % (_oabdf6ae9 + 1)


	if _0 == _od94577d4:
		return

	_od94577d4 = _0

	info.set_text(tr(message) + ".".repeat(_0))


func _notification(_1: int) -> void :
	if _1 == NOTIFICATION_VISIBILITY_CHANGED:
		set_process(is_visible_in_tree())


func _process(_2: float) -> void :
	elapsed += _2


	if elapsed >= timeout:
		close()
		timed_out.emit()

		return

	_o18a3540a()
