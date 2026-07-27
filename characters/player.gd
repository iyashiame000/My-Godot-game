extends CharacterBody2D
class_name Player

signal health_depleted
signal hp_changed(hp:float,maxhp:float)
signal exp_changed(current_exp: float, next_lv_exp: float)

@export var player_status:PlayerStatus
@export var speed = 150.0

@export var is_player = true 
@export var exp_bar : ProgressBar
@export var levelup_screen : Control
#var health = 100.0

#update_optionを適用する。
@onready var resolver = UpgradeResolver.new()

var speed_buf = 0.0
var level = 1.0
var exp = 0.0

var nealst_enemy : Node2D # 一番近い敵のノード

func _ready() -> void:
	var w = preload("res://weapon/weapon_base.tscn").instantiate()
	self.add_child(w)
	w.weapon_data = player_status.weapon1 #weapon_dataを注入
	w.player = self
	
	resolver.player = self
	
	connect("hp_changed",Callable(%health_component.upd_hp))
	emit_signal("hp_changed", player_status.hp,player_status.max_hp)

	

	

func _physics_process(delta: float) -> void:
	#キャラ移動
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	if speed_buf < -80.0:
		velocity = direction * (player_status.speed * 20 / 100)
	else:
		velocity = direction * (player_status.speed + (player_status.speed * speed_buf /100))
	move_and_slide()
	
	#ダウンアニメーションが優先
	if %health_component.health <= 5:
		%char_graphic.play_down_animation()
	elif  velocity.length() > 0.0:
		%char_graphic.play_walk_animation()		
	else:
		%char_graphic.play_idle_animation()
	
		
	if velocity.x < 0:
		%char_graphic.set_anime_flip_h(false)
	elif velocity.x >0:
		%char_graphic.set_anime_flip_h(true)

	#最寄り敵情報の更新
	nealst_enemy = StageManager._lock_on_enemy(%enemy_search)
	
func down():
	#get_parent().health_depleted.emit()
	%char_graphic.play_down_animation()

			
func levelUp(val:String = ""):	
	pass #%gun.bulletUpgrade(val)

func set_speed_multiplier(val:float):
	speed_buf += val
	


func item_get(val1:String,val2:float=0.0):
	if val1=="exp":
		Exp_get(val2)
		 
func Exp_get(val:float):
	exp += val
	var next_lv_exp = level * 1
	if exp >= next_lv_exp:
		level += 1
		exp -= next_lv_exp

		var db := preload("res://upgrade/res/_upgrade_database.tres")
		LevelUpOffer.get_offers(self, db, 3)
		var offers: Array[UpgradeOption] = LevelUpOffer.get_offers(self, db, 3)  
		levelup_screen.open_with_offers(offers)                            
					
		# UIに通知
	emit_signal("exp_changed", exp, next_lv_exp)
	
	exp_bar.value = exp
	exp_bar.max_value = next_lv_exp
	
#アップグレードが選択されたらここでシグナルを受信して、アップグレードを適用する。
func _on_upgrade_chosen(upg_option: UpgradeOption) -> void:               # ui-step4
	#player.apply_upgrade(option)                                       # ui-step4
	print(upg_option.id)
	levelup_screen.hide()                                              # ui-step4
	
	resolver.apply_option(upg_option.effects)
	#HPとかステータスの表示更新
	emit_signal("hp_changed", player_status.hp,player_status.max_hp)

# 例：武器レベル到達時にタグを追加
func add_level_tag(id: String) -> void:
	if not player_status.owned_tags.has(id):
		player_status.owned_tags.append(id)		
	
	
