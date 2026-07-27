# weapon_manager.gd
# 武器の生成・追加・アップグレードを管理
extends Node

# 共通武器シーン（weapon.tscn）
@export var weapon_scene: PackedScene
# プレイヤー
@export var player :Player

# 武器データカタログ（Inspectorで登録）
@export var catalog: Array[WeaponData] = []

# 武器インスタンスを置くコンテナ
var weapons_root := player

# 現在持っている武器リスト
var active_weapons: Array[WeaponBase] = []

# 新しい武器を追加
func add_weapon(data: WeaponData) -> WeaponBase:
	var w: WeaponBase = weapon_scene.instantiate()
	w.data = data #依存性注入
	w.player = player #依存性注入
	weapons_root.add_child(w)
	active_weapons.append(w)
	return w

# 既存武器をアップグレード（撃ち方変更）
func upgrade_weapon(index: int) -> void:
	if index >= 0 and index < active_weapons.size():
		var w = active_weapons[index]
		if w.data.upgrade_to_pattern:
			w.pattern = w.data.upgrade_to_pattern
