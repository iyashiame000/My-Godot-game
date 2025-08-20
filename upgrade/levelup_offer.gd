extends RefCounted
class_name LevelUpOffer


# 前提を満たすものだけに絞る
static func _filter_unlocked(owned_tags: Array[String], upgrades: Array) -> Array[UpgradeOption]:
	var out: Array[UpgradeOption] = []
	for u in upgrades:
		if u is UpgradeOption and u.is_unlocked(owned_tags):
			out.append(u)
	return out

# レベルアップ時に呼ばれる入口
static func get_offers(player: Player, db: Resource, n: int = 3) -> Array[UpgradeOption]:
	assert(db != null)
	assert(player != null)

	player.add_level_tag("max_hp_1")  #owned_tagsのテスト用
	
	# 1) DBから配列を取り出す（プロパティ名は "options" 固定）
	var options: Array = db.options
	if options == null or options.is_empty():
		push_warning("[LevelUpOffer] DBが空です")
		return []

	#　２） 前提を満たすものだけに絞る
	var owned: Array[String] = player.player_status.owned_tags  
	#candidates(候補者)にフィルターした結果をセットする
	var candidates: Array[UpgradeOption] = _filter_unlocked(owned, options)  
	print("[LevelUpOffer] STEP2 candidates:", candidates.size())  
	
	for c in candidates:  
		prints(" -", c.id, c.display_name, "req=", c.requires_tags)  

	# ３) ランダムにシャッフル → 上からn件取る
	var pool: Array = options.duplicate()
	pool.shuffle()
	var picks: Array = pool.slice(0, n)

	# ４) ログ出力（確認用）
	print("[LevelUpOffer] STEP1 offers:")
	for o in picks:
		if o is UpgradeOption:
			print(" - %s (%s)" % [o.id, o.display_name])

	return picks
