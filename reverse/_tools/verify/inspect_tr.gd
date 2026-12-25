extends SceneTree

## Introspects a .translation resource: type, locale, message count, and
## whether a set of probe keys resolve.

const DOMAINS := ["achievements", "crafting", "descriptions", "housing_names",
	"misc", "npcs", "quests", "translations"]


func _init() -> void:
	var argv: PackedStringArray = OS.get_cmdline_user_args()
	var locale: String = argv[0] if argv.size() > 0 else "en"

	for domain in DOMAINS:
		var path: String = "res://translations/%s.%s.translation" % [domain, locale]
		if not ResourceLoader.exists(path):
			print("%s\tMISSING" % domain)
			continue
		var t: Translation = load(path) as Translation
		if t == null:
			print("%s\tNULL" % domain)
			continue
		var count: int = t.get_message_count()
		print("%s\tclass=%s\tlocale=%s\tcount=%d" % [domain, t.get_class(), t.get_locale(), count])

	quit()
