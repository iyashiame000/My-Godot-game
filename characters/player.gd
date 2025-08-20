extends CharacterBody2D
class_name Player


signal health_depleted
@export var player_status:PlayerStatus
@export var Speed = 150.0

@export var is_player = true 
@export var exp_bar : ProgressBar
@export var levelup_screen : Control
#var health = 100.0



var Speed_buf = 0.0
var Level = 1.0
var Exp = 0.0

var nealst_enemy : Node2D # 一番近い敵のノード

func _ready() -> void:
	var w = preload("res://weapon/weapon_base.tscn").instantiate()
	self.add_child(w)
	StageManager.player = self
	w.weapon_data = player_status.weapon1 #weapon_dataを注入
	

func _physics_process(delta: float) -> void:
	#キャラ移動
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	if Speed_buf < -80.0:
		velocity = direction * (player_status.speed * 20 / 100)
	else:
		velocity = direction * (player_status.speed + (player_status.speed * Speed_buf /100))
	move_and_slide()
	
	#ダウンアニメーションが優先
	if %health_component.health <= 80:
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
	Speed_buf += val
	
#func take_damege(damege:float):
	
	#HurtBox当たり判定の中にいるモブ
	#var overlapping_mobs = %HurtBox.get_overlapping_bodies()
	#if overlapping_mobs.size() > 0 :
		##health -= DAMEGE_RATE * overlapping_mobs.size() * delta
		#%ProgressBar.value = health
		#if health <= 0.0:
			#health_depleted.emit()

func item_get(val1:String,val2:float=0.0):
	if val1=="exp":
		Exp_get(val2)
		 
func Exp_get(val:float):
	Exp += val
	var nextlv = Level * 1
	if Exp >= nextlv:
		Level +=1
		Exp -= nextlv

		var db := preload("res://upgrade/res/_upgrade_database.tres")
		LevelUpOffer.get_offers(self, db, 3)
		var offers: Array[UpgradeOption] = LevelUpOffer.get_offers(self, db, 3)  
		levelup_screen.open_with_offers(offers)                            
		# 1回だけ接続（重複接続防止）
		if not levelup_screen.is_connected("upgrade_chosen", Callable(self._on_upgrade_chosen)):  
			levelup_screen.connect("upgrade_chosen", Callable(self._on_upgrade_chosen))            


		#%levelup_screen.visible = not %levelup_screen.visible
		#get_tree().paused = not get_tree().paused
		
	
	exp_bar.value = Exp
	exp_bar.max_value = nextlv
	
#アップグレードが選択されたらここでシグナルを受信
func _on_upgrade_chosen(upg_option: UpgradeOption) -> void:               # ui-step4
	#player.apply_upgrade(option)                                       # ui-step4
	print(upg_option.id)
	levelup_screen.hide()                                              # ui-step4
	
	# UpgradeResolver スクリプトをクラスとして読み込む
	var Resolver = preload("res://upgrade/_upgrade_resolver.gd")
	# Resolver をインスタンス化
	var n = Resolver.new()
	# Resource に「effects」がある想定なら apply_option に渡す
	n.apply_option(upg_option.effects)
	

# 例：武器レベル到達時にタグを追加
func add_level_tag(id: String) -> void:
	if not player_status.owned_tags.has(id):
		player_status.owned_tags.append(id)		
	
	
