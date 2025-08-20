extends Node2D

func _ready() -> void:

	StageManager.gameplay_root = self
	#StageManager.player = %player   ルートノードがreadyされるのは遅い。子の方でやる
	%player.exp_bar = %exp_bar
	%player.levelup_screen = %levelup_screen
	%levelup_screen.player = %player

#WAVE制御
	StageManager.start_wave(0)

func spawn_mob():	
	var new_mob = preload("res://characters/mob.tscn")
	var new_icemob = preload("res://characters/icemob.tscn")

	%PathFollow2D.progress_ratio = randf()
	#new_mob.global_position = %PathFollow2D.global_position
	#new_icemob.global_position = %PathFollow2D.global_position
	StageManager.spawn_node(new_icemob,%PathFollow2D.global_position)
	#add_child(new_icemob)
	


func _on_timer_timeout() -> void:
	#spawn_mob()
	pass
	


func _on_player_health_depleted() -> void:
	%game_over.visible = true
	get_tree().paused = true
	
	

	
