extends Node

var gameplay_root: Node = null
var player : Player = null

	
	




#索敵。Area2Dの範囲内にいる衝突するオブジェクトのうち、一番距離が近いノードを返す。
#　引数１　索敵範囲を指定する為のArea2D
#　引数２　索敵対象外とするノード
func _lock_on_enemy(area:Area2D,erase:Node2D = null)->Node2D:
	var target_enemy = null

	#敵を見つけて角度を設定する
	var enemies_in_range = area.get_overlapping_bodies()
	enemies_in_range.erase(erase)
	if enemies_in_range.size() > 0:
		
		var min_d2 = INF
		for enemy in enemies_in_range:
			if not is_instance_valid(enemy):  
				continue  #ノードが存在しない場合、次へ
			
			var distans = area.global_position.distance_squared_to(enemy.global_position)
				
			#距離が最小なら、距離とノードを保持しておく
			if distans < min_d2:
				min_d2 = distans
				target_enemy = enemy
			

	return target_enemy

#==========================================--
#ウェーブ管理・スポーン管理　メソッド
#=============================================
var stage_wave := [
	preload("res://stages/stage_wave/stage1-1.tres"),
	preload("res://stages/stage_wave/stage1-1.tres")
]
var current_wave := 0
var is_running := false
var spawn_root = gameplay_root  # スポーン先のルートノード（ステージなど）


#変数stage_waveで設定されたウェーブ情報に基づいてスポーンイベントを開始する
func start_wave(wave_index: int) -> void:
	if wave_index >= stage_wave.size():
		print("No more wave_stage!")
		return

	current_wave = wave_index
	is_running = true
	var wave_events = stage_wave[wave_index]
	
	#リソースファイルで設定されたイベントを１行ずつ実行する
	for wave_event in wave_events.events :
		run_wave_event(wave_event)

#
func run_wave_event(event: WaveEvent) -> void:
	await get_tree().create_timer(event.time_sec).timeout
	#スポーンイベントの処理
	if event.event_type == "spawn":
		var count : int = event.parameters.get("count", 1)
		var enemy_type : String = event.parameters.get("enemy_type", "Default")
			
		for i in range(count):
			#var scene: PackedScene = EnemyFactory.get_scene(enemy_type)
			var scene = preload("res://characters/icemob.tscn")
			spawn_node(scene,spawn_position(spawn_position_type.CIRCLE,i,count))
			
			#instance.global_position = choose_spawn_position()
			

#スポーン地点の指定
enum spawn_position_type {
	OUTSIDE_PLAYER_VIEW,
	CIRCLE,
	LEFT,
	RIGHT}

func spawn_position(type :spawn_position_type,count,count_max) -> Vector2:
	var result :Vector2
	match int(type):
		spawn_position_type.RIGHT:
			result = Vector2(player.global_position.x + 100 + count,player.global_position.y)		
		spawn_position_type.LEFT:
			result = Vector2(player.global_position.x ,player.global_position.y + 100 + count)
		spawn_position_type.CIRCLE:
			var angle = TAU / count_max * count
			result = player.global_position + Vector2.RIGHT.rotated(angle) * 500
		_:
			%PathFollow2D.progress_ratio = randf()
			%PathFollow2D.global_position
	return result
	
	
#スポーン。ルートノードにノードを追加する。
#エフェクトやデバフ、アイテムのスポーンもspawn_nodeを使う。
func spawn_node(scene: PackedScene, position: Vector2 = Vector2.ZERO) -> Node2D:
	if gameplay_root == null:
		push_error("stage_maneger.gameplay_root is not set!")
		return null

	var node := scene.instantiate()
	#依存性の注入
	if "player" in node :
		node.player = player
	gameplay_root.call_deferred("add_child", node)
	node.global_position = position
	return node
