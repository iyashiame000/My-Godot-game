extends CanvasLayer
class_name UIMenu

var player :Player
@onready var exp_bar: ProgressBar = $exp_bar


func _on_exp_changed(current: float, next_lv_exp: float) -> void:
	exp_bar.value = current
	exp_bar.max_value = next_lv_exp
