class_name DieBase
extends Resource

@export var sides: Array[int] = []


func _init(_sides: Array[int]) -> void:
	sides = _sides

func roll() -> int:
	return sides.pick_random()
