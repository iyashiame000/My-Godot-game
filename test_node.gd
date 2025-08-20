## res://debug/TestUpgrade_Step123.gd
#extends Node
## 目的：
## 1) _upgrade_database の一覧を print
## 2) データベース全体から重み抽選で3件表示
## 3) A' フィルタ（前提を満たすものだけ）→重み抽選で3件表示
#
#@export_node_path var player_path: NodePath
#@export_file("*.tres") var database_path := "res://upgrade/res/_upgrade_database.tres"
#@export var draw_count: int = 3
#
#func _ready() -> void:
	#call_deferred("_run")
#
#func _run() -> void:
	#var player := StageManager.player
	#if player.player_status == null:
		#push_error("[Step123] player_path 未設定")
		#return
	#if not "owned_tags" in  player.player_status:
		#push_error("[Step123] Player に owned_tags がありません")
		#return
#
	#var base_pool := _load_pool(database_path)
	#if base_pool.is_empty():
		#push_error("[Step123] _upgrade_database が空です: %s" % database_path)
		#return
#
	## 1) 一覧表示
	#print("\n[1] Database list (", base_pool.size(), ")")
	#for o in base_pool:
		#prints(" -", o.id, o.display_name, "req=", o.requires_tags, "w=", o.effective_weight())
#
	## 2) 全体から3件抽選（前提フィルタなし）
	#var roller := UpgradeRoller.new()
	#var picks_all := roller.draw_unique(base_pool, draw_count)
	#print("\n[2] Draw from ALL (no filter)")
	#for p in picks_all:
		#prints(" ->", p.id, p.display_name)
#
	## 3) 前提を満たすものだけ候補にして3件抽選
	#var builder := UpgradePoolBuilder.new()
	#var owned := StageManager.player.player_status.owned_tags
	#var candidates := builder.build_candidates(owned, base_pool)
	#print("\n[3] Candidates after requires-tags filter (", candidates.size(), ")")
	#for c in candidates:
		#prints(" -", c.id, c.display_name)
#
	#var picks_ok := roller.draw_unique(candidates, draw_count)
	#print("[3] Draw from FILTERED")
	#for p in picks_ok:
		#prints(" ->", p.id, p.display_name)
#
## 置き換え版：型を明示し、Resource → 配列プロパティ経由で取得
#func _load_pool(path: String) -> Array[UpgradeOption]:
	#var pool: Array[UpgradeOption] = []
	#var res: Resource = load(path)
	#if res == null:
		#push_error("[Step123] ロード失敗: %s" % path)
		#return pool
#
	## ラッパーResource内の配列プロパティ名（想定候補）
	#var keys: Array[String] = ["items", "options", "upgrades", "list", "data", "pool"]
#
	## 1) プロパティ一覧から候補名を探す
	#var prop_list: Array = res.get_property_list()
	#var found_name: String = ""
	#for p in prop_list:
		#var name: String = String(p.get("name", ""))
		#if keys.has(name):
			#var v: Variant = res.get(name)
			#if v is Array:
				#found_name = name
				#break
#
	## 2) 見つかったら配列を取り出して UpgradeOption だけ詰める
	#if found_name != "":
		#var arr: Array = res.get(found_name)
		#for it in arr:
			#if it is UpgradeOption:
				#pool.append(it)
			#else:
				#push_warning("[Step123] '%s' に UpgradeOption 以外が混在: %s" % [found_name, typeof(it)])
	#else:
		#push_warning("[Step123] 配列プロパティが見つかりませんでした: %s" % path)
#
	#return pool
