class_name SkillsState

extends GameState













var skills: Dictionary = {}


var combat_level: int = 0


var total_level: int = 0


var total_experience: int = 0











func apply(_0: Dictionary) -> void :
	match _0.opcode:
		Opcodes.Skill.Batch:
			combat_level = _0.combat_level
			total_level = _0.total_level
			total_experience = _0.total_experience

			skills.clear()

			for _1 in _0.skills:
				skills[_1.type] = _1
		Opcodes.Skill.Update:
			set_skill(_0)
		_:
			return

	emit_changed()


func set_skill(_2: Dictionary) -> void :
	if "type" in _2:
		skills[_2.type] = _2


func _oc82a004c(_3: int) -> Dictionary:
	return skills.get(_3, {})


func get_level(_4: int) -> int:
	return skills.get(_4, {}).get("level", 1)



func clear() -> void :
	skills.clear()
	combat_level = 0
	total_level = 0
	total_experience = 0

	emit_changed()
