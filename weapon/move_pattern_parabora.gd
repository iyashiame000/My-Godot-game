#Projectileの弾道制御用クラス（　放物線　）
#==============================================================
#initial_velocity：発射初速（右上に投げたいなら (200, -300) など）#
#gravity：Y方向にかける加速度（重力）#
#start()：Projectile側から発射時に1度だけ呼んで、初速を設定#
#apply(...)：毎フレームProjectileから呼び出す（_physics_process(delta)などで）
#=============================================================
extends MovePattern
class_name MovePatternParabola

func prepare_shot(projectile: Node2D):
	#projectile._velocity = projectile.initial_velocity
	pass

func update_shot_motion(projectile: Node2D, delta: float) -> void:
		
	projectile.global_position += Vector2.RIGHT.rotated(projectile.rotation) * speed * delta
	print(speed)
	projectile._velocity += projectile.move_gravity * delta
	projectile.global_position += projectile._velocity * delta
