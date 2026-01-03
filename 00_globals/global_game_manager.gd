class_name GlobalGameManager
extends Node


signal die_in_shop_requested(index: int, control: Control)
signal dice_rolled(result: DiePoolBase.Result, paying_result: bool, paying_tax: bool)
signal dice_results_shown

const POINTS_TO_WIN := 100


func _ready() -> void:
	die_in_shop_requested.connect(_on_die_in_shop_requested)
	StateManager.gold_changed.connect(_on_gold_changed)


func roll_for_money() -> void:
	var result := StateManager.pool.roll()
	dice_rolled.emit(result, false, true)
	await dice_results_shown
	change_gold(result.result - StateManager.tax)
	StateManager.tax += 1


func change_gold(amount: int) -> bool:
	var new_gold = StateManager.gold + amount
	if new_gold < 0:
		StateManager.gold = 0
		StateManager.game_over = true
		return false
	StateManager.gold = new_gold
	return true
	

func roll_for_shop() -> void:
	change_gold(-StateManager.tax)
	var new_dice: Array[DieBase] = []
	for i in 4:
		var nr_of_sides: int = [3, 4, 6, 8, 10, 12].pick_random()
		var sides: Array[int] = []
		for s in nr_of_sides:
			sides.append(s+1)
		new_dice.append(DieBase.new(sides))
		
	StateManager.reset_shop(new_dice)


func _on_die_in_shop_requested(index: int, _control: Control) -> void:
	await attempt_to_buy(index)


func _on_gold_changed(new_value: int) -> void:
	if new_value > POINTS_TO_WIN:
		StateManager.game_wun = true


func attempt_to_buy(index) -> bool:
	var die: DieBase = StateManager.remove_from_shop(index)
	var temp_pool := DiePoolBase.new([die])
	var result := temp_pool.roll()
	dice_rolled.emit(result, true, false)
	await dice_results_shown
	if change_gold(-result.result):
		StateManager.add_to_pool(die)
		return true
	else:
		return false
