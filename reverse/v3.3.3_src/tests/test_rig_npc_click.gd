extends GutTest










var game: GameBase






const Fixture = preload("res://tests/fixtures/tutorial_quest_fixture.gd")
const Fakes = preload("res://tests/fixtures/teaching_fakes.gd")


const APPEARANCE: Dictionary = {
	"skin_type": 0, "skin_colour": 0, "hair_type": 1, "hair_colour": 0, "eyes_type": 0, "eyes_colour": 0, 
	"chest_type": 0, "chest_colour": 0, "legs_type": 0
}


const _od5601986: Vector2i = Vector2i(1590, 97)


const _o1170e867: float = 4.0






func _o7594f807() -> void :
	game = Fakes._ofd77f1e3(self)


func _o8d502f94() -> void :
	game.free()


func _o79f94dfd() -> void :
	var npc: NPC = _oaa709488()

	var sprite: Sprite2D = npc.animation.base_sprite
	var bounds: Rect2 = SpriteBounds.measure(sprite.texture, sprite.hframes, sprite.vframes, npc.artwork_row)
	var drawn: Rect2 = Rect2(sprite.global_position + sprite.offset + bounds.position, bounds.size)
	var capsule: Rect2 = npc.interaction_shape.global_transform * npc.interaction_shape.shape.get_rect()

	assert_almost_eq(capsule.get_center().y, drawn.get_center().y, 1.0, "the capsule is centred on the figure")
	assert_true(capsule.end.y >= drawn.end.y - 1.0, "the feet take clicks")
	assert_true(capsule.position.y >= drawn.position.y - 1.0, "nothing above the head does")


func _o114ba577() -> void :
	var npc: NPC = _oaa709488()
	var player: Character = (load("res://scenes/entities/player.tscn") as PackedScene).instantiate()

	game.entities.add_child(player)

	player.set_entity_position(_od5601986.x + 0.5, _od5601986.y + 0.5)
	(player.animation as PlayerAnimation).update_appearance(APPEARANCE)

	var drop: float = npc.animation.base_sprite.global_position.y - player.animation.base_sprite.global_position.y
	var shadow_drop: float = npc.animation.shadow_sprite.global_position.y - player.animation.shadow_sprite.global_position.y

	assert_almost_eq(drop, _o1170e867, 0.01, "the figure stands lower")
	assert_almost_eq(shadow_drop, _o1170e867, 0.01, "and its shadow with it")


func _oaa709488() -> NPC:
	var npc: NPC = (load("res://scenes/entities/rig_npc.tscn") as PackedScene).instantiate() as NPC

	game.entities.add_child(npc)

	npc.key = Fixture._o519b2ccd
	npc.instance = "%s-%d" % [Fixture._o519b2ccd, game.entities.get_child_count()]
	npc.set_entity_position(_od5601986.x + 0.5, _od5601986.y + 0.5)
	npc.apply_appearance(APPEARANCE)

	return npc
