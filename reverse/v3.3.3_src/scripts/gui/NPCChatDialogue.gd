class_name NPCChatDialogue

extends Menu









@onready var text_box: RichTextLabel = $"Control/Chatbox/Chat Log"
@onready var _oc41357db: Sprite2D = $"Control/NPC Sprite"
@onready var player_sprite: Sprite2D = $"Control/Player Sprite"
@onready var continue_label: Label = $"Control/Chatbox/Continue"



@onready var _o3fc80ff9: Vector2 = _oc41357db.position






var npc_instance: String = ""
var npc_sprite_key: String = ""


var is_last: bool = false



var opened_msec: int = 0








const _ob75dcb8e: float = 3.5



const _o853674ba: int = 250






func set_text(text: String) -> void :
	text_box.text = "[center]" + Utils._o67e8cf1d(Utils._o21becd7d(text)) + "[/center]"




func _o4d8626ae(info: Dictionary) -> void :

	if info.key == npc_sprite_key:
		return


	if "appearance" in info:
		npc_sprite_key = info.key

		_oc41357db.hframes = info.hframes
		_oc41357db.vframes = info.vframes
		_oc41357db.position = Vector2(_o3fc80ff9.x, player_sprite.position.y)

		PaperDoll.build(_oc41357db, info.equipments, info.appearance)
		return


	if not ResourceLoader.exists("res://images/sprites/npcs/" + info.key + ".png"):
		return


	npc_sprite_key = info.key


	PaperDoll.clear_layers(_oc41357db)


	_oc41357db.texture = load("res://images/sprites/npcs/" + info.key + ".png")
	_oc41357db.hframes = info.hframes
	_oc41357db.vframes = info.vframes
	_oc41357db.position = _o3fc80ff9



func _od86f5164(info: Dictionary) -> void :
	set_text(info.text)


	is_last = info.is_last

	_o4b3ea020()


	if _o5ea6e232(info.instance):
		return

	npc_instance = info.instance
	opened_msec = Time.get_ticks_msec()

	show()
	Modules._o49c93873 = true


func close(_unused = null) -> void :
	npc_instance = ""
	is_last = false

	super.close()
	Modules._o49c93873 = false


func _o4b3ea020() -> void :
	if is_last:
		continue_label.text = "- " + tr("CLICK_ANYWHERE_CLOSE") + " -"
	else:
		continue_label.text = "- " + tr("CLICK_ANYWHERE_CONTINUE") + " -"


func is_settled() -> bool:
	return visible and _o882b9961(opened_msec)





static func _o882b9961(since: int) -> bool:
	return Time.get_ticks_msec() - since >= _o853674ba


func _o5ea6e232(key: String) -> bool:
	return visible and key == npc_instance



func handle_chatbox_gui_input(event: InputEvent) -> void :

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		handle_dialogue_click()


func handle_dialogue_click() -> void :






	if not _ocb2f1b40():
		close()
		return

	Network.send(Packets.NPC, -1, {
		"instance_string" = npc_instance
	})



	if is_last:
		close()




func _ocb2f1b40() -> bool:
	if npc_instance == "":
		return false

	var game: Game = get_tree().current_scene as Game


	if game == null or game.player == null or game.entities == null:
		return true

	var npc: Entity = game.entities.find(npc_instance) as Entity


	if npc == null:
		return false


	return game.player.position.distance_to(npc.position) / MapParser.tile_size <= _ob75dcb8e





func _oddf89fbf() -> bool:
	if not _ocb2f1b40():
		return false

	return super._oddf89fbf()
