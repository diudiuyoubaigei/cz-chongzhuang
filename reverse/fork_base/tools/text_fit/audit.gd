extends SceneTree




























var modules: Node


var utils: Node


var options: Dictionary = {}


var table: RefCounted


var stage: Control


var saved_locale: String = ""
var saved_font_size: int = 1


var default_font: Font


var font_names: Dictionary = {}


var _o90080a5a: Dictionary = {}


var hosts: Dictionary = {}


var _o0fec9e0f: Array = []
var node_records: Array = []






const LOCALES: Array[String] = [
	"en", "fr", "es", "nl", "id", "pt", "ro", "ru", "tl", "pl", "ar", "nb", "hi", "de", "ja", "it", "tr", "ko", "zh"
]


const _oac6a8570: Vector2 = Vector2(800, 450)


const _o0fd70c40: int = 4


const _oeea8de4e: int = 1


const _ob803214e: int = 2


const _ofabea641: int = 2


const _o491f1f69: int = 120


const _o2f298c29: float = 0.5


const _o7192ff83: int = 160


const _oc221d7e6: Dictionary = {
	"res://fonts/m5x7.ttf": "m5x7", 
	"res://fonts/monogram.ttf": "monogram", 
	"res://themes/fonts/cjk_ja.tres": "cjk_ja", 
	"res://fonts/kaetram_pixel_cjk_ja.ttf": "cjk_ja", 
	"res://themes/fonts/cjk_zh.tres": "cjk_zh", 
	"res://fonts/kaetram_pixel_cjk_zh.ttf": "cjk_zh", 
	"res://fonts/korean.ttf": "korean", 
}


const _oe49d4ef8: String = "्"






func run() -> void :
	parse_options()

	modules = root.get_node("Modules")
	utils = root.get_node("Utils")

	Engine.max_fps = 0

	saved_locale = modules.GameSettings.locale
	saved_font_size = modules.GameSettings.font_size
	modules.GameSettings.font_size = int(options.get("font-setting", _oeea8de4e))

	table = load("res://tools/text_fit/csv_table.gd").new()
	table._oaea2d05e()

	default_font = load("res://themes/default_font.tres")

	_o962489d9()

	stage = Control.new()
	stage.name = "TextFitStage"
	stage.position = Vector2.ZERO
	stage.size = _oac6a8570
	root.add_child(stage)

	await process_frame

	var _0: String = options.get("mode", "scenes")


	if _0 == "scenes":
		await _o9f494f81()
	elif _0 == "keys":
		run_keys()
	else:
		push_error("text_fit: unknown --mode=%s" % _0)

	_ocbc1733c()

	quit(0)


func parse_options() -> void :
	for _1 in OS.get_cmdline_user_args():
		var _2: String = _1.trim_prefix("--")
		var _3: PackedStringArray = _2.split("=", true, 1)

		options[_3[0]] = _3[1] if _3.size() > 1 else "true"


func _ocbc1733c() -> void :
	modules.GameSettings.font_size = saved_font_size
	modules._o702d64c5(saved_locale if not saved_locale.is_empty() else "en")




func apply(_4: String) -> void :
	modules._o702d64c5(_4)
	utils.apply_font_size(modules.GameSettings.font_size)





func _oe19af077(_5: String) -> int:
	apply(_5)

	return modules._o5d4807f9.default_font_size


func _o962489d9() -> void :
	for _6 in _oc221d7e6:
		var _7: Font = load(_6)

		for _8 in _7.get_rids():

			if not font_names.has(_8):
				font_names[_8] = _oc221d7e6[_6]


	var _9: Array[RID] = default_font.get_rids()

	if not _9.is_empty():
		font_names[_9[0]] = "m5x7"





func _odfa3af5d(_10: RID) -> String:
	if font_names.has(_10):
		return font_names[_10]


	if _10.is_valid():
		return "system:" + TextServerManager.get_primary_interface().font_get_name(_10)

	return "none"




func _o9f494f81() -> void :
	var _11: String = options.get("list", "")
	var _12: String = options.get("out", "")
	var _13: int = int(options.get("start", "0"))
	var _14: Array = options.get("locales", ",".join(LOCALES)).split(",")
	var _15: FileAccess = FileAccess.open(_11, FileAccess.READ)


	if _15 == null or _12.is_empty():
		push_error("text_fit: --list and --out are required in scenes mode")
		return

	var _16: PackedStringArray = _15.get_as_text().strip_edges().split("\n")

	_o7b7a36c2()

	_o0fec9e0f = options.get("styles", "").split(",", false)

	for _17 in range(_13, _16.size()):
		var _18: String = _16[_17].strip_edges()

		print("TEXT_FIT BEGIN %d %s" % [_17, _18])

		var _19: Dictionary = await _od5fc77aa(_18, _14)

		_19.index = _17
		_ocd48ef25(_12, JSON.stringify(_19))

		print("TEXT_FIT END %d" % _17)





func _ocd48ef25(_20: String, _21: String) -> void :
	var _22: FileAccess = FileAccess.open(_20, FileAccess.READ_WRITE)


	if _22 == null:
		_22 = FileAccess.open(_20, FileAccess.WRITE)
	else:
		_22.seek_end()

	_22.store_line(_21)
	_22.close()






func _od5fc77aa(_23: String, _24: Array) -> Dictionary:
	var _25: Dictionary = {"scene": _23, "status": "ok", "locales": {}}
	var _26: PackedScene = load(_23) as PackedScene


	if _26 == null:
		_25.status = "load_failed"
		return _25

	for _27 in _24:
		apply(_27)


		if hosts.has(_23):
			var _28: Array = await _o0a29d5c9(_26, hosts[_23])
			var _29: Control = _28[1]

			_25.host = hosts[_23][0].scene
			_25.host_width = snappedf(_29.size.x, 0.1)
			_25.locales[_27] = await measure(_29, _27)

			_28[0].queue_free()

			await process_frame

			continue

		var _30: Node = _26.instantiate()


		if _30 == null or not _30 is Control:
			_25.status = "not_control" if _30 != null else "instantiate_failed"
			_25.root_class = _30.get_class() if _30 != null else ""

			if _30 != null:
				_30.free()

			return _25

		stage.add_child(_30)

		var _31: Control = _30 as Control


		_31.visible = true

		for _32 in _o0fd70c40:
			await process_frame


		if not is_instance_valid(_31) or not _31.is_inside_tree():
			_25.status = "freed_itself"
			return _25

		_25.locales[_27] = await measure(_31, _27)

		_31.queue_free()

		await process_frame

	return _25


func _o7b7a36c2() -> void :
	var _33: String = options.get("hosts", "")


	if _33.is_empty():
		return

	var _34: Variant = JSON.parse_string(FileAccess.get_file_as_string(_33))


	if not _34 is Dictionary:
		push_error("text_fit: --hosts=%s is not a JSON object" % _33)
		return

	for _35 in _34.elements:
		hosts[_35] = _34.elements[_35]










func _o0a29d5c9(_36: PackedScene, _37: Array) -> Array:
	var _38: Control = (load(_37[0].scene) as PackedScene).instantiate() as Control
	var _39: Node = _38

	stage.add_child(_38)
	_38.visible = true

	for _40 in _o0fd70c40:
		await process_frame

	for _41 in _37.size():
		var _42: Dictionary = _37[_41]
		var _43: bool = _41 == _37.size() - 1


		if _42.has("instance"):
			_39 = _39.get_node(_42.instance)
			continue

		var _44: PackedScene = _36 if _43 else load(_37[_41 + 1].scene) as PackedScene
		var _45: Node = _44.instantiate()

		_39.get_node(_42.list).add_child(_45)
		_39 = _45

	var _46: Control = _39 as Control


	for _47 in _o0fd70c40:
		show_path(_46, _38)

		await process_frame

	return [_38, _46]





func show_path(_48: Node, _49: Node) -> void :
	var _50: Node = _48

	while _50 != null and _50 != stage:

		if _50 is CanvasItem:
			(_50 as CanvasItem).visible = true


		if _50 == _49:
			return

		_50 = _50.get_parent()










func measure(_51: Control, _52: String) -> Dictionary:
	var _53: Array = []
	var _54: Dictionary = {}
	var _55: Dictionary = {"measured": 0, "revealed": 0, "branches": 0}

	node_records = []
	_55.measured = _o06b94743(_51, _51, _52, _53, _54, "")

	for _56 in _o33b8e3ab(_51, _51, _54):
		await reveal(_51, _56, _52, _53, _54, _55, 1)

	var _57: Dictionary = {
		"font_size": modules._o5d4807f9.default_font_size, 
		"text_nodes": _55.measured, 
		"revealed_text_nodes": _55.revealed, 
		"hidden_text_nodes": count_unseen(_51, _54), 
		"branches": _55.branches, 
		"findings": _53, 
	}


	if _o0fec9e0f.has(_52):
		_57.nodes = node_records

	return _57










func reveal(_58: Control, _59: Control, _60: String, _61: Array, _62: Dictionary, 
		_63: Dictionary, _64: int) -> void :

	if not is_instance_valid(_59) or not _59.is_inside_tree() or _63.branches >= _o491f1f69:
		return

	_63.branches += 1
	_59.visible = true

	for _65 in _ob803214e:
		await process_frame


	if not is_instance_valid(_59):
		return

	_63.revealed += _o06b94743(_58, _59, _60, _61, _62, str(_58.get_path_to(_59)))


	if _64 < _ofabea641:
		for _66 in _o33b8e3ab(_58, _59, _62):
			await reveal(_58, _66, _60, _61, _62, _63, _64 + 1)

	if is_instance_valid(_59):
		_59.visible = false










func _o06b94743(_67: Control, _68: Control, _69: String, _70: Array, _71: Dictionary, 
		_72: String) -> int:
	var _73: int = 0
	var _74: Array[Node] = [_68]
	var _75: int = _70.size()

	_74.append_array(_68.find_children("*", "", true, false))

	for _76 in _74:

		if not _76 is Control or _71.has(_76.get_instance_id()):
			continue

		var _77: Control = _76 as Control


		if not _77.is_visible_in_tree():
			continue

		_71[_76.get_instance_id()] = true


		if _77 is Container:
			check_container(_67, _77, _70)

		var _78: String = _of665179f(_77)

		if _o0fec9e0f.has(_69):
			node_records.append(_odae8fcd0(_67, _77, _78, _72))


		if _78.strip_edges().is_empty():
			continue

		_73 += 1
		_o0eecbb08(_67, _77, _78, _69, _70)


	if not _72.is_empty():
		for _79 in range(_75, _70.size()):
			_70[_79].revealed = _72

	return _73








func _odae8fcd0(_80: Control, _81: Control, _82: String, _83: String) -> Dictionary:
	var _84: Rect2 = _81.get_global_rect()
	var _85: Dictionary = {
		"path": str(_80.get_path_to(_81)), 
		"class": _81.get_class(), 
		"rect": [snappedf(_84.position.x, 0.1), snappedf(_84.position.y, 0.1), snappedf(_84.size.x, 0.1), 
			snappedf(_84.size.y, 0.1)], 
	}


	if _82.strip_edges().is_empty():
		return _85

	var _86: String = "normal_font_size" if _81 is RichTextLabel else "font_size"
	var _87: LabelSettings = _81.label_settings if _81 is Label else null

	_85.revealed = _83
	_85.font_size = _87.font_size if _87 else _81.get_theme_font_size(_86)
	_85.outline = _87.outline_size if _87 else _81.get_theme_constant("outline_size")
	_85.outline_color = (_87.outline_color if _87 else _81.get_theme_color("font_outline_color")).to_html()
	var _88: String = "default_color" if _81 is RichTextLabel else "font_color"

	_85.font_color = (_87.font_color if _87 else _81.get_theme_color(_88)).to_html()
	_85.label_settings = _87 != null
	_85.variation = str(_81.theme_type_variation)

	return _85





func _of665179f(_89: Control) -> String:

	if _89 is Label or _89 is Button or _89 is RichTextLabel:
		return _89.get("text")

	return ""







func _o33b8e3ab(_90: Control, _91: Control, _92: Dictionary) -> Array[Control]:
	var _93: Array[Control] = []

	for _94 in _91.find_children("*", "Control", true, false):
		var _95: Control = _94 as Control
		var _96: Node = _95.get_parent()


		if _95.visible or not _96 is Control or not (_96 as Control).is_visible_in_tree():
			continue

		if _o0e9dcf3b(_95, _92):
			_93.append(_95)

	return _93






func _o0e9dcf3b(_97: Control, _98: Dictionary) -> bool:
	var _99: Array[Node] = [_97]

	_99.append_array(_97.find_children("*", "Control", true, false))

	for _100 in _99:
		if not _98.has(_100.get_instance_id()) and not _of665179f(_100 as Control).strip_edges().is_empty():
			return true

	return false






func count_unseen(_101: Control, _102: Dictionary) -> int:
	var _103: int = 0

	for _104 in _101.find_children("*", "Control", true, false):
		if not _102.has(_104.get_instance_id()) and not _of665179f(_104 as Control).strip_edges().is_empty():
			_103 += 1

	return _103








func _o0eecbb08(_105: Control, _106: Control, _107: String, _108: String, _109: Array) -> void :
	var _110: Rect2 = _106.get_global_rect()
	var _111: Dictionary = describe(_105, _106, _107, _108)


	if _106 is RichTextLabel:
		measure_rich(_105, _106 as RichTextLabel, _110, _111, _109)
		return

	var _112: Font = _106.get_theme_font("font")
	var _113: int = _106.get_theme_font_size("font_size")
	var _114: String = _o36b72537(_106, _107)
	var _115: Vector2 = _ode6cfc44(_106)
	var _116: float = _110.size.x - _115.x
	var _117: bool = _106.get("autowrap_mode") != TextServer.AUTOWRAP_OFF
	var _118: float = _ofdb37921(_114, _112, _113)
	var _119: bool = _106.get("clip_text") or _106.get("text_overrun_behavior") != TextServer.OVERRUN_NO_TRIMMING

	_111.shown = _114.left(_o7192ff83)
	_111.font_size = _113


	if not _117 and _118 > _116 + _o2f298c29:
		add_finding(_109, _111, "clipped" if _119 else "wider_than_rect", _118, _116)


	if _117:
		check_wrapped(_106, _114, _112, _113, _116, _111, _109)

	var _120: Rect2 = _o4055230d(_106, _110, _115, minf(_118, _116) if _119 or _117 else _118)

	_o37800c80(_105, _106, _120, _111, _109)
	_o4d15ac89(_106, _120, _111, _109)








func measure_rich(_121: Control, _122: RichTextLabel, _123: Rect2, _124: Dictionary, _125: Array) -> void :
	var _126: float = _122.get_content_height()
	var _127: float = _122.get_content_width()

	_124.shown = _122.get_parsed_text().left(_o7192ff83)
	_124.font_size = _122.get_theme_font_size("normal_font_size")


	if not _122.fit_content and _126 > _123.size.y + _o2f298c29:
		add_finding(_125, _124, "scrolls" if _122.scroll_active else "lines_cut", _126, _123.size.y)


	if _122.autowrap_mode == TextServer.AUTOWRAP_OFF and _127 > _123.size.x + _o2f298c29:
		add_finding(_125, _124, "wider_than_rect", _127, _123.size.x)

	var _128: Rect2 = Rect2(_123.position, Vector2(minf(_127, _123.size.x), minf(_126, _123.size.y)))

	_o37800c80(_121, _122, _128, _124, _125)
	_o4d15ac89(_122, _128, _124, _125)








func describe(_129: Control, _130: Control, _131: String, _132: String) -> Dictionary:
	var _133: String = _131 if table.has_key(_131) else ""
	var _134: String = "scene_key" if not _133.is_empty() else "literal"



	if _133.is_empty():
		_133 = table._oc425a1e7(_131, _132)

		if not _133.is_empty():
			_134 = "code_set" if _132 != "en" else "code_set_or_literal"

	return {
		"locale": _132, 
		"path": str(_129.get_path_to(_130)), 
		"class": _130.get_class(), 
		"key": _133, 
		"raw": _131.left(_o7192ff83), 
		"source": _134, 
		"en": table._o021a56b9(_133, "en").left(_o7192ff83) if not _133.is_empty() else "", 
		"autowrap": _130.get("autowrap_mode") if _130.get("autowrap_mode") != null else 0, 
		"clip_text": _130.get("clip_text") == true, 
		"overrun": _130.get("text_overrun_behavior") if _130.get("text_overrun_behavior") != null else 0, 
		"size_override": _130.has_theme_font_size_override("font_size") or _130.has_theme_font_size_override("normal_font_size"), 
		"min_width": _130.custom_minimum_size.x, 
		"in_container": _130.get_parent() is Container, 
		"rect": [snappedf(_130.get_global_rect().position.x, 0.1), snappedf(_130.get_global_rect().position.y, 0.1), 
			snappedf(_130.size.x, 0.1), snappedf(_130.size.y, 0.1)], 
	}






func _o36b72537(_135: Control, _136: String) -> String:
	var _137: String = _135.atr(_136)


	if _135 is Label and (_135 as Label).uppercase:
		_137 = _137.to_upper()

	return _137








func _ode6cfc44(_138: Control) -> Vector2:

	if _138 is Label:
		return _138.get_theme_stylebox("normal").get_minimum_size()

	var _139: Button = _138 as Button
	var _140: String = _139.text
	var _141: Node.AutoTranslateMode = _139.auto_translate_mode

	var _142: OptionButton = _139 as OptionButton
	var _143: bool = _142 != null and _142.fit_to_longest_item

	_139.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_DISABLED
	_139.text = ""


	if _143:
		_142.fit_to_longest_item = false

	var _144: Vector2 = _139.get_minimum_size()

	if _143:
		_142.fit_to_longest_item = true

	_139.text = _140
	_139.auto_translate_mode = _141

	return _144







func _ofdb37921(_145: String, _146: Font, _147: int) -> float:
	var _148: float = 0.0

	for _149 in _145.split("\n"):
		_148 = maxf(_148, _146.get_string_size(_149, HORIZONTAL_ALIGNMENT_LEFT, -1, _147).x)

	return _148










func check_wrapped(_150: Control, _151: String, _152: Font, _153: int, _154: float, _155: Dictionary, 
		_156: Array) -> void :

	if _150 is Label:
		var _157: Label = _150 as Label
		var _158: int = _157.get_line_count()
		var _159: int = _157.get_visible_line_count()

		if _159 < _158:
			var _160: float = _152.get_height(_153) + _157.get_theme_constant("line_spacing")
			var _161: Dictionary = add_finding(_156, _155, "lines_cut", _158 * _160, 
				_159 * _160)

			_161.lines_needed = _158
			_161.lines_fit = _159

	var _162: TextParagraph = TextParagraph.new()

	_162.add_string(_151, _152, _153)
	_162.width = maxf(_154, 1.0)
	_162.break_flags = TextServer.BREAK_MANDATORY | TextServer.BREAK_WORD_BOUND


	if _150.get("autowrap_mode") != TextServer.AUTOWRAP_WORD:
		_162.break_flags |= TextServer.BREAK_GRAPHEME_BOUND

	var _163: float = 0.0

	for _164 in _162.get_line_count():
		_163 = maxf(_163, _162.get_line_width(_164))

	if _163 > _154 + _o2f298c29:
		add_finding(_156, _155, "word_wider_than_rect", _163, _154)








func _o4055230d(_165: Control, _166: Rect2, _167: Vector2, _168: float) -> Rect2:
	var _169: int = _165.get("horizontal_alignment") if _165 is Label else _165.get("alignment")
	var _170: float = _166.position.x + _167.x / 2.0
	var _171: float = _166.size.x - _167.x
	var _172: float = _170


	if _169 == HORIZONTAL_ALIGNMENT_CENTER:
		_172 = _170 + (_171 - _168) / 2.0
	elif _169 == HORIZONTAL_ALIGNMENT_RIGHT:
		_172 = _170 + _171 - _168

	return Rect2(Vector2(_172, _166.position.y), Vector2(_168, _166.size.y))









func _o37800c80(_173: Node, _174: Control, _175: Rect2, _176: Dictionary, _177: Array) -> void :
	var _178: Control = _oe6c98849(_174)


	if _178 == null:
		return

	var _179: Rect2 = _178.get_global_rect()
	var _180: bool = not _178 is ScrollContainer
	var _181: float = maxf(_179.position.x - _175.position.x, _175.end.x - _179.end.x)
	var _182: float = 0.0


	if _180:
		_182 = maxf(_179.position.y - _175.position.y, _175.end.y - _179.end.y)

	var _183: float = maxf(_181, _182)

	if _183 > _o2f298c29:
		var _184: Dictionary = add_finding(_177, _176, "outside_frame", _183, 0.0)

		_184.axis = "x" if _181 >= _182 else "y"

		_184.frame = str(_173.get_path_to(_178)) if _173.is_ancestor_of(_178) or _178 == _173 else str(_178.name)
		_184.frame_class = _178.get_class()





func _oe6c98849(_185: Control) -> Control:
	var _186: Node = _185.get_parent()

	while _186 != null and _186 != stage:

		if _186 is Control and (_186 as Control).is_visible_in_tree() and (_186 as Control).size.x > 0.0:
			var _187: Control = _186 as Control

			if _187.clip_contents or _187 is Panel or _187 is PanelContainer\
			or _187 is NinePatchRect or _187 is TextureRect:
				return _187


			if _187 is ScrollContainer and (_187 as ScrollContainer).horizontal_scroll_mode == ScrollContainer.SCROLL_MODE_DISABLED:
				return _187

		_186 = _186.get_parent()

	return null








func _o4d15ac89(_188: Control, _189: Rect2, _190: Dictionary, _191: Array) -> void :
	var _192: float = maxf( - _189.position.x, _189.end.x - _oac6a8570.x)


	if not _o613314d6(_188):
		_192 = maxf(_192, maxf( - _189.position.y, _189.end.y - _oac6a8570.y))

	if _192 > _o2f298c29:
		add_finding(_191, _190, "off_viewport", _192, 0.0)





func _o613314d6(_193: Control) -> bool:
	var _194: Node = _193.get_parent()

	while _194 != null and _194 != stage:
		if _194 is ScrollContainer:
			return true

		_194 = _194.get_parent()

	return false









func check_container(_195: Control, _196: Control, _197: Array) -> void :
	var _198: Node = _196.get_parent()


	if _196 == _195 or not _198 is Control or _198 is Container:
		return

	var _199: Vector2 = _196.get_combined_minimum_size()
	var _200: Vector2 = (_198 as Control).size
	var _201: float = maxf(_199.x - _200.x, _199.y - _200.y)

	if _201 > _o2f298c29 and _200.x > 0.0:
		_197.append({
			"locale": modules.GameSettings.locale, 
			"path": str(_195.get_path_to(_196)), 
			"class": _196.get_class(), 
			"kind": "container_min_exceeds_parent", 
			"need": snappedf(maxf(_199.x, _199.y) if _199.x - _200.x < _199.y - _200.y else _199.x, 0.1), 
			"need_size": [_199.x, _199.y], 
			"parent_size": [_200.x, _200.y], 
			"over": snappedf(_201, 0.1), 
			"axis": "x" if _199.x - _200.x >= _199.y - _200.y else "y", 
		})









func add_finding(_202: Array, _203: Dictionary, _204: String, _205: float, _206: float) -> Dictionary:
	var _207: Dictionary = _203.duplicate()

	_207.kind = _204
	_207.need = snappedf(_205, 0.1)
	_207.available = snappedf(_206, 0.1)
	_207.over = snappedf(_205 - _206, 0.1) if _206 > 0.0 else snappedf(_205, 0.1)
	_202.append(_207)

	return _207




func run_keys() -> void :
	var _208: String = options.get("out", "")
	var _209: Array = table.values.keys()
	var _210: Dictionary = {}
	var _211: Dictionary = {}
	var _212: TextServer = TextServerManager.get_primary_interface()

	for _213 in LOCALES:
		var _214: int = _oe19af077(_213)
		var _215: Dictionary = {"font_size": _214, "chars_by_font": {}, "invalid_glyphs": 0, "invalid_chars": "", 
			"virama_total": 0, "virama_spacing": 0, "line_heights": {}, "overshoot_top": 0, "overshoot_bottom": 0, 
			"overshoot_top_chars": "", "overshoot_bottom_chars": "", "empty_cells": 0}

		for _216 in _209:
			var _217: String = table._o021a56b9(_216, _213)


			if _217.is_empty():
				_215.empty_cells += 1
				continue

			var _218: String = _217.replace("\n", " ")
			var _219: TextLine = TextLine.new()

			_219.add_string(_218, default_font, _214, _213)

			if not _210.has(_216):
				_210[_216] = {}

			_210[_216][_213] = roundi(_219.get_line_width())

			_o4472718c(_212, _219, _218, _215)

		_211[_213] = _215
		print("TEXT_FIT keys %s done (size %d)" % [_213, _214])

	var _220: FileAccess = FileAccess.open(_208, FileAccess.WRITE)

	_220.store_string(JSON.stringify({"locales": LOCALES, "per_locale": _211, "domains": table.domains, 
		"widths": _210}))
	_220.close()








func _o4472718c(_221: TextServer, _222: TextLine, _223: String, _224: Dictionary) -> void :
	var _225: RID = _222.get_rid()
	var _226: float = _222.get_line_ascent()
	var _227: float = _222.get_line_descent()
	var _228: String = str(roundi(_226 + _227))

	_224.line_heights[_228] = _224.line_heights.get(_228, 0) + 1

	for _229 in _221.shaped_text_get_glyphs(_225):
		var _230: String = _223.substr(_229.start, _229.end - _229.start)


		if _229.count > 0:
			var _231: String = _odfa3af5d(_229.font_rid)
			var _232: Dictionary = _224.chars_by_font

			if not _232.has(_231):
				_232[_231] = {}

			for _233 in _230:
				_232[_231][_233] = _232[_231].get(_233, 0) + 1


		if not _229.font_rid.is_valid() and _229.count > 0 and _230.strip_edges() != "":
			_224.invalid_glyphs += 1

			if not _224.invalid_chars.contains(_230) and _224.invalid_chars.length() < 200:
				_224.invalid_chars += _230




		if _229.count > 0 and _230.contains(_oe49d4ef8):
			_224.virama_total += 1

			if _230.ends_with(_oe49d4ef8) and _229.end < _223.length() and _ode2afd14(_223.unicode_at(_229.end)):
				_224.virama_spacing += 1

		_ofea59cf0(_221, _229, _230, _226, _227, _224)





func _ode2afd14(_234: int) -> bool:
	return (_234 >= 2325 and _234 <= 2361) or (_234 >= 2392 and _234 <= 2399)










func _ofea59cf0(_235: TextServer, _236: Dictionary, _237: String, _238: float, _239: float, 
		_240: Dictionary) -> void :

	if not _236.font_rid.is_valid() or _237.strip_edges().is_empty():
		return

	var _241: Vector2i = Vector2i(_236.font_size, 0)
	var _242: String = "%s:%d:%d" % [_236.font_rid.get_id(), _236.font_size, _236.index]

	if not _o90080a5a.has(_242):
		_235.font_render_glyph(_236.font_rid, _241, _236.index)

		var _243: Vector2 = _235.font_get_glyph_offset(_236.font_rid, _241, _236.index)
		var _244: Vector2 = _235.font_get_glyph_size(_236.font_rid, _241, _236.index)
		var _245: float = 1.0



		if _235.font_is_multichannel_signed_distance_field(_236.font_rid):
			_245 = (_235.font_get_msdf_pixel_range(_236.font_rid) + 1.0) * _236.font_size\
			/ _235.font_get_msdf_size(_236.font_rid)

		_o90080a5a[_242] = [_243.y + _245, _243.y + _244.y - _245]

	var _246: Array = _o90080a5a[_242]
	var _247: float = _246[0] + _236.offset.y
	var _248: float = _246[1] + _236.offset.y

	if - _247 > _238 + _o2f298c29:
		_240.overshoot_top += 1

		if not _240.overshoot_top_chars.contains(_237) and _240.overshoot_top_chars.length() < 120:
			_240.overshoot_top_chars += _237

	if _248 > _239 + _o2f298c29:
		_240.overshoot_bottom += 1

		if not _240.overshoot_bottom_chars.contains(_237) and _240.overshoot_bottom_chars.length() < 120:
			_240.overshoot_bottom_chars += _237




func _initialize() -> void :
	run.call_deferred()
