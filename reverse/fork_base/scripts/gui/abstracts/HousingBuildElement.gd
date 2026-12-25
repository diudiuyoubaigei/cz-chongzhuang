class_name HousingBuildElement

extends BaseButton















var key: String = ""


var level: int = 1


var experience: int = 0


var materials: Array = []


var level_locked: bool = false


var _o54b36bb3: bool = false



var unlock_refusal: String = ""


var cached_inventory: ContainerNode = null


var _of44eda32: bool = true



var _oeb3cef79: bool = false


var floor_height: float = 0.0






const _of667165b: float = 0.5


const _oa85487f9: String = "Card"






func update_level_requirement(player_level: int) -> void :
	level_locked = HousingElementValidator._ofcbeb4a1(player_level, level)
	_oa60636d6()





func _o1f469fd5(inventory: ContainerNode, from_bank: bool) -> void :
	cached_inventory = inventory
	_o54b36bb3 = HousingElementValidator._o79473491(materials, inventory, from_bank)
	_oa60636d6()


func is_locked() -> bool:
	return HousingElementValidator.is_locked(level_locked, _o54b36bb3, unlock_refusal)


func _o3dbf7211() -> String:
	return HousingElementValidator._o3dbf7211(level_locked, _o54b36bb3, unlock_refusal, level, materials, cached_inventory)




func _oa60636d6() -> void :
	var locked: bool = is_locked()

	disabled = locked and not _of44eda32
	modulate.a = _of667165b if locked else 1.0

	_od1ec13ac(level_locked or not unlock_refusal.is_empty())





func follow_content(content: Control) -> void :
	floor_height = custom_minimum_size.y

	content.minimum_size_changed.connect(_o180d3a29.bind(content))

	_o180d3a29(content)




func _o180d3a29(content: Control) -> void :
	custom_minimum_size.y = maxf(floor_height, content.get_combined_minimum_size().y + content.offset_top - content.offset_bottom)


func set_piece(new_key: String, new_level: int, new_experience: int, new_materials: Array) -> void :
	key = new_key
	level = new_level
	experience = new_experience
	materials = new_materials







func _oe2c1e68d(text: String) -> void :
	var card: Tooltip = Tooltip.attach(self, _oa85487f9)

	card.max_words_per_line = -1
	card.set_text(text)





func _od4125e56(_favourite: bool) -> void :
	pass





func _od1ec13ac(_shown: bool) -> void :
	pass
