# res://game/_upgrade_pool_builder.gd
extends Node
class_name UpgradePoolBuilder

func build_candidates(owned_tags: Array[String], base_pool: Array[UpgradeOption]) -> Array[UpgradeOption]:
	var out: Array[UpgradeOption] = []
	for opt in base_pool:
		if opt.is_unlocked(owned_tags):
			out.append(opt)
	return out
