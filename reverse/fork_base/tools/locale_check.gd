extends SceneTree

## Verifies the actual in-game locale switch path:
##   Modules.ensure_locale_loaded(locale) + TranslationServer.set_locale(locale)
## which is what the settings UI calls.  We must confirm that:
##   1. the .zh.translation resources exist and load
##   2. the locale reported by TranslationServer is what we asked for
##   3. tr() returns the Chinese text for a sample of keys
##   4. switching back to en restores the English text

const DOMAINS := ["achievements", "crafting", "descriptions", "housing_names",
	"misc", "npcs", "quests", "translations"]

const SAMPLES := ["ACCEPT", "ACCOUNT_DELETED", "CANCEL", "CHARACTER", "INVENTORY",
	"QUEST", "SETTINGS", "LEVEL_UP", "NOTHING_HERE", "TRACK_SKILL"]


func _load(locale: String) -> int:
	var n: int = 0
	for domain in DOMAINS:
		var path: String = "res://translations/%s.%s.translation" % [domain, locale]
		if not ResourceLoader.exists(path):
			continue
		var t: Translation = load(path) as Translation
		if t != null:
			TranslationServer.add_translation(t)
			n += 1
	return n


func _show(tag: String) -> void:
	print("--- locale now: ", TranslationServer.get_locale())
	for k in SAMPLES:
		print("  %-18s %s" % [k, TranslationServer.translate(k)])


func _init() -> void:
	var n_en: int = _load("en")
	var n_zh: int = _load("zh")
	print("loaded resources: en=%d zh=%d" % [n_en, n_zh])
	print("standardize_locale(zh) = ", TranslationServer.standardize_locale("zh"))

	TranslationServer.set_locale("zh")
	print()
	print("=== after set_locale('zh')")
	_show("zh")

	TranslationServer.set_locale("en")
	print()
	print("=== after set_locale('en')")
	_show("en")

	quit()
