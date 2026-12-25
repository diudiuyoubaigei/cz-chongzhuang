class_name FpsCounter

extends Label















var elapsed: float = 0.0










const _odec53043: float = 0.5






func _ready() -> void :
	set_shown(Modules.GameSettings.show_fps)





func set_shown(_0: bool) -> void :
	visible = _0

	set_process(_0)

	if _0:
		refresh()


func refresh() -> void :
	text = "FPS: " + str(Engine.get_frames_per_second())


func _process(_1: float) -> void :
	elapsed += _1

	if elapsed < _odec53043:
		return

	elapsed = 0.0

	refresh()
