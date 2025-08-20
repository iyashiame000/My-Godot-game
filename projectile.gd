# projectile.gd　　projectrileとは、飛翔体。飛ぶ物体。という意味。
# シンプルな直進弾
extends Area2D
class_name Projectile

@export var move_pattern : MovePattern


var lifetime = 0.0 #インスタンスが生成されてからの時間カウンタ
#Move_pattern 計算用の変数
var _velocity: Vector2
@export var initial_velocity = Vector2(100,-300)
@export var move_gravity: Vector2 = Vector2(0, 500)

#インスタンス生成時に、weapon_data から、バフを加味してセットする
var damage: float
var speed :float
var shot_count :float

func _ready() -> void:
	move_pattern.prepare_shot(self)

func _process(delta: float) -> void:
	if move_pattern:
		move_pattern.update_shot_motion(self,delta)



func _on_area_entered(area: Area2D) -> void:
	if area.has_method("take_damege"):
		area.take_damege(damage)
	queue_free()
