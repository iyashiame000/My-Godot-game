extends AnimatedSprite2D
class_name Mob_graphic_Component



func play_walk():
	play("walk")

func play_hurt():
	%Hitflash.play("hit")
	
