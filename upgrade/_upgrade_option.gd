# UpgradeOption.gd
# 各レベル/各候補を1つのResourceとして表す「原子オプション」。
# 表示用テキストと、抽選・前提/排他、適用用の効果(Effects)を保持する。
extends Resource
class_name UpgradeOption

# 種別：解放・強化・ステ上げ等（UI表示や適用側の分岐で使う）
enum Category { WEAPON, PASSIVE, UTILITY }
enum Rarity { COMMON, UNCOMMON, RARE, }

# --- 表示系 ---
@export var id: String =""                           # ユニークID（例: "axe_rank_1"）
@export var display_name: String = ""                # 表示名
@export_multiline var description: String = ""       # 説明文
@export var icon: Texture2D                          # アイコン
@export var rarity:Rarity = Rarity.COMMON            # レアリティ

# 抽選・進行
@export var category: Category = Category.WEAPON
@export var series_id: String = ""          # 同シリーズ（例: "axe"）
@export var level: int = 1                  # 同シリーズ内での段階（例: 1/2/3）
@export_range(0.0, 9999.0, 0.1) var pick_weight_base: float = 1.0 #抽選の重みづけ
# --- 抽選プールに追加する前提条件（例：鞭レベル８とハート取得時のみ。とかやるため） ---
@export var requires_tags: Array[String] = []  # 例: ["Whip_Lv8", "Hollow_Heart"]




# --- 効果定義 ---
# 汎用辞書で表現：{type="stat", target="weapon/axe/damage", op="add", value=5}
# 例) ダメ+3, CT-10% などを同配列で混在させられる（適用はResolver側）
#effects_otherは拡張用。
@export var effects : UpgradeEffects
@export var effects_other: Array[Dictionary] = []


# --- 便利メソッド（小さく始める） ---
func is_unlocked(owned_tags: Array[String]) -> bool:
	# すべての前提タグを持っていれば解禁。Trueを返す
	for t in requires_tags:
		if not owned_tags.has(t):  # Array.has() で含まれてるか判定
			return false #not has ならfalseを返す
	return true

func effective_weight() -> float:
	# v0.1: とりあえず基本重みのみ。将来 rarity/bias/pity をここに合成。
	return pick_weight_base
