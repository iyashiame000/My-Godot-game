extends Area2D
class_name BulletBase

var travelled_distance =0
var speed = 500
var damege = 1
var ricochet = 0 #跳弾回数
var last_hit_enemy : Node2D = null #跳弾元の敵
var first_processed = true 

func _ready() -> void:

	%ricochet.collision_mask = collision_mask

func _physics_process(delta: float) -> void:
		
	const RANGE = 1000 #射程距離
	
	var direction = Vector2.RIGHT.rotated(rotation)
	position += direction * speed * delta

	travelled_distance += speed * delta
	if travelled_distance > RANGE:
		queue_free()
		


func _on_body_entered(body: Node2D) -> void:
	#跳弾処理 # 同じ敵に連続で当たるのを防止
	if body == last_hit_enemy:
		return  
	
	#ダメージ処理	
	if body.has_method("take_damege"):
		body.take_damege(damege)
		#跳弾処理
		if ricochet <= 0 :
			queue_free()
		else:
			last_hit_enemy = body.get_parent() #今回のヒット対象を記録
			
			#body.get_parent()以外の敵を探してロックオン
			var target_enemy = StageManager._lock_on_enemy(%ricochet,body.get_parent())
			if target_enemy != null:
				look_at(target_enemy.global_position)
			ricochet -= 1
		
		body.get_parent().add_child(preload("res://components/debuf.tscn").instantiate())
		

		

func _on_area_entered(area: Area2D) -> void:
	_on_body_entered(area)
