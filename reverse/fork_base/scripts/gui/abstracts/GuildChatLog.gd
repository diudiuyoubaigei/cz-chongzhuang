class_name GuildChatLog

extends RichTextLabel















@onready var empty_label: Label = $"Empty"






@export var empty_text: String = "GUILD_CHAT_EMPTY":
	set(value):
		empty_text = value

		if is_node_ready():
			empty_label.text = value






func _ready() -> void :
	empty_label.text = empty_text

	_oddf0759b()






func _ocd48ef25(markup: String, cap: int, icons: Array[Texture2D] = []) -> void :
	ChatElement._oc94e68d8(self, icons)
	append_text(markup)

	trim(cap)
	_oddf0759b()




func _oc03e62c3() -> void :
	text = ""

	_oddf0759b()







func trim(cap: int) -> void :
	while get_paragraph_count() > cap:
		remove_paragraph(0)


func _oddf0759b() -> void :
	empty_label.visible = get_parsed_text().strip_edges() == ""
