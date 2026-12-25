extends GutTest














const _o805c9692: Array = [
	Modules.Effects.TurtleMode, Modules.Effects.DefensiveStance, Modules.Effects.BreakthroughCharge, 
	Modules.Effects.AdrenalineSurge, Modules.Effects.FullSprint, Modules.Effects.EternalVigil, 
	Modules.Effects.Berserk, Modules.Effects.HuntersMark, Modules.Effects.CrippleSlow, 
	Modules.Effects.PredatorsMark, Modules.Effects.Immobilize, Modules.Effects.Knockup, 
	Modules.Effects.ArmourShred, Modules.Effects.ArmourFrost, Modules.Effects.ArmourStone, 
	Modules.Effects.ArmourWind, Modules.Effects.ArmourFlame, Modules.Effects.Taunt, 
	Modules.Effects.WarCry, Modules.Effects.WellRested
]


const _o85d8b8c4: Array = [Modules.Effects.Taunt]


const _o4ebdf3f4: Array[String] = [
	"fr", "es", "nl", "id", "pt", "ro", "ru", "tl", "pl", "ar", "nb", "hi", "de", "ja", "it", "tr", "ko", "zh"
]


const _o5a2ece31: PackedScene = preload("res://resources/effect_bar_element.tscn")








func _o6598bb7a(effect: Modules.Effects) -> Array[String]:
	var key: String = String(Modules.Effects.keys()[effect]).to_upper()

	return [EffectBarElement._odac82f62 + key, EffectBarElement._ofdc8b2c9 + key]


func _oe3743d01() -> void :
	for effect in _o805c9692:
		assert_not_null(Utils._oa1d66526(effect), "%s has an icon" % Modules.Effects.keys()[effect])


func _o13760427() -> void :
	var saved_locale: String = TranslationServer.get_locale()
	var element: EffectBarElement = _o5a2ece31.instantiate() as EffectBarElement

	add_child_autofree(element)
	TranslationServer.set_locale("en")

	for effect in _o805c9692:
		if effect in _o85d8b8c4:
			continue

		for key in _o6598bb7a(effect):
			assert_ne(tr(key), key, key + " has English")

		var hover: String = element.describe(String(Modules.Effects.keys()[effect]), 12)

		assert_true(hover.contains(tr(_o6598bb7a(effect)[0])), "%s hovers with its name" % Modules.Effects.keys()[effect])

	TranslationServer.set_locale(saved_locale)


func _o9e42803b() -> void :
	var saved_locale: String = TranslationServer.get_locale()

	for locale in _o4ebdf3f4:

		Modules.ensure_locale_loaded(locale)
		TranslationServer.set_locale(locale)

		for effect in _o805c9692:
			if effect in _o85d8b8c4:
				continue

			for key in _o6598bb7a(effect):
				assert_ne(tr(key), key, "%s reads in %s" % [key, locale])

		assert_ne(tr("EFFECT_GROUP_ABILITIES"), "EFFECT_GROUP_ABILITIES", "the group reads in " + locale)

	TranslationServer.set_locale(saved_locale)


func _ofa995c0b() -> void :
	var listed: Array = []

	for group in CollectionLog._o6a9eb824:
		assert_ne(tr(group[0]), group[0], group[0] + " has a name")

		for effect in group[1]:
			var label: String = Modules.Effects.keys()[effect]

			assert_false(effect in listed, label + " is listed once")
			assert_not_null(Utils._oa1d66526(effect), label + " has an icon")
			assert_ne(tr(_o6598bb7a(effect)[0]), _o6598bb7a(effect)[0], label + " has a name")

			listed.append(effect)

	for effect in _o805c9692:
		if not effect in _o85d8b8c4:
			assert_true(effect in listed, "%s is in the Collection Log" % Modules.Effects.keys()[effect])
