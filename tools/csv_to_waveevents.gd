@tool
extends EditorScript

const WaveEventRes = preload("res://scripts/wave_event.gd")
const WaveEventsRes = preload("res://scripts/wave_events.gd")

func _run():
	var csv_path = "res://stages/stage_wave/data/stage1-1.txt"
	var output_path = "res://stages/stage_wave/stage1-1.tres"
	print("Run is csv_to_waveevents")
	var file = FileAccess.open(csv_path, FileAccess.READ)
	if file == null:
		push_error("CSVファイルが開けませんでした")
		return
	
	var wave_events = WaveEventsRes.new()
	
	while not file.eof_reached():
		var line = file.get_line().strip_edges()
		if line == "":
			continue
		
		var parts = line.split(",")
		if parts.size() < 3:
			continue
		
		var time_str = parts[0]  # "0:05"
		var count = int(parts[1])  
		var enemy_type = parts[2] 
		
		var time_sec = parse_time(time_str)
		
		var event = WaveEventRes.new()
		event.time_sec = time_sec
		event.event_type = "spawn"
		event.parameters = {
			"count": count,
			"enemy_type": enemy_type
		}
		
		wave_events.events.append(event)
	
	ResourceSaver.save(wave_events,output_path)
	print("生成完了：", output_path)

func parse_time(t: String) -> float:
	if t.contains(":"):
		var parts = t.split(":")
		return int(parts[0]) * 60 + int(parts[1])
	return float(t)
