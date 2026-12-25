class_name TabletLock

extends Control













@onready var badge: TextureRect = $"Badge"






var art: Rect2 = Rect2()


var _o8a06c7b2: float = 1.0


var quest_texture: Texture2D = preload("res://resources/frame_buttons/quests.tres")


var achievement_texture: Texture2D = preload("res://images/interface/achievements/medal.png")






const _o0568c7cf: Color = Color("#e0402c")
const _o6d6f90e4: Color = Color("#2a1410")


const _o4767753f: int = 3


const _o200c0107: Vector2 = Vector2(8, 8)


const _oe0310c49: Vector2 = Vector2(4, 4)









func display(_0: Array, _1: bool = true) -> void :
	visible = not _0.is_empty()

	if not visible:
		return


	var _2: int = int(_0[0].get("type", Enums.TabletRequirement.Quest))

	badge.texture = quest_texture if _2 == Enums.TabletRequirement.Quest else achievement_texture
	badge.visible = _1

	queue_redraw()








func _o0618c5ed(_3: Rect2, _4: float, _5: float = 1.0, _6: Rect2 = Rect2()) -> void :
	var _7: Vector2 = _o200c0107

	art = _3
	_o8a06c7b2 = maxf(_4, 0.001)

	badge.scale = Vector2.ONE / maxf(_5, 0.001)
	badge.size = _7
	badge.position = art.end - _oe0310c49 / _5


	if _6.has_area():
		badge.position = badge.position.clamp(_6.position, _6.end - _7)

	queue_redraw()


func _draw() -> void :
	var _8: int = roundi(art.size.x / _o8a06c7b2)
	var _9: int = roundi(art.size.y / _o8a06c7b2)
	var _10: int = _9 - 2 * _o4767753f - 1


	if _10 <= 0 or _8 <= 2 * _o4767753f + 2:
		return

	for _11 in 2:
		for _12 in range(_o4767753f, _9 - _o4767753f):
			var _13: int = _o4767753f + roundi(float(_12 - _o4767753f) / float(_10) * float(_8 - 2 * _o4767753f - 2))
			var _14: Vector2 = art.position + Vector2(_13, _12) * _o8a06c7b2


			if _11 == 0:
				draw_rect(Rect2(_14 - Vector2(_o8a06c7b2, 0), Vector2(4, 1) * _o8a06c7b2), _o6d6f90e4)
			else:
				draw_rect(Rect2(_14, Vector2(2, 1) * _o8a06c7b2), _o0568c7cf)
