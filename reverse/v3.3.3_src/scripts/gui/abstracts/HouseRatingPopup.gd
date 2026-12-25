class_name HouseRatingPopup

extends MenuPopup













@onready var average_stars: RatingStars = $"Frame/Container/Content/Body/Average/Row/Stars"


@onready var average_label: Label = $"Frame/Container/Content/Body/Average/Row/Value"


@onready var star_buttons: Array[TextureButton] = [
	$"Frame/Container/Content/Body/Stars/Star1", 
	$"Frame/Container/Content/Body/Stars/Star2", 
	$"Frame/Container/Content/Body/Stars/Star3", 
	$"Frame/Container/Content/Body/Stars/Star4", 
	$"Frame/Container/Content/Body/Stars/Star5"
]


@onready var star_fills: Array[AnimatedSpriteSheet] = [
	$"Frame/Container/Content/Body/Stars/Star1/Fill", 
	$"Frame/Container/Content/Body/Stars/Star2/Fill", 
	$"Frame/Container/Content/Body/Stars/Star3/Fill", 
	$"Frame/Container/Content/Body/Stars/Star4/Fill", 
	$"Frame/Container/Content/Body/Stars/Star5/Fill"
]


@onready var hint_row: PopupRow = $"Frame/Container/Content/Body/Hint"






var _of882a695: int = 0


var hovered: int = 0


var locked: int = 0


var pending: bool = false


var _o35dbd4f5: int = 0


var _oc216676d: float = 0.0
var total: int = 0


var average_shown: float = 0.0


var motion: Tween = null






const _oaf7239ec: float = 0.03
const _od5768dd9: float = 1.2
const _o9154ca8c: float = 0.06


const _oae1d49c3: float = 0.06


const _o02a4c205: float = 0.45
const _o5ec8a476: float = 0.9


const _o54c7ccc7: int = 5000


const _o13ecdce8: Color = Color(0.961, 0.835, 0.212, 1.0)


const _o80f17407: Color = Color(1.0, 0.6, 0.6, 1.0)
const _o29229f68: Color = Color.WHITE






signal rated(rating: int)






func _ready() -> void :
	super._ready()

	for index in star_buttons.size():
		var star: TextureButton = star_buttons[index]

		star.pivot_offset = star.custom_minimum_size / 2.0
		star.mouse_entered.connect(_o79de9745.bind(index + 1))
		star.focus_entered.connect(_o79de9745.bind(index + 1))
		star.mouse_exited.connect(_o02fc281f)
		star.pressed.connect(_o7c35d6a8.bind(index + 1))

		star_fills[index].finished.connect(_o297a27eb.bind(index))

	set_process(false)






func _oabc4109e(house_average: float, house_total: int, current: int) -> void :
	stop_motion()

	pending = false
	hovered = 0
	locked = 0
	_of882a695 = current
	_oc216676d = house_average
	total = house_total

	show_average(_oc216676d)
	refresh_stars()

	if current > 0:
		set_hint(tr("HOUSING_RATE_CURRENT") % current)
	else:
		set_hint(tr("HOUSING_RATE_HINT"))

	open()



func _od6701b60() -> int:
	if pending or (locked > 0 and hovered == 0):
		return locked

	if hovered > 0:
		return hovered

	return _of882a695




func _o79de9745(rating: int) -> void :
	if pending:
		return

	var before: int = _od6701b60()

	hovered = rating

	refresh_stars(before)


func _o02fc281f() -> void :
	if pending:
		return

	hovered = 0

	refresh_stars()





func _o7c35d6a8(rating: int) -> void :
	if pending:
		return

	if rating == _of882a695:
		set_hint(tr("HOUSING_RATE_SAME"))

		return

	locked = rating
	hovered = 0
	pending = true
	_o35dbd4f5 = Time.get_ticks_msec()

	_o724016c8(rating)
	set_hint(tr("HOUSING_RATE_SENDING"))
	set_process(true)

	rated.emit(rating)







func _o258a4426(house_average: float, house_total: int, rating: int) -> void :
	var from: float = average_shown

	_oc216676d = house_average
	total = house_total

	if not pending or rating <= 0:
		show_average(_oc216676d)

		return

	pending = false
	_of882a695 = rating
	locked = rating

	set_process(false)
	set_hint(tr("HOUSING_RATE_THANKS"))
	_o18c77193(from)





func _oe13acf27(message: String) -> bool:
	if not pending:
		return false

	unlock()
	set_hint(Utils._o21becd7d(message), _o80f17407)

	return true





func check_timeout(now: int) -> bool:
	if not pending or now - _o35dbd4f5 < _o54c7ccc7:
		return false

	Log.warning("No answer to a house rating after %d ms." % _o54c7ccc7, "Housing")

	unlock()
	set_hint(tr("HOUSING_RATE_NO_REPLY"), _o80f17407)

	return true


func unlock() -> void :
	pending = false
	locked = 0

	set_process(false)
	stop_motion()
	refresh_stars()




func refresh_stars(before: int = -1) -> void :
	var shown: int = _od6701b60()

	for index in star_buttons.size():
		star_buttons[index].texture_normal = RatingStars._o28f15dea if index < shown else RatingStars._of361e225


		if before >= 0 and index >= before and index < shown:
			pop_star(star_buttons[index], (index - before) * _oaf7239ec)





func pop_star(star: TextureButton, delay: float) -> void :
	if Modules.GameSettings.reduced_effects:
		return

	var pop: Tween = star.create_tween()

	pop.tween_interval(delay)
	pop.tween_property(star, "scale", Vector2.ONE * _od5768dd9, _o9154ca8c)
	pop.tween_property(star, "scale", Vector2.ONE, _o9154ca8c)




func _o724016c8(count: int) -> void :
	if Modules.GameSettings.reduced_effects:
		refresh_stars()

		return

	stop_motion()

	motion = create_tween()

	for index in count:
		star_buttons[index].texture_normal = RatingStars._of361e225

		motion.tween_callback(_o49ed1a1a.bind(index))
		motion.tween_interval(_oae1d49c3)




func _o49ed1a1a(index: int) -> void :
	star_fills[index].show()
	star_fills[index]._o51de6544()




func _o297a27eb(index: int) -> void :
	star_fills[index].hide()

	star_buttons[index].texture_normal = RatingStars._o28f15dea if index < _od6701b60() else RatingStars._of361e225




func _o18c77193(from: float) -> void :
	stop_motion()

	if Modules.GameSettings.reduced_effects:
		show_average(_oc216676d)
	else:
		average_label.modulate = _o13ecdce8

	motion = create_tween()

	if not Modules.GameSettings.reduced_effects:
		motion.tween_method(show_average, from, _oc216676d, _o02a4c205)
		motion.tween_property(average_label, "modulate", Color.WHITE, _o02a4c205 / 2.0)

	motion.tween_interval(_o5ec8a476)
	motion.tween_callback(close)




func show_average(value: float) -> void :
	average_shown = value

	if total <= 0:
		average_stars._o12df480a(0.0)
		average_label.text = tr("NO_RATINGS_YET")

		return

	average_stars._o12df480a(value)
	average_label.text = "%.1f (%s)" % [value, Utils._o1d4231fd(total)]





func set_hint(text: String, colour: Color = _o29229f68) -> void :
	hint_row.text = text
	hint_row.label.add_theme_color_override("font_color", colour)


func stop_motion() -> void :
	if motion:
		motion.kill()

	motion = null

	average_label.modulate = Color.WHITE

	for fill in star_fills:
		fill.hide()


func close() -> void :
	stop_motion()
	set_process(false)

	super.close()




func _process(_delta: float) -> void :
	check_timeout(Time.get_ticks_msec())
