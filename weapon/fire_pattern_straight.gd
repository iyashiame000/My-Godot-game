# fire_pattern_straight.gd
# 前方に1発だけ撃つパターン
extends WeaponFirePattern
class_name FirePatternStraight

@export var shots_delay_time = 0.05	 #何秒おきに撃つか

func fire(weapon: Node2D, data: WeaponData) -> void:
	# offset_deg=0 で真正面に弾を撃つ
	print("Fire_FirePatternStraight")


	for i in range(weapon.effective_shot_count):
		await weapon.get_tree().create_timer(shots_delay_time).timeout
		weapon.spawn_projectile(0)
		
