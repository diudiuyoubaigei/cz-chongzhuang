extends GutTest










var prompt: Prompt






func _o7594f807() -> void :
	prompt = (load("res://scenes/gui/elements/prompt.tscn") as PackedScene).instantiate() as Prompt

	add_child_autofree(prompt)


func _ob9543b48() -> void :
	prompt.display({"key": "tutorial", "type": Modules.PromptType.Quest, "text": "tutorial:ARCH;title=ACCOUNT_TYPE", 
		"accept_text": "tutorial:YES", "decline_text": "tutorial:NO", "hide_accept": false, "hide_decline": false})

	assert_eq(prompt.title_label.text, tr("ACCOUNT_TYPE"), "the header is not the question's own")
	assert_eq(prompt.info_label.text, tr("tutorial:ARCH"), "the header leaked into the question")
	assert_true(prompt.accept_button.visible, "no yes button")
	assert_true(prompt.decline_button.visible, "no no button")
	assert_eq(prompt.accept_button.text, tr("tutorial:YES"))
	assert_eq(prompt.decline_button.text, tr("tutorial:NO"))


func _oda07e229() -> void :
	prompt.display({"key": "tutorial", "type": Modules.PromptType.Quest, "text": "tutorial:ALCOVE;title=ACCOUNT_TYPE"})
	prompt.display({"key": "tutorial", "type": Modules.PromptType.Quest, "text": "tutorial:LEAVE_EARLY"})

	assert_eq(prompt.title_label.text, Utils._o21becd7d(Utils._oc3c1aff9("tutorial").name))
