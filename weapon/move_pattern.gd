#Projectileの弾道制御用クラス（　直進　）
extends Resource
class_name MovePattern

@export var speed: float = 200.0


func prepare_shot(projectile: Node2D):
	pass

func update_shot_motion(projectile: Node2D, delta: float) -> void:
	projectile.global_position += Vector2.RIGHT.rotated(projectile.rotation) * speed * delta
