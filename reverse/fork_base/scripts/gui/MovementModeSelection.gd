class_name MovementModeSelection

extends Menu










signal mode_selected(mode: int)






func select_hybrid() -> void :
	choose_mode(Modules.MovementMode.Hybrid)


func select_free() -> void :
	choose_mode(Modules.MovementMode.Free)


func choose_mode(_0: int) -> void :
	mode_selected.emit(_0)
	close()
