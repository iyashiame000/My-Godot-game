extends Node2D

func play_idle_animation():
	%AnimatedSprite2D3.play("idle")


func play_walk_animation():
	%AnimatedSprite2D3.play("walk")

func play_down_animation():
	%AnimatedSprite2D.play("down")

func set_anime_flip_h(val:bool):
	%AnimatedSprite2D3.flip_h = val
	
	
