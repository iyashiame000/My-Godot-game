extends Node2D

func _on_pickup_area_area_entered(area: Area2D) -> void:
	#フィールドアイテムならゲットフラグ立てておく
	var fielditem = area.get_parent()
	if fielditem is Field_Item:
		fielditem.get_flg = true
		
	
