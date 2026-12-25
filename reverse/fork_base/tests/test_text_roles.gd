extends GutTest









var saved_font_size: int = 1






const _ob78cac68: int = 3


const _oaf1af1e5: int = 0






func _o7594f807() -> void :
	saved_font_size = Modules.GameSettings.font_size


func _o8d502f94() -> void :
	Utils.apply_font_size(saved_font_size)


func _o283ca6cc() -> void :
	Utils.apply_font_size(TextConstants._o07e6816d)

	for role in TextConstants._o20a7bd03:
		for node in text_nodes(role):
			var size_name: StringName = &"normal_font_size" if node is RichTextLabel else &"font_size"

			assert_eq(node.get_theme_font_size(size_name), TextConstants._o20a7bd03[role], 
				"%s on a %s" % [role, node.get_class()])
			assert_eq(node.get_theme_color(&"font_outline_color"), Color.BLACK, "%s outline colour" % role)


func _o0557c703() -> void :
	Utils.apply_font_size(_ob78cac68)

	for role in TextConstants._o20a7bd03:
		var size: int = text_nodes(role)[0].get_theme_font_size(&"font_size")
		var expected: int = Utils._o60f989dd(role, _ob78cac68)

		assert_eq(size, expected, str(role))
		assert_true(size <= TextConstants._o10b8265e.get(role, expected), str(role))


func _o9e8598f5() -> void :
	assert_eq(Utils.get_font_size(_oaf1af1e5), Utils.get_font_size(TextConstants._o07e6816d))

	for role in TextConstants._o20a7bd03:

		if role != TextConstants._o384a2c2e:
			assert_true(Utils._o60f989dd(role, _oaf1af1e5) >= TextConstants._o35890846, str(role))





func text_nodes(role: StringName) -> Array[Control]:
	var nodes: Array[Control] = [Label.new(), Button.new(), RichTextLabel.new()]

	for node in nodes:
		node.theme_type_variation = role
		add_child_autofree(node)

	return nodes
