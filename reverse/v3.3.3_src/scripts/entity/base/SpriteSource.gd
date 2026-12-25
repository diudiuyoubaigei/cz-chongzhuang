class_name SpriteSource

extends RefCounted

















var kind: Kind = Kind.MOB


var key: String = ""



var animation_override: String = ""




var horizontal_frames: int = -1
var vertical_frames: int = -1


var count: int = 1








enum Kind{
	MOB, 
	NPC, 
	ITEM, 
	OBJECT, 
	TREE, 
	ROCK, 
	BUSH, 
	FISH_SPOT, 
	EFFECT, 
	PROJECTILE, 
}







static func _oe5a1cd68(_0: String, _1: String = "") -> SpriteSource:
	var _2: SpriteSource = SpriteSource.new()

	_2.kind = Kind.MOB
	_2.key = _0
	_2.animation_override = _1

	return _2


static func _oa0e2ad41(_3: String, _4: String = "") -> SpriteSource:
	var _5: SpriteSource = SpriteSource.new()

	_5.kind = Kind.NPC
	_5.key = _3
	_5.animation_override = _4

	return _5



static func _o755ab70a(_6: String, _7: String = "") -> SpriteSource:
	var _8: SpriteSource = SpriteSource.new()

	_8.kind = Kind.TREE
	_8.key = _6
	_8.animation_override = _7

	return _8



static func _oeb50731e(_9: Kind, _10: String, _11: int, _12: int) -> SpriteSource:
	var _13: SpriteSource = SpriteSource.new()

	_13.kind = _9
	_13.key = _10
	_13.horizontal_frames = _11
	_13.vertical_frames = _12

	return _13



static func _od7d27385(_14: String, _15: int = 1) -> SpriteSource:
	var _16: SpriteSource = SpriteSource.new()

	_16.kind = Kind.ITEM
	_16.key = _14
	_16.count = _15

	return _16



static func _o10235105(_17: String) -> SpriteSource:
	var _18: SpriteSource = SpriteSource.new()

	_18.kind = Kind.OBJECT
	_18.key = _17

	return _18



func _o960d0f66() -> bool:
	return horizontal_frames > 0 and vertical_frames > 0


func _o8f7ab41c() -> bool:
	return animation_override != ""
