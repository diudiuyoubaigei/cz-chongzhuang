extends Node
















const _o189d0848: Array[String] = [
	"ui_up", "ui_down", "ui_left", "ui_right", 
	"ui_accept", "ui_cancel", "ui_focus_next", "ui_focus_prev", 
	"ui_page_up", "ui_page_down", "ui_home", "ui_end", 
	"ui_context", "ui_pick_up", "ui_tab_prev", "ui_tab_next", "ui_tooltip"
]








@warning_ignore("unused_signal")
signal open_requested(key: String, payload: Dictionary)


@warning_ignore("unused_signal")
signal close_requested(key: String)


@warning_ignore("unused_signal")
signal toggle_requested(key: String)


@warning_ignore("unused_signal")
signal close_all_requested()




@warning_ignore("unused_signal")
signal interface_opened(key: String)


@warning_ignore("unused_signal")
signal interface_closed(key: String)





@warning_ignore("unused_signal")
signal companion_changed(key: String)


@warning_ignore("unused_signal")
signal layout_changed()


@warning_ignore("unused_signal")
signal relayout_requested()




@warning_ignore("unused_signal")
signal confirm_requested(info: Dictionary)


@warning_ignore("unused_signal")
signal hook_bait_requested(info: Dictionary)


@warning_ignore("unused_signal")
signal boat_adrift_warning_changed(enabled: bool)
