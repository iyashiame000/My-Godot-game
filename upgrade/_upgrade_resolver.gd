# UpgradeResolver.gd
# 役割：UpgradeOption.effects(=辞書配列)を、実際のゲーム状態へ反映する。
# 依存は外から渡す（DI）：プレイヤーのステ・武器管理など。
extends Node
class_name UpgradeResolver

# 必要な参照を外からセットして使う（シングルトンでも可）
@export var player = StageManager.player          # 例: PlayerStats.gd（max_hp, atk などを持つ）
@export var weapon_manager: Node        # 例: WeaponManager.gd（武器取得/強化を管理）

func apply_option(option_effects:UpgradeEffects) -> void:
	# UpgradeOption.effects をそのまま渡す想定

	var t = option_effects.type
	match t:
		UpgradeEffects.EffectType.STAT:
			_apply_stat(option_effects)
		UpgradeEffects.EffectType.WEAPON:
			pass
			#_apply_weapon(option_effects)
		_:
			# 未対応タイプは無視 or ログ
			push_warning("Unknown effect type: %s" % t)

# --- stat系：例 {type="stat", target="player/atk", op="add", value=5}
func _apply_stat(option_effects:UpgradeEffects) -> void:
	
	# 最小実装：プレイヤーの基本ステのみ想定（"player/<prop>"）
	var parts := option_effects.target.split("/")
	if parts.size() != 2 or parts[0] != "player":
		push_warning("Unsupported stat target: %s" % option_effects.target)
		return
	var prop := parts[1]  # "atk", "max_hp" など

	# 現在値の取得（player_stats は辞書 or プロパティ持ち前提）
	var cur = _get_prop(player.player_status,prop)
	if cur == null:
		push_warning("Player stat not found: %s" % prop)
		return

	var next = cur
	match option_effects.op:
		UpgradeEffects.EffectOp.ADD:
			next = float(cur) + option_effects.value
		UpgradeEffects.EffectOp.MUL:
			next = float(cur) * option_effects.value
		UpgradeEffects.EffectOp.SET:
			next = option_effects.value
		_:
			push_warning("Unknown op: %s" % option_effects.op); 
			return

	_set_prop(player.player_status, prop, next)
#
#一旦コメントアウト
## --- weapon系：例 {type="weapon", target="weapon/axe/damage", op="add", value=5}
#func _apply_weapon(option_effects:UpgradeEffects) -> void:
	#var target := String(e.get("target", ""))   # "weapon/<id>/<prop>"
	#var op := String(e.get("op", "add"))
	#var val := float(e.get("value", 0))
#
	#var parts := target.split("/")
	#if parts.size() != 3 or parts[0] != "weapon":
		#push_warning("Unsupported weapon target: %s" % target)
		#return
	#var wid := parts[1]   # 武器ID 例: "axe"
	#var prop := parts[2]  # 強化項目 例: "damage", "cooldown"
#
	## WeaponManager から該当武器を取得（存在しなければスキップ）
	#if weapon_manager == null or not weapon_manager.has_method("get_weapon"):
		#push_warning("WeaponManager missing get_weapon()")
		#return
	#var w := weapon_manager.get_weapon(wid)
	#if w == null:
		#push_warning("Weapon not found: %s" % wid)
		#return
#
	#var cur := _get_prop(w, prop)
	#if cur == null:
		#push_warning("Weapon prop not found: %s.%s" % [wid, prop])
		#return
#
	#var next := cur
	#match op:
		#"add":
			#next = float(cur) + val
		#"mul":
			#next = float(cur) * val
		#"set":
			#next = val
		#_:
			#push_warning("Unknown op: %s" % op); return
#
	#_set_prop(w, prop, next)

# --- 小さなユーティリティ（辞書/オブジェクトどちらでも素朴に触れる）
func _get_prop(obj: Variant, key: String) -> float:
	if obj is Dictionary:
		return (obj as Dictionary).get(key, null)
	if obj.has_method("get"):
		return obj.get(key)
	return 0.0

func _set_prop(obj: Variant, key: String, value: Variant) -> void:
	if obj is Dictionary:
		(obj as Dictionary)[key] = value
		return
	if obj is Object and key in obj:
		obj.set(key, value)
		
