extends GutTest










const _o79594227: String = "res://themes/default_theme.tres"





func _o3008763d() -> void :
	var _0: Theme = load(_o79594227) as Theme

	assert_true(_0.has_stylebox("focus", "RichTextLabel"), "the theme sets the focus style itself")
	assert_true(_0.get_stylebox("focus", "RichTextLabel") is StyleBoxEmpty, "and it draws nothing")
