extends Resource
class_name UpgradeEffects

enum EffectType { STAT, WEAPON }
enum EffectOp { ADD, MUL, SET }

@export var type: EffectType
@export var target: String
@export var op: EffectOp
@export var value: float
