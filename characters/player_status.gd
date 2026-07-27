extends Resource
class_name PlayerStatus



var name = "沙雪"
@export var max_hp = 100 #体力。Health_Point
@export var hp = 100
@export var max_mp = 100 #霊力。メンタルポイント。
@export var mp = 100
@export var speed = 200 #移動スピード



# 進化などの解禁判定に使う「タグ」
@export var owned_tags: Array[String] = []

#プレイヤーバフ
@export var buf_speed_ratio = 100.0 #スピードバフ

#武器バフ。割合計算を先にして、定数加減は後
@export var buf_damage_ratio = 100.0 #攻撃力＿割合増加
@export var buf_cooldown_ratio = 100.0 #クールダウン　パーセント表記
@export var buf_size_ratio = 100.0 #攻撃サイズ　パーセント表記
@export var buf_shot_speed_ratio = 100.0 #弾速　パーセント表記
@export var buf_shot_count_ratio = 100.0 #連射 割合

@export var buf_damage = 1 #攻撃力＿定数増加
@export var buf_shot_count = 0 #連射 加算数



@export var weapon1 : WeaponData = preload("res://weapon/weapon_datas/hurisosogu_huda.tres")
@export var weapon2 : WeaponData
