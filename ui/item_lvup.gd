extends Area2D

@export var strategy : String

func _ready() -> void:
	$Label2.text = strategy

func _on_body_entered(body: Node2D) -> void:
	#print("enter")
	pass
	
	#var db := load("res://upgrade/res/_upgrade_database.tres")
	#var offers = LevelUpOffer.get_offers(StageManager.player, db, 3)

	## UpgradeResolver スクリプトをクラスとして読み込む
	#var Resolver = preload("res://upgrade/_upgrade_resolver.gd")
	## Resolver をインスタンス化
	#var n = Resolver.new()
	## アップグレードデータ（.tres の Resource）
	#var upgrade = preload("res://upgrade/res/shot_count_ratio_1.tres")
	## Resource に「effects」がある想定なら apply_option に渡す
	#n.apply_option(upgrade.effects)
