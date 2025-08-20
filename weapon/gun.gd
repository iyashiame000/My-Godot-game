extends Area2D
class_name Gun 


var bulletoffset = 0 #銃口の位置（オフセット）
@export var bullet_speed = 1000 #銃弾速度の初期値
@export var bullet_damege = 1 #銃弾の初期値
@export var	bullet_ricochet = 0 #跳弾の初期値
@export var Shoot_Interval = 0.3 #銃の発射の待ち時間dddddd

const BULLET_ICESLIME = preload("res://weapon/bullet_Iceslime.tscn")
const BULLET_PLAYER_NOMAL = preload("res://weapon/bullet_base.tscn")
@export_enum("プレイヤー","アイススライム")
var bullet_type:String = "プレイヤー"
var bullet_table={
	"プレイヤー":BULLET_PLAYER_NOMAL,
	"アイススライム":BULLET_ICESLIME
	
}

func _ready() -> void:
	%Timer.wait_time = Shoot_Interval

#銃弾アップグレード
func bulletUpgrade(strategy:String):
	if strategy == "speedup":
		bullet_speed += 100
	elif strategy =="damegeup":
		bullet_damege +=1
	elif strategy == "ricochet":
		bullet_ricochet +=1
		
#
func _physics_process(delta: float) -> void:
	pass
		
	
func shoot():
	var new_bullet = StageManager.spawn_node(bullet_table[bullet_type])
	var enemy = StageManager._lock_on_enemy(self)

	new_bullet.global_position = %shootingPoint.global_position

	#最寄りの敵を狙う。最寄りの敵がいなければ、まっすぐ打つ
	#if enemy != null:
		#new_bullet.look_at(enemy.global_position)
	#else:
		#new_bullet.rotation = %shootingPoint.global_rotation
	
	#プレイヤーに向かって発射する
	new_bullet.look_at(StageManager.player.global_position)
	
	#LVUP対応
	new_bullet.speed = bullet_speed 
	new_bullet.damege = bullet_damege
	new_bullet.ricochet = bullet_ricochet
	
	#Mask設定
	new_bullet.collision_mask = collision_mask
	


func _on_timer_timeout() -> void:
	shoot()
