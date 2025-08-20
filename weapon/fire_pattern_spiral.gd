# fire_pattern_spiral.gd
# 一度に複数方向へ弾を撃つ（例：全方位）
extends WeaponFirePattern
class_name FirePatternSpiral

@export var start_deg:float = -30.0 #何度から撃ち始めるか
@export var step_deg: float = 30.0 # 何度おきに撃つか
@export var shots_delay_time = 0.05	 #何秒おきに撃つか

func fire(weapon: Node2D, data: WeaponData) -> void:

	#step_degが未設定なら、弾の数で割る。
	var w_step_deg = step_deg
	if step_deg == 0.0:
		w_step_deg = 360 / weapon.effective_shot_count

		 
	
	# start_deg度から、w_step_deg間隔でshots_countの数だけ弾を撃つ
	var angle = start_deg
	for i in range(weapon.effective_shot_count):
		
		weapon.spawn_projectile(angle)
		angle += int(w_step_deg)

		if shots_delay_time > 0.00:
			await weapon.get_tree().create_timer(shots_delay_time).timeout
		elif angle - start_deg >= 360: #同時打ちで弾が１週しちゃったら、時差
			angle -= 360
			await weapon.get_tree().create_timer(0.1).timeout
