extends GutTest









const _oa178590e: String = "res://scenes/entities/item.tscn"


const _oe997bf77: Array[String] = [
	"", "_uncommon", "_rare", "_epic", "_quest", "_halloween", "_christmas", "_valentines", "_cosmetic", "_special", 
	"_patreon", "_antique", "_legendary", "_mythical", "_divine"
]








func _o5bf94702(key: String) -> ItemObject:
	var item: ItemObject = (load(_oa178590e) as PackedScene).instantiate() as ItemObject

	add_child_autofree(item)
	item._o97410544({"instance": "1-" + key, "key": key, "x": 10.5, "y": 10.5})

	return item


func _o3d1b02ee() -> void :
	for tier in _oe997bf77:
		assert_true(ItemObject._oac0a31f9 + tier in Resources._o21a1d3df, "lootbag%s has a sprite" % tier)


func _obddd94a7() -> void :
	var item: ItemObject = _o5bf94702("lootbag_unheard_of")

	assert_eq(item.base_sprite.texture, Resources.get_item_icon(ItemObject._oac0a31f9, 1))
	assert_eq(item.display_name, Utils._o18db31c8(ItemObject._oac0a31f9).get("name", ""))
	assert_eq(item.key, "lootbag_unheard_of", "the key stays the server's")


func _o68f70acd() -> void :
	var item: ItemObject = _o5bf94702("lootbag_antique")

	assert_eq(item.base_sprite.texture, Resources.get_item_icon("lootbag_antique", 1))
	assert_ne(item.base_sprite.texture, Resources.get_item_icon(ItemObject._oac0a31f9, 1))
	assert_eq(item.display_name, Utils._o18db31c8(ItemObject._oac0a31f9).get("name", ""))
