class_name Transition

extends CanvasLayer









@onready var animation: AnimationPlayer = $"Animation"


@onready var colour_rect: ColorRect = $"ColorRect"



@onready var status_label: Label = $"Status"


@onready var status_frame: Panel = $"Bar"


@onready var _odbbebeaa: TextureProgressBar = $"Bar/ProgressBar"







@export var start_from_black: bool = false





@export var fade_duration: float = 2.5








@export var wait_for_ready: bool = false


var completed: bool = true







var _o498b59b1: bool = false


var remaining_elements: int = 0


var _o743e20f0: int = 0



var covered: bool = false


var cover_tween: Tween


var _o37e1f8d3: int = 0



var _o0f9e2182: float = 0.0




var revealed: bool = false







const _o2e414e58: float = 6.0



const _o9556d339: float = 8.0


const _o6afd11f9: float = 1.5






signal transition_finished





signal blacked_out






signal revealing(seconds: float)







func _ready() -> void :
	if not start_from_black:
		return


	colour_rect.color = Color(0, 0, 0, 1)

	await get_tree().create_timer(fade_duration).timeout


	if revealed:
		return


	if wait_for_ready:
		Log.warning("World was not ready within %.1fs, revealing anyway." % fade_duration, "Transition")

	reveal()






func _o4009ba10() -> void :
	if not start_from_black or revealed:
		return

	reveal()


func reveal() -> void :
	revealed = true

	transition_finished.emit()









func _o6a23d225(_0: String = "") -> void :
	status_label.text = _0
	status_label.visible = not _0.is_empty()


	if _0.is_empty():
		status_frame.hide()




func _occ2e05a1(_1: float) -> void :
	if _1 < 0.0:
		status_frame.hide()

		return

	status_frame.show()
	_odbbebeaa.value = clampf(_1, 0.0, 1.0) * 100.0





func cover(_2: float) -> void :
	hold_cover()
	_odbff6718(1.0, _2)
	_o25fc812d(_o37e1f8d3)



func hold_cover() -> void :
	covered = true
	_o37e1f8d3 += 1




func uncover(_3: float) -> void :
	covered = false
	_o37e1f8d3 += 1

	_odbff6718(0.0, _3)

	revealing.emit(_3)





func _odbff6718(_4: float, _5: float) -> void :

	if cover_tween != null:
		cover_tween.kill()



	animation.stop(true)
	colour_rect.show()


	if _5 <= 0.0:
		colour_rect.color = Color(0, 0, 0, _4)
	else:
		cover_tween = create_tween()
		cover_tween.tween_property(colour_rect, "color", Color(0, 0, 0, _4), _5)


	if _4 <= 0.0:

		if cover_tween != null and _5 > 0.0:
			cover_tween.tween_callback(colour_rect.hide)
		else:
			colour_rect.hide()



func start(_6: bool = true, _7: bool = false, _8: bool = false, _9: int = 0) -> void :
	remaining_elements = _9
	_o498b59b1 = _6

	if _8:
		completed = false
		_o743e20f0 += 1


		if _9 > 0:
			watch_cycle(_o743e20f0)



	colour_rect.show()


	if _6 and _8 and not covered and _o0f9e2182 > 0.0:
		cover(_o0f9e2182)


	if covered:


		if _6 and cover_tween != null and cover_tween.is_running():
			cover_tween.finished.connect(handle_animation_player_animation_finished.bind("transition_to_black"), CONNECT_ONE_SHOT)

			return


		if cover_tween != null:
			cover_tween.kill()

		colour_rect.color = Color(0, 0, 0, 1)

		if _6:

			handle_animation_player_animation_finished.call_deferred("transition_to_black")

			return

		covered = false
		_7 = false

	if _6:
		colour_rect.color = Color(0, 0, 0, 0)
		animation.play("transition_to_black_fast" if _7 else "transition_to_black")
	else:
		var _10: StringName = &"transition_to_alpha_fast" if _7 else &"transition_to_alpha"

		colour_rect.color = Color(0, 0, 0, 1)
		animation.play(_10)

		revealing.emit(animation.get_animation(_10).length)



func toggle() -> void :
	if remaining_elements < 1:
		return

	remaining_elements -= 1

	if remaining_elements < 1 and not completed and not _o20fb5ac5():
		transition_finished.emit()



func watch_cycle(_11: int) -> void :
	await get_tree().create_timer(_o2e414e58).timeout


	if _11 != _o743e20f0 or completed or remaining_elements < 1:
		return

	Log.error("Transition cycle timed out waiting for " + str(remaining_elements) + " element(s), failing open.", "Transition")

	remaining_elements = 0
	transition_finished.emit()





func _o25fc812d(_12: int) -> void :
	await get_tree().create_timer(_o9556d339).timeout


	if _12 != _o37e1f8d3 or not covered or not completed:
		return

	Log.warning("No teleport followed a camera path's fade, lifting it.", "Transition")

	uncover(_o6afd11f9)


func _o06894d28() -> bool:
	return not completed


func _offc6b028() -> bool:
	return _o498b59b1


func _o005e9a57() -> bool:
	return covered or _o498b59b1


func _o20fb5ac5() -> bool:
	return animation.is_playing()


func handle_animation_player_animation_finished(_13: String) -> void :
	if _13.begins_with("transition_to_black"):
		blacked_out.emit()

		if remaining_elements < 1:
			transition_finished.emit()
	elif _13.begins_with("transition_to_alpha"):
		completed = true


		colour_rect.hide()
