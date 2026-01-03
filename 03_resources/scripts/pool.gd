class_name DiePoolBase
extends Resource


signal rolled(result: Result)

@export var dice: Array[DieBase]


func _init(_dice: Array[DieBase]) -> void:
	dice = _dice

func add(die: DieBase) -> void:
	dice.append(die)

func roll() -> Result:
	var rolls: Array[int] = []
	for die in dice:
		rolls.append(die.roll())
	var result := Result.new(rolls)
	rolled.emit(result)
	return result


class Result:
	var result: int
	var rolls: Array[int] = []
	
	func _init(_rolls: Array[int]) -> void:
		rolls = _rolls
		result = _rolls.reduce(func(i, o): return i+o, 0)
