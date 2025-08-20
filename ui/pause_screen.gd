extends Control


func _ready():
	hide()
	
func _input(event):
	#ポーズボタンが押されたら、ポーズON/OFFの切り替え
	if event.is_action_released("pause"):
		%pause_screen.visible = not %pause_screen.visible
		get_tree().paused = not get_tree().paused
	elif event.is_action_released("quit"):
		get_tree().paused = false
		%pause_screen.visible = false


	
