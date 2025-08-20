# weapon_fire_pattern.gd
# すべての撃ち方パターンの基底クラス
extends Resource
class_name WeaponFirePattern

# 派生クラスでオーバーライドする想定
func fire(weapon: Node2D, data: WeaponData) -> void:
	push_warning("fire() が派生クラスで未実装です")
