# DIComposer.gd
#依存性の注入を管理するシングルトン
extends Node
class_name DIComposer
var player: Player
var ui_menu : UIMenu

func _ready() -> void:
	# シーンツリーから Player と UIMenu を探す
	player = get_tree().get_first_node_in_group("player")
	ui_menu = get_tree().get_first_node_in_group("ui_menu")
