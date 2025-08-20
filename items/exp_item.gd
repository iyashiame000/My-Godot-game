extends Node2D
class_name Field_Item

@onready var player = StageManager.player
@export var speed = 600.0
@export var get_flg = false

func _process(delta: float) -> void:	
	if get_flg:
		var dir = (player.global_position - global_position).normalized()
		global_position += dir * speed * delta
	if global_position.distance_to(player.global_position) < 10.0:
		player.item_get("exp",1)
		queue_free()
		
	 
