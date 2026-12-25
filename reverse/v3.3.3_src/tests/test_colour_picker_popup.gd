extends GutTest














var popup: ColourPickerPopup


var heard: Array = []






const _odf2c0594: String = "res://scenes/gui/abstracts/colour_picker_popup.tscn"
const _o2e0bb652: String = "res://scenes/gui/popups/guild/colour_picker.tscn"
const _o3ba89f1f: String = "res://scenes/gui/popups/boat/colour_picker.tscn"


const _oea562511: Color = Color(0.8, 0.25, 0.125, 0.625)






func _o7594f807() -> void :
	heard = []

	popup = _occb3b828(_odf2c0594)


func _o8d502f94() -> void :
	await wait_process_frames(1)




func _occb3b828(_0: String) -> ColourPickerPopup:
	var _1: Control = Control.new()

	add_child_autofree(_1)

	var _2: ColourPickerPopup = (load(_0) as PackedScene).instantiate() as ColourPickerPopup

	_1.add_child(_2)

	return _2




func record(_3: String) -> void :
	heard.append(_3)


func _o555960b8() -> void :
	assert_false(popup.presets_grid.visible, "the grid should wait for a caller to offer presets")
	assert_eq(popup.presets_grid.get_child_count(), 0, "no chip should be built before any is offered")


func _o48063419() -> void :
	popup._o1b55d365(Modules._o09c07747)

	assert_true(popup.presets_grid.visible, "offered presets should show the grid")
	assert_eq(popup.presets_grid.get_child_count(), Modules._o09c07747.size(), 
		"the grid should hold one chip per preset")

	for _4 in range(Modules._o09c07747.size()):
		var _5: GuildColourButton = popup.presets_grid.get_child(_4) as GuildColourButton
		var _6: ShaderMaterial = _5.colour.material as ShaderMaterial

		assert_eq(_6.get_shader_parameter("tint_colour"), Modules._o09c07747[_4], 
			"chip %d should wear its own preset" % _4)


func _o8b8f517d() -> void :
	var _7: Array[Color] = []

	popup._o1b55d365(Modules._o09c07747)
	popup._o1b55d365(_7)

	assert_false(popup.presets_grid.visible, "no presets should mean no grid")
	assert_eq(popup.presets_grid.get_child_count(), 0, "the old chips should be taken out")


func _o22eafdbf() -> void :
	popup._od582a82b(true)
	popup._oe7e49a83(_oea562511)

	assert_true(popup.channels.is_visible_in_tree(), "a player who may mix should see the channels")
	assert_true(popup.buttons.is_visible_in_tree(), "a mix should be confirmable")
	assert_true(popup.close_button.is_visible_in_tree(), "the corner close should be up")
	assert_false(popup._o02407d6b.is_visible_in_tree(), "nothing is locked, so nothing should say so")
	assert_false(popup._o06bf0ddf.is_visible_in_tree(), "a player who may mix needs no store route")


func _o82a06c0f() -> void :
	popup._od582a82b(false)
	popup._oe7e49a83(_oea562511)

	assert_true(popup._o02407d6b.is_visible_in_tree(), "the locked row should say why the channels are gone")
	assert_true(popup._o06bf0ddf.is_visible_in_tree(), "the locked row should offer the store")
	assert_true(popup._o90399460.is_visible_in_tree(), "the locked row should offer a way out")
	assert_false(popup.channels.is_visible_in_tree(), "a locked player should not see the channels")
	assert_false(popup.buttons.is_visible_in_tree(), "with nothing to pick there is nothing to confirm")
	assert_false(popup.close_button.is_visible_in_tree(), "the locked row carries its own Close")


func _oc3010f39() -> void :
	popup._o1b55d365(Modules._o09c07747)
	popup._od582a82b(false)
	popup._oe7e49a83(_oea562511)

	assert_true(popup.presets_grid.is_visible_in_tree(), "free presets should stay on offer")
	assert_true(popup.buttons.is_visible_in_tree(), "a picked preset should be confirmable")
	assert_true(popup._o02407d6b.is_visible_in_tree(), "the locked row should still explain the channels")
	assert_true(popup._o06bf0ddf.is_visible_in_tree(), "the store route should survive the presets")
	assert_false(popup.channels.is_visible_in_tree(), "custom colours should stay locked")
	assert_false(popup._o90399460.is_visible_in_tree(), "the confirm pair already offers the way out")


func _o3462dede() -> void :
	popup._od582a82b(false)
	popup._od582a82b(true)
	popup._oe7e49a83(_oea562511)

	assert_true(popup.channels.is_visible_in_tree(), "the channels should come back")
	assert_true(popup.buttons.is_visible_in_tree(), "the confirm pair should come back")
	assert_false(popup._o35bbad96.is_visible_in_tree(), "the locked row should go")


func _oacbe5ed6() -> void :
	popup._oe7e49a83(_oea562511)

	assert_true(popup.visible, "open_with should open the picker")
	assert_eq(popup.channels.colour, _oea562511, "the channels should describe the opening colour")
	assert_eq(int(popup.channels.sliders[0].value), _oea562511.r8, "red should sit on the colour")
	assert_eq(int(popup.channels.sliders[1].value), _oea562511.g8, "green should sit on the colour")
	assert_eq(int(popup.channels.sliders[2].value), _oea562511.b8, "blue should sit on the colour")
	assert_eq(int(popup.channels._o65ca913d.value), _oea562511.a8, "the intensity should ride the alpha")
	assert_eq(popup.channels.hex_field.text, "#" + _oea562511.to_html(false), "the hex field should read the colour")


func _oa76a360f() -> void :
	watch_signals(popup)

	popup._oe7e49a83(_oea562511)

	assert_signal_not_emitted(popup, "previewed", "opening should not repaint a caller's preview")


func _o2482981a() -> void :
	popup._oe7e49a83(_oea562511)

	watch_signals(popup)

	popup.channels.sliders[1].value = 128

	assert_signal_emitted(popup, "previewed", "a moved channel should be reported")

	var _8: Color = get_signal_parameters(popup, "previewed")[0]

	assert_eq(_8.g8, 128, "the moved channel should carry its new value")
	assert_eq(_8.r8, _oea562511.r8, "the other channels should hold")
	assert_eq(_8.a8, _oea562511.a8, "the intensity should hold")


func _oa4f8a3b0() -> void :
	popup._oe7e49a83(_oea562511)

	watch_signals(popup)

	popup.channels.hex_field.text_changed.emit("#00ff00")

	var _9: Color = get_signal_parameters(popup, "previewed")[0]

	assert_eq([_9.r8, _9.g8, _9.b8], [0, 255, 0], "the typed code should be reported")
	assert_eq(_9.a8, _oea562511.a8, "a code names no intensity, so it should hold")


func _ob7476e50() -> void :
	var _10: Color = Modules._o09c07747[3]

	popup._o1b55d365(Modules._o09c07747)
	popup._oe7e49a83(_oea562511)

	watch_signals(popup)

	(popup.presets_grid.get_child(3) as BaseButton).pressed.emit()


	assert_signal_emitted_with_parameters(popup, "previewed", [_10])
	assert_eq(popup.channels.colour, _10, "the channels should move onto the preset")


func _o4514aa82() -> void :
	popup._oe7e49a83(_oea562511)

	watch_signals(popup)

	popup.buttons.accept_button.pressed.emit()

	assert_signal_emitted(popup, "accepted", "confirming should be reported")
	assert_true(popup.visible, "the caller closes the picker, not the confirm button")


func _o63a056cc() -> void :
	popup._od582a82b(false)
	popup._oe7e49a83(_oea562511)

	watch_signals(popup)

	popup._o90399460.pressed.emit()

	assert_false(popup.visible, "Close should take the picker down")
	assert_signal_emitted(popup, "declined", "Close should be reported as a decline")
	assert_signal_not_emitted(popup, "membership_requested", "Close is not a trip to the store")


func _of5be1e6c() -> void :
	popup._od582a82b(false)
	popup._oe7e49a83(_oea562511)

	popup.declined.connect(record.bind("declined"))
	popup.membership_requested.connect(record.bind("membership_requested"))

	popup._o06bf0ddf.pressed.emit()

	assert_false(popup.visible, "the picker should be down before the store opens over its panel")
	assert_eq(heard, ["declined", "membership_requested"], "the decline should land before the store request")


func _od3d1ce0f() -> void :
	var _11: ColourPickerPopup = _occb3b828(_o2e0bb652)

	assert_not_null(_11, "the guild picker should be a ColourPickerPopup")
	assert_not_null(_11.preview.get_node_or_null("Stage/Swatch"), "the guild panel paints this swatch")
	assert_eq(_11._o02407d6b.text, "GUILD_COLOUR_MEMBERSHIP", "the guild explains its own lock")
	assert_eq(_11._o06bf0ddf.text, "VIEW_MEMBERSHIP", "the store route should be inherited")


func _o00d23612() -> void :
	var _12: ColourPickerPopup = _occb3b828(_o3ba89f1f)

	assert_not_null(_12, "the boat picker should be a ColourPickerPopup")

	for _13 in ["Rotate Left", "Stage/Hull", "Stage/Mast", "Rotate Right"]:
		assert_not_null(_12.preview.get_node_or_null(_13), "the shipyard reaches for %s" % _13)

	assert_eq(_12._o02407d6b.text, "SHIPYARD_PAINT_LOCKED", "the shipyard explains its own lock")
	assert_eq(_12._o06bf0ddf.text, "VIEW_MEMBERSHIP", "the store route should be inherited")
