extends MovePattern
class_name MovePatternMacross


func update_shot_motion(projectile: Node2D, delta: float) -> void:
	projectile.lifetime += delta
	if projectile.lifetime < 0.2:
		projectile.global_position += projectile.transform.x * speed * delta
	elif projectile.lifetime < 0.4:
		#プレイヤーから一番近い敵に角度を向ける
		if is_instance_valid(StageManager.player.nealst_enemy) :
			projectile.look_at(StageManager.player.nealst_enemy.global_position)
		projectile.global_position += projectile.transform.x * speed * delta * 0.1
	else:
		projectile.global_position += projectile.transform.x * speed * delta
