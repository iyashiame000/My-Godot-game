extends Node2D
class_name HealthComponent #


@export var MAX_HEALTH :=0.0
var health = 0.0
@export var MOV_GRAPHIC_COMPONENT:Node2D 


func _ready():
	
	health = MAX_HEALTH 
	%health_bar.max_value = MAX_HEALTH 
	
func upd_hp(w_hp:float,w_maxhp:float=0.0):
	health = w_hp
	if w_maxhp != 0.0:
		MAX_HEALTH = w_maxhp
		%health_bar.max_value = w_maxhp 
func take_damege(damege:float):
	
	health -= damege
	%health_bar.value = health
	
	if get_parent().is_player:
		if health <= 0.0:
			get_parent().emit_signal("health_depleted")
		
	else:
		if MOV_GRAPHIC_COMPONENT.has_method("play_hurt"):
			MOV_GRAPHIC_COMPONENT.play_hurt()
		#死亡時の処理
		if health <= 0 :
			const SMOKE_EXPLOSION = preload("res://smoke_explosion/smoke_explosion.tscn")
			var smoke = SMOKE_EXPLOSION.instantiate()
			get_parent().get_parent().add_child(smoke)
			smoke.global_position = global_position
			
			#経験値アイテムをドロップ
			StageManager.spawn_node(preload("res://items/exp_item.tscn"),global_position)
			get_parent().queue_free()
