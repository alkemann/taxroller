class_name GlobalGameManager
extends Node

signal die_in_shop_requested(index: int, control: Control)

func _ready() -> void:
	die_in_shop_requested.connect(_on_die_in_shop_requested)


func roll_for_money() -> void:
	StateManager.gold += 1


func roll_for_shop() -> void:
	pass


func _on_die_in_shop_requested(index: int, _control: Control) -> void:
	if attempt_to_buy(index):
		#control.queue_free()
		pass
	else:
		print("Cant afford")  # TODO

func attempt_to_buy(index) -> bool:
	if StateManager.gold < 1:
		return false
	StateManager.gold -= 1
	var die: DieBase = StateManager.remove_from_shop(index)
	if die:
		StateManager.add_to_pool(die)
	return true
