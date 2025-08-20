extends Resource
class_name WaveEvent

@export var time_sec: float
@export var event_type: String = "spawn" # "spawn", "dialogue", "bgm" など
@export var parameters: Dictionary = {}
