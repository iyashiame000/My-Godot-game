extends Area2D
class_name HitboxComponent

@export var health_component : HealthComponent

func take_damege(damege:float):
	health_component.take_damege(damege)
	
