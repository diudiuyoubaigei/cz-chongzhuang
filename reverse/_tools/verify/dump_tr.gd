extends SceneTree

## Dumps tr() lookups for a list of keys.
## Usage: godot --headless --path . --script dumptr.gd -- <keys.txt> <locale>

const DOMAINS := ["achievements", "crafting", "descriptions", "housing_names",
	"misc", "npcs", "quests", "translations"]


func _init() -> void:
	var argv: PackedStringArray = OS.get_cmdline_user_args()
	var keys_file: String = argv[0] if argv.size() > 0 else ""
	var locale: String = argv[1] if argv.size() > 1 else "en"

	var keys: PackedStringArray = []
	if not keys_file.is_empty() and FileAccess.file_exists(keys_file):
		for line in FileAccess.get_file_as_string(keys_file).split("\n"):
			var s: String = line.strip_edges()
			if not s.is_empty():
				keys.append(s)

	# Register ONLY the requested locale so no fallback can bleed in.
	for domain in DOMAINS:
		var path: String = "res://translations/%s.%s.translation" % [domain, locale]
		if not ResourceLoader.exists(path):
			print("MISSING_RESOURCE ", path)
			continue
		var t: Translation = load(path) as Translation
		if t == null:
			print("NOT_TRANSLATION ", path)
			continue
		TranslationServer.add_translation(t)
	TranslationServer.set_locale(locale)

	for k in keys:
		var v: String = TranslationServer.translate(k)
		print("KEY\t%s\t%s" % [k, v.replace("\n", "\\n")])

	quit()
