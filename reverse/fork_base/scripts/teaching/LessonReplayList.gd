class_name LessonReplayList

extends VBoxContainer









@onready var empty_label: Label = $"Empty"






var runner: LessonRunner


var row_scene: PackedScene = preload("res://resources/teaching/lesson_replay_row.tscn")






const _o9930047e: Array[String] = [
	"dash", "cooldown", "dodge", "eat_hotbar", "loot_pickup", "equip", "toolbelt", "craft_many", "wear", 
	"knife", "fish_cast", "skills", "house", "house_comfort", "boat_sail", "boat_fish", "workbench", "craft", 
	"bank", "full_bag", "first_death"
]


const _oe55c2fe8: String = "res://images/"






func _ready() -> void :
	build_rows()


func build_rows() -> void :
	for child in get_children():
		if child != empty_label:
			child.free()

	var ids: Array[String] = _o13a2dc41()

	for id in ids:
		var lesson: Dictionary = LessonBook._o4baf6903(id)
		var row: LessonReplayRow = row_scene.instantiate() as LessonReplayRow

		add_child(row)

		row._oacf6c8df(id, get_icon(lesson), get_line(id, lesson))
		row.replay_requested.connect(replay)

	empty_label.visible = ids.is_empty()



func _o13a2dc41() -> Array[String]:
	var ids: Array[String] = []

	for id in _o9930047e + LessonBook.get_ids():
		if ids.has(id) or not LessonBook._odd71fa17(id):
			continue

		if LessonBook.is_enabled(id) and LessonBook._o4baf6903(id).get("replay", true):
			ids.append(id)

	return ids




static func get_icon(lesson: Dictionary) -> Texture2D:
	return load(_oe55c2fe8 + str(lesson.icon)) as Texture2D if lesson.has("icon") else null





static func get_line(id: String, lesson: Dictionary) -> String:
	if lesson.has("title"):
		return str(lesson.title)

	for step in lesson.get("steps", []):
		if (step as Dictionary).has("caption"):
			return str(step.caption)

	return id




func replay(id: String) -> void :
	var target: LessonRunner = _occ74545d()


	if target == null:
		return

	var menu: Node = get_parent()


	while menu != null and not (menu.has_method("is_menu") and menu.call("is_menu")):
		menu = menu.get_parent()


	if menu != null:
		menu.call("close")

	target.replay([id])


func _occ74545d() -> LessonRunner:

	if runner != null:
		return runner

	var game: GameBase = get_tree().current_scene as GameBase
	var interface: Node = game.get("interface") as Node if game != null else null

	return interface.get("lesson_runner") as LessonRunner if interface != null else null
