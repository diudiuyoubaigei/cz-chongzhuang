extends Node


















@warning_ignore("unused_signal")
signal entity_clicked(instance: String)


@warning_ignore("unused_signal")
signal entity_right_clicked(instance: String)


@warning_ignore("unused_signal")
signal walk_here_requested(position: Vector2)




@warning_ignore("unused_signal")
signal selection_changed(instance: String, kind: int)


@warning_ignore("unused_signal")
signal target_changed(instance: String)




@warning_ignore("unused_signal")
signal build_mode_changed(enabled: bool)


@warning_ignore("unused_signal")
signal death_state_changed(is_dead: bool)


@warning_ignore("unused_signal")
signal location_changed(name: String)



@warning_ignore("unused_signal")
signal wild_water_changed(inside: bool)


@warning_ignore("unused_signal")
signal armed_ability_changed(ability_key: String)
