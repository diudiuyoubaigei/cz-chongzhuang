extends GutTest










var panel: AccountTypeSelection
var prompt: Prompt






const _o93b33c7f: String = "res://scenes/gui/elements/account_type_selection.tscn"
const _od2636097: String = "res://scenes/gui/elements/prompt.tscn"


const _o6dc64f83: String = "res://translations/translations.csv"
const _o9606008f: String = "res://translations/quests.csv"


const ARCH: String = "tutorial:ARCH"
const ARCH_CONFIRM: String = "tutorial:ARCH_CONFIRM"


const GREEN: StyleBox = preload("res://styles/simple_buttons/button_green.tres")






func _o7594f807() -> void :
	panel = (load(_o93b33c7f) as PackedScene).instantiate() as AccountTypeSelection
	prompt = (load(_od2636097) as PackedScene).instantiate() as Prompt

	add_child_autofree(panel)
	add_child_autofree(prompt)





func _o77eee87a(path: String, key: String) -> PackedStringArray:
	var file: FileAccess = FileAccess.open(path, FileAccess.READ)

	while not file.eof_reached():
		var row: PackedStringArray = file.get_csv_line()


		if row.size() > 1 and row[0] == key:
			return row.slice(1)

	return PackedStringArray()





func fits(label: Label, frame: Control) -> bool:
	var inner: Rect2 = frame.get_global_rect().grow(-4.0)

	return label.get_visible_line_count() >= label.get_line_count() and inner.encloses(label.get_global_rect())



func _o4425afa5() -> void :
	for type in AccountTypeSelection._o830c704d:
		panel.handle_selection(type)
		panel.handle_confirm()

		assert_eq(panel.confirmation_info_label.text, tr(AccountTypeSelection._o830c704d[type]))

	assert_eq(panel.confirmation.title_label.text, "ACCOUNT_TYPE")
	assert_eq(panel.confirmation_buttons.accept_button.text, "CONFIRM")
	assert_eq(panel.confirmation_buttons.decline_button.text, "CANCEL")
	assert_eq(panel.confirmation_buttons.accept_button.get_theme_stylebox("normal"), GREEN, "the confirm is green")
	assert_eq(prompt.accept_button.get_theme_stylebox("normal"), GREEN, "as the arch's accept is")
	assert_eq(panel.confirmation_buttons.accept_button.custom_minimum_size.x, prompt.accept_button.custom_minimum_size.x, 
		"and as wide")


func _o49a95f0b() -> void :
	assert_eq(_o77eee87a(_o6dc64f83, "ACCOUNT_CONFIRM_NORMAL")[0], "You have chosen a Normal Account. This means you can "
		+ "trade, team up, use the bank, and perform all activities in Kaetram. Are you sure you want to proceed? This "
		+ "cannot be changed.")

	for type in AccountTypeSelection._o830c704d:
		var wordings: PackedStringArray = _o77eee87a(_o6dc64f83, AccountTypeSelection._o830c704d[type])

		assert_eq(wordings.size(), 19, AccountTypeSelection._o830c704d[type])
		assert_false("" in wordings, "every language has it")

	assert_eq(_o77eee87a(_o6dc64f83, "ACCOUNT_CONFIRM_NOT_REALLY").size(), 0, "no Not Really left")


func _o367edae9() -> void :
	assert_eq(_o77eee87a(_o9606008f, ARCH_CONFIRM), _o77eee87a(_o6dc64f83, "ACCOUNT_CONFIRM_NORMAL"))


func _o8002df79() -> void :
	prompt.display({"key": "tutorial", "type": Modules.PromptType.Quest, "text": ARCH + ";title=ACCOUNT_TYPE", 
		"accept_text": "CONTINUE", "decline_text": "tutorial:GO_BACK", "hide_accept": false, "hide_decline": false})

	assert_eq(prompt.title_label.text, tr("ACCOUNT_TYPE"))
	assert_eq(prompt.accept_button.text, "CONTINUE")
	assert_eq(prompt.decline_button.text, tr("tutorial:GO_BACK"))
	assert_string_starts_with(_o77eee87a(_o9606008f, ARCH)[0], "You have not chosen an account type.")


func _oee2324ee() -> void :
	panel.handle_confirm()

	for type in AccountTypeSelection._o830c704d:
		var wordings: PackedStringArray = _o77eee87a(_o6dc64f83, AccountTypeSelection._o830c704d[type])

		for index in wordings.size():
			panel.confirmation_info_label.text = wordings[index]

			await wait_frames(2)

			assert_true(fits(panel.confirmation_info_label, panel.confirmation.frame), "%s, column %d" %
				[AccountTypeSelection._o830c704d[type], index])


func _ofa3a9849() -> void :
	prompt.display({"key": "tutorial", "type": Modules.PromptType.Quest, "text": ARCH + ";title=ACCOUNT_TYPE", 
		"accept_text": "CONTINUE", "decline_text": "tutorial:GO_BACK", "hide_accept": false, "hide_decline": false})

	for key in [ARCH, ARCH_CONFIRM]:
		var wordings: PackedStringArray = _o77eee87a(_o9606008f, key)

		for index in wordings.size():
			prompt.info_label.text = wordings[index]

			await wait_frames(2)

			assert_true(fits(prompt.info_label, prompt._o5c0c287a), "%s, column %d" % [key, index])
