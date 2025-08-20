#==================
#WeaponManeger　武器の管理者。Weaponのインスタンスを生成して、WeaponData・WeaponPatternを依存性注入
#└Weapon	武器の設計図。
#  　├WeaponData 武器のカタログリソース。（数値データ）/武器種毎に作成し、動的に設定する
#　　└WeaponPattern 武器の挙動クラス（オーバーライド）/武器種毎に作成し、動的に設定する
#==================



# WeaponData.gd
# 武器のパラメータや弾の情報をまとめたResource
extends Resource
class_name WeaponData

# 武器の名前（UI表示などに使用）
@export var weapon_name: String

# 弾のシーン（PackedScene）
@export var projectile_scene: PackedScene
# 撃ち方パターン
@export var fire_pattern: WeaponFirePattern
# 弾の飛び方パターン
@export var move_pattern : MovePattern

# 数値パラメータ

@export var damage: float = 5.0 #攻撃力
@export var cooldown: float = 1.0 #クールダウン sec
@export var size = 1.0 #攻撃サイズ　scale
@export var speed = 200 #弾速

@export var shot_count = 1 #連射数
