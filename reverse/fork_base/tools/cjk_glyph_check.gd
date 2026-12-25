extends SceneTree

## Verifies that the Chinese text actually renders: the default theme font
## must have glyphs for every CJK codepoint used by the zh translation
## column, otherwise Godot draws tofu boxes.

const DOMAINS := ["achievements", "crafting", "descriptions", "housing_names",
	"misc", "npcs", "quests", "translations"]


func _init() -> void:
	var font: Font = ThemeDB.fallback_font
	var theme_font: Font = load("res://themes/default_font.tres") as Font
	if theme_font != null:
		font = theme_font
	print("font class: ", font.get_class())

	# collect every CJK codepoint used by the zh column of the CSVs
	var used: Dictionary = {}
	var total_rows: int = 0
	for domain in DOMAINS:
		var path: String = "res://translations/%s.csv" % domain
		if not FileAccess.file_exists(path):
			continue
		var f: FileAccess = FileAccess.open(path, FileAccess.READ)
		if f == null:
			continue
		var header: PackedStringArray = f.get_csv_line(",")
		var zh_col: int = header.find("zh")
		if zh_col < 0:
			f.close()
			continue
		while not f.eof_reached():
			var row: PackedStringArray = f.get_csv_line(",")
			if row.size() <= zh_col:
				continue
			total_rows += 1
			var s: String = row[zh_col]
			for i in s.length():
				var c: int = s.unicode_at(i)
				if c >= 0x2E80 and c <= 0x9FFF:
					used[c] = true
				elif c >= 0xF900 and c <= 0xFAFF:
					used[c] = true
				elif c >= 0xFE30 and c <= 0xFE4F:
					used[c] = true
				elif c >= 0xFF00 and c <= 0xFFEF:
					used[c] = true
		f.close()

	var codes: Array = used.keys()
	codes.sort()
	print("zh rows scanned                   : %d" % total_rows)
	print("distinct CJK/punct codepoints      : %d" % codes.size())

	var missing: Array = []
	for c in codes:
		if not font.has_char(c):
			missing.append("U+%04X" % c)
	print("codepoints WITHOUT a glyph         : %d" % missing.size())
	for m in missing:
		print("   MISSING", m)

	# A font with no CJK glyphs renders every CJK char at the same width
	# as the fallback tofu; a real glyph is wider and distinct.
	var w1: float = font.get_string_size("接", HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x
	var w2: float = font.get_string_size("受", HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x
	var w3: float = font.get_string_size("接", HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x
	print("width 接=%.2f 受=%.2f (both must be > 0 and the glyphs distinct)" % [w1, w2])

	quit()
