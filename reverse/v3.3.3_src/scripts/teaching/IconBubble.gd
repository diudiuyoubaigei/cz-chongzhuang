class_name IconBubble

extends Control









@onready var body: NinePatchRect = $"Body"
@onready var _o1a4b28c9: Array[TextureRect] = [$"Body/Icons/Icon 1", $"Body/Icons/Icon 2"]


@onready var tail: TextureRect = $"Tail"
@onready var tick: TextureRect = $"Tick"






var icon_keys: Array = []


var bob_tween: Tween
var _o6166226e: Tween


var done: bool = false






const _o05b73862: String = "item:"
const _o01069fbd: String = "action:"
const _oc977a6fa: String = "res://images/interface/bubbles/action_%s.png"


const _o29317b59: int = 2


const _o4691db7c: int = 8
const _o27d23c5d: int = 16


const _o1d4e759e: int = 2



const _o11c0ec07: int = 8
const _ob58ee7f1: int = 16
const _o8c98f73c: int = 22


const _oe69a52fa: Vector2 = Vector2(2, 8)


const _oa75a69a9: int = 8


const _o0a43cfeb: Texture2D = preload("res://images/interface/bubbles/bubble_done.png")
const _ocbd2b521: Texture2D = preload("res://images/interface/bubbles/bubble_tail_done.png")


const _of125f599: float = 2.0
const _ob11bf786: float = 0.6


const _o4e887df2: float = 0.6
const _o2df50a4d: float = 0.4


const _ocdd2f958: float = 0.35






signal faded








func _oa503da13(_0: Array) -> void :
	icon_keys = _0.slice(0, _o29317b59)

	for _1 in _o1a4b28c9.size():
		var _2: TextureRect = _o1a4b28c9[_1]

		_2.visible = _1 < icon_keys.size()
		_2.texture = _of8d4c6ca(str(icon_keys[_1])) if _2.visible else null

	var _3: int = maxi(icon_keys.size(), 1)
	var _4: int = _o4691db7c + _3 * _o27d23c5d

	body.position = Vector2(0, _o1d4e759e)
	body.size = Vector2(_4, _o4691db7c + _o27d23c5d)

	tail.position = Vector2(_ob58ee7f1 if _3 > 1 else _o11c0ec07, _o1d4e759e + _o8c98f73c)
	tick.position = Vector2(_4 - _oa75a69a9, 0)

	size = Vector2(maxf(_4, tick.position.x + tick.size.x), tail.position.y + tail.size.y)




static func _of8d4c6ca(_5: String) -> Texture2D:
	if _5.begins_with(_o05b73862):
		return Resources.get_item_icon(_5.substr(_o05b73862.length())) as Texture2D

	if _5.begins_with(_o01069fbd):
		var _6: String = _oc977a6fa % _5.substr(_o01069fbd.length())

		return load(_6) as Texture2D if ResourceLoader.exists(_6) else null

	return null


func _o72e29e90() -> Vector2:
	return tail.position + _oe69a52fa




func point_at(_7: Vector2) -> void :
	position = _7 - _o72e29e90()

	_o7cf9a61a()


func _o7cf9a61a() -> void :
	if bob_tween != null:
		bob_tween.kill()

	if Modules.GameSettings.reduced_effects:
		return

	var _8: float = position.y

	bob_tween = create_tween().set_loops()
	bob_tween.tween_property(self, "position:y", _8 - _of125f599, _ob11bf786).set_trans(Tween.TRANS_SINE)
	bob_tween.tween_property(self, "position:y", _8, _ob11bf786).set_trans(Tween.TRANS_SINE)





func _o70000ed0(_9: bool) -> void :
	var _10: float = _ocdd2f958 if _9 else 1.0

	for _11 in [body, tail, tick]:
		(_11 as CanvasItem).modulate.a = _10


func finish() -> void :
	if done:
		return

	done = true

	body.texture = _o0a43cfeb
	tail.texture = _ocbd2b521
	tick.visible = true

	_o6166226e = create_tween()
	_o6166226e.tween_interval(_o4e887df2)
	_o6166226e.tween_property(self, "modulate:a", 0.0, _o2df50a4d)
	_o6166226e.tween_callback(_oaab58eed)


func _oaab58eed() -> void :
	faded.emit()

	queue_free()
