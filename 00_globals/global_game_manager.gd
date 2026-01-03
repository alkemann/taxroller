class_name GlobalGameManager
extends Node

signal die_in_shop_requested(index: int, control: Control)
signal dice_rolled(result: DiePoolBase.Result)
signal dice_results_shown
signal game_over

func _ready() -> void:
	die_in_shop_requested.connect(_on_die_in_shop_requested)


func roll_for_money() -> void:
	var result := StateManager.pool.roll()
	dice_rolled.emit(result)
	await dice_results_shown
	change_gold(result.result - StateManager.tax)


func change_gold(amount: int) -> bool:
	var new_gold = StateManager.gold + amount
	if new_gold < 0:
		StateManager.gold = 0
		StateManager.game_over = true
		game_over.emit()
		return false
	StateManager.gold = new_gold
	return true
	

func roll_for_shop() -> void:
	change_gold(-StateManager.tax)
	var new_dice: Array[DieBase] = [DieBase.new([1,2,3,4]), DieBase.new([1,1,4,4])]
	StateManager.reset_shop(new_dice)


func _on_die_in_shop_requested(index: int, _control: Control) -> void:
	await attempt_to_buy(index)


func attempt_to_buy(index) -> bool:
	var die: DieBase = StateManager.remove_from_shop(index)
	var temp_pool := DiePoolBase.new([die])
	var result := temp_pool.roll()
	dice_rolled.emit(result)
	await dice_results_shown
	if change_gold(-result.result):
		StateManager.add_to_pool(die)
		return true
	else:
		return false
