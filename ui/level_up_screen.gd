extends Control
@export var player :Node2D

signal upgrade_chosen(upg_option: UpgradeOption)                         

@onready var btn1: Button = %UpGradeButton1                                   
@onready var btn2: Button = %UpGradeButton2                                   
@onready var btn3: Button = %UpGradeButton3    
var _upg_options: Array[UpgradeOption] = []  
func _ready() -> void:
	btn1.pressed.connect(func(): _emit_choice(0))                    # ui-step3
	btn2.pressed.connect(func(): _emit_choice(1))                    # ui-step3
	btn3.pressed.connect(func(): _emit_choice(2))                    # ui-step3
	hide()                                                           # ui-step3

func _on_player_levelup():
	visible = true
	get_tree().paused = true
	
	
func open_with_offers(upg_options: Array[UpgradeOption]) -> void:        # ui-step2
	_upg_options = upg_options
	# 表示（足りない分はボタンを無効化）
	var labels := []
	for i in range(3):
		var o: UpgradeOption = _upg_options[i] if i < _upg_options.size() else null 
		var btn = [btn1, btn2, btn3][i]
		if o:
			btn.text = o.display_name                                 # ui-step2
			btn.disabled = false                                      # ui-step2
		else:
			btn.text = "-"                                            # ui-step2
			btn.disabled = true                                       # ui-step2
	show()  
	get_tree().paused = true

func _emit_choice(i: int) -> void:                                  # ui-step3
	if i < _upg_options.size() and _upg_options[i] is UpgradeOption:
		emit_signal("upgrade_chosen", _upg_options[i])                    # ui-step3
		get_tree().paused = false

#func _on_up_grade_button_1_pressed() -> void:
	#player.levelUp("damegeup")
	#visible = false
	#get_tree().paused = false
#
#func _on_up_grade_button_2_pressed() -> void:
	#player.levelUp("speedup")
	#visible = false
	#get_tree().paused = false
#
#
#func _on_up_grade_button_3_pressed() -> void:
	#player.levelUp("ricochet")
	#visible = false
	#get_tree().paused = false
