class_name AdventuringOfferElement

extends Button








@onready var category_icon: TextureRect = $"Content/Category Icon"


@onready var name_label: Label = $"Content/Info/Name"


@onready var description_label: Label = $"Content/Info/Description"


@onready var rewards_label: Label = $"Content/Rewards/Text"






var offer_index: int = 0


var task_key: String = ""


var category: int = 0


var target_key: String = ""


var required_count: int = 0


var featured: bool = false


var timed: bool = false


var time_limit: int = 0


var bonus_multiplier: float = 1.0


var preview_experience: int = 0


var preview_tokens: int = 0


var _o8ff2b3f5: int = 0


var group_task: bool = false


var weekly_challenge: bool = false


var monthly_challenge: bool = false


var chain_key: String = ""


var chain_step: int = 0


var chain_length: int = 0


var gradient_shader: ShaderMaterial = null


var pulse_tween: Tween = null






const _oafba416c: Color = Color(0.7, 1.0, 0.7)
const _o2d739da2: Color = Color(0.8, 1.0, 0.8)
const _o67965884: Color = Color(0.5, 0.85, 0.5)


const _o3716142e: Color = Color(0.7, 1.0, 1.0)
const _o3c08f378: Color = Color(0.8, 1.0, 1.0)
const _o5a5c0c6a: Color = Color(0.5, 0.85, 0.85)


const _oa040d86e: Color = Color(0.8, 1.0, 0.8)
const _o0336dd2e: Color = Color(1.0, 0.95, 0.7)
const _oc16d4423: Color = Color(0.8, 1.0, 0.8)


const _o643651b8: float = 0.8


const _o56184262: float = 100.0






signal accept_pressed






func update(offer: Dictionary, index: int) -> void :
	offer_index = index
	task_key = offer.task_key
	category = offer.category
	target_key = offer.target_key
	required_count = offer.required_count
	featured = offer.featured
	timed = offer.get("timed", false)
	time_limit = offer.get("time_limit", 0)
	bonus_multiplier = offer.bonus_multiplier
	preview_experience = offer.preview_experience
	preview_tokens = offer.preview_tokens
	_o8ff2b3f5 = offer.preview_favour
	group_task = offer.get("group_task", false)
	weekly_challenge = offer.get("weekly_challenge", false)
	monthly_challenge = offer.get("monthly_challenge", false)
	chain_key = offer.get("chain_key", "")
	chain_step = offer.get("chain_step", 0)
	chain_length = offer.get("chain_length", 0)

	_ofe56edde()


func _ofe56edde() -> void :
	var target_name: String = AdventuringElementFormatter._odd1b320c(target_key)

	name_label.text = target_name
	description_label.text = _od7516c17()

	_ofe0e6691()


	if monthly_challenge:
		modulate = _oafba416c
		material = null
		_oe6bb4389()
	elif weekly_challenge:
		modulate = _o3716142e
		material = null
		_oe6bb4389()
	elif featured and timed:
		stop_pulse_animation()
		modulate = Color.WHITE
		if not gradient_shader:
			gradient_shader = ShaderMaterial.new()
			gradient_shader.shader = preload("res://shaders/gradient_tint.gdshader")
		gradient_shader.set_shader_parameter("color_left", _o0336dd2e)
		gradient_shader.set_shader_parameter("color_right", _oc16d4423)
		material = gradient_shader
	elif featured:
		stop_pulse_animation()
		modulate = AdventuringElementFormatter._o74f42669
		material = null
	elif timed:
		stop_pulse_animation()
		modulate = _oa040d86e
		material = null
	elif group_task:
		stop_pulse_animation()
		modulate = AdventuringElementFormatter._oa9729f76
		material = null
	else:
		stop_pulse_animation()
		modulate = Color.WHITE
		material = null

	if category in Resources._o7f13c891:
		category_icon.texture = Resources._o7f13c891[category]


func _ofe0e6691() -> void :
	if not rewards_label:
		return

	var first_row: Array = []

	if preview_experience > 0:
		first_row.append(tr("ADVENTURING_REWARD_XP") % [preview_experience])

	if preview_tokens > 0:
		first_row.append(tr("ADVENTURING_REWARD_TOKENS") % [preview_tokens])

	var second_row: String = ""
	var bonus_percent: int = int((bonus_multiplier - 1.0) * _o56184262)



	if bonus_multiplier > 1.0 and not timed:
		if _o8ff2b3f5 > 0:
			second_row = tr("ADVENTURING_REWARD_FAVOUR_BONUS") % [_o8ff2b3f5, bonus_percent]
		else:
			second_row = tr("ADVENTURING_REWARD_BONUS") % [bonus_percent]
	elif _o8ff2b3f5 > 0:
		second_row = tr("ADVENTURING_REWARD_FAVOUR") % [_o8ff2b3f5]

	rewards_label.text = ", ".join(first_row)

	if second_row != "":
		rewards_label.text += "\n" + second_row


	if timed and time_limit > 0:
		var time_string: String = Utils._of3bb28bf(time_limit)
		var time_text: String = tr("ADVENTURING_TIME_LIMIT") % [time_string]

		if bonus_multiplier > 1.0:
			time_text = tr("ADVENTURING_TIME_LIMIT_BONUS") % [time_string, bonus_percent]

		rewards_label.text += "\n" + time_text


func _o36322f67() -> String:
	return AdventuringElementFormatter._o36322f67(category)


func _od7516c17() -> String:
	var target_name: String = AdventuringElementFormatter._odd1b320c(target_key)
	var base_description: String = ""

	match category:
		Modules.AdventuringTaskCategory.Killing:
			base_description = tr("ADVENTURING_TASK_KILLING") % [required_count, target_name]
		Modules.AdventuringTaskCategory.Gathering:
			base_description = tr("ADVENTURING_TASK_GATHERING") % [required_count, target_name]
		Modules.AdventuringTaskCategory.Processing:
			base_description = tr("ADVENTURING_TASK_PROCESSING") % [required_count, target_name]
		Modules.AdventuringTaskCategory.Fetch:
			base_description = tr("ADVENTURING_TASK_FETCH") % [required_count, target_name]
		Modules.AdventuringTaskCategory.Retrieval:
			base_description = tr("ADVENTURING_TASK_RETRIEVE") % [target_name]
		_:
			base_description = tr("ADVENTURING_TASK_GENERIC") % [required_count, target_name]



	if chain_length > 0:
		base_description = tr("ADVENTURING_TASK_CHAIN_STEP") % [base_description, chain_step, chain_length]

	if group_task:
		base_description = tr("ADVENTURING_TASK_GROUP") % [base_description]

	if monthly_challenge:
		base_description = tr("ADVENTURING_TASK_MONTHLY") % [base_description]
	elif weekly_challenge:
		base_description = tr("ADVENTURING_TASK_WEEKLY") % [base_description]

	return base_description


func _oe6bb4389() -> void :
	stop_pulse_animation()

	pulse_tween = create_tween()
	pulse_tween.set_loops()

	var bright: Color
	var dim: Color

	if monthly_challenge:
		bright = _o2d739da2
		dim = _o67965884
	else:
		bright = _o3c08f378
		dim = _o5a5c0c6a

	pulse_tween.tween_property(self, "modulate", bright, _o643651b8).set_ease(Tween.EASE_IN_OUT)
	pulse_tween.tween_property(self, "modulate", dim, _o643651b8).set_ease(Tween.EASE_IN_OUT)


func stop_pulse_animation() -> void :
	if pulse_tween and pulse_tween.is_valid():
		pulse_tween.kill()
		pulse_tween = null


func _pressed() -> void :
	accept_pressed.emit()
