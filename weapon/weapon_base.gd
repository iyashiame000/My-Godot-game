# weapon.gd
# 実際にゲーム中に存在する武器。WeaponManagerから実体化する
extends Node2D
class_name WeaponBase

# WeaponDataをInspectorで設定、または生成時に注入
@export var weapon_data: WeaponData
@onready var player = StageManager.player

var _cd: float = 1.0 #クールダウン管理用

#バフ等を反映済みステータス
var effective_shot_count = 0 #連射数
var effective_damage #攻撃力
var effective_speed #弾丸速度
var effective_scale #弾丸サイズ

func _ready() -> void:
	player = get_parent()
	# 初期パターンをセット
	#fire_pattern = weapon_data.default_pattern

func _process(delta: float) -> void:
	# クールダウン管理
	_cd -= delta
	if _cd <= 0.0:
		_cd = weapon_data.cooldown * player.player_status.buf_cooldown_ratio/100
		# 撃ち方のfire()を呼び出し（パターン差し替えで挙動が変わる）
		effective_shot_count = weapon_data.shot_count * player.player_status.buf_shot_count_ratio/100
		
		buf_apply()#バフデバフの反映
		weapon_data.fire_pattern.fire(self, weapon_data)


# 弾を生成してProjectilesコンテナに追加
func spawn_projectile(offset_deg: float=0.0,offset_pos:Vector2=global_position) -> void:
	
	
	var p = weapon_data.projectile_scene.instantiate()
	get_node("/root/game/projectiles").add_child(p)
	p.move_pattern = weapon_data.move_pattern
	p.global_position = offset_pos
	p.global_rotation_degrees = global_rotation_degrees + offset_deg

	if "damage" in p:
		p.damage = weapon_data.damage

func buf_apply():
	#計算のベースは武器データ。プレイヤーバフを計算した後、計算済み項目にセット
	#乗算
	effective_damage     = weapon_data.damage     * player.player_status.buf_damage_ratio/100
	effective_scale      = scale                  * player.player_status.buf_size_ratio/100
	effective_speed      = weapon_data.speed      * player.player_status.buf_speed_ratio/100
	effective_shot_count = weapon_data.shot_count * player.player_status.buf_shot_count_ratio/100
	#加算
	effective_damage     += player.player_status.buf_damage
	effective_shot_count += player.player_status.buf_shot_count
