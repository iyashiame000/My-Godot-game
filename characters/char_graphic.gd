extends Node2D

func play_idle_animation():
	%AnimatedSprite2D.play("idle")


func play_walk_animation():
	%AnimatedSprite2D.play("walk")

func play_down_animation():
	%AnimatedSprite2D.play("down")

func set_anime_flip_h(val:bool):
	%AnimatedSprite2D.flip_h = val
	
	
