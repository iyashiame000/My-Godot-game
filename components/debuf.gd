extends Node2D


@export var duration := 10.0 #持続時間
var timer := 0.0

func _ready():
	position.x += randf() * 20 - 10
	position.y += randf() * -20
	timer = duration
	if get_parent().has_method("set_speed_multiplier"):
		get_parent().set_speed_multiplier(-20)  # 速度を-10%

func _process(delta):
	var tween = self.create_tween()
	tween.set_loops(1)
	
	# 落下アニメーション
	tween.tween_property(self, "position:y", position.y + 10, duration)

	# フェードアウト（透明に）
	tween.tween_property(self, "modulate:a", 0.0, 0.3).set_delay(duration - 0.3)

	# 最後に削除
	tween.tween_callback(Callable(self, "queue_free")).set_delay(duration)
	
	
	
	timer -= delta
	if timer <= 0:
		if get_parent().has_method("set_speed_multiplier"):
			get_parent().set_speed_multiplier(+20)  # 元に戻す
		queue_free()
