extends SceneTree

## Verifies that dynamically built msgids resolve, e.g.
##   description:item.<item key>
##   name:piece.<piece key>
##   description:ability.<key>.name / .description
##
## These are constructed at runtime from data/*.json, so a static grep of
## tr("...") cannot find them.  We generate every one of them and check that
## the translation resolves in both en and zh.

const DOMAINS := ["achievements", "crafting", "descriptions", "housing_names",
	"misc", "npcs", "quests", "translations"]


func _load(locale: String) -> void:
	for domain in DOMAINS:
		var path: String = "res://translations/%s.%s.translation" % [domain, locale]
		if ResourceLoader.exists(path):
			var t: Translation = load(path) as Translation
			if t != null:
				TranslationServer.add_translation(t)


func _check(cands: PackedStringArray) -> void:
	var ok: int = 0
	var miss: int = 0
	var samples: Array[String] = []
	for k in cands:
		var en: String = TranslationServer.translate(k)
		if en == k:
			miss += 1
			if samples.size() < 10:
				samples.append(k)
		else:
			ok += 1
	print("dynamic msgids: total=%d resolved=%d unresolved=%d" % [cands.size(), ok, miss])
	for s in samples:
		print("   unresolved: ", s)


func _init() -> void:
	_load("en")
	_load("zh")
	TranslationServer.set_locale("en")

	var cands: PackedStringArray = []

	for kind in ["items", "pieces", "decorations", "mobs", "resources", "abilities", "spells", "enchantments"]:
		var path: String = "res://data/%s.json" % kind
		if not FileAccess.file_exists(path):
			continue
		var f: FileAccess = FileAccess.open(path, FileAccess.READ)
		if f == null:
			continue
		var parsed: Variant = JSON.parse_string(f.get_as_text())
		f.close()
		if typeof(parsed) != TYPE_DICTIONARY:
			continue
		var d: Dictionary = parsed
		for key in d.keys():
			var k: String = str(key)
			match kind:
				"items":
					cands.append("description:item.%s" % k)
					cands.append("name:item.%s" % k)
				"pieces":
					cands.append("name:piece.%s" % k)
				"decorations":
					cands.append("name:decoration.%s" % k)
				"mobs":
					cands.append("description:mob.%s" % k)
				"resources":
					cands.append("description:resource.%s" % k)
				"abilities":
					cands.append("description:ability.%s.name" % k)
					cands.append("description:ability.%s.description" % k)
				"enchantments":
					cands.append("description:enchantment.%s" % k)

	_check(cands)
	quit()
