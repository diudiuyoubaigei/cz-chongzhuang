class_name NPCAnimation

extends CharacterAnimation











func set_sprite(key: String, sprite_info: Dictionary) -> void :
	var type: String = Utils._od37e7f1b(character.type)


	if not ResourceLoader.exists("res://images/sprites/" + type + "/" + key + ".png"):
		key = "rat"

	base_sprite.texture = load("res://images/sprites/" + type + "/" + key + ".png")
	mask_sprite.texture = base_sprite.texture

	var animation_player = Utils._o6b65d908(sprite_info)

	base_sprite.hframes = sprite_info.horizontal_frames
	base_sprite.vframes = sprite_info.vertical_frames
	mask_sprite.hframes = sprite_info.horizontal_frames
	mask_sprite.vframes = sprite_info.vertical_frames

	if "offset_x" in sprite_info:
		base_sprite.offset.x = sprite_info.offset_x
		mask_sprite.offset.x = sprite_info.offset_x

	if "offset_y" in sprite_info:
		base_sprite.offset.y = sprite_info.offset_y
		mask_sprite.offset.y = sprite_info.offset_y


	_oabf70655(sprite_info)

	if animation:
		animation.queue_free()

	add_child(animation_player)

	animation = animation_player

	animation.play("idle_down")


	if character.is_npc() and ((character as NPC).tile_width > 1 or (character as NPC)._o44aa9df8 > 1):
		var tile_offset_x: int = ((character as NPC).tile_width - 1) * MapParser._o9a6d76b2
		var tile_offset_y: int = - ((character as NPC)._o44aa9df8 - 1) * MapParser._o9a6d76b2

		base_sprite.offset.x += tile_offset_x
		base_sprite.offset.y += tile_offset_y
		mask_sprite.offset.x += tile_offset_x
		mask_sprite.offset.y += tile_offset_y


		if character.entity_info:
			character.entity_info.position.x = character.entity_info._o22468d68 + tile_offset_x

	character._o094b5ca0()


	if ResourceLoader.exists("res://images/sprites/" + type + "/" + key + "_shadow.png"):
		shadow_sprite.texture = load("res://images/sprites/" + type + "/" + key + "_shadow.png")

		shadow_sprite.hframes = sprite_info.horizontal_frames
		shadow_sprite.vframes = sprite_info.vertical_frames

		if "offset_x" in sprite_info:
			shadow_sprite.offset.x = sprite_info.offset_x

		if "offset_y" in sprite_info:
			shadow_sprite.offset.y = sprite_info.offset_y

		_oac535964 = true






func set_row(row: int) -> void :

	if animation == null:
		return

	var columns: int = maxi(base_sprite.hframes, 1)

	for clip_name in animation.get_animation_list():

		if not String(clip_name).begins_with("idle"):
			continue

		var clip: Animation = animation.get_animation(clip_name)

		for track in clip.get_track_count():
			for index in clip.track_get_key_count(track):
				var column: int = int(clip.track_get_key_value(track, index)) % columns

				clip.track_set_key_value(track, index, row * columns + column)

	base_sprite.frame = row * columns + base_sprite.frame % columns
	mask_sprite.frame = base_sprite.frame
