class_name LessonReplayRow

extends HBoxContainer








@onready var icon: TextureRect = $"Icon"
@onready var line: Label = $"Line"
@onready var button: Button = $"Replay"






var lesson_id: String = ""








signal replay_requested(id: String)






func _ready() -> void :
	button.pressed.connect( func() -> void : replay_requested.emit(lesson_id))






func _oacf6c8df(_0: String, _1: Texture2D, _2: String) -> void :
	lesson_id = _0
	name = _0

	icon.texture = _1
	line.text = _2
