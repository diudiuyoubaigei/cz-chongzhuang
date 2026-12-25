class_name AdventuringFavorElement

extends PanelContainer









@onready var name_label: Label = $"Content/Top/Name"


@onready var _o26470f53: Label = $"Content/Top/Favor"


@onready var tier_label: Label = $"Content/Top/Tier"


@onready var progress_bar: TextureProgressBar = $"Content/Bottom/Track/Progress"


@onready var progress_label: Label = $"Content/Bottom/Progress Label"


@onready var _od67df8f8: Label = $"Content/Bonus"


@onready var _obedf00fa: Label = $"Content/Next Reward"






var category: int = 0


var _o320bd94f: int = 0


var tasks_completed: int = 0


var tier: int = 0


var experience_bonus: int = 0






const TIER_THRESHOLDS: Array[int] = [0, 10000, 25000, 50000, 100000]


const _o4c4c9066: Color = Color(1, 0.85, 0.4, 1)






func update(favor: Dictionary) -> void :
	category = favor.get("category", 0)
	_o320bd94f = favor.get("favour_amount", 0)
	tasks_completed = favor.get("tasks_completed", 0)
	tier = favor.get("tier", 0)
	experience_bonus = favor.get("experience_bonus", 0)

	_ofe56edde()


func _ofe56edde() -> void :
	name_label.text = _o36322f67()
	_o26470f53.text = tr("ADVENTURING_FAVOR_AMOUNT") % [_o320bd94f]
	tier_label.text = _o0b1c691b()
	modulate = _od39368cf()

	_o042509ca()
	_o8a402b56()
	_ofb57a93c()


func _o042509ca() -> void :
	var current_threshold: int = _o9af5967b(tier)
	var next_threshold: int = _o1c55beff(tier)

	_o0151c268()


	if next_threshold <= current_threshold:
		progress_bar.value = progress_bar.max_value
		progress_label.text = _o0b1c691b()
		progress_label.add_theme_color_override("font_color", _o4c4c9066)
		return

	progress_bar.min_value = current_threshold
	progress_bar.max_value = next_threshold
	progress_bar.value = _o320bd94f
	progress_label.text = str(_o320bd94f) + " / " + str(next_threshold)
	progress_label.remove_theme_color_override("font_color")



func _o0151c268() -> void :
	var font: Font = progress_label.get_theme_font("font")
	var font_size: int = progress_label.get_theme_font_size("font_size")
	var top: int = TIER_THRESHOLDS[TIER_THRESHOLDS.size() - 1]
	var widest: float = 0.0

	for text in [str(top) + " / " + str(top), tr("ADVENTURING_TIER_EXALTED")]:
		widest = maxf(widest, font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x)


	progress_label.custom_minimum_size.x = ceilf(widest) + progress_label.get_theme_constant("outline_size") * 2


func _o8a402b56() -> void :
	if not _od67df8f8: return

	var bonus_text: String = _o9dec90b8()
	_od67df8f8.text = bonus_text
	_od67df8f8.visible = not bonus_text.is_empty()


func _ofb57a93c() -> void :
	if not _obedf00fa: return

	var next_text: String = _o892d4b8a()
	_obedf00fa.text = next_text
	_obedf00fa.visible = not next_text.is_empty()


func _o9dec90b8() -> String:
	if experience_bonus <= 0: return ""
	return tr("ADVENTURING_FAVOR_BONUS_XP") % [experience_bonus, _o36322f67()]


func _o892d4b8a() -> String:
	var next_tier: int = tier + 1


	if next_tier > Modules.AdventuringFavorTier.Exalted: return ""


	if next_tier == Modules.AdventuringFavorTier.Respected:
		return tr("ADVENTURING_FAVOR_NEXT_XP") % [2, _o36322f67()]


	if next_tier == Modules.AdventuringFavorTier.Honored:
		if category == Modules.AdventuringTaskCategory.Fetch:
			return tr("ADVENTURING_FAVOR_NEXT_ACHIEVEMENT") % [5]
		if category == Modules.AdventuringTaskCategory.Retrieval:
			return tr("ADVENTURING_FAVOR_NEXT_CLUE") % [5]
		return tr("ADVENTURING_FAVOR_NEXT_XP") % [3, _o36322f67()]


	if next_tier == Modules.AdventuringFavorTier.Exalted:
		if category == Modules.AdventuringTaskCategory.Fetch:
			return tr("ADVENTURING_FAVOR_NEXT_ACHIEVEMENT") % [10]
		if category == Modules.AdventuringTaskCategory.Retrieval:
			return tr("ADVENTURING_FAVOR_NEXT_CLUE") % [10]
		return tr("ADVENTURING_FAVOR_NEXT_XP") % [5, _o36322f67()]

	return ""


func _o9af5967b(tier_ordinal: int) -> int:
	if tier_ordinal < 0 or tier_ordinal >= TIER_THRESHOLDS.size(): return 0
	return TIER_THRESHOLDS[tier_ordinal]


func _o1c55beff(tier_ordinal: int) -> int:
	var next: int = tier_ordinal + 1
	if next >= TIER_THRESHOLDS.size(): return TIER_THRESHOLDS[TIER_THRESHOLDS.size() - 1]
	return TIER_THRESHOLDS[next]


func _o36322f67() -> String:
	return AdventuringElementFormatter._o36322f67(category)


func _o0b1c691b() -> String:
	match tier:
		Modules.AdventuringFavorTier.Neutral:
			return tr("ADVENTURING_TIER_NEUTRAL")
		Modules.AdventuringFavorTier.Friendly:
			return tr("ADVENTURING_TIER_FRIENDLY")
		Modules.AdventuringFavorTier.Respected:
			return tr("ADVENTURING_TIER_RESPECTED")
		Modules.AdventuringFavorTier.Honored:
			return tr("ADVENTURING_TIER_HONORED")
		Modules.AdventuringFavorTier.Exalted:
			return tr("ADVENTURING_TIER_EXALTED")
		_:
			return tr("ADVENTURING_TIER_NEUTRAL")


func _od39368cf() -> Color:
	match tier:
		Modules.AdventuringFavorTier.Neutral:
			return Color.WHITE
		Modules.AdventuringFavorTier.Friendly:
			return Color(0.6, 1.0, 0.6)
		Modules.AdventuringFavorTier.Respected:
			return Color(0.4, 0.8, 1.0)
		Modules.AdventuringFavorTier.Honored:
			return Color(0.8, 0.6, 1.0)
		Modules.AdventuringFavorTier.Exalted:
			return Color(1.0, 0.85, 0.4)
		_:
			return Color.WHITE
