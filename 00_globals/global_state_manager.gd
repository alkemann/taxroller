class_name GlobalStateManager
extends Node

signal gold_changed(new_value: int)
signal tax_changed(new_value: int)
signal pool_changed(new_pool: DiePoolBase)
signal shop_changed(new_shop: Array[DieBase])
signal game_is_over
signal game_is_wun

var gold: int:
	set(v):
		v = max(0, v)
		if v != gold:
			gold = v
			gold_changed.emit(gold)
var tax: int:
	set(v):
		if v != tax:
			tax = v
			tax_changed.emit(tax)
var pool: DiePoolBase
var shop: Array[DieBase]
var game_over := false:
	set(v):
		game_over = v
		if game_over:
			game_is_over.emit()
var game_wun := false:
	set(v):
		game_wun = v
		if game_wun:
			game_is_wun.emit()


func _ready() -> void:
	new_game()


func new_game() -> void:
	game_over = false
	game_wun = false
	gold = 1
	tax = 1
	pool = DiePoolBase.new([DieBase.new([1,2,3,4])])
	shop = [DieBase.new([1,2,3,4]), DieBase.new([1,2,3,4])]
	gold_changed.emit(gold)
	tax_changed.emit(tax)
	shop_changed.emit(shop)
	pool_changed.emit(pool)


func reset_shop(new_dice: Array[DieBase]) -> void:
	shop = new_dice
	shop_changed.emit(shop)


func remove_from_shop(index: int) -> DieBase:
	var die:DieBase = shop.get(index)
	if die:
		shop.remove_at(index)
		shop_changed.emit(shop)
		return die
	return null


func add_to_pool(die: DieBase) -> void:
	pool.add(die)
	pool_changed.emit(pool)
