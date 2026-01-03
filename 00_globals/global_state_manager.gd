class_name GlobalStateManager
extends Node

signal gold_changed(new_value: int)
signal tax_changed(new_value: int)
signal pool_changed(new_pool: DiePoolBase)
signal shop_changed(new_shop: Array[DieBase])

var gold: int = 2:
	set(v):
		v = max(0, v)
		if v != gold:
			gold = v
			gold_changed.emit(gold)
var tax: int = 2:
	set(v):
		if v != tax:
			tax = v
			tax_changed.emit(tax)
var pool: DiePoolBase = DiePoolBase.new([DieBase.new([1,2,2,2])])
var shop: Array[DieBase] = [DieBase.new([1,2,3,4]), DieBase.new([1,1,4,4])]
var game_over := false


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
