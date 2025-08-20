# res://game/UpgradeRoller.gd
extends RefCounted
class_name UpgradeRoller

var rng := RandomNumberGenerator.new()

func _init() -> void:
	rng.randomize()

# 重み付き抽選（1件）
func _pick_one(pool: Array[UpgradeOption]) -> UpgradeOption:
	var total := 0.0
	for c in pool:
		total += max(c.effective_weight(), 0.0)
	if total <= 0.0:
		return null
	var r := rng.randf() * total
	var acc := 0.0
	for c in pool:
		acc += max(c.effective_weight(), 0.0)
		if r <= acc:
			return c
	return pool.back()

# n件、被りなしで引く（候補が足りなければあるだけ）
func draw_unique(pool_in: Array[UpgradeOption], n: int) -> Array[UpgradeOption]:
	var pool := pool_in.duplicate()
	var result: Array[UpgradeOption] = []
	for i in n:
		if pool.is_empty():
			break
		var p := _pick_one(pool)
		if p == null:
			break
		result.append(p)
		pool.erase(p)
	return result
