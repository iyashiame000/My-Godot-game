extends CharacterBody2D

@export var is_player = false
@onready var player = StageManager.player
@export var speed = 100.0
var speed_buf = 0.0

func  _ready() -> void:
	$Mob_graphic_Component.play_walk()
	#%ProgressBar.max_value = health

func _physics_process(delta: float) -> void:
	var direction = global_position.direction_to(player.global_position)
	if speed_buf < -80.0:
		velocity = direction * (speed * 20 / 100)
	else:
		velocity = direction * (speed + (speed * speed_buf /100))
	move_and_slide()
	$Label.text = str(global_position)

func set_speed_multiplier(val:float):
	speed_buf += val
